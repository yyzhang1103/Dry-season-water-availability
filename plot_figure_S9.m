% Figure S9. Water flux time series for individual models.

%% Load data
clear
load('../data/figureS9.mat')
load('../data/model_tran_use.mat')

%% Figure size
width = 8.8;
height = 11;
fig = figure('Color','w','Position',[10 10 width*100 height*100]);

%% Model colours and labels
model_colors = [
     70 125 166
    210 105  55
    230 175  50
    145  85 160
     95 163  67
     85 180 215
    180  65  85
     75  75  75
]/255;

%% (a) P under SSP2-4.5
h = axes('Position',[0.09 0.76 0.38 0.18]);
hold on
for m = 1:8
    lines(m) = plot(years,TS_P_245(:,m),'Color',model_colors(m,:),'LineWidth',1.2);
end
xline(2014,'k--','HandleVisibility','off');
xlim([1981 2100]);
ylim([26.66474637 40.23909964]);
xticks([1981 2000 2020 2040 2060 2080 2100]);
ylabel('P (mm)');
text(h,-0.12,1.05,'a','Units','normalized','FontWeight','bold','FontSize',13);
set(h,'FontName','Arial','FontSize',10,'LineWidth',1,'Box','on');
xticklabels({});

%% (b) P under SSP5-8.5
h = axes('Position',[0.57 0.76 0.38 0.18]);
hold on
for m = 1:8
    lines(m) = plot(years,TS_P_585(:,m),'Color',model_colors(m,:),'LineWidth',1.2);
end
xline(2014,'k--','HandleVisibility','off');
xlim([1981 2100]);
ylim([26.66474637 40.23909964]);
xticks([1981 2000 2020 2040 2060 2080 2100]);
ylabel('P (mm)');
text(h,-0.12,1.05,'b','Units','normalized','FontWeight','bold','FontSize',13);
set(h,'FontName','Arial','FontSize',10,'LineWidth',1,'Box','on');
xticklabels({});

%% (c) T under SSP2-4.5
h = axes('Position',[0.09 0.54 0.38 0.18]);
hold on
for m = 1:8
    lines(m) = plot(years,TS_T_245(:,m),'Color',model_colors(m,:),'LineWidth',1.2);
end
xline(2014,'k--','HandleVisibility','off');
xlim([1981 2100]);
ylim([15.14556811 58.446174]);
xticks([1981 2000 2020 2040 2060 2080 2100]);
ylabel('T (mm)');
text(h,-0.12,1.05,'c','Units','normalized','FontWeight','bold','FontSize',13);
set(h,'FontName','Arial','FontSize',10,'LineWidth',1,'Box','on');
xticklabels({});

%% (d) T under SSP5-8.5
h = axes('Position',[0.57 0.54 0.38 0.18]);
hold on
for m = 1:8
    lines(m) = plot(years,TS_T_585(:,m),'Color',model_colors(m,:),'LineWidth',1.2);
end
xline(2014,'k--','HandleVisibility','off');
xlim([1981 2100]);
ylim([15.14556811 58.446174]);
xticks([1981 2000 2020 2040 2060 2080 2100]);
ylabel('T (mm)');
text(h,-0.12,1.05,'d','Units','normalized','FontWeight','bold','FontSize',13);
set(h,'FontName','Arial','FontSize',10,'LineWidth',1,'Box','on');
xticklabels({});

%% (e) Es under SSP2-4.5
h = axes('Position',[0.09 0.32 0.38 0.18]);
hold on
for m = 1:8
    lines(m) = plot(years,TS_Es_245(:,m),'Color',model_colors(m,:),'LineWidth',1.2);
end
xline(2014,'k--','HandleVisibility','off');
xlim([1981 2100]);
ylim([7.113320345 41.44295176]);
xticks([1981 2000 2020 2040 2060 2080 2100]);
ylabel('E_{\its} (mm)');
text(h,-0.12,1.05,'e','Units','normalized','FontWeight','bold','FontSize',13);
set(h,'FontName','Arial','FontSize',10,'LineWidth',1,'Box','on');
xticklabels({});

%% (f) Es under SSP5-8.5
h = axes('Position',[0.57 0.32 0.38 0.18]);
hold on
for m = 1:8
    lines(m) = plot(years,TS_Es_585(:,m),'Color',model_colors(m,:),'LineWidth',1.2);
end
xline(2014,'k--','HandleVisibility','off');
xlim([1981 2100]);
ylim([7.113320345 41.44295176]);
xticks([1981 2000 2020 2040 2060 2080 2100]);
ylabel('E_{\its} (mm)');
text(h,-0.12,1.05,'f','Units','normalized','FontWeight','bold','FontSize',13);
set(h,'FontName','Arial','FontSize',10,'LineWidth',1,'Box','on');
xticklabels({});

%% (g) Ei under SSP2-4.5
h = axes('Position',[0.09 0.1 0.38 0.18]);
hold on
for m = 1:8
    lines(m) = plot(years,TS_Ei_245(:,m),'Color',model_colors(m,:),'LineWidth',1.2);
end
xline(2014,'k--','HandleVisibility','off');
xlim([1981 2100]);
ylim([0.7203163331 17.29465371]);
xticks([1981 2000 2020 2040 2060 2080 2100]);
ylabel('E_{\iti} (mm)');
text(h,-0.12,1.05,'g','Units','normalized','FontWeight','bold','FontSize',13);
set(h,'FontName','Arial','FontSize',10,'LineWidth',1,'Box','on');
xlabel('Year');

%% (h) Ei under SSP5-8.5
h = axes('Position',[0.57 0.1 0.38 0.18]);
hold on
for m = 1:8
    lines(m) = plot(years,TS_Ei_585(:,m),'Color',model_colors(m,:),'LineWidth',1.2);
end
xline(2014,'k--','HandleVisibility','off');
xlim([1981 2100]);
ylim([0.7203163331 17.29465371]);
xticks([1981 2000 2020 2040 2060 2080 2100]);
ylabel('E_{\iti} (mm)');
text(h,-0.12,1.05,'h','Units','normalized','FontWeight','bold','FontSize',13);
set(h,'FontName','Arial','FontSize',10,'LineWidth',1,'Box','on');
xlabel('Year');

%% Model legend
lgd = legend(lines,cellstr(model_use)', ...
    'Orientation','horizontal', ...
    'NumColumns',4, ...
    'Box','off','FontSize',10);
lgd.Position = [0.2 0.01 0.72 0.04];

%% Save figure
if ~isfolder('../output'), mkdir('../output'), end
exportgraphics(fig,'../output/figureS9.png','Resolution',300);
