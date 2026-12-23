clc;
clear all;
close all;

% Chebyshev Type-I Band-Pass Filter Design

fp1 = input('Enter fp1:');  % Lower passband frequency
fp2 = input('Enter fp2:');  % Upper passband frequency
fs1 = input('Enter fs1:');  % Lower stopband frequency
fs2 = input('Enter fs2:');  % Upper stopband frequency

Fs = 20 * fs2;             % Assumed sampling frequency
wp = [fp1 fp2] / (Fs/2);   % Normalized passband frequencies
ws = [fs1 fs2] / (Fs/2);   % Normalized stopband frequencies

Rp = input('Enter Rp:');   % Maximum passband ripple (dB)
Rs = input('Enter Rs:');   % Minimum stopband attenuation (dB)

[N, wn] = cheb1ord(wp, ws, Rp, Rs); % Calculates minimum filter order and critical frequencies

[b, a] = cheby1(N, Rp, wn, 'bandpass'); % Designs Chebyshev Type-I BPF

save('cheby11.mat', 'b', 'a'); % Saves filter coefficients

[H, w] = freqz(b, a, 1024); % Calculates frequency response

subplot(211)
plot(w/pi, 20*log10(abs(H))); % Plots magnitude response in dB
xlabel('Normalized frequency');
ylabel('Magnitude (dB)');
title('CHEBYSHEV BPF');
