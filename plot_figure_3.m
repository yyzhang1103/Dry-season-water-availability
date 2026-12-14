% Figure 3. Drivers of evaporation change.

%% Load data
clear
load('../data/figure3.mat')

%% Figure size
width = 8.8;
height = 6.5;
fig = figure('Color','w','Position',[10 10 width*100 height*100]);

%% (a) SSP2-4.5
labels_plot = { ...
    'R_n', ...
    '{\it f}', ...
    'P', ...
    'Net LAI', ...
    'LAI to E_{\its}', ...
    'LAI to E_{\iti}'};
factor_colors = [
    184  64  46
    227 167  47
     47 109 181
     95 163  67
]/255;
colors_plot = [
    184  64  46
    227 167  47
     47 109 181
     56 120  48
    157 199 137
    157 199 137
]/255;
ypos = [1 2 3 4 5.5 6.5];
nModel = size(Late_plot_245,1);
dy = linspace(-0.10,0.10,nModel)';
dot_color = [0.44 0.44 0.44];
h1 = axes('Position',[0.08 0.62 0.4 0.33]);
hold(h1,'on');
for j = 1:6
    barh(h1,ypos(j),Late_mean_plot(j,1),0.50, ...
        'FaceColor',colors_plot(j,:), ...
        'FaceAlpha',0.7, ...
        'EdgeColor','k', ...
        'LineStyle','-', ...
        'LineWidth',0.5);
end
for j = 1:6
    scatter(h1, ...
        Late_plot_245(:,j), ...
        ypos(j)+dy, ...
        12,'o', ...
        'MarkerEdgeColor','k', ...
        'MarkerFaceColor',colors_plot(j,:), ...
        'MarkerFaceAlpha',0.5, ...
        'MarkerEdgeAlpha',0.6, ...
        'LineWidth',0.4, ...
        'HandleVisibility','off');
end
xline(h1,0,'Color',[0.5 0.5 0.5], ...
    'LineWidth',0.8, ...
    'HandleVisibility','off');
xlim(h1,[-5 5]);
xticks(h1,[-5 -2.5 0 2.5 5]);
ylim(h1,[0.4 7.1]);
yticks(h1,ypos);
yticklabels(h1,labels_plot);
set(h1,'YDir','reverse');
xlabel(h1,'Contribution to \DeltaE (mm)');
text(h1,-0.12,1.03,'a','Units','normalized', ...
    'FontWeight','bold','FontSize',13);
set(h1,'FontName','Arial','FontSize',10, ...
    'LineWidth',1.2,'TickDir','in','Box','off');

%% (b) SSP5-8.5
h2 = axes('Position',[0.58 0.62 0.4 0.33]);
hold(h2,'on');
for j = 1:6
    barh(h2,ypos(j),Late_mean_plot(j,2),0.50, ...
        'FaceColor',colors_plot(j,:), ...
        'FaceAlpha',0.7, ...
        'EdgeColor','k', ...
        'LineStyle','-', ...
        'LineWidth',0.5);
end
for j = 1:6
    scatter(h2, ...
        Late_plot_585(:,j), ...
        ypos(j)+dy, ...
        12,'o', ...
        'MarkerEdgeColor','k', ...
        'MarkerFaceColor',colors_plot(j,:), ...
        'MarkerFaceAlpha',0.5, ...
        'MarkerEdgeAlpha',0.6, ...
        'LineWidth',0.4, ...
        'HandleVisibility','off');
end
xline(h2,0,'Color',[0.5 0.5 0.5], ...
    'LineWidth',0.8, ...
    'HandleVisibility','off');
xlim(h2,[-5 5]);
xticks(h2,[-5 -2.5 0 2.5 5]);
ylim(h2,[0.4 7.1]);
yticks(h2,ypos);
yticklabels(h2,labels_plot);
set(h2,'YDir','reverse');
xlabel(h2,'Contribution to \DeltaE (mm)');
text(h2,-0.12,1.03,'b','Units','normalized', ...
    'FontWeight','bold','FontSize',13);
set(h2,'FontName','Arial','FontSize',10, ...
    'LineWidth',1.2,'TickDir','in','Box','off');

%% (c) SSP2-4.5 drivers
hc = axes('Position',[0 0.14 0.5 0.4]);
hold(hc,'on');
% Hue identifies the driver and saturation shows its fractional contribution.
dominant = Dominant(:,1);
share = max(Share_245,[],2);
has = isfinite(dominant);
strength = 0.22 + 0.78*max(0,min(1,(share-0.25)/0.45));
rgb = repmat([222 222 222]/255,numel(kland_1d),1);
rgb(has,:) = 1-(1-V(dominant(has),:)).*strength(has);
RGB = ones(180*360,3);
RGB(kland_1d,:) = rgb;
RGB = reshape(RGB,180,360,3);
RGB = RGB([1:end end],[1:end end],:);
surface(Xe,Ye,zeros(size(Xe)),RGB,'FaceColor','flat','EdgeColor','none');
plot(coast_x,coast_y,'Color',[0.4 0.4 0.4],'LineWidth',0.3);
plot(continent_x,continent_y,'Color',[0.4 0.4 0.4],'LineWidth',0.5);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hc,0.07,1.05,'c','Units','normalized', ...
    'FontName','Helvetica','FontSize',13,'FontWeight','bold','VerticalAlignment','middle');

%% (d) SSP5-8.5 drivers
hd = axes('Position',[0.5 0.14 0.5 0.4]);
hold(hd,'on');
% Hue identifies the driver and saturation shows its fractional contribution.
dominant = Dominant(:,2);
share = max(Share_585,[],2);
has = isfinite(dominant);
strength = 0.22 + 0.78*max(0,min(1,(share-0.25)/0.45));
rgb = repmat([222 222 222]/255,numel(kland_1d),1);
rgb(has,:) = 1-(1-V(dominant(has),:)).*strength(has);
RGB = ones(180*360,3);
RGB(kland_1d,:) = rgb;
RGB = reshape(RGB,180,360,3);
RGB = RGB([1:end end],[1:end end],:);
surface(Xe,Ye,zeros(size(Xe)),RGB,'FaceColor','flat','EdgeColor','none');
plot(coast_x,coast_y,'Color',[0.4 0.4 0.4],'LineWidth',0.3);
plot(continent_x,continent_y,'Color',[0.4 0.4 0.4],'LineWidth',0.5);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hd,0.07,1.05,'d','Units','normalized', ...
    'FontName','Helvetica','FontSize',13,'FontWeight','bold','VerticalAlignment','middle');

%% Map legend
hkey = axes('Position',[0.27 0.08 0.46 0.115]);
hold(hkey,'on');
factor_names = { ...
    'R_n', ...
    '{\it f}', ...
    'P', ...
    'LAI'};
share = linspace(0.25,0.70,256)';
strength = 0.22+0.78* ...
    max(0,min(1,(share-0.25)/0.45));
bar_width = 0.8;
bar_gap = 0.6;
for j = 1:4
    x0 = 0.15+(j-1)*(bar_width+bar_gap);
    text(hkey,x0+bar_width/2,0.88,factor_names{j}, ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment','middle', ...
        'FontName','Arial','FontSize',9);
    strip = zeros(1,256,3);
    for k = 1:3
        strip(1,:,k) = ...
            1-(1-V(j,k))*strength';
    end
    strip = repmat(strip,20,1,1);
    image(hkey,[x0 x0+bar_width],[0.43 0.65],strip);
    text(hkey,x0,0.18,'25%', ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment','middle', ...
        'FontName','Arial','FontSize',9);
    text(hkey,x0+bar_width,0.18,'\geq70%', ...
        'Interpreter','tex', ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment','middle', ...
        'FontName','Arial','FontSize',9);
end
set(hkey,'YDir','normal');
xlim(hkey,[0 5.4]);
ylim(hkey,[0 1]);
axis(hkey,'off');

%% Save figure
if ~isfolder('../output'), mkdir('../output'), end
exportgraphics(fig,'../output/figure3.png','Resolution',300);
