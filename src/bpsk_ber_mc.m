%% BPSK Bit Error Rate (BER) Simulation over AWGN Channel
% Uses Monte Carlo simulation to estimate the BER of a baseband BPSK
% communication system across a range of SNR values (in dB).

clear; clc; close all;

% 1. Define input parameter ranges
snrdB_min = -3;
snrdB_max = 8;                      % SNR (in dB) limits
snrdB = snrdB_min:1:snrdB_max;
Nsymbols = input('Enter number of symbols: ');

snr = 10.^(snrdB / 10);             % Convert SNR from dB to linear scale
len_snr = length(snrdB);
errors = zeros(1, len_snr);         % Pre-allocate error count array

% 2. Outer loop: iterate over SNR values
for j = 1:len_snr
    sigma = sqrt(1 / snr(j));       % Noise standard deviation
    error_count = 0;

    % 3. Inner loop: Monte Carlo simulation for each symbol
    for k = 1:Nsymbols
        d = round(rand(1));         % Random binary data (0 or 1); alt: randi([0 1], 1, 1)
        x_d = 2 * d - 1;            % BPSK modulation: 0 -> -1, 1 -> +1
        n_d = sigma * randn(1);     % Real AWGN sample
        y_d = x_d + n_d;            % Received signal

        % Hard-decision demodulation (threshold = 0)
        if y_d > 0
            d_est = 1;
        else
            d_est = 0;
        end

        % Count bit errors
        if d_est ~= d
            error_count = error_count + 1;
        end
    end

    errors(j) = error_count;        % Store total errors for current SNR
end

% 4. Compute and plot BER
ber_sim = errors / Nsymbols;

figure;
semilogy(snrdB, ber_sim, 'k', 'LineWidth', 1.2);
axis([snrdB_min snrdB_max 1e-4 1]);
xlabel('SNR in dB');
ylabel('BER');
title('BPSK BER Performance over AWGN Channel (Monte Carlo)');
grid on;
