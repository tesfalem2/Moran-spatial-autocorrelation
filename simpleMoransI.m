function [moranI] = simpleMoransI(data, x, y)
% SIMPLEMORANSI Computes Moran's I for spatial autocorrelation (simplified).
%   Output: Moran's I statistic for randomly generated spatial data.

% Generate example data (50 random points with slight spatial trend)

% Standardize data
data = (data - mean(data)) / std(data);
n = length(data);

% Calculate pairwise distances
dist_mat = sqrt((x - x').^2 + (y - y').^2);

a = dist_mat==0;
dist_mat(a) = 1;
% Simple weights: 1/distance (avoid zero division)
weights = 1 ./dist_mat; % Add identity to avoid Inf

% weights = 1 ./ (dist_mat + eye(n)); % Add identity to avoid Inf
weights(eye(n) == 1) = 0; % Set diagonal to 0 (no self-neighbors)

% Row-standardize weights
weights = weights ./ sum(weights, 2); % Each row sums to 1

% Moran's I formula
S0 = sum(weights(:)); % Sum of all weights
data_diff = data - mean(data);
moranI = (n / S0) * (data_diff'.* weights.* data_diff)./ (data_diff' * data_diff);

% Display result
fprintf('Moran''s I = %.3f\n', moranI);

% Plot data (optional)
scatter(x, y, 50, data, 'filled');
colorbar;
% % title(sprintf('Spatial Data (Moran''s I = %.3f)', moranI));
title('Spatial Data (Moran''s I)');
xlabel('Latitude [m]'); ylabel('Longitude [m]');
set(gca,'Fontsize',12)
end
%%
fullPath = ['E:\MSC zinu_Bcs Biruk_Phd stud\Alene paper\final submitted\final submtd\MoransI'];

print(strcat(fullPath,'\Fig XX MoranI'),'-djpeg','-r900')
  
  