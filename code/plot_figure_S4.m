% Figure S4. Dry-season water availability by latitude and model.

%% Load data
clear
load('../data/figureS4.mat')

%% Figure size
width = 8.8;
height = 10;
fig = figure('Color','w','Position',[10 10 width*100 height*100]);

%% (a) Baseline
ha = axes('Position',[-0.03 0.7 0.45 0.3]);
hold(ha,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_wa_his_mean;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(ha,J);
clim(ha,[-100 100]);
plot(sig_x_wa_his_mean,sig_y_wa_his_mean,'.k','MarkerSize',2);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(ha,0.08,1.1,'a','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

% Latitude profile
h2 = axes('Position', [0.43,0.76,0.05,0.18]);
plot(mean_valid_his, lat_valid_his, 'Color', [151/266, 93/255, 21/255], 'LineWidth', 0.4);
hold on;
line([0, 0], ylim, 'Color', [0.5,0.5,0.5], 'LineStyle', '--', 'LineWidth', 0.05);
line([mean(mean_valid_his,'omitnan'), mean(mean_valid_his,'omitnan')], ylim, 'Color', [151/266, 93/255, 21/255], 'LineStyle', '--', 'LineWidth', 0.05);
x_fill = [mean_valid_his - std_valid_his; flipud(mean_valid_his + std_valid_his)];
y_fill = [lat_valid_his'; flipud(lat_valid_his')];
fill(x_fill, y_fill, [151/266, 93/255, 21/255], 'FaceAlpha', 0.1, 'EdgeColor', 'none');
xlim([-100, 50]);
ylim([-60, 90]);
xlabel('W_d (mm)', 'FontSize',7)
grid off;
set(gca, 'Box', 'off');
set(gca, 'YTickLabel', {});
set(gca, 'YTick', [-60, -30, 0, 30, 60, 90]);
set(gca, 'XColor', 'k', 'YColor', 'none');
line(xlim, [-60, -60], 'Color', 'k', 'LineWidth', 0.15);
box off;
hold on;

%% (b) SSP2-4.5
hb = axes('Position',[0.47 0.7 0.45 0.3]);
hold(hb,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_wa_245_mean;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(hb,J);
clim(hb,[-100 100]);
plot(sig_x_wa_245_mean,sig_y_wa_245_mean,'.k','MarkerSize',2);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hb,0.08,1.1,'b','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

% Latitude profile
h4 = axes('Position', [0.93,0.76,0.05,0.18]);
plot(mean_valid_245, lat_valid_245, 'Color', [151/266, 93/255, 21/255], 'LineWidth', 0.4);
hold on;
line([0, 0], ylim, 'Color', [0.5,0.5,0.5], 'LineStyle', '--', 'LineWidth', 0.05);
line([mean(mean_valid_245,'omitnan'), mean(mean_valid_245,'omitnan')], ylim, 'Color', [151/266, 93/255, 21/255], 'LineStyle', '--', 'LineWidth', 0.05);
x_fill = [mean_valid_245 - std_valid_245; flipud(mean_valid_245 + std_valid_245)];
y_fill = [lat_valid_245'; flipud(lat_valid_245')];
fill(x_fill, y_fill, [151/266, 93/255, 21/255], 'FaceAlpha', 0.1, 'EdgeColor', 'none');
xlim([-100, 50]);
ylim([-60, 90]);
xlabel('W_d (mm)', 'FontSize',7)
grid off;
set(gca, 'Box', 'off');
set(gca, 'YTickLabel', {});
set(gca, 'YTick', [-60, -30, 0, 30, 60, 90]);
set(gca, 'XColor', 'k', 'YColor', 'none');
line(xlim, [-60, -60], 'Color', 'k', 'LineWidth', 0.15);
box off;
hold on;

%% (c) SSP5-8.5
hc = axes('Position',[-0.03 0.46 0.45 0.3]);
hold(hc,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_wa_585_mean;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(hc,J);
clim(hc,[-100 100]);
plot(sig_x_wa_585_mean,sig_y_wa_585_mean,'.k','MarkerSize',2);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hc,0.08,1.1,'c','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

% Latitude profile
h6 = axes('Position', [0.43,0.52,0.05,0.18]);
plot(mean_valid_585, lat_valid_585, 'Color', [151/266, 93/255, 21/255], 'LineWidth', 0.4);
hold on;
line([0, 0], ylim, 'Color', [0.5,0.5,0.5], 'LineStyle', '--', 'LineWidth', 0.05);
line([mean(mean_valid_585,'omitnan'), mean(mean_valid_585,'omitnan')], ylim, 'Color', [151/266, 93/255, 21/255], 'LineStyle', '--', 'LineWidth', 0.05);
x_fill = [mean_valid_585 - std_valid_585; flipud(mean_valid_585 + std_valid_585)];
y_fill = [lat_valid_585'; flipud(lat_valid_585')];
fill(x_fill, y_fill, [151/266, 93/255, 21/255], 'FaceAlpha', 0.1, 'EdgeColor', 'none');
xlim([-100, 50]);
ylim([-60, 90]);
xlabel('W_d (mm)', 'FontSize',7)
grid off;
set(gca, 'Box', 'off');
set(gca, 'YTickLabel', {});
set(gca, 'YTick', [-60, -30, 0, 30, 60, 90]);
set(gca, 'XColor', 'k', 'YColor', 'none');
line(xlim, [-60, -60], 'Color', 'k', 'LineWidth', 0.15);
box off;
hold on;
clim(h6,[-100 100]);
cb = colorbar(h6,'Position',[0.35 0.45 0.3 0.02],'Orientation','horizontal');
colormap(cb,scaleColors6);
set(cb,'Ticks',[-100 -50 0 50 100],'Limits',[-100 100], ...
    'FontSize',10,'LineWidth',0.2,'TickDirection','in');
xlabel(cb,'mm','FontSize',10);

%% (d) Model comparison
h7 = axes('Position', [0.54, 0.52, 0.37, 0.18]);
b = bar(all_data, 'grouped', 'BarWidth', 0.8);
b(1).FaceColor = [119/255, 119/255, 119/255];
b(2).FaceColor = [70/255, 125/255, 166/255];
b(3).FaceColor = [163/255, 79/255, 112/255];
for i = 1:3
    b(i).FaceAlpha = 0.8;
    b(i).LineWidth = 0.02;
end
set(gca, 'FontSize', 10);
ylim([-80, 0]);
ylabel ('W_d (mm)')
set(gca, 'YTick', -80:20:0);
set(gca, 'YAxisLocation', 'right');
% The first group is the ensemble mean.
model_labels = {'Mean','BCC','CMCC','CanESM5','EC-Earth','FGOALS','FIO','GFDL','IPSL'};
set(h7,'XTick',1:numel(model_labels),'XTickLabel',model_labels);
xtickangle(25);
text(h7, -0.1, 1.1, 'd', ...
    'Units', 'normalized', ...
    'FontSize', 13, 'FontWeight', 'bold', 'FontName', 'Arial', ...
    'HorizontalAlignment', 'left', ...
    'VerticalAlignment', 'top');
annotation('rectangle', [0.55, 0.57, 0.02, 0.01], 'FaceColor', [119/255, 119/255, 119/255], 'FaceAlpha', 0.8, 'LineWidth', 0.02);
annotation('rectangle', [0.55, 0.55, 0.02, 0.01], 'FaceColor', [70/255, 125/255, 166/255], 'FaceAlpha', 0.8, 'LineWidth', 0.02);
annotation('rectangle', [0.55, 0.53, 0.02, 0.01], 'FaceColor', [163/255, 79/255, 112/255], 'FaceAlpha', 0.8, 'LineWidth', 0.02);
annotation('textbox', [0.57, 0.57, 0.1, 0.02], 'String', 'Baseline', 'FontSize', 8, 'EdgeColor', 'none');
annotation('textbox', [0.57, 0.55, 0.1, 0.02], 'String', 'SSP2-4.5', 'FontSize', 8, 'EdgeColor', 'none');
annotation('textbox', [0.57, 0.53, 0.1, 0.02], 'String', 'SSP5-8.5', 'FontSize', 8, 'EdgeColor', 'none');
drawnow;
hold on

%% Save figure
if ~isfolder('../output'), mkdir('../output'), end
exportgraphics(fig,'../output/figureS4.png','Resolution',300);
