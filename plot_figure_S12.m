% Figure S12. Water availability and flux changes for a fixed dry month.

%% Load data
clear
load('../data/figureS12.mat')

%% Figure size
width = 8.8;
height = 6;
fig = figure('Color','w','Position',[10 10 width*100 height*100]);

%% (a) Dry-season change under SSP2-4.5
h1 = axes('Position',[0 0.57 0.5 0.45]);
hold(h1,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_dif_245_his_1;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(h1,J);
clim(h1,[-15 15]);
plot(sig_x_dif_245_his_1,sig_y_dif_245_his_1,'.k','MarkerSize',2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(h1,0.08,1.1,'a','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');

%% (b) Dry-season change under SSP5-8.5
h3 = axes('Position',[0.5 0.57 0.5 0.45]);
hold(h3,'on');
data_map = nan(180,360);
data_map(kland_1d) = mean_dif_585_his_1;
A = nan(180,360);
A(kland_1d) = 1;
A(:,1) = A(:,end);
pcolor(Xe,Ye,A);
pcolor(Xe,Ye,data_map);
shading flat
colormap(h3,J);
clim(h3,[-15 15]);
plot(sig_x_dif_585_his_1,sig_y_dif_585_his_1,'.k','MarkerSize',2);
plot(continent_x,continent_y,'Color',[0.15 0.15 0.15],'LineWidth',0.8);
plot(coast_x,coast_y,'Color',[0 0 0],'LineWidth',0.2);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(h3,0.08,1.1,'b','Units','normalized', ...
    'FontName','Arial','FontSize',13,'FontWeight','bold','VerticalAlignment','top');
cb = colorbar(h3,'Position',[0.37 0.6 0.26 0.025],'Orientation','horizontal');
colormap(cb,scaleColors4);
set(cb,'Ticks',[-15 -10 -5 0 5 10 15],'Limits',[-15 15], ...
    'FontSize',9,'LineWidth',0.2,'TickDirection','in');
xlabel(cb,'mm','FontSize',10);

%% (c) Flux changes under SSP2-4.5
% Shading and error bars show 95% bootstrap confidence intervals.
h4 = axes('Position',[0.05 0.15 0.4 0.33]);

hold(h4,'on');
for j = 1:3
    fill(h4,[years(visible) fliplr(years(visible))], ...
        [ci245_low(visible,j)' fliplr(ci245_high(visible,j)')], ...
        colors(j,:),'FaceAlpha',0.10,'EdgeColor','none', ...
        'HandleVisibility','off');
end
plot(h4,[2025 2100],[0 0],'-','Color',[0.52 0.53 0.53], ...
    'LineWidth',0.7,'HandleVisibility','off');

lines1 = gobjects(1,3);

for j = 1:3
    lines1(j) = plot(h4,years(visible),mean245(visible,j), ...
        'Color',colors(j,:),'LineWidth',1.6);
end

xerr = [2103 2106 2109];

for j = 1:3
    errorbar(h4,xerr(j),late_mean245(j), ...
        err245_low(j),err245_high(j), ...
        'o', ...
        'Color',colors(j,:), ...
        'MarkerFaceColor',colors(j,:), ...
        'MarkerEdgeColor',colors(j,:), ...
        'MarkerSize',4, ...
        'LineWidth',1.2, ...
        'CapSize',0, ...
        'HandleVisibility','off');
end

xlim(h4,[2025 2113]);
ylim(h4,[-2 4]);
set(h4,'XTick',[2025 2050 2075 2100],'YTick',-2:2:4, ...
    'FontSize',10,'FontName','Arial','TickDir','in', ...
    'LineWidth',1.2,'Box','on','TickLength',[0.006 0.006]);

text(h4,-0.02,1.1,'c','Units','normalized', ...
    'FontWeight','bold','FontSize',13);

h4.XAxis.TickLabelGapOffset = 4;
xlabel(h4,"Years",'FontSize',10,'Interpreter','tex' )

ylabel(h4,'Flux changes (mm)', 'FontSize',10,'Interpreter','tex');

legend(h4,lines1,{'\DeltaP','\DeltaT','\DeltaE'}, ...
    'Location','northwest', ...
    'Box','off','FontSize',10, ...
    'FontName','Arial');

%% (d) Flux changes under SSP5-8.5
h2 = axes('Position',[0.55 0.15 0.4 0.33]);

hold(h2,'on');

for j = 1:3
    fill(h2,[years(visible) fliplr(years(visible))], ...
        [ci585_low(visible,j)' fliplr(ci585_high(visible,j)')], ...
        colors(j,:),'FaceAlpha',0.10,'EdgeColor','none', ...
        'HandleVisibility','off');
end

plot(h2,[2025 2100],[0 0],'-','Color',[0.52 0.53 0.53], ...
    'LineWidth',0.7,'HandleVisibility','off');

lines = gobjects(1,3);

for j = 1:3
    lines(j) = plot(h2,years(visible),mean585(visible,j), ...
        'Color',colors(j,:),'LineWidth',1.6);
end

for j = 1:3
    errorbar(h2,xerr(j),late_mean585(j), ...
        err585_low(j),err585_high(j), ...
        'o', ...
        'Color',colors(j,:), ...
        'MarkerFaceColor',colors(j,:), ...
        'MarkerEdgeColor',colors(j,:), ...
        'MarkerSize',4, ...
        'LineWidth',1.2, ...
        'CapSize',0, ...
        'HandleVisibility','off');
end

xlim(h2,[2025 2113]);
ylim(h2,[-2 4]);

set(h2,'XTick',[2025 2050 2075 2100],'YTick',-2:2:4, ...
    'FontSize',10,'FontName','Arial','TickDir','in', ...
    'LineWidth',1.2,'Box','on','TickLength',[0.006 0.006]);

text(h2,-0.02,1.1,'d','Units','normalized', ...
    'FontWeight','bold','FontSize',13);

h2.XAxis.TickLabelGapOffset = 4;
xlabel(h2,"Years",'FontSize',10,'Interpreter','tex' )

legend(h2,lines,{'\DeltaP','\DeltaT','\DeltaE'}, ...
    'Location','northwest', ...
    'Box','off','FontSize',10, ...
    'FontName','Arial');

%% Save figure
if ~isfolder('../output'), mkdir('../output'), end
exportgraphics(fig,'../output/figureS12.png','Resolution',300);
