clc; clear; close all;

% Parameters
num_users = 3; 
chip_length = 8;

% Generate random data (-1 or 1)
data = 2*randi([0 1], num_users,1) - 1;

% Generate spreading codes
codes = 2*randi([0 1], num_users,chip_length) - 1;

% Spread and transmit (matrix method instead of loop)
spread = data .* codes;
tx_signal = sum(spread,1);

% Receiver: Recover User 1
rx_user1 = sign(sum(tx_signal .* codes(1,:)));

% Plot transmitted signal
stem(tx_signal,'filled');
title('CDMA Transmitted Signal');
xlabel('Chip Index'); ylabel('Amplitude'); grid on;

% Display results
disp('Original Data:');
disp(data);
disp('Recovered Data for User 1:');
disp(rx_user1);
