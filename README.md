# BPSK BER Simulation (Monte Carlo Method)

A MATLAB implementation of a **Monte Carlo simulation** to estimate the Bit Error Rate (BER) of a Binary Phase-Shift Keying (**BPSK**) communication system over an Additive White Gaussian Noise (**AWGN**) channel.

## System Block Diagram

```text
  Random Bits (d ∈ {0,1})     BPSK Modulator      AWGN Channel        Decision Device
  [ rand() ] --------------> [ x = 2d - 1 ] ---> ( + n_d ) --------> [ y > 0 ? 1 : 0 ] ---> d_est
                                                     ^
                                                     |
                                            Gaussian Noise (σ)