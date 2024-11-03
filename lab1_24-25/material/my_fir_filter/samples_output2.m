clear all;
close all;
clc;

fs=10000 %% sampling frequency

% MATLAB script: plot_two_files.m

% Read data from the first text file
filename1 = 'fixP_fir_C_op.txt'; % Name of the first text file
y = load(filename1);

% Read data from the second text file
filename2 = 'resultsm.txt'; % Name of the second text file
data2 = load(filename2);

% apply thd on fixed point filtered output
thd_y = thd(y, fs);
fprintf('Total Harmonic Distortion (THD) from Y - C file: %.2f dB\n', thd_y);

thd_resultsm = thd(data2, fs);
fprintf('Total Harmonic Distortion (THD) from Results Matlab: %.2f dB\n', thd_resultsm);

% Create a plot for the first data set
figure;
plot(y, '-o', 'LineWidth', 2, 'MarkerSize', 6);
hold on; % Allows for overlapping plots

% Create a plot for the second data set on the same figure
plot(data2, '-x', 'LineWidth', 2, 'MarkerSize', 6);

% Add title and labels
title('Overlayed Data Plot from Two Files');
xlabel('Index');
ylabel('Value');

% Add grid for better visualization
grid on;

% Add a legend to distinguish the two data sets
legend('fixP_fir_C_op', 'Result-Matlab');

% Release hold to stop overlapping further plots
hold off;
