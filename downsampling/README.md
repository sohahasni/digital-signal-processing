# Downsampling of a Discrete-Time Signal using MATLAB

## Overview

This code demonstrates the process of downsampling a discrete-time signal using MATLAB.
Downsampling is a fundamental operation in Digital Signal Processing (DSP) in which the sampling rate of a signal is reduced by retaining samples at regular intervals.
The project explores how a discrete-time signal changes when its sampling rate is reduced.


## Theory

Downsampling by a factor of M means retaining every M-th sample from the original signal.
Mathematically,

\[
y[n] = x[Mn]
\]

Where:

- x[n] = Original discrete-time signal
- y[n] = Downsampled signal
- M = Downsampling factor

For example, if M = 2, every alternate sample is retained.

If the original sampling frequency is Fs, the new sampling frequency becomes:
\[
F_{new} = \frac{F_s}{M}
\]

**Note:** Downsampling can introduce aliasing if the original signal is not appropriately low-pass filtered before reducing the sampling rate.


## Expected Output

The MATLAB program visualizes:
- Original discrete-time signal.
- Downsampled discrete-time signal.
The downsampled signal contains fewer samples than the original signal.

## Result:
<img width="468" height="97" alt="image" src="https://github.com/user-attachments/assets/65ca208a-2e52-43db-819d-8b0ecc4359e8" />
<img width="971" height="611" alt="image" src="https://github.com/user-attachments/assets/446ae2d1-a90c-4cd8-9dce-3b8311fb4dec" />

