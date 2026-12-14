% Figure S10. Dry-season precipitation, evapotranspiration and lake evaporation.

%% Load data
clear
load('../data/figureS10.mat')

%% Figure size
width = 4;
height = 5;
fig = figure('Color','w','Position',[10 10 width*100 height*100]);

%% Dry-season fluxes
hold on
plot_flux(P_dry_mean,1,[70 125 166]/255)
plot_flux(E_dry_mean,1.65,[95 163 67]/255)
plot_flux(Elake_dry_mean,2.30,[227 167 47]/255)
xlim([0.65 2.65]);
ylim([-10 70]);
xticks([1 1.65 2.30]);
xticklabels({'P','ET','E_{lake}'});
yline(0,'--','Color',[0.65 0.65 0.65], ...
    'LineWidth',0.8,'HandleVisibility','off');
ylabel('Dry-season water flux (mm)');
set(gca,'FontName','Arial','FontSize',10, ...
    'LineWidth',1,'TickDir','in', ...
    'Box','on','Layer','top');

%% Save figure
if ~isfolder('../output'), mkdir('../output'), end
exportgraphics(fig,'../output/figureS10.png','Resolution',300);

function plot_flux(y,x,color)
w = 0.20;
y = y(isfinite(y));
if isempty(y)
    return;
end
q = prctile(y,[25 50 75]);
IQR = q(3)-q(1);
lo = min(y(y>=q(1)-1.5*IQR));
hi = max(y(y<=q(3)+1.5*IQR));
plot([x x],[lo q(1)],'-', ...
    'Color',[0.25 0.25 0.25],'LineWidth',1.0);
plot([x x],[q(3) hi],'-', ...
    'Color',[0.25 0.25 0.25],'LineWidth',1.0);
capWidth = w*0.8;
plot(x+[-capWidth capWidth]/2,[lo lo],'-', ...
    'Color',[0.25 0.25 0.25],'LineWidth',1.0);
plot(x+[-capWidth capWidth]/2,[hi hi],'-', ...
    'Color',[0.25 0.25 0.25],'LineWidth',1.0);
patch(x+[-w w w -w]/2, ...
    [q(1) q(1) q(3) q(3)],color, ...
    'FaceAlpha',0.45, ...
    'EdgeColor',color, ...
    'LineWidth',1.2);
plot(x+[-w w]/2,[q(2) q(2)],'-', ...
    'Color',[0.20 0.20 0.20], ...
    'LineWidth',1.3);
plot(x,mean(y),'o', ...
    'MarkerFaceColor',color, ...
    'MarkerEdgeColor',[0.15 0.15 0.15], ...
    'MarkerSize',5, ...
    'LineWidth',0.6);
end
