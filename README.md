# BER of BPSK and QPSK over an AWGN Channel (MATLAB)

Monte Carlo simulation of the bit error rate of BPSK and Gray-coded QPSK
in additive white Gaussian noise, compared against theory.

## What it does
- Simulates 200,000 bits per Eb/N0 point from 0 to 10 dB
- BPSK: maps bits to +1/-1, adds Gaussian noise, decides by sign
- QPSK: sends 2 bits per symbol (one on I, one on Q), adds complex noise
- Plots simulated BER against the theoretical curve Pb = Q(sqrt(2Eb/N0))
- Plots the received QPSK constellation at Eb/N0 = 6 dB
- Prints a results table to the console

## Key result
BPSK and QPSK achieve the same BER at the same Eb/N0, but QPSK
carries twice as many bits per symbol, so it uses half the bandwidth.

## How to run
1. Open MATLAB (R2016b or newer)
2. Put bpsk_qpsk_ber.m in your working folder
3. Type bpsk_qpsk_ber in the Command Window

## Results
![BER curve](fig1_ber_curve.png)
![QPSK constellation](fig2_constellation.png)

## Concepts used
Digital modulation, AWGN channel, Eb/N0, probability of error, Monte Carlo simulation.

## Tools
MATLAB
