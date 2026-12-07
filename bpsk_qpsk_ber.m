%% BER OF BPSK AND QPSK OVER AN AWGN CHANNEL
% Course links: Digital Communications (BPSK, QPSK, probability of error, BER for BPSK)
%               Analog & Digital Communications Lab (experiments 10 and 11)
% Run with the Run button, or type bpsk_qpsk_ber in the Command Window.
clear; clc; close all;
rng(1);                                   % same random numbers every run

nBits  = 2e5;                             % number of bits per Eb/N0 point (even number)
EbN0dB = 0:1:10;                          % Eb/N0 values in dB
EbN0   = 10.^(EbN0dB/10);                 % same values as plain ratios

berBPSK = zeros(size(EbN0dB));
berQPSK = zeros(size(EbN0dB));

for i = 1:length(EbN0dB)

    %% ---- BPSK:  bit 0 -> -1,  bit 1 -> +1   (so Eb = 1) ----
    bits = randi([0 1], 1, nBits);
    s    = 2*bits - 1;                    % mapping to +-1
    N0   = 1/EbN0(i);                     % noise power density: Eb/N0 = 1/N0
    sigma = sqrt(N0/2);                   % standard deviation of the real noise
    r    = s + sigma*randn(1, nBits);     % channel adds Gaussian noise
    bitsHat = r > 0;                      % decision: positive -> 1, negative -> 0
    berBPSK(i) = mean(bitsHat ~= bits);   % fraction of wrong bits

    %% ---- QPSK: 2 bits per symbol, one bit on I and one on Q ----
    bI = bits(1:2:end);                   % first bit of every pair  -> I (cosine) branch
    bQ = bits(2:2:end);                   % second bit of every pair -> Q (sine) branch
    sym = ((2*bI-1) + 1j*(2*bQ-1)) / sqrt(2);   % symbol energy Es = 1, so Eb = 1/2
    N0q  = 0.5/EbN0(i);
    sigq = sqrt(N0q/2);
    rq   = sym + sigq*(randn(size(sym)) + 1j*randn(size(sym)));
    bIhat = real(rq) > 0;
    bQhat = imag(rq) > 0;
    berQPSK(i) = (sum(bIhat ~= bI) + sum(bQhat ~= bQ)) / nBits;

    if EbN0dB(i) == 6                     % keep one case for the constellation plot
        rq6 = rq;
    end
end

%% Theory: Pb = Q( sqrt(2 Eb/N0) ) = 0.5*erfc( sqrt(Eb/N0) )   (same for BPSK and Gray QPSK)
berTheory = 0.5*erfc(sqrt(EbN0));

%% Plots
figure(1);
semilogy(EbN0dB, berTheory, 'k-', 'LineWidth', 1.5); hold on;
semilogy(EbN0dB, berBPSK, 'bo', 'MarkerSize', 8);
semilogy(EbN0dB, berQPSK, 'rx', 'MarkerSize', 8, 'LineWidth', 1.5);
grid on; ylim([1e-6 1]);
xlabel('E_b/N_0 (dB)'); ylabel('Bit error rate');
legend('Theory', 'BPSK simulation', 'QPSK simulation');
title('BER of BPSK and QPSK in AWGN');

figure(2);
plot(real(rq6(1:2000)), imag(rq6(1:2000)), '.'); hold on;
plot([-1 1 -1 1]/sqrt(2), [-1 -1 1 1]/sqrt(2), 'r+', 'MarkerSize', 14, 'LineWidth', 2);
axis equal; grid on; xlabel('In-phase'); ylabel('Quadrature');
title('QPSK constellation at E_b/N_0 = 6 dB (red + = ideal points)');

%% Table of results
fprintf('EbN0(dB)   Theory       BPSK sim     QPSK sim\n');
for i = 1:length(EbN0dB)
    fprintf('%5.0f      %.2e     %.2e     %.2e\n', EbN0dB(i), berTheory(i), berBPSK(i), berQPSK(i));
end
