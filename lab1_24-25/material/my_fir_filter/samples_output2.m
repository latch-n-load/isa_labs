clear all;
close all;
clc;

fs=10000 %% sampling frequency

% MATLAB script: plot_two_files.m

% Read data from the first text file
filename1 = 'fixP_fir_C_op.txt'; % Name of the first text file
c_result = load(filename1);

% Read data from the second text file
filename2 = 'resultsm.txt'; % Name of the second text file
mat_result = load(filename2);

% apply thd on fixed point filtered output
thd_c_result = thd(c_result, fs);
fprintf('Total Harmonic Distortion (THD) from c_result - C file: %.2f dB\n', thd_c_result);

thd_mat_result = thd(mat_result, fs);
fprintf('Total Harmonic Distortion (THD) from Results Matlab: %.2f dB\n', thd_mat_result);

% Create a plot for the first data set
figure;
plot(c_result, '-o', 'LineWidth', 2, 'MarkerSize', 6);
hold on; % Allows for overlapping plots

% Create a plot for the second data set on the same figure
plot(mat_result, '-x', 'LineWidth', 2, 'MarkerSize', 6);
legend('C-output', 'Result-Matlab');

% Add title and labels
title('Overlayed Data Plot from Two Files');
xlabel('Index');
ylabel('Value');

% Add grid for better visualization
grid on;

% Add a legend to distinguish the two data sets


% Release hold to stop overlapping further plots
hold off;
