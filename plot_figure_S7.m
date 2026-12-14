% Figure S7. Trends in dry-season water fluxes.

%% Load data
clear
load('../data/figureS7.mat')

%% Figure size
width = 8.8;
height = 6;
fig = figure('Color','w','Position',[10 10 width*100 height*100]);

%% (a) SSP2-4.5
color245 = [70 125 166]/255;
color585 = [163 79 112]/255;
labels = {'W_d','P','T','E'};
dx = linspace(-0.035,0.035,8)';
h1 = axes('Position',[0.08,0.62,0.4,0.33]);
hold(h1,'on');
bar(h1,1:3,Y(1:3,1),0.45, ...
    'FaceColor',color245,'FaceAlpha',0.85, ...
    'EdgeColor',[0.2 0.2 0.2],'LineWidth',0.8);
bar(h1,4,Es(1),0.45, ...
    'FaceColor',color245,'FaceAlpha',0.85, ...
    'EdgeColor',[0.2 0.2 0.2],'LineWidth',0.8);
x0 = 4-0.45/2;
bw = 0.45;
ymin = min(0,Es(1));
ymax = max(0,Es(1));
hatchStep = 0.002;
hatchRise = 0.012;
for y0 = ymin-hatchRise:hatchStep:ymax
    x1 = max(x0,x0+(ymin-y0)/hatchRise*bw);
    x2 = min(x0+bw,x0+(ymax-y0)/hatchRise*bw);
    if x2<=x1
        continue;
    end
    yy = y0+([x1 x2]-x0)/bw*hatchRise;
    plot(h1,[x1 x2],yy, ...
        'Color',[0.15 0.15 0.15], ...
        'LineWidth',0.7, ...
        'HandleVisibility','off');
end
if Es(1)*Ei(1)>=0
    y0=Es(1);
else
    y0=0;
end
patch(h1,4+[-0.225 0.225 0.225 -0.225], ...
    [y0 y0 y0+Ei(1) y0+Ei(1)],color245, ...
    'FaceAlpha',0.85, ...
    'EdgeColor',[0.2 0.2 0.2],'LineWidth',0.8);
errorbar(h1,1:4,Y(:,1),SEM(:,1), ...
    'k','LineStyle','none','LineWidth',0.8, ...
    'CapSize',4,'HandleVisibility','off');
for j=1:4
    scatter(h1,j+dx,data245(:,j),18,'o', ...
        'MarkerEdgeColor',color245, ...
        'MarkerFaceColor','none', ...
        'LineWidth',0.8,'HandleVisibility','off');
end
for j=1:4
    if isnan(P(j,1)) || P(j,1)>=0.05
        star='n.s.';
    elseif P(j,1)<0.01
        star='**';
    else
        star='*';
    end
    if Y(j,1)>=0
        ystar=Y(j,1)+SEM(j,1)+0.004;
        valign='bottom';
    else
        ystar=Y(j,1)-SEM(j,1)-0.004;
        valign='top';
    end
    text(h1,j,ystar,star, ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment',valign, ...
        'FontSize',10,'FontWeight','bold');
end
yline(h1,0,'k-','LineWidth',0.8,'HandleVisibility','off');
xlim(h1,[0.5 4.5]);
ylim(h1,[-0.06 0.06]);
yticks(h1,-0.06:0.03:0.06);
xticks(h1,1:4);
xticklabels(h1,labels);
ylabel(h1,'Trend (mm yr^{-1})');
text(h1,-0.10,1.10,'a','Units','normalized', ...
    'FontSize',13,'FontWeight','bold','FontName','Arial');
set(h1,'FontName','Arial','FontSize',10, ...
    'LineWidth',1,'TickDir','in','Box','on');

%% (b) SSP5-8.5
h2 = axes('Position',[0.56,0.62,0.4,0.33]);
hold(h2,'on');
bar(h2,1:3,Y(1:3,2),0.45, ...
    'FaceColor',color585,'FaceAlpha',0.85, ...
    'EdgeColor',[0.2 0.2 0.2],'LineWidth',0.8);
bar(h2,4,Es(2),0.45, ...
    'FaceColor',color585,'FaceAlpha',0.85, ...
    'EdgeColor',[0.2 0.2 0.2],'LineWidth',0.8);
x0 = 4-0.45/2;
bw = 0.45;
ymin = min(0,Es(2));
ymax = max(0,Es(2));
hatchStep = 0.002;
hatchRise = 0.012;
for y0 = ymin-hatchRise:hatchStep:ymax
    x1 = max(x0,x0+(ymin-y0)/hatchRise*bw);
    x2 = min(x0+bw,x0+(ymax-y0)/hatchRise*bw);
    if x2<=x1
        continue;
    end
    yy = y0+([x1 x2]-x0)/bw*hatchRise;
    plot(h2,[x1 x2],yy, ...
        'Color',[0.15 0.15 0.15], ...
        'LineWidth',0.7, ...
        'HandleVisibility','off');
end
if Es(2)*Ei(2)>=0
    y0=Es(2);
else
    y0=0;
end
patch(h2,4+[-0.225 0.225 0.225 -0.225], ...
    [y0 y0 y0+Ei(2) y0+Ei(2)],color585, ...
    'FaceAlpha',0.85, ...
    'EdgeColor',[0.2 0.2 0.2],'LineWidth',0.8);
errorbar(h2,1:4,Y(:,2),SEM(:,2), ...
    'k','LineStyle','none','LineWidth',0.8, ...
    'CapSize',4,'HandleVisibility','off');
for j=1:4
    scatter(h2,j+dx,data585(:,j),18,'o', ...
        'MarkerEdgeColor',color585, ...
        'MarkerFaceColor','none', ...
        'LineWidth',0.8,'HandleVisibility','off');
end
for j=1:4
    if isnan(P(j,2)) || P(j,2)>=0.05
        star='n.s.';
    elseif P(j,2)<0.01
        star='**';
    else
        star='*';
    end
    if Y(j,2)>=0
        ystar=Y(j,2)+SEM(j,2)+0.004;
        valign='bottom';
    else
        ystar=Y(j,2)-SEM(j,2)-0.004;
        valign='top';
    end
    text(h2,j,ystar,star, ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment',valign, ...
        'FontSize',10,'FontWeight','bold');
end
yline(h2,0,'k-','LineWidth',0.8,'HandleVisibility','off');
xlim(h2,[0.5 4.5]);
ylim(h2,[-0.06 0.06]);
yticks(h2,-0.06:0.03:0.06);
xticks(h2,1:4);
xticklabels(h2,labels);
ylabel(h2,'Trend (mm yr^{-1})');
text(h2,-0.10,1.10,'b','Units','normalized', ...
    'FontSize',13,'FontWeight','bold','FontName','Arial');
set(h2,'FontName','Arial','FontSize',10, ...
    'LineWidth',1,'TickDir','in','Box','on');

%% Save figure
if ~isfolder('../output'), mkdir('../output'), end
exportgraphics(fig,'../output/figureS7.png','Resolution',300);
