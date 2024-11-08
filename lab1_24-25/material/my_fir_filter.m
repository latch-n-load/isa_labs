clear all; close all; clc;

fs=10000; %% sampling frequency
f1=500;  %% first sinewave freq (in band)
f2=3500; %% second sinnewave freq (out band)

N=8; %% filter order
nb=13; %% number of bits

T=1/500; %% maximum period = 0.002
tt=0:1/fs:10*T; %% time samples
% tt=0:1/fs:8/fs; %% 9 samples

x1=sin(2*pi*f1*tt); %% first sinewave
x2=sin(2*pi*f2*tt); %% second sinewave

x=(x1+x2)/2; %% input signal

[bi, bq]=myfir_design(N, nb) %% filter design -- generate bi: The filter coefficients as integers (for fixed-point representation).
                              %bq: quantized filter coefficients (scaled to represent real values in the original range).

y=filter(bq, 1, x); %% apply filter % using fixed point b (bq), a=1 on x.

%% plots
figure
plot(tt,x1,'--d');
hold on
plot(tt,x2,'r--s');
plot(tt,x, 'g--+');
plot(tt, y, 'c--o');

legend('x1', 'x2', 'x', 'y')

subplot(4, 1, 1);
plot(tt, x1);
title('x_1 - Sampled Input 1');

% Subplot 2
subplot(4, 1, 2);
plot(tt, x2);
title('x_2 - Sampled Input 1');

% Subplot 3
subplot(4, 1, 3);
plot(tt, x);
title('x - Sampled Composite Input');

% Subplot 4
subplot(4, 1, 4);
plot(tt, y);
title('y - Filtered Output');

% debug
% Calculate the FFT of the filtered signal
Y = fft(y);

% Calculate the frequency axis
f = (0:length(Y)-1)*fs/length(Y);

% Find the peak frequency
[~, idx] = max(abs(Y));
freq_y = f(idx);

disp(['Dominant frequency of y: ', num2str(freq_y), ' Hz']);
%debug

%% quantize input and output
xq=floor(x*2^(nb-1));
idx=find(xq==2^(nb-1));
xq(idx)=2^(nb-1)-1;

yq=floor(y*2^(nb-1));
idy=find(yq==2^(nb-1));
yq(idy)=2^(nb-1)-1;

%% save input and output
fp=fopen('samples.txt','w');
fprintf(fp,'%d\n', xq);
fclose(fp);

fp=fopen('resultsm.txt', 'w');
fprintf(fp, '%d\n', yq);
fclose(fp);
