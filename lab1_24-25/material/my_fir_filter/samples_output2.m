clear all;
close all;
clc;

fs=10000 %% sampling frequency

% MATLAB script: plot_two_files.m

% Read data from the first text file
filename1 = 'results_sh16.txt'; % Name of the first text file
c_result = load(filename1);

% Read data from the second text file
filename2 = 'resultsm.txt'; % Name of the second text file
mat_result = load(filename2);

% apply thd on fixed point filtered output
% thd_c_result = thd(c_result, fs);
thd_c_result = thd(c_result);
fprintf('Total Harmonic Distortion (THD) from c_result - C file: %.2f dB\n', thd_c_result);

% thd_mat_result = thd(mat_result, fs);
thd_mat_result = thd(mat_result);
fprintf('Total Harmonic Distortion (THD) from Results Matlab: %.2f dB\n', thd_mat_result);

% Create a plot for the first data set
figure;
plot(c_result, '--X');
xlim ([0 200]);
ylim ([-2100 2000]);
hold on; % Allows for overlapping plots

% Create a plot for the second data set on the same figure
plot(mat_result, 'r--s');
legend('results\_sh16', 'resultsm');

% Add title and labels
title('Overlayed Data Plot from C and MATLAB');

% Add grid for better visualization
grid on;

% Add a legend to distinguish the two data sets


% Release hold to stop overlapping further plots
hold off;
