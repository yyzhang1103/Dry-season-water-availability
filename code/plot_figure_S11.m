% Figure S11. Timing of the driest month.

%% Load data
clear
load('../data/figureS11.mat')

%% Figure size
width = 8.8;
height = 6;
fig = figure('Color','w','Position',[10 10 width*100 height*100]);

%% (a) Timing of the driest month
h1 = axes('Position',[0.07 0.65 0.4 0.3]);
hold(h1,'on');
colors = [70 125 166; 176 104 108]/255;
lines = gobjects(2,1);
for s = 1:2
    y = dryseason_mean(:,s)';
    sd = dryseason_std(:,s)';
    fill(h1,[years fliplr(years)],...
        [y+sd fliplr(y-sd)],colors(s,:),...
        'FaceAlpha',0.18,'EdgeColor','none',...
        'HandleVisibility','off');
    lines(s) = plot(h1,years,y,...
        'Color',colors(s,:),'LineWidth',1.8);
end
yline(h1,0,'--','Color',[0.5 0.5 0.5],...
    'LineWidth',1,'HandleVisibility','off');
text(h1, -0.14, 1.1, 'a', ...
    'Units', 'normalized', ...
    'FontSize', 13, 'FontWeight', 'bold', 'FontName', 'Arial', ...
    'HorizontalAlignment', 'left', ...
    'VerticalAlignment', 'top');
xlabel(h1,'Year');
ylabel(h1,'Months');
xlim(h1,[2016 2100]);
set(h1,'XTick',[2016 2040 2060 2080 2100],...
    'FontSize',10,'FontName','Arial',...
    'TickDir','in','LineWidth',1,'Box','on');
legend(h1,lines,{'SSP2-4.5','SSP5-8.5'},...
    'Location','best','Box','off');
grid(h1,'off');

%% (b) Baseline month
hb = axes('Position',[0.5 0.64 0.48 0.32]);
hold(hb,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_dryseason_his;
data_map(kland_1d(~isfinite(mean_dryseason_his))) = 0;
pcolor(Xe,Ye,data_map);
shading flat
colormap(hb,J_b);
clim(hb,[0.95703125 12]);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hb,0.05,1.05,'b','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');
cb = colorbar(hb,'Position',[0.65 0.625 0.2 0.018],'Orientation','horizontal');
colormap(cb,scaleColors2);
set(cb,'Ticks',[1 2 3 4 5 6 7 8 9 10 11 12],'Limits',[1 12], ...
    'FontSize',10,'LineWidth',0.5,'TickDirection','out');
xlabel(cb,'Month','FontSize',10);

%% (c) SSP2-4.5 change
hc = axes('Position',[0 0.2 0.48 0.32]);
hold(hc,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_dryseason_245;
data_map(data_map < -1) = -1;
data_map(data_map > 1) = 1;
data_map(kland_1d(isnan(mean_dryseason_245))) = -2;
pcolor(Xe,Ye,data_map);
shading flat
colormap(hc,J_c);
clim(hc,[-1.0078125 1]);
plot(sig_x_dryseason_245,sig_y_dryseason_245,'.k','MarkerSize',2);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hc,0.05,1.05,'c','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

%% (d) SSP5-8.5 change
hd = axes('Position',[0.5 0.2 0.48 0.32]);
hold(hd,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_dryseason_585;
data_map(data_map < -1) = -1;
data_map(data_map > 1) = 1;
data_map(kland_1d(isnan(mean_dryseason_585))) = -2;
pcolor(Xe,Ye,data_map);
shading flat
colormap(hd,J_d);
clim(hd,[-1 1]);
plot(sig_x_dryseason_585,sig_y_dryseason_585,'.k','MarkerSize',2);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hd,0.05,1.05,'d','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');
cb = colorbar(hd,'Position',[0.39 0.17 0.22 0.018],'Orientation','horizontal');
colormap(cb,scaleColors4);
set(cb,'Ticks',[-1 -0.5 0 0.5 1],'Limits',[-1 1], ...
    'FontSize',10,'LineWidth',0.2,'TickDirection','in');
xlabel(cb,'Month','FontSize',10);

%% Save figure
if ~isfolder('../output'), mkdir('../output'), end
exportgraphics(fig,'../output/figureS11.png','Resolution',300);
