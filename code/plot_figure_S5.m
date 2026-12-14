% Figure S5. Spatial changes in dry-season water fluxes.

%% Load data
clear
load('../data/figureS5.mat')

%% Figure size
width = 8.8;
height = 10;
fig = figure('Color','w','Position',[10 10 width*100 height*100]);

%% (a) pr under SSP2-4.5
ha = axes('Position',[0.1 0.56 0.4 0.3]);
hold(ha,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_dif_pr_245_his;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(ha,J);
clim(ha,[-10 10]);
plot(sig_x_dif_pr_245_his,sig_y_dif_pr_245_his,'.k','MarkerSize',2);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(ha,0.08,1.1,'a','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');
cb = colorbar(ha,'Position',[0.35 0.07 0.3 0.015],'Orientation','horizontal');
colormap(cb,scaleColors8);
set(cb,'Ticks',[-10 -5 0 5 10],'Limits',[-10 10], ...
    'FontSize',10,'LineWidth',0.2,'TickDirection','in');
xlabel(cb,'mm','FontSize',10);

%% (b) pr under SSP5-8.5
hb = axes('Position',[0.45 0.56 0.4 0.3]);
hold(hb,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_dif_pr_585_his;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(hb,J);
clim(hb,[-10 10]);
plot(sig_x_dif_pr_585_his,sig_y_dif_pr_585_his,'.k','MarkerSize',2);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hb,0.08,1.1,'b','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

%% (c) tran under SSP2-4.5
hc = axes('Position',[0.1 0.38 0.4 0.3]);
hold(hc,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_dif_tran_245_his;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(hc,J);
clim(hc,[-10 10]);
plot(sig_x_dif_tran_245_his,sig_y_dif_tran_245_his,'.k','MarkerSize',2);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hc,0.08,1.1,'c','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

%% (d) tran under SSP5-8.5
hd = axes('Position',[0.45 0.38 0.4 0.3]);
hold(hd,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_dif_tran_585_his;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(hd,J);
clim(hd,[-10 10]);
plot(sig_x_dif_tran_585_his,sig_y_dif_tran_585_his,'.k','MarkerSize',2);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hd,0.08,1.1,'d','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

%% (e) e under SSP2-4.5
he = axes('Position',[0.1 0.2 0.4 0.3]);
hold(he,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_dif_e_245_his;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(he,J);
clim(he,[-10 10]);
plot(sig_x_dif_e_245_his,sig_y_dif_e_245_his,'.k','MarkerSize',2);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(he,0.08,1.1,'e','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

%% (f) e under SSP5-8.5
hf = axes('Position',[0.45 0.2 0.4 0.3]);
hold(hf,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_dif_e_585_his;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(hf,J);
clim(hf,[-10 10]);
plot(sig_x_dif_e_585_his,sig_y_dif_e_585_his,'.k','MarkerSize',2);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hf,0.08,1.1,'f','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

%% (g) esoil under SSP2-4.5
hg = axes('Position',[0.1 0.02 0.4 0.3]);
hold(hg,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_dif_esoil_245_his;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(hg,J);
clim(hg,[-10 10]);
plot(sig_x_dif_esoil_245_his,sig_y_dif_esoil_245_his,'.k','MarkerSize',1.5);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hg,0.08,1.1,'g','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

%% (h) esoil under SSP5-8.5
hh = axes('Position',[0.45 0.02 0.4 0.3]);
hold(hh,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_dif_esoil_585_his;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(hh,J);
clim(hh,[-10 10]);
plot(sig_x_dif_esoil_585_his,sig_y_dif_esoil_585_his,'.k','MarkerSize',2);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hh,0.08,1.1,'h','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

%% Save figure
if ~isfolder('../output'), mkdir('../output'), end
exportgraphics(fig,'../output/figureS5.png','Resolution',300);
