% Figure S13. Model fit for evaporation and its components.

%% Load data
clear
load('../data/figureS13.mat')

%% Figure size
width = 8.8;
height = 10;
fig = figure('Color','w','Position',[10 10 width*100 height*100]);

%% (a) Es under SSP2-4.5
ha = axes('Position',[0.1 0.38 0.4 0.3]);
hold(ha,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_r2_Es_245;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(ha,J);
clim(ha,[0 1]);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(ha,0.08,1.1,'a','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');
cb = colorbar(ha,'Position',[0.35 0.07 0.3 0.015],'Orientation','horizontal');
colormap(cb,scaleColors6);
set(cb,'Ticks',[0 0.2 0.4 0.6 0.8 1],'Limits',[0 1], ...
    'FontSize',10,'LineWidth',0.2,'TickDirection','in');
xlabel(cb,'R','FontSize',10);

%% (b) Es under SSP5-8.5
hb = axes('Position',[0.45 0.38 0.4 0.3]);
hold(hb,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_r2_Es_585;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(hb,J);
clim(hb,[0 1]);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hb,0.08,1.1,'b','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

%% (c) Ei under SSP2-4.5
hc = axes('Position',[0.1 0.2 0.4 0.3]);
hold(hc,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_r2_Ei_245;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(hc,J);
clim(hc,[0 1]);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hc,0.08,1.1,'c','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

%% (d) Ei under SSP5-8.5
hd = axes('Position',[0.45 0.2 0.4 0.3]);
hold(hd,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_r2_Ei_585;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(hd,J);
clim(hd,[0 1]);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hd,0.08,1.1,'d','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

%% (e) E under SSP2-4.5
he = axes('Position',[0.1 0.02 0.4 0.3]);
hold(he,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_r2_E_245;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(he,J);
clim(he,[0 1]);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(he,0.08,1.1,'e','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

%% (f) E under SSP5-8.5
hf = axes('Position',[0.45 0.02 0.4 0.3]);
hold(hf,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_r2_E_585;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(hf,J);
clim(hf,[0 1]);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hf,0.08,1.1,'f','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

%% Save figure
if ~isfolder('../output'), mkdir('../output'), end
exportgraphics(fig,'../output/figureS13.png','Resolution',300);
