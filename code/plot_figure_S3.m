% Figure S3. Distributions of annual water flux changes.

%% Load data
clear
load('../data/figureS3.mat')

%% Figure size
width = 8.8;
height = 7.8;
fig = figure('Color','w','Position',[10 10 width*100 height*100]);

%% Annual changes
h4 = axes('Position',[0.12 0.65 0.4 0.3]);
hold(h4,'on');
var_names = {'ΔW_a','ΔP','ΔT','ΔE'};
colors = [102 102 102; 114 155 185; ...
          175 214 145; 163 79 112]/255;
fs = 11;
plot_density(h4,mean_dif_wa_245_his,4.18,colors(1,:),false)
plot_density(h4,mean_dif_wa_585_his,3.82,colors(1,:),true)
plot_density(h4,mean_dif_pr_245_his,3.18,colors(2,:),false)
plot_density(h4,mean_dif_pr_585_his,2.82,colors(2,:),true)
plot_density(h4,mean_dif_tran_245_his,2.18,colors(3,:),false)
plot_density(h4,mean_dif_tran_585_his,1.82,colors(3,:),true)
plot_density(h4,mean_dif_eva_245_his,1.18,colors(4,:),false)
plot_density(h4,mean_dif_eva_585_his,0.82,colors(4,:),true)

for v = 1:4
    text(h4,-7.3,5-v,var_names{v}, ...
        'FontName','Arial','FontSize',fs, ...
        'HorizontalAlignment','right', ...
        'VerticalAlignment','middle', ...
        'Clipping','off');
end
xlim(h4,[-7 15]);
ylim(h4,[0.5 5.2]);
set(h4,'XTick',[-5 0 5 10 15], ...
    'YTick',[],'FontName','Arial','FontSize',fs, ...
    'TickDir','in','TickLength',[0.015 0.015], ...
    'LineWidth',1,'Box','on','Layer','top');
xlabel(h4,'Δ (mm)', ...
    'FontName','Arial','FontSize',fs);
plot(h4,[0 0],ylim(h4),'k--','LineWidth',1);
lx = -6.5; lw = 1; lh = 0.3;
ly = [4.7 4.25];
for s = 1:2
    c = colors(1,:);
    rectangle(h4,'Position',[lx ly(s) lw lh], ...
        'FaceColor',c,'EdgeColor',0.75*c, ...
        'LineWidth',0.6);
    if s==2
        for i = 0:0.2:1
            x1 = lx+i;
            x2 = min(x1+lh,lx+lw);
            plot(h4,[x1 x2],[ly(s) ly(s)+x2-x1], ...
                'Color',0.6*c,'LineWidth',0.6);
        end
    end
    labels = {'SSP2-4.5','SSP5-8.5'};
    text(h4,lx+lw+0.2,ly(s)+lh/2,labels{s}, ...
        'FontName','Arial','FontSize',fs, ...
        'VerticalAlignment','middle');
end
h4.FontSize = 13;
h4.XLabel.FontSize = 11;
set(h4,'FontSize',13,'FontName','Arial');
set(h4.XLabel, ...
    'FontSize',13, ...
    'FontName','Arial', ...
    'FontWeight','normal');

%% Save figure
if ~isfolder('../output'), mkdir('../output'), end
exportgraphics(fig,'../output/figureS3.png','Resolution',300);


function plot_density(h4,data,base,c,hatch)
xx = linspace(-7,15,600);
data = data(isfinite(data));
if isempty(data), return; end
[f,x] = ksdensity(data,xx);
if max(f)<=0, return; end
Y = base+f/max(f)*0.77;
fill(h4,[x fliplr(x)], ...
    [Y base*ones(size(Y))],c, ...
    'FaceAlpha',0.6-0.2*hatch,'EdgeColor','none');
if hatch
    add_hatch_pattern(h4,x,Y,base,c,0.3);
end
plot(h4,x,Y,'Color',0.75*c,'LineWidth',1);
vals = [median(data),mean(data)];
styles = {'-','--'};
for k = 1:2
    yy = interp1(x,Y,vals(k),'linear',base);
    plot(h4,[vals(k) vals(k)],[base yy], ...
        'Color','w','LineStyle',styles{k},'LineWidth',1);
end
end

function add_hatch_pattern(ax,x,Y,base,color,spacing)
% Clip diagonal lines to the density curve.
height = max(Y)-base;
for x0 = min(x):spacing:max(x)+height
    xx = linspace(x0,x0+height,100);
    yy = linspace(base,max(Y),100);
    inside = yy <= interp1(x,Y,xx);
    if any(inside)
        plot(ax,xx(inside),yy(inside),'Color',0.7*color,'LineWidth',0.5);
    end
end
end
