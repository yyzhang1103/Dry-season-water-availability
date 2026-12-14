% Figure S6. Drivers of transpiration change.

%% Load data
clear
load('../data/figureS6.mat')

%% Figure size
width = 8;
height = 10.5;
fig = figure('Color','w','Position',[10 10 width*100 height*100]);

%% (a) Transpiration
order = [1 3 2 4 5];
labels = {'Rn','Ta','\theta','C_a','LAI'};
colors = [
    184  64  46
     47 109 181
    227 167  47
    140 90 180
     95 163  67
]/255;
light = 0.45*colors+0.55;
dark = 0.75*colors+0.25;
scenarioColors = [70 125 166;
                  176 104 108]/255;
a = axes('Position',[0.10 0.77 0.86 0.2]);
hold(a,'on');
for s = 1:2
    lines(s) = plot(a,tt,avg(:,s),'Color',scenarioColors(s,:),'LineWidth',1.5);
end
xline(a,turnYear,'--','Color',[.45 .45 .45], ...
    'HandleVisibility','off');
xlim(a,[2015 2100]);
xlabel(a,'Year');
ylabel(a,'T (mm)');
legend(a,lines,{'SSP2-4.5','SSP5-8.5'}, ...
    'Location','northwest','Box','off','FontSize',10);
text(a,-0.08,1.04,'a','Units','normalized', ...
    'FontWeight','bold','FontSize',13);
set(a,'Box','on', ...
    'LineWidth',1.2, ...
    'TickDir','in');

%% (b) Before and after peak transpiration
periodNames = {sprintf('2015-%d',turnYear),sprintf('%d-2100',turnYear+1)};
b = axes('Position',[0.10 0.51 0.37 0.2]);
hold(b,'on');
for p = 1:2
    xx = (1:5)+(p-1.5)*.34;
    val = A_mu(order,p);
    if p==1
        barColors = light(order,:);
    else
        barColors = dark(order,:);
    end
    bb(p) = bar(b,xx,val,.30, ...
        'FaceColor','flat', ...
        'EdgeColor',[.35 .35 .35], ...
        'LineWidth',.5);
    bb(p).CData = barColors;
    for j = 1:5
        if p==1, yy = slopes_before(:,order(j)); else, yy = slopes_after(:,order(j)); end
        dx = linspace(-.035,.035,numel(yy))';
        scatter(b,xx(j)+dx,yy,18, ...
            'Marker','o', ...
            'MarkerFaceColor',barColors(j,:), ...
            'MarkerEdgeColor','k', ...
            'LineWidth',.8, ...
            'HandleVisibility','off');
    end
end
yline(b,0,'Color',[.5 .5 .5], ...
    'HandleVisibility','off');
xlim(b,[.4 5.6]);
xticks(b,1:5);
xticklabels(b,labels);
xtickangle(b,0);
ylim(b,[-3 3]);
ylabel(b,'Contribution to T trend (mm decade^{-1})');
legend(b,bb,periodNames, ...
    'Location','southwest','Box','off','FontSize',10);
text(b,-.20,1.04,'b','Units','normalized', ...
    'FontWeight','bold','FontSize',13);
set(b,'Box','on', ...
    'LineWidth',1.2, ...
    'TickDir','in');

%% (c) Late-century contributions
c = axes('Position',[0.59 0.51 0.37 0.2]);
hold(c,'on');
for s = 1:2
    xx = (1:5)+(s-1.5)*.34;
    val = mu(order,s);
    if s==1
        barColors = light(order,:);
    else
        barColors = dark(order,:);
    end
    bc(s) = bar(c,xx,val,.30, ...
        'FaceColor','flat', ...
        'EdgeColor',[.35 .35 .35], ...
        'LineWidth',.5);
    bc(s).CData = barColors;
    for j = 1:5
        if s==1, yy = change_245(:,order(j)); else, yy = change_585(:,order(j)); end
        dx = linspace(-.035,.035,numel(yy))';
        scatter(c,xx(j)+dx,yy,18, ...
            'Marker','o', ...
            'MarkerFaceColor',barColors(j,:), ...
            'MarkerEdgeColor','k', ...
            'LineWidth',.8, ...
            'HandleVisibility','off');
    end
end
yline(c,0,'Color',[.5 .5 .5], ...
    'HandleVisibility','off');
xlim(c,[.4 5.6]);
xticks(c,1:5);
xticklabels(c,labels);
xtickangle(c,0);
ylabel(c,'Contribution to \DeltaT (mm)');
legend(c,bc,{'SSP2-4.5','SSP5-8.5'}, ...
    'Location','southwest','Box','off','FontSize',10);
text(c,-.16,1.04,'c','Units','normalized', ...
    'FontWeight','bold','FontSize',13);
set(c,'Box','on', ...
    'LineWidth',1.2, ...
    'TickDir','in');

%% (d) SSP2-4.5 drivers
hd = axes('Position',[0 0.2 0.5 0.29]);
hold(hd,'on');
% Hue identifies the driver and saturation shows its fractional contribution.
dominant = Dominant(:,1);
share = max(Share_245,[],2);
has = isfinite(dominant);
strength = 0.22 + 0.78*max(0,min(1,(share-share_min)/(share_max-share_min)));
rgb = repmat([222 222 222]/255,numel(kland_1d),1);
rgb(has,:) = 1-(1-V(dominant(has),:)).*strength(has);
RGB = ones(180*360,3);
RGB(kland_1d,:) = rgb;
RGB = reshape(RGB,180,360,3);
RGB = RGB([1:end end],[1:end end],:);
surface(Xe,Ye,zeros(size(Xe)),RGB,'FaceColor','flat','EdgeColor','none');
plot(coast_x,coast_y,'Color',[0.4 0.4 0.4],'LineWidth',0.3);
plot(continent_x,continent_y,'Color',[0.4 0.4 0.4],'LineWidth',0.5);
stipple = Agreement(:,1) & plot_grid;
plot(land_x(stipple),land_y(stipple),'.k','MarkerSize',2);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(hd,0.07,1.05,'d','Units','normalized', ...
    'FontName','Helvetica','FontSize',13,'FontWeight','bold','VerticalAlignment','middle');

%% (e) SSP5-8.5 drivers
he = axes('Position',[0.5 0.2 0.5 0.29]);
hold(he,'on');
% Hue identifies the driver and saturation shows its fractional contribution.
dominant = Dominant(:,2);
share = max(Share_585,[],2);
has = isfinite(dominant);
strength = 0.22 + 0.78*max(0,min(1,(share-share_min)/(share_max-share_min)));
rgb = repmat([222 222 222]/255,numel(kland_1d),1);
rgb(has,:) = 1-(1-V(dominant(has),:)).*strength(has);
RGB = ones(180*360,3);
RGB(kland_1d,:) = rgb;
RGB = reshape(RGB,180,360,3);
RGB = RGB([1:end end],[1:end end],:);
surface(Xe,Ye,zeros(size(Xe)),RGB,'FaceColor','flat','EdgeColor','none');
plot(coast_x,coast_y,'Color',[0.4 0.4 0.4],'LineWidth',0.3);
plot(continent_x,continent_y,'Color',[0.4 0.4 0.4],'LineWidth',0.5);
stipple = Agreement(:,2) & plot_grid;
plot(land_x(stipple),land_y(stipple),'.k','MarkerSize',2);
axis equal off
xlim([-3.141592654 3.141592654]);
ylim([-1.170523242 1.593415794]);
text(he,0.07,1.05,'e','Units','normalized', ...
    'FontName','Helvetica','FontSize',13,'FontWeight','bold','VerticalAlignment','middle');

%% Map legend
hkey = axes('Position',[0.13 0.16 0.74 0.095]);
hold(hkey,'on');
factor_names = {'R_n','T_a','\theta','C_a','LAI'};
share = linspace(share_min,share_max,256)';
strength = 0.22+0.78* ...
    max(0,min(1,(share-share_min)/(share_max-share_min)));
bar_width = 0.8;
bar_gap = 0.38;
for j = 1:5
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
xlim(hkey,[0 5.8]);
ylim(hkey,[0 1]);
axis(hkey,'off');
set([a b c],'FontName','Arial','FontSize',10,'LineWidth',1.2,'TickDir','in','Box','on');

%% Save figure
if ~isfolder('../output'), mkdir('../output'), end
exportgraphics(fig,'../output/figureS6.png','Resolution',300);
