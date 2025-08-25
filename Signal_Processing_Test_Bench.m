%Code development 
clear; clc; close all;

Fs = 360e6;                % Sampling frequency
L  = 128;                  % Pattern length
n  = 0:L-1;                % Sample index

% --- Basic square-wave-like patterns as 1xL vectors (no toeplitz) ---
a = mod(1:L,2);            % starts with 1: 1 0 1 0 ...
b = mod(0:L-1,2);          % starts with 0: 0 1 0 1 ...

% Build composite sequences (your c/d/e/f constructions)
c = zeros(1,L);
c(1,1:32)    = a(1,1:32);
c(1,49:80)   = b(1,49:80);
c(1,97:128)  = a(1,97:128);
[c_s,c_f]    = largest_alternating_run(c);
c_contiguous = c(c_s:c_f);

d = zeros(1,L);
d(1,1:32)    = b(1,1:32);
d(1,49:80)   = a(1,49:80);
d(1,97:128)  = b(1,97:128);
[d_s,d_f]    = largest_alternating_run(d);
d_contiguous = d(d_s:d_f);

e = zeros(1,L);
e(1,1:40)    = a(1,1:40);
e(1,49:90)   = b(1,49:90);
e(1,97:128)  = a(1,97:128);
[e_s,e_f]    = largest_alternating_run(e);
e_contiguous = e(e_s:e_f);

f = zeros(1,L);
f(1,1:40)    = b(1,1:40);
f(1,49:90)   = b(1,49:90);
f(1,97:128)  = b(1,97:128);
[f_s,f_f]    = largest_alternating_run(f);
f_contiguous = f(f_s:f_f);

% --- FFT helpers ---
toSpec = @(x) fftshift(abs(fft(double(x), L)));  % magnitude, centered
Fa  = toSpec(a);
Fb  = toSpec(b);
Fc  = toSpec(c);
Fd  = toSpec(d);
Fe  = toSpec(e);
Ff  = toSpec(f);

% Frequency axis for plotting (normalized or in Hz)
faxis = (-L/2:L/2-1)*(Fs/L);

% --- Plots ---
figure('Name','Time-domain patterns');
subplot(4,1,1); stem(n,a,'filled');    title('a (1,0,1,0,...)');    xlim([0 L-1]); grid on;
subplot(4,1,2); stem(n,d,'filled');    title('d');                  xlim([0 L-1]); grid on;
subplot(4,1,3); stem(n,e,'filled');    title('e');                  xlim([0 L-1]); grid on;
subplot(4,1,4); stem(n,f,'filled');    title('f');                  xlim([0 L-1]); grid on;

figure('Name','Magnitude spectra (|FFT|, fftshifted)');
subplot(4,1,1); plot(faxis,Fa); title('|FFT(a)|'); grid on; xlim([min(faxis) max(faxis)]);
subplot(4,1,2); plot(faxis,Fd); title('|FFT(d)|'); grid on; xlim([min(faxis) max(faxis)]);
subplot(4,1,3); plot(faxis,Fe); title('|FFT(e)|'); grid on; xlim([min(faxis) max(faxis)]);
subplot(4,1,4); plot(faxis,Ff); title('|FFT(f)|'); grid on; xlim([min(faxis) max(faxis)]);

% --- Longest alternating-run finder (inclusive indices) ---
function [startIdx,endIdx] = largest_alternating_run(x)
    y = numel(x);
    if y < 2
        startIdx = 1; endIdx = y; return;
    end
    bestLen = 1; bestStart = 1; bestEnd = 1;
    runStart = 1;
    % an alternating run is defined by x(k) ~= x(k+1)
    for k = 1:y-1
        if x(k) ~= x(k+1)
            % continue the run
        else
            % run ends at k
            runLen = k - runStart + 1;
            if runLen > bestLen
                bestLen = runLen; bestStart = runStart; bestEnd = k;
            end
            runStart = k+1;
        end
    end
    % close out the final run
    runLen = y - runStart + 1;
    if runLen > bestLen
        bestLen = runLen; bestStart = runStart; bestEnd = y;
    end
    startIdx = bestStart; endIdx = bestEnd;
end
