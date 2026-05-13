clc; clear; close all;

% Simulation parameters
SNR_dB = 0:2:60;                 % SNR range in dB
SNR_linear = 10.^(SNR_dB/10);    % Convert dB to linear
num_bits = 1e6;                  % Number of bits

BER = zeros(size(SNR_dB));       % Initialize BER

for i = 1:length(SNR_dB)

    % Generate random bits
    bits = randi([0 1],1,num_bits);

    % BPSK Modulation
    symbols = 2*bits - 1;

    % Rayleigh channel
    h = (randn(1,num_bits) + 1j*randn(1,num_bits))/sqrt(2);

    % AWGN noise
    noise = (randn(1,num_bits) + 1j*randn(1,num_bits))/sqrt(2);

    % Received signal and equalization
    received = (h.*symbols + noise/sqrt(SNR_linear(i))) ./ h;

    % Demodulation
    bits_decoded = real(received) > 0;

    % BER calculation
    BER(i) = sum(bits ~= bits_decoded)/num_bits;

end

% Theoretical BER
theoretical_BER = 0.5*(1 - sqrt(SNR_linear./(1+SNR_linear)));

% Plot
semilogy(SNR_dB,BER,'bo-','LineWidth',2);
hold on;
semilogy(SNR_dB,theoretical_BER,'r--','LineWidth',2);
grid on;
xlabel('SNR (dB)');
ylabel('Bit Error Rate (BER)');
legend('Simulated BER','Theoretical BER');
title('BER Performance of BPSK over Rayleigh Fading Channel');
