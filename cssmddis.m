clc; clear; close all;

%% Load Original Data
ltlf = readtable('CAPITL_LTLF_2020.csv','VariableNamingRule','preserve');
y_ltlf = ltlf.Load;

%% Settings
level = 3;

%% Colors for each subplot
subColors = {
    [0.05, 0.27, 0.63];   % Deep Royal Blue   - Original
    [0.80, 0.10, 0.10];   % Deep Crimson Red  - D1
    [0.00, 0.50, 0.30];   % Deep Forest Green - D2
    [0.55, 0.00, 0.55];   % Deep Purple       - D3
    [0.80, 0.45, 0.00];   % Dark Amber        - A3
};

subTitles = {'Original Signal', 'Detail D1', 'Detail D2', 'Detail D3', 'Approximation A3'};

%% Fixed settings
y            = y_ltlf(:);
L            = length(y);
best_wavelet = 'db38';   % Fixed best wavelet for LTLF
dataName     = 'LTLF';

fprintf('\n%s | Best Wavelet: %s\n', dataName, best_wavelet);

%% MODWT Decomposition
W = modwt(y, best_wavelet, level);

%% Reconstruct each component using modwtmra
MRA = modwtmra(W, best_wavelet);

t = 1:L;

%% Plot
figure('Color','white','Position',[100 100 900 700]);

% --- Original Signal ---
subplot(level+2, 1, 1);
plot(t, y, '-', 'Color', subColors{1}, 'LineWidth', 1.5);
ylabel('MW', 'FontSize', 10, 'FontWeight', 'bold');
title(subTitles{1}, 'FontSize', 11, 'FontWeight', 'bold');
grid on;
set(gca, 'XLim', [1 L], 'FontSize', 10, 'GridAlpha', 0.3);

% --- Detail Levels D1, D2, D3 ---
for lv = 1:level
    subplot(level+2, 1, lv+1);
    plot(t, MRA(lv,:), '-', 'Color', subColors{lv+1}, 'LineWidth', 1.5);
    ylabel('MW', 'FontSize', 10, 'FontWeight', 'bold');
    title(subTitles{lv+1}, 'FontSize', 11, 'FontWeight', 'bold');
    grid on;
    set(gca, 'XLim', [1 L], 'FontSize', 10, 'GridAlpha', 0.3);
end

% --- Approximation A3 ---
subplot(level+2, 1, level+2);
plot(t, MRA(end,:), '-', 'Color', subColors{5}, 'LineWidth', 1.5);
ylabel('MW', 'FontSize', 10, 'FontWeight', 'bold');
title(subTitles{end}, 'FontSize', 11, 'FontWeight', 'bold');
xlabel('Time (hour)', 'FontSize', 11, 'FontWeight', 'bold');
grid on;
set(gca, 'XLim', [1 L], 'FontSize', 10, 'GridAlpha', 0.3);

%% Super title
sgtitle(sprintf('MODWT Decomposition - %s (Wavelet: %s)', ...
    dataName, best_wavelet), ...
    'FontSize', 13, 'FontWeight', 'bold');

%% Save
fname = sprintf('WaveletDecomposition_%s_%s.png', dataName, best_wavelet);
saveas(gcf, fname);
fprintf('✅ Saved: %s\n', fname);

disp('✅ ALL DONE');