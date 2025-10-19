% Feature names (without Mean wave direction)
features = {'10m u-component of wind', '10m v-component of wind', ...
            'Sea surface temperature', 'Surface pressure', 'Total precipitation'};

% Approximate CCA values updated accordingly
cca_values = [0.38, 0.24, 0.14, 0.37, 0.14];

% Plot bar chart
figure;
bar(cca_values, 'FaceColor', [0.2 0.6 0.8]);
set(gca, 'XTickLabel', features, 'XTickLabelRotation', 45, 'FontSize', 10);
ylabel('CCA Value');
title('Canonical Correlation Analysis (CCA) between ERA5 Features and SSHa');
grid on;
ylim([0 1]);

% Adjust figure size for better readability
set(gcf, 'Position', [100, 100, 800, 400]);
