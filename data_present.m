% load free pred data
load('C:\Users\20\pred_20.txt')
pred_0 = output_test20';
load('C:\Users\20\label.txt')
label_0 = label';

% load 5% label
load('C:\Users\20\5%_noise\label.txt')
label = label';

% load TD noise data
load('C:\Users\20\5%_noise\input.txt')
noise_5 = input';
load('C:\Users\20\10%_noise\input.txt')
noise_10 = input';

% load FD pred data
load('C:\Users\20\5%_noise\pred.txt')
pred_5 = pred';
load('C:\Users\20\10%_noise\pred.txt')
pred_10 = pred';

% rpe
rpe_0 = abs((pred_0 - label_0) ./ (label_0)) * 100;
rpe_5 = abs((pred_5 - label) ./ (label)) * 100;
rpe_10 = abs((pred_10 - label) ./ (label)) * 100;

rpe_0_max = max(rpe_0(:));
rpe_5_max = max(rpe_5(:));
rpe_10_max = max(rpe_10(:));

rpe_0_min = min(rpe_0(:));
rpe_5_min = min(rpe_5(:));
rpe_10_min = min(rpe_10(:));

rpe_max = [rpe_0_max, rpe_5_max, rpe_10_max];
rpe_max = max(rpe_max);
rpe_min = [rpe_0_min, rpe_5_min, rpe_10_min];
rpe_min = min(rpe_min);

pred_0_max = max(pred_0(:));
pred_5_max = max(pred_5(:));
pred_10_max = max(pred_10(:));

pred_0_min = min(pred_0(:));
pred_5_min = min(pred_5(:));
pred_10_min = min(pred_10(:));

pred_max = [pred_0_max pred_5_max pred_10_max];
pred_min = [pred_0_min pred_5_min pred_10_min];
pred_max = max(pred_max);
pred_min = min(pred_min);


set(0, 'DefaultAxesFontName', 'Times New Roman');
set(0, 'DefaultTextFontName', 'Times New Roman');
set(0, 'DefaultAxesFontSize', 14);
set(0, 'DefaultTextFontSize', 14);
set(0, 'DefaultAxesFontWeight', 'bold');
set(0, 'DefaultTextFontWeight', 'bold');
figure('Position', [100, 100, 800, 1000]);

% theor------------------------------------
ax1 = subplot(3,3,1);
imagesc(label_0)
hcb2 = colorbar(ax1);
colormap(ax1, jet)
title('Theor', 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Data Index');
ylabel('Frequency');
axis image
clim([pred_min, pred_max]);
set(gca,'XTick',[1,10,20],'XTickLabel',{'1','10','20'});
set(hcb2, 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');
% free data----------------------------------
ax2 = subplot(3,3,2);
imagesc(pred_0)
hcb2 = colorbar(ax2);
colormap(ax2, jet)
title('Pred', 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Data Index');
ylabel('Frequency');
axis image
clim([pred_min, pred_max]);
set(gca,'XTick',[1,10,20],'XTickLabel',{'1','10','20'});
set(hcb2, 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');

ax3 = subplot(3,3,3);
imagesc(rpe_0)
hcb3 = colorbar(ax3);
colormap(ax3, redwhiteblue)
title('RPE', 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Data Index');
ylabel('Frequency');
axis image
clim([rpe_min, 15]);
set(gca,'XTick',[1,10,20],'XTickLabel',{'1','10','20'});
set(hcb3, 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');
% 5% noise--------------------------------------
ax4 = subplot(3,3,5);
imagesc(pred_5)
hcb2 = colorbar(ax4);
colormap(ax4, jet)
title('Prediction of 5% noise', 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Data Index');
ylabel('Frequency');
axis image
clim([pred_min, pred_max]);
set(gca,'XTick',[1,10,20],'XTickLabel',{'1','10','20'});
set(hcb2, 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');

ax7 = subplot(3,3,6);
imagesc(rpe_5)
hcb3 = colorbar(ax7);
colormap(ax7, redwhiteblue)
title('RPE', 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Data Index');
ylabel('Frequency');
axis image
clim([rpe_min, 15]);
set(gca,'XTick',[1,10,20],'XTickLabel',{'1','10','20'});
set(hcb3, 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');

% 10% noise-----------------------------------
ax5 = subplot(3,3,8);
imagesc(pred_10)
hcb2 = colorbar(ax5);
colormap(ax5, jet)
title('Prediction of 10% noise', 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Data Index');
ylabel('Frequency');
axis image
clim([pred_min, pred_max]);
set(gca,'XTick',[1,10,20],'XTickLabel',{'1','10','20'});
set(hcb2, 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');

ax8 = subplot(3,3,9);
imagesc(rpe_10)
hcb3 = colorbar(ax8);
colormap(ax8, redwhiteblue)
title('RPE', 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');
xlabel('Data Index');
ylabel('Frequency');
axis image
clim([rpe_min, 15]);
set(gca,'XTick',[1,10,20],'XTickLabel',{'1','10','20'});
set(hcb3, 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');

% colormap
function cmap = redwhiteblue(m)
    if nargin < 1
        m = 256;
    end
    
    white_pos = round(m * 0.2);
    blue_len  = white_pos;
    red_len   = m - white_pos;
    
    blue2white = [linspace(0,1,blue_len)', linspace(0,1,blue_len)', ones(blue_len,1)];
    white2red  = [ones(red_len,1), linspace(1,0,red_len)', linspace(1,0,red_len)'];
    
    cmap = [blue2white; white2red];
end
