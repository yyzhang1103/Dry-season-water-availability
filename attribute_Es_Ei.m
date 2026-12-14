%% Soil and interception evaporation
clear
load('data/model_tran_use.mat')
load('data/land_grid.mat')

years = 1981:2100;
nGrid = numel(kland_1d);
nModel = size(model_use,1);
k245 = years>=2015;
k585 = years>=2025;

%% Fit both scenarios together
kGrid = 0:0.05:1.5;
minYears = 30;
[k_common,c1_common,c2_common,ai_common, ...
     R2_Es_common,R2_Ei_common,R2_E_common,Loss_common] = ...
        deal(nan(nGrid,nModel));
N_common = zeros(nGrid,nModel);
for iModel = 1:nModel
    model = strtrim(model_use(iModel,:));
    load(['results/' model '_245.mat'],'pr','esoi','eveg','tas','lai','A')
    pr_fit = pr(k245,:)';
    esoi_fit = esoi(k245,:)';
    eveg_fit = eveg(k245,:)';
    tas_fit = tas(k245,:)';
    lai_fit = lai(k245,:)';
    A_fit = A(k245,:)';

    load(['results/' model '_585.mat'],'pr','esoi','eveg','tas','lai','A')
    pr = [pr_fit pr(k585,:)'];
    esoi = [esoi_fit esoi(k585,:)'];
    eveg = [eveg_fit eveg(k585,:)'];
    tas = [tas_fit tas(k585,:)'];
    lai = [lai_fit lai(k585,:)'];
    A = [A_fit A(k585,:)'];

    d = 4098*0.6108.*exp(17.27.*tas./(tas+237.3))./(tas+237.3).^2;
    Rf = A.*d./(d+0.066);
    E = esoi+eveg;
    valid = isfinite(esoi)&isfinite(eveg)&isfinite(pr)& ...
            isfinite(lai)&isfinite(Rf);
    nValid = sum(valid,2);
    N_common(:,iModel) = nValid;
    esoi(~valid)=0; eveg(~valid)=0;
    pr(~valid)=0; lai(~valid)=0; Rf(~valid)=0;
    E(~valid)=0;
    % Weight esoi, eveg and their sum by their respective sums of squares.
    X3 = pr.*lai;
    SyS = sum(esoi.^2,2);
    SyI = sum(eveg.^2,2);
    SyT = sum(E.^2,2);
    wS = 1./max(SyS,eps);
    wI = 1./max(SyI,eps);
    wT = 1./max(SyT,eps);
    S33 = sum(X3.^2,2);
    b3 = wI.*sum(X3.*eveg,2)+wT.*sum(X3.*E,2);
    bestLoss = inf(nGrid,1);
    bestK = nan(nGrid,1);
    bestC = nan(nGrid,3);

    % Solve the weighted normal equations for each candidate k.
    for k = kGrid
        W = Rf.*exp(-k.*lai);
        X1 = W.*pr;
        g11 = (wS+wT).*sum(X1.^2,2);
        g12 = (wS+wT).*sum(X1.*W,2);
        g13 = wT.*sum(X1.*X3,2);
        g22 = (wS+wT).*sum(W.^2,2);
        g23 = wT.*sum(W.*X3,2);
        g33 = (wI+wT).*S33;
        b1 = wS.*sum(X1.*esoi,2)+wT.*sum(X1.*E,2);
        b2 = wS.*sum(W.*esoi,2)+wT.*sum(W.*E,2);
        g33(g33<=0) = NaN;
        a = g11-g13.^2./g33;
        b = g12-g13.*g23./g33;
        c = g22-g23.^2./g33;
        u = b1-g13.*b3./g33;
        v = b2-g23.*b3./g33;
        D = a.*c-b.^2;
        scale = abs(a.*c)+b.^2;
        good = nValid>=minYears & SyS>0 & SyI>0 & SyT>0 & ...
               isfinite(D) & scale>0 & abs(D)>1e-12.*scale;
        c1 = nan(nGrid,1);
        c2 = nan(nGrid,1);
        ai = nan(nGrid,1);
        c1(good) = (u(good).*c(good)-b(good).*v(good))./D(good);
        c2(good) = (a(good).*v(good)-b(good).*u(good))./D(good);
        ai(good) = (b3(good)-g13(good).*c1(good)- ...
                    g23(good).*c2(good))./g33(good);
        Es_fit = W.*(c1.*pr+c2);
        Ei_fit = ai.*X3;
        E_fit = Es_fit+Ei_fit;
        loss = wS.*sum((esoi-Es_fit).^2,2)+ ...
               wI.*sum((eveg-Ei_fit).^2,2)+ ...
               wT.*sum((E-E_fit).^2,2);
        better = good & isfinite(loss) & loss<bestLoss;
        bestLoss(better) = loss(better);
        bestK(better) = k;
        bestC(better,:) = [c1(better),c2(better),ai(better)];
    end

    % Evaluate the joint fit and each evaporation component.
    W = Rf.*exp(-bestK.*lai);
    Es_fit = W.*(bestC(:,1).*pr+bestC(:,2));
    Ei_fit = bestC(:,3).*X3;
    E_fit = Es_fit+Ei_fit;
    Y = {esoi,eveg,E};
    Yfit = {Es_fit,Ei_fit,E_fit};
    R2 = nan(nGrid,3);
    for j = 1:3
        y = Y{j};
        yf = Yfit{j};
        ym = sum(y,2)./max(nValid,1);
        SST = sum(((y-ym).*valid).^2,2);
        SSE = sum(((y-yf).*valid).^2,2);
        r = 1-SSE./SST;
        r(SST<=0|~isfinite(r)) = NaN;
        R2(:,j) = r;
    end
    k_common(:,iModel) = bestK;
    c1_common(:,iModel) = bestC(:,1);
    c2_common(:,iModel) = bestC(:,2);
    ai_common(:,iModel) = bestC(:,3);
    R2_Es_common(:,iModel) = R2(:,1);
    R2_Ei_common(:,iModel) = R2(:,2);
    R2_E_common(:,iModel) = R2(:,3);
    bestLoss(~isfinite(bestLoss)) = NaN;
    Loss_common(:,iModel) = bestLoss;
end
save('results/parameters.mat','k_common','c1_common','c2_common', ...
    'ai_common','R2_Es_common','R2_Ei_common','R2_E_common','Loss_common','N_common');

%% Attribution relative to SSP2-4.5 in 2015-2024
[~,lat] = meshgrid(-179.5:179.5,-89.5:89.5);
Wei = abs(sin((lat+0.5)*pi/180)-sin((lat-0.5)*pi/180))/(2*sin(0.5*pi/180));
w = Wei(kland_1d(:));
his = years>=2015 & years<=2024;
fut = years>=2081;
year_plot = 2015:2100;
TS = nan(length(year_plot),nModel,8,2);
Late = nan(nModel,8,2);
Maps = nan(nGrid,5,nModel,2);
Es_245 = nan(nModel,4);
Es_585 = nan(nModel,4);
Ei_245 = nan(nModel,2);
Ei_585 = nan(nModel,2);

for iModel = 1:nModel
    model = strtrim(model_use(iModel,:));
    k = k_common(:,iModel);
    c1 = c1_common(:,iModel);
    c2 = c2_common(:,iModel);
    ai = ai_common(:,iModel);

    for s = 1:2
        if s==1
            load(['results/' model '_245.mat'],'pr','esoi','eveg','tas','lai','A')
        else
            load(['results/' model '_585.mat'],'pr','esoi','eveg','tas','lai','A')
        end
        valid = isfinite(pr) & isfinite(esoi) & isfinite(eveg) & ...
                isfinite(tas) & isfinite(lai) & isfinite(A);
        E = esoi+eveg;
        E(~valid) = NaN;
        pr(~valid) = NaN;
        tas(~valid) = NaN;
        lai(~valid) = NaN;
        A(~valid) = NaN;

        % Both scenarios use the same baseline.
        if s==1
            B_R = mean(A(his,:)',2,'omitnan');
            B_T = mean(tas(his,:)',2,'omitnan');
            B_L = mean(lai(his,:)',2,'omitnan');
            B_P = mean(pr(his,:)',2,'omitnan');
            B_E = mean(E(his,:)',2,'omitnan');
            D0 = 4098*0.6108.*exp(17.27.*B_T./(B_T+237.3)) ...
                ./(B_T+237.3).^2;
            f0 = D0./(D0+0.066);
            L0 = exp(-k.*B_L);
            Q0 = c1.*B_P+c2;
            Es0 = B_R.*f0.*L0.*Q0;
            Ei0 = ai.*B_P.*B_L;
            E0 = Es0+Ei0;
        end

        for j = 1:length(year_plot)+1
            % The last iteration uses the full 2081-2100 period.
            if j<=length(year_plot)
                y = year_plot(j);
                idx = years>=max(2015,y-5) & ...
                      years<=min(2100,y+4);
            else
                idx = fut;
            end
            R1 = mean(A(idx,:)',2,'omitnan');
            T1 = mean(tas(idx,:)',2,'omitnan');
            LAI1 = mean(lai(idx,:)',2,'omitnan');
            P1 = mean(pr(idx,:)',2,'omitnan');
            E1_model = mean(E(idx,:)',2,'omitnan');
            D1 = 4098*0.6108.*exp(17.27.*T1./(T1+237.3)) ...
                 ./(T1+237.3).^2;
            f1 = D1./(D1+0.066);
            L1 = exp(-k.*LAI1);
            Q1 = c1.*P1+c2;
            Es1 = R1.*f1.*L1.*Q1;
            Ei1 = ai.*P1.*LAI1;
            E1 = Es1+Ei1;
            good = isfinite(E0)&isfinite(E1)& ...
                   isfinite(E1_model)&isfinite(B_E)& ...
                   isfinite(B_R)&isfinite(R1)& ...
                   isfinite(f0)&isfinite(f1)& ...
                   isfinite(Q0)&isfinite(Q1)& ...
                   isfinite(B_P)&isfinite(P1)& ...
                   isfinite(B_L)&isfinite(LAI1)& ...
                   isfinite(k)& ...
                   B_R>0&R1>0&f0>0&f1>0& ...
                   Q0>0&Q1>0&B_P>0&P1>0& ...
                   B_L>0&LAI1>0& ...
                   Es0>0&Es1>0&Ei0>0&Ei1>0;
            es0 = Es0(good);
            es1 = Es1(good);
            ei0 = Ei0(good);
            ei1 = Ei1(good);
            ds = log(es1./es0);
            di = log(ei1./ei0);
            Ls = (es1-es0)./ds;
            Li = (ei1-ei0)./di;
            sameS = abs(ds)<1e-10;
            sameI = abs(di)<1e-10;
            Ls(sameS) = ...
                (es0(sameS)+es1(sameS))/2;
            Li(sameI) = ...
                (ei0(sameI)+ei1(sameI))/2;
            C_Rn = nan(size(E0));
            C_Ta = nan(size(E0));
            C_P_Es = nan(size(E0));
            C_P_Ei = nan(size(E0));
            C_LAI_Es = nan(size(E0));
            C_LAI_Ei = nan(size(E0));
            % Radiation and temperature affect Es. P and LAI affect both fluxes.
            C_Rn(good) = ...
                Ls.*log(R1(good)./B_R(good));
            C_Ta(good) = ...
                Ls.*log(f1(good)./f0(good));
            C_P_Es(good) = Ls.*log(Q1(good)./Q0(good));
            C_LAI_Es(good) = ...
                -Ls.*k(good).*(LAI1(good)-B_L(good));
            C_P_Ei(good) = ...
                Li.*log(P1(good)./B_P(good));
            C_LAI_Ei(good) = ...
                Li.*log(LAI1(good)./B_L(good));
            C_total = E1-E0;
            C_model = E1_model-B_E;
            C_residual = C_total-(C_Rn+C_Ta+ ...
                C_P_Es + C_P_Ei+C_LAI_Es+C_LAI_Ei);
            C = cat(2, ...
                C_Rn, ...
                C_Ta, ...
                C_P_Es + C_P_Ei, ...
                C_LAI_Es, ...
                C_LAI_Ei, ...
                C_total, ...
                C_model, ...
                C_residual);
            valid = all(isfinite(C),2);
            C(~valid,:) = 0;
            area = sum(w.*valid);
            if area==0, continue, end
            Y = sum(C.*w,1)/area;

            if j<=length(year_plot)
                TS(j,iModel,:,s) = Y;
            else
                Late(iModel,:,s) = Y;
                C(~valid,:) = NaN;
                Maps(:,:,iModel,s) = C(:,1:5);
                C_P_Es(~valid) = 0;
                C_P_Ei(~valid) = 0;
                % Es columns are radiation, temperature, precipitation and LAI.
                % Ei columns are precipitation and LAI.
                if s==1
                    Es_245(iModel,:) = [Y(1:2) sum(C_P_Es.*w)/area Y(4)];
                    Ei_245(iModel,:) = [sum(C_P_Ei.*w)/area Y(5)];
                else
                    Es_585(iModel,:) = [Y(1:2) sum(C_P_Es.*w)/area Y(4)];
                    Ei_585(iModel,:) = [sum(C_P_Ei.*w)/area Y(5)];
                end
            end
        end
    end
end

%% Save the contributions for 2081-2100
save('results/Es_Ei.mat','Es_245','Es_585','Ei_245','Ei_585');

%% Assemble Figure 3 contributions and maps
Late_plot = cat(2, ...
    Late(:,1:3,:), ...
    Late(:,4,:)+Late(:,5,:), ...
    Late(:,4:5,:));
small_threshold = 1e-4*(365.25/12);
Dominant = nan(nGrid,2);
Share_all = nan(nGrid,4,2);
V = [
    184  64  46
    227 167  47
     47 109 181
     95 163  67
]/255;
for s = 1:2
    G = cat(2, ...
        Maps(:,1,:,s), ...
        Maps(:,2,:,s), ...
        Maps(:,3,:,s), ...
        Maps(:,4,:,s)+Maps(:,5,:,s));
    nValid_map = sum(all(isfinite(G),2),3);
    Gmean = mean(G,3,'omitnan');
    magnitude = abs(Gmean);
    total = sum(magnitude,2);
    [~,dominant] = max(magnitude,[],2);
    Share = magnitude./total;
    has = nValid_map>=5 & ...
          isfinite(total) & total>small_threshold;
    Share(~has,:) = NaN;
    Share_all(:,:,s) = Share;
    dominant(~has) = NaN;
    Dominant(:,s) = dominant;

end
Late_plot_245 = Late_plot(:,:,1);
Late_plot_585 = Late_plot(:,:,2);
Late_mean_plot = squeeze(mean(Late_plot,1,'omitnan'));
Share_245 = Share_all(:,:,1);
Share_585 = Share_all(:,:,2);
TS_245 = reshape(TS(:,:,:,1),size(TS,1),[]);
TS_585 = reshape(TS(:,:,:,2),size(TS,1),[]);
save('results/evaporation.mat','Late_plot_245','Late_plot_585', ...
    'Late_mean_plot','Dominant','Share_245','Share_585', ...
    'V','TS_245','TS_585','year_plot','-v7');
disp('Attribution saved in results/Es_Ei.mat and results/evaporation.mat.')
