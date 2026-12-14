% Figure S8. Dry-season leaf area index.

%% Load data
clear
load('../data/figureS8.mat')

%% Figure size
width = 8.8;
height = 12;
fig = figure('Color','w','Position',[10 10 width*100 height*100]);

%% (a) Leaf area index
h1 = axes('Position',[0.08 0.83 0.40 0.14]);
hold(h1,'on');
color245 = J_d(1,:);
color585 = J_d(end,:);
fill([years;flipud(years)], ...
     [lai_245_mean+lai_245_std; ...
      flipud(lai_245_mean-lai_245_std)], ...
     color245,'FaceAlpha',0.20,'EdgeColor','none', ...
     'HandleVisibility','off');
fill([years;flipud(years)], ...
     [lai_585_mean+lai_585_std; ...
      flipud(lai_585_mean-lai_585_std)], ...
     color585,'FaceAlpha',0.20,'EdgeColor','none', ...
     'HandleVisibility','off');
p245 = plot(years,lai_245_mean, ...
    'Color',color245,'LineWidth',1.5);
p585 = plot(years,lai_585_mean, ...
    'Color',color585,'LineWidth',1.5);
xline(2014,'--','Color',[0.5 0.5 0.5], ...
    'LineWidth',1,'HandleVisibility','off');
text(h1, -0.1, 1.1, 'a', ...
    'Units', 'normalized', ...
    'FontSize', 13, 'FontWeight', 'bold', 'FontName', 'Arial', ...
    'HorizontalAlignment', 'left', ...
    'VerticalAlignment', 'top');
xlabel('Year');
ylabel('LAI (m^{2} m^{-2})');
xlim([2015 2100]);
xticks([2015 2040 2060 2080 2100]);
set(h1,'FontSize',10,'FontName','Arial', ...
    'LineWidth',1,'TickDir','in','Box','on');
grid off;
legend([p245 p585],{'SSP2-4.5','SSP5-8.5'}, ...
    'Location','northwest','FontSize',10,'Box','off');

%% (b) Change in leaf area index
h1 = axes('Position',[0.58 0.83 0.40 0.14]);
hold(h1,'on');

color245 = J_d(1,:);
color585 = J_d(end,:);
fill([years;flipud(years)], ...
     [delta_lai_245_mean+delta_lai_245_std; ...
      flipud(delta_lai_245_mean-delta_lai_245_std)], ...
     color245,'FaceAlpha',0.20,'EdgeColor','none', ...
     'HandleVisibility','off');
fill([years;flipud(years)], ...
     [delta_lai_585_mean+delta_lai_585_std; ...
      flipud(delta_lai_585_mean-delta_lai_585_std)], ...
     color585,'FaceAlpha',0.20,'EdgeColor','none', ...
     'HandleVisibility','off');
p245 = plot(years,delta_lai_245_mean,'Color',color245,'LineWidth',1.5);
p585 = plot(years,delta_lai_585_mean,'Color',color585,'LineWidth',1.5);
text(h1, -0.1, 1.1, 'b', ...
    'Units', 'normalized', ...
    'FontSize', 13, 'FontWeight', 'bold', 'FontName', 'Arial', ...
    'HorizontalAlignment', 'left', ...
    'VerticalAlignment', 'top');
xlabel('Year');
ylabel('\DeltaLAI (m^{2} m^{-2})');
xlim([years(1) years(end)]);
xticks([2015 2040 2060 2080 2100]);
set(h1,'FontSize',10,'FontName','Arial', ...
    'LineWidth',1,'TickDir','in','Box','on');
grid off;

%% (c) Absolute change under SSP2-4.5
hc = axes('Position',[0 0.51 0.5 0.34]);
hold(hc,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_dif_245_his_1;
data_map(kland_1d) = min(max(data_map(kland_1d),-1),1);
data_map(kland_1d(isnan(mean_dif_245_his_1))) = -1.0078125;
pcolor(Xe,Ye,data_map);
shading flat
colormap(hc,J_c);
clim(hc,[-1.0078125 1]);
plot(sig_x_dif_245_his_1,sig_y_dif_245_his_1,'.k','MarkerSize',2);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hc,0.08,1.1,'c','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

%% (d) Absolute change under SSP5-8.5
hd = axes('Position',[0.5 0.51 0.5 0.34]);
hold(hd,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_dif_585_his_1;
A = nan(180,360);
A(kland_1d) = 1;
surface(Xe,Ye,zeros(size(A)),repmat(A,1,1,3).*0.819608,'EdgeColor','none');
pcolor(Xe,Ye,data_map);
shading flat
colormap(hd,J_d);
clim(hd,[-1 1]);
plot(sig_x_dif_585_his_1,sig_y_dif_585_his_1,'.k','MarkerSize',2);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hd,0.08,1.1,'d','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');
cb = colorbar(hd,'Position',[0.37 0.59 0.26 0.012],'Orientation','horizontal');
colormap(cb,scaleColors4);
set(cb,'Ticks',[-1 -0.5 0 0.5 1],'Limits',[-1 1], ...
    'FontSize',10,'LineWidth',0.2,'TickDirection','in');
xlabel(cb,'m^{2} m^{-2}','FontSize',10);

%% (e) Percentage change under SSP2-4.5
he = axes('Position',[0 0.27 0.5 0.34]);
hold(he,'on');
data_map = nan(180,360);
data_map(kland_1d) = percent_dif_245_his_1;
data_map(kland_1d) = min(max(data_map(kland_1d),0),100);
data_map(kland_1d(isnan(percent_dif_245_his_1))) = -20;
pcolor(Xe,Ye,data_map);
shading flat
colormap(he,J_e);
clim(he,[-20 100]);
plot(sig_x_percent_dif_245_his_1,sig_y_percent_dif_245_his_1,'.k','MarkerSize',2);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(he,0.08,1.1,'e','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

%% (f) Percentage change under SSP5-8.5
hf = axes('Position',[0.5 0.27 0.5 0.34]);
hold(hf,'on');
data_map = nan(180,360);
data_map(kland_1d) = percent_dif_585_his_1;
data_map(kland_1d) = min(max(data_map(kland_1d),0),100);
data_map(kland_1d(isnan(percent_dif_585_his_1))) = -20;
pcolor(Xe,Ye,data_map);
shading flat
colormap(hf,J_f);
clim(hf,[-20 100]);
plot(sig_x_percent_dif_585_his_1,sig_y_percent_dif_585_his_1,'.k','MarkerSize',2);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hf,0.08,1.1,'f','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');
cb = colorbar(hf,'Position',[0.37 0.35 0.26 0.012],'Orientation','horizontal');
colormap(cb,scaleColors6);
set(cb,'Ticks',[0 20 40 60 80 100],'Limits',[0 100], ...
    'FontSize',10,'LineWidth',0.2,'TickDirection','in');
xlabel(cb,'%','FontSize',10);

%% Save figure
if ~isfolder('../output'), mkdir('../output'), end
exportgraphics(fig,'../output/figureS8.png','Resolution',300);
