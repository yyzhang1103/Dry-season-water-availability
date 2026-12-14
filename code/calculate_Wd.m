%% Dry-season water availability
clear
load('data/model_tran_use.mat')
load('data/land_grid.mat')

raw = 'raw';
if ~isfolder(raw)
    raw = uigetdir(pwd,'Select the monthly CMIP6 data folder');
    if isequal(raw,0), return, end
end
if ~isfolder('results'), mkdir('results'), end
years = (1981:2100)';
flux_mask(1:30,:) = false;
invalid = ~flux_mask(kland_1d(:))';

%% Calculate Wd for each year and land cell
for i = 1:size(model_use,1)
    model = strtrim(model_use(i,:));
    disp(model)
    [pr_his,tran_his,eveg_his,esoi_his,lai_his,tas_his,rsds_his,rsus_his,rlds_his,rlus_his] = ...
        monthly(raw,model,'historical',kland_1d);

    for s = [245 585]
        [pr,tran,evspsblveg,evspsblsoi,lai,tas,rsds,rsus,rlds,rlus] = ...
            monthly(raw,model,['ssp' num2str(s)],kland_1d);

        % Combine 1981-2014 and 2015-2100. Convert fluxes to mm per month.
        pr = [pr_his; pr]*86400*31;
        tran = [tran_his; tran]*86400*31;
        eveg = [eveg_his; evspsblveg]*86400*31;
        esoi = [esoi_his; evspsblsoi]*86400*31;
        wa = pr-tran-eveg-esoi;

        % Average tied minima and use the same month for all fields.
        minimum = min(reshape(wa,12,[]),[],1,'omitnan');
        selected = wa==repelem(reshape(minimum,120,[]),12,1);
        [Wd,wa_annual] = dry_month(wa,selected);
        [pr,annual_pr] = dry_month(pr,selected);
        [tran,annual_tran] = dry_month(tran,selected);
        [eveg,annual_eveg] = dry_month(eveg,selected);
        [esoi,annual_esoi] = dry_month(esoi,selected);

        lai = dry_month([lai_his; lai],selected);
        tas = dry_month([tas_his; tas]-273.15,selected);
        rsds = dry_month([rsds_his; rsds],selected);
        rsus = dry_month([rsus_his; rsus],selected);
        rlds = dry_month([rlds_his; rlds],selected);
        rlus = dry_month([rlus_his; rlus],selected);
        A = (rsds-rsus+rlds-rlus)*86400*31/2.45e6;

        bad = pr<0 | tran<0 | eveg<0 | esoi<0 | invalid;
        Wd(bad) = NaN;
        pr(bad) = NaN;
        tran(bad) = NaN;
        eveg(bad) = NaN;
        esoi(bad) = NaN;
        lai(bad) = NaN;
        tas(bad) = NaN;
        A(bad) = NaN;
        wa_annual(annual_pr<0 | annual_tran<0 | annual_eveg<0 | annual_esoi<0 | invalid) = NaN;

        % Keep wa for scripts that use the original dry-month variable.
        wa = Wd;
        save(['results/' model '_' num2str(s) '.mat'],'years','Wd','wa','wa_annual', ...
            'pr','tran','eveg','esoi','lai','tas','A','-v7')
    end
end

%% Changes relative to SSP2-4.5 in 2015-2024
valid_domain = true(numel(kland_1d),1);
for i = 1:size(model_use,1)
    model = strtrim(model_use(i,:));
    load(['results/' model '_245.mat'],'Wd','wa_annual','pr','tran','esoi','eveg')
    valid_domain = valid_domain & any(isfinite(Wd(35:44,:)),1)' & ...
        any(isfinite(wa_annual(35:44,:)),1)';
    pr_his_mean = mean(pr(35:44,:)',2,'omitnan');
    tran_his_mean = mean(tran(35:44,:)',2,'omitnan');
    E_his_mean = mean((esoi(35:44,:)+eveg(35:44,:))',2,'omitnan');
    DeltaP245(:,:,i) = pr(35:end,:)'-pr_his_mean;
    DeltaT245(:,:,i) = tran(35:end,:)'-tran_his_mean;
    DeltaE245(:,:,i) = (esoi(35:end,:)+eveg(35:end,:))'-E_his_mean;

    load(['results/' model '_585.mat'],'Wd','wa_annual','pr','tran','esoi','eveg')
    valid_domain = valid_domain & any(isfinite(Wd(35:44,:)),1)' & ...
        any(isfinite(wa_annual(35:44,:)),1)';
    DeltaP585(:,:,i) = pr(35:end,:)'-pr_his_mean;
    DeltaT585(:,:,i) = tran(35:end,:)'-tran_his_mean;
    DeltaE585(:,:,i) = (esoi(35:end,:)+eveg(35:end,:))'-E_his_mean;
end

%% Area-weighted time series
[~,lat] = meshgrid(-179.5:179.5,-89.5:89.5);
Wei = abs(sin((lat+0.5)*pi/180)-sin((lat-0.5)*pi/180));
Wei_1_all = Wei(kland_1d(:));
Wei_3d = Wei_1_all.*valid_domain;
valid245 = isfinite(DeltaP245) & isfinite(DeltaT245) & isfinite(DeltaE245) & Wei_3d>0;
weight245 = sum(Wei_3d.*valid245,1);
P245_ts = squeeze(sum(DeltaP245.*Wei_3d.*valid245,1,'omitnan')./weight245);
T245_ts = squeeze(sum(DeltaT245.*Wei_3d.*valid245,1,'omitnan')./weight245);
E245_ts = squeeze(sum(DeltaE245.*Wei_3d.*valid245,1,'omitnan')./weight245);
valid585 = isfinite(DeltaP585) & isfinite(DeltaT585) & isfinite(DeltaE585) & Wei_3d>0;
weight585 = sum(Wei_3d.*valid585,1);
P585_ts = squeeze(sum(DeltaP585.*Wei_3d.*valid585,1,'omitnan')./weight585);
T585_ts = squeeze(sum(DeltaT585.*Wei_3d.*valid585,1,'omitnan')./weight585);
E585_ts = squeeze(sum(DeltaE585.*Wei_3d.*valid585,1,'omitnan')./weight585);

%% Trailing means and paired model bootstrap.
P245_smooth = movmean(P245_ts,[9 0],1,'omitnan');
T245_smooth = movmean(T245_ts,[9 0],1,'omitnan');
E245_smooth = movmean(E245_ts,[9 0],1,'omitnan');
P585_smooth = movmean(P585_ts,[9 0],1,'omitnan');
T585_smooth = movmean(T585_ts,[9 0],1,'omitnan');
E585_smooth = movmean(E585_ts,[9 0],1,'omitnan');
years = 2015:2100;
visible = years>=2025;
late = years>=2081 & years<=2100;
nmodel = size(P245_smooth,2);
N_BOOT = 1000;
series245 = cat(3,P245_smooth,T245_smooth,E245_smooth);
series585 = cat(3,P585_smooth,T585_smooth,E585_smooth);
mean245 = squeeze(mean(series245,2,'omitnan'));
mean585 = squeeze(mean(series585,2,'omitnan'));
rng(20261114,'twister');
bootstrap_index = randi(nmodel,N_BOOT,nmodel);
boot245 = nan(length(years),3,N_BOOT);
boot585 = nan(length(years),3,N_BOOT);
for i = 1:N_BOOT
    km = bootstrap_index(i,:);
    boot245(:,:,i) = squeeze(mean(series245(:,km,:),2,'omitnan'));
    boot585(:,:,i) = squeeze(mean(series585(:,km,:),2,'omitnan'));
end
ci245_low = prctile(boot245,2.5,3);
ci245_high = prctile(boot245,97.5,3);
ci585_low = prctile(boot585,2.5,3);
ci585_high = prctile(boot585,97.5,3);
clear boot245 boot585
late245 = squeeze(mean(series245(late,:,:),1,'omitnan'));
late585 = squeeze(mean(series585(late,:,:),1,'omitnan'));
late_mean245 = mean(late245,1,'omitnan');
late_mean585 = mean(late585,1,'omitnan');
late_boot245 = nan(N_BOOT,3);
late_boot585 = nan(N_BOOT,3);
for i = 1:N_BOOT
    km = bootstrap_index(i,:);
    late_boot245(i,:) = mean(late245(km,:),1,'omitnan');
    late_boot585(i,:) = mean(late585(km,:),1,'omitnan');
end
late_ci245 = prctile(late_boot245,[2.5 97.5],1);
late_ci585 = prctile(late_boot585,[2.5 97.5],1);
err245_low  = late_mean245 - late_ci245(1,:);
err245_high = late_ci245(2,:) - late_mean245;
err585_low  = late_mean585 - late_ci585(1,:);
err585_high = late_ci585(2,:) - late_mean585;
%% Late-century means and common-area fractions.
p245_late = squeeze(mean(DeltaP245(:,late,:),2,'omitnan'));
t245_late = squeeze(mean(DeltaT245(:,late,:),2,'omitnan'));
e245_late = squeeze(mean(DeltaE245(:,late,:),2,'omitnan'));
p585_late = squeeze(mean(DeltaP585(:,late,:),2,'omitnan'));
t585_late = squeeze(mean(DeltaT585(:,late,:),2,'omitnan'));
e585_late = squeeze(mean(DeltaE585(:,late,:),2,'omitnan'));
ensP245 = mean(p245_late,2,'omitnan');
ensT245 = mean(t245_late,2,'omitnan');
ensE245 = mean(e245_late,2,'omitnan');
ensP585 = mean(p585_late,2,'omitnan');
ensT585 = mean(t585_late,2,'omitnan');
ensE585 = mean(e585_late,2,'omitnan');
save('results/wd_inputs.mat','valid_domain','kland_1d','Wei_1_all', ...
    'ensP245','ensT245','ensE245','ensP585','ensT585','ensE585');

%% Calculate the area fractions and transition map
% Compare positive drying contributions from reduced P, increased T and increased E.
% Ties follow the column order. Class 4 denotes negligible drying.
valid = logical(valid_domain(:)) & Wei_1_all>0 & ...
    all(isfinite([ensP245 ensT245 ensE245 ensP585 ensT585 ensE585]),2);
area = sum(Wei_1_all(valid));
assert(area>0,'Check the model inputs and land mask.');
positive245 = max([-ensP245 ensT245 ensE245],0);
positive585 = max([-ensP585 ensT585 ensE585],0);
[~,class245] = max(positive245,[],2);
[~,class585] = max(positive585,[],2);
class245(sum(positive245,2)<=1e-4) = 4;
class585(sum(positive585,2)<=1e-4) = 4;
class245(~valid) = NaN;
class585(~valid) = NaN;
pct = nan(2,4);
for j = 1:4
    pct(1,j) = 100*sum(Wei_1_all(valid & class245==j))/area;
    pct(2,j) = 100*sum(Wei_1_all(valid & class585==j))/area;
end
assert(all(abs(sum(pct,2)-100)<1e-8),'Area fractions must sum to 100 percent.');
gap245 = ensT245-ensE245;
gap585 = ensT585-ensE585;
delta_gap = abs(gap585)-abs(gap245);
keepT = valid & class245==2 & class585==2;
keepE = valid & class245==3 & class585==3;
flags = [keepT & delta_gap<0, ...
            keepT & delta_gap>0, ...
            keepE & delta_gap<0, ...
            keepE & delta_gap>0, ...
            valid & class245==2 & class585==3, ...
            valid & class245==3 & class585==2];
assert(all(sum(flags,2)<=1),'Check the model inputs and land mask.');
pct_map = 100*sum(Wei_1_all.*flags,1)/area;
ties = (keepT | keepE) & delta_gap==0;
map_code = 8*ones(length(kland_1d),1);
map_code(valid) = 7;
for j = 1:6
    map_code(flags(:,j)) = j;
end
map = 9*ones(180,360);
map(kland_1d) = map_code;
save('results/drivers.mat','pct','pct_map','map','class245','class585', ...
    'years','mean245','mean585','ci245_low','ci245_high','ci585_low','ci585_high', ...
    'late_mean245','late_mean585','err245_low','err245_high','err585_low','err585_high','visible');

function [dry,annual] = dry_month(monthly,selected)
% Average tied minima within a year.
annual = mean(reshape(monthly,12,[]),1,'omitnan');
annual = reshape(annual,120,[]);
monthly(~selected) = NaN;
dry = mean(reshape(monthly,12,[]),1,'omitnan');
dry = reshape(dry,120,[]);
end

%% Read monthly data
function [pr,tran,evspsblveg,evspsblsoi,lai,tas,rsds,rsus,rlds,rlus] = monthly(raw,model,experiment,kland_1d)
prefix = [raw '/' experiment '_' model '_'];
if isfile([prefix 'pr.mat'])
    load([prefix 'pr.mat'],'pr')
    pr = land_series(pr,kland_1d,experiment);
    load([prefix 'tran.mat'],'tran')
    tran = land_series(tran,kland_1d,experiment);
    load([prefix 'evspsblveg.mat'],'evspsblveg')
    evspsblveg = land_series(evspsblveg,kland_1d,experiment);
    load([prefix 'evspsblsoi.mat'],'evspsblsoi')
    evspsblsoi = land_series(evspsblsoi,kland_1d,experiment);
    load([prefix 'lai.mat'],'lai')
    lai = land_series(lai,kland_1d,experiment);
    load([prefix 'tas.mat'],'tas')
    tas = land_series(tas,kland_1d,experiment);
    load([prefix 'rsds.mat'],'rsds')
    rsds = land_series(rsds,kland_1d,experiment);
    load([prefix 'rsus.mat'],'rsus')
    rsus = land_series(rsus,kland_1d,experiment);
    load([prefix 'rlds.mat'],'rlds')
    rlds = land_series(rlds,kland_1d,experiment);
    load([prefix 'rlus.mat'],'rlus')
    rlus = land_series(rlus,kland_1d,experiment);
else
    pr = from_netcdf(raw,experiment,model,'pr',kland_1d);
    tran = from_netcdf(raw,experiment,model,'tran',kland_1d);
    evspsblveg = from_netcdf(raw,experiment,model,'evspsblveg',kland_1d);
    evspsblsoi = from_netcdf(raw,experiment,model,'evspsblsoi',kland_1d);
    lai = from_netcdf(raw,experiment,model,'lai',kland_1d);
    tas = from_netcdf(raw,experiment,model,'tas',kland_1d);
    rsds = from_netcdf(raw,experiment,model,'rsds',kland_1d);
    rsus = from_netcdf(raw,experiment,model,'rsus',kland_1d);
    rlds = from_netcdf(raw,experiment,model,'rlds',kland_1d);
    rlus = from_netcdf(raw,experiment,model,'rlus',kland_1d);
end
end

function values = land_series(values,kland_1d,experiment)
assert(size(values,1)==180 && size(values,2)==360,'Expected a 1-degree grid.')
values = reshape(values,180*360,[]);
if strcmp(experiment,'historical')
    values = double(values(kland_1d,13:end))';
else
    values = double(values(kland_1d,:))';
end
end

%% Native NetCDF grids
function values = from_netcdf(raw,experiment,model,variable,kland_1d)
if strcmp(experiment,'historical')
    first = 1980;
    last = 2014;
else
    first = 2015;
    last = 2100;
end
n = 12*(last-first+1);
[data,lat,lon] = read_native(raw,experiment,model,variable,first,last);
% Some land fields use zero over the ocean.
if ismember(variable,{'tran','evspsblveg','evspsblsoi','lai','mrsos'}) && ~any(isnan(data(:)))
    land = false(numel(lon),numel(lat));
    for ref = {'mrsos','tran','lai'}
        X = read_native(raw,'historical',model,ref{1},1980,1981);
        if isequal(size(X),[numel(lon) numel(lat) 24])
            land = land | any(abs(X)>1e-6,3);
        end
    end
    data(repmat(~land,1,1,n)) = NaN;
end
values = regrid_land(data,lat,lon,kland_1d);
if first==1980
    values = values(13:end,:);
end
end

function [data,lat,lon] = read_native(raw,experiment,model,variable,first,last)
% Read one member on its native grid, including split monthly files.
pattern = [variable '_*_' model '_' experiment '_r1i1p1f1_'];
files = dir([raw '/' variable '/' pattern 'gn_*.nc']);
if isempty(files), files = dir([raw '/' variable '/' pattern 'gr_*.nc']); end
if isempty(files), files = dir([raw '/' variable '/' pattern 'gr1_*.nc']); end
assert(~isempty(files),'Missing files for %s',pattern);
file = [raw '/' variable '/' files(1).name];
lat = double(ncread(file,'lat'));
lon = double(ncread(file,'lon'));
assert(isvector(lat) && isvector(lon),'Expected a rectilinear grid.');
n = 12*(last-first+1);
data = nan(numel(lon),numel(lat),n,'single');
covered = false(n,1);

for i = 1:numel(files)
    file = [raw '/' variable '/' files(i).name];
    dates = regexp(files(i).name,'_(\d{6})-(\d{6})\.nc$','tokens','once');
    assert(~isempty(dates),'Check the month range in %s',files(i).name);
    startMonth = datetime(dates{1},'InputFormat','yyyyMM');
    endMonth = datetime(dates{2},'InputFormat','yyyyMM');
    months = startMonth:calmonths(1):endMonth;
    index = (year(months)-first)*12 + month(months);
    take = find(index>=1 & index<=n);
    if isempty(take), continue, end
    assert(~any(covered(index(take))),'Overlapping files for %s',pattern);
    info = ncinfo(file,variable);
    dims = info.Size;
    assert(isequal(dims(1:2),[numel(lon) numel(lat)]) && ...
        prod(dims(3:end-1))==1 && dims(end)==numel(months),'Check %s',files(i).name);
    start = [ones(1,numel(dims)-1) take(1)];
    count = [dims(1:end-1) numel(take)];
    X = single(ncread(file,variable,start,count));
    X(abs(X)>1e19) = NaN;
    data(:,:,index(take)) = reshape(X,numel(lon),numel(lat),[]);
    covered(index(take)) = true;
end
assert(all(covered),'Missing monthly records for %s',pattern);
end

function values = regrid_land(data,lat,lon,kland_1d)
% Periodic longitude and bilinear interpolation at 1-degree land centres.
[lon,ix] = sort(mod(lon(:)',360));
[lat,iy] = sort(lat(:));
assert(all(diff(lon)>0) && all(diff(lat)>0),'Duplicate grid coordinates.');
lon = [lon(end)-360 lon lon(1)+360];
[TLON,TLAT] = meshgrid(-179.5:179.5,-89.5:89.5);
target_lon = mod(TLON(kland_1d(:))-lon(1),360)+lon(1);
target_lat = TLAT(kland_1d(:));
values = nan(size(data,3),numel(kland_1d));
for k = 1:size(data,3)
    S = double(data(ix,iy,k))';
    S = [S(:,end) S S(:,1)];
    valid = isfinite(S);
    S(~valid) = 0;
    numerator = interp2(lon,lat,S,target_lon,target_lat,'linear');
    weight = interp2(lon,lat,double(valid),target_lon,target_lat,'linear');
    field = numerator./weight;
    field(~(weight>=0.5-1e-12)) = NaN;
    values(k,:) = field';
end
end
