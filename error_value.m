% Calculation error

% load data
load('C:\Users\Desktop\TEM\output.mat');
load('C:\Users\Desktop\TEM\pre_50w.mat');
F = output;
FP = pre_50w; 

% rms
rms = sqrt(mean((FP - F).^2, 2)); 

% find min rms
[min_rms, index] = min(rms);
disp(['min value: ', num2str(min_rms)]);
disp(['max value index: ', num2str(index)]);

% mae
mae = mean(abs(FP - F), 2);

% find min mae
[min_mae, index1] = min(mae);
disp(['min value: ', num2str(min_mae)]);
disp(['max value index: ', num2str(index1)]);

% here to change the default color list
C=[211 43 43;61 96 137;249 206 61;76 103 86;80 80 80]./255;

colorList=C;
figure;

% 99% 
rms99 = prctile(rms, 99);
mae99 = prctile(mae, 99);

% RMSE KDE
[f, xi] = ksdensity(rms);
h1 = plot(xi, f, 'Color', colorList(1,:), 'LineWidth', 2);
hold on;
fill([xi fliplr(xi)], [f zeros(size(f))], colorList(1,:)*0.5, ...
     'FaceAlpha', 0.3, 'EdgeColor', 'none', 'HandleVisibility','off');

% MAE KDE
[f1, xi1] = ksdensity(mae);
h2 = plot(xi1, f1, 'Color', colorList(2,:), 'LineWidth', 2);
fill([xi1 fliplr(xi1)], [f1 zeros(size(f1))], colorList(2,:)*0.5, ...
     'FaceAlpha', 0.3, 'EdgeColor', 'none', 'HandleVisibility','off');

x_rms = rms99;
y_rms = [0, 19];

x_mae = mae99;
y_mae = [0, 29];

line([x_rms x_rms], y_rms, 'Color', colorList(1,:), 'LineStyle', '--', 'LineWidth', 1.5);
text(x_rms, y_rms(2)+0.005, sprintf('99%% RMSE = %.4f', x_rms), ...
     'Color', colorList(1,:), 'HorizontalAlignment', 'left', ...
     'FontSize', 10, 'Rotation', 0);

line([x_mae x_mae], y_mae, 'Color', colorList(2,:), 'LineStyle', '--', 'LineWidth', 1.5);
text(x_mae, y_mae(2)+0.005, sprintf('99%% MAE = %.4f', x_mae), ...
     'Color', colorList(2,:), 'HorizontalAlignment', 'left', ...
     'FontSize', 10, 'Rotation', 0);

xlabel('Error Value');
ylabel('Percentage(%)');
% title('Kernel Density of RMS and MAE');
legend([h1, h2], {'RMSE', 'MAE'});
grid on;
hold off;

set(gca, 'FontName', 'Times New Roman', 'FontWeight', 'bold', 'FontSize', 14);
set(findall(gcf, '-property', 'FontName'), 'FontName', 'Times New Roman');
set(findall(gcf, '-property', 'FontWeight'), 'FontWeight', 'bold');
set(findall(gcf, '-property', 'FontSize'), 'FontSize', 14);

