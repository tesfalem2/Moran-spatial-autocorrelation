%% Spaial_auto-correlation_Moran's I
clc;clear
load('all_data.mat','all_data') % load the data
%%
x = all_data(1,:);
y = all_data(2,:);
data = all_data(3,:);

% data = (data - mean(data)) / std(data); % Standardize
% ... (rest of the code remains the same)

% moranI = simpleMoransI()
[moranI] = simpleMoransI(data, x, y);

% Plot data (optional)
scatter(x, y, 50, data, 'filled');
colorbar;
% title(sprintf('Spatial Data (Moran''s I = %.3f)', moranI));
title('Spatial Data (Moran''s I)'));
