clc; clear all; close all;
Ap = 20; % Passband Peak Gain 
Q = 22; %Quality Factor
Cf = 280; % Center Frequency 280 Hz 
w0 = 2*pi*Cf; % Hz to R/s
Bw = Q*w0;
num = [Ap*w0/Q 0];
den = [1 w0/Q w0^2];
H = tf([num],[den])
%Bode plot of theoretical filter tf 
%bode(H);
%grid on;
%title('Bode Plot of Theoretical BandPass Filter');
% Calculation for Second Order Resonant Bandpass filter
c1 = 0.1e-6;
c2 = c1;
%calculate the ohmic value for R3
r3 = ((w0/Q)*(c1*c2)/(c1+c2))^-1;
%calculate the resistor r1
r1 = ((Ap*w0/Q)*c1)^-1;
%calculate the value for r3
req = (w0^2 *r3 *c1 *c2)^-1;
r2 = ((1-(req/r1))/req)^-1;
%Set up of tf with calculated r and c values
num2 = [-1/(r1*c1) 0];
den2 = [1 (c1+c2)/(r3*c1*c2) 1/(req*r3*c1*c2)];
h = tf([num2],[den2]);
%Bode plot of filter tf with calculated r and c values 
bode(h);
%grid on;
title('Bode Plot of 2nd Order Bandpass Filter');
%ltiview
%step response of calculated filter 
step(H);
grid on;
title('Theoretical Step Response of 2nd Order Bandpass');
xlabel('Time (s)');
ylabel('Amplitude');
%% 65 Gain 
clc; clear all; close all;
Ap = 60; % Passband Peak Gain 
Q = 8; %Quality Factor
Cf = 700; % Center Frequency 280 Hz 
w0 = 2*pi*Cf; % Hz to R/s
Bw = w0/Q;
num = [Ap*w0/Q 0];
den = [1 w0/Q w0^2];
H = tf([num],[den])
%Bode plot of theoretical filter tf 
%bode(H);
%grid on;
%title('Bode Plot of Theoretical BandPass Filter');
% Calculation for Second Order Resonant Bandpass filter
c1 = 0.1e-6;
c2 = c1;
%calculate the ohmic value for R3
r3 = ((w0/Q)*(c1*c2)/(c1+c2))^-1;
%calculate the resistor r1
r1 = ((Ap*w0/Q)*c1)^-1;
%calculate the value for r3
req = (w0^2 *r3 *c1 *c2)^-1;
r2 = ((1-(req/r1))/req)^-1;
%Set up of tf with calculated r and c values
num2 = [-1/(r1*c1) 0];
den2 = [1 (c1+c2)/(r3*c1*c2) 1/(req*r3*c1*c2)];
h = tf([num2],[den2]);
%Bode plot of filter tf with calculated r and c values 
bode(h);
%grid on;
title('Bode Plot of 2nd Order Bandpass Filter');
%ltiview
%step response of calculated filter 
step(H);
grid on;
title('Theoretical Step Response of 2nd Order Bandpass');
xlabel('Time (s)');
ylabel('Amplitude');
%% 42 Gain
clc; clear all; close all;
Ap = 42; % Passband Peak Gain 
Q = 20; %Quality Factor
Cf = 700; % Center Frequency 280 Hz 
w0 = 2*pi*Cf; % Hz to R/s
Bw = Q*w0;
num = [Ap*w0/Q 0];
den = [1 w0/Q w0^2];
H = tf([num],[den])
%Bode plot of theoretical filter tf 
%bode(H);
%grid on;
%title('Bode Plot of Theoretical BandPass Filter');
% Calculation for Second Order Resonant Bandpass filter
c1 = 0.1e-6;
c2 = c1;
%calculate the ohmic value for R3
r3 = ((w0/Q)*(c1*c2)/(c1+c2))^-1;
%calculate the resistor r1
r1 = ((Ap*w0/Q)*c1)^-1;
%calculate the value for r3
req = (w0^2 *r3 *c1 *c2)^-1;
r2 = ((1-(req/r1))/req)^-1;
%Set up of tf with calculated r and c values
num2 = [-1/(r1*c1) 0];
den2 = [1 (c1+c2)/(r3*c1*c2) 1/(req*r3*c1*c2)];
h = tf([num2],[den2]);
%Bode plot of filter tf with calculated r and c values 
bode(h);
%grid on;
title('Bode Plot of 2nd Order Bandpass Filter');
%ltiview
%step response of calculated filter 
step(H);
grid on;
title('Theoretical Step Response of 2nd Order Bandpass');
xlabel('Time (s)');
ylabel('Amplitude');
%% 76 gain
clc; clear all; close all;
Ap = 70; % Passband Peak Gain 
Q = 20; %Quality Factor
Cf = 700; % Center Frequency 280 Hz 
w0 = 2*pi*Cf; % Hz to R/s
Bw = Q*w0;
num = [Ap*w0/Q 0];
den = [1 w0/Q w0^2];
H = tf([num],[den])
%Bode plot of theoretical filter tf 
%bode(H);
%grid on;
%title('Bode Plot of Theoretical BandPass Filter');
% Calculation for Second Order Resonant Bandpass filter
c1 = 0.1e-6;
c2 = c1;
%calculate the ohmic value for R3
r3 = ((w0/Q)*(c1*c2)/(c1+c2))^-1;
%calculate the resistor r1
r1 = ((Ap*w0/Q)*c1)^-1;
%calculate the value for r3
req = (w0^2 *r3 *c1 *c2)^-1;
r2 = ((1-(req/r1))/req)^-1;
%Set up of tf with calculated r and c values
num2 = [-1/(r1*c1) 0];
den2 = [1 (c1+c2)/(r3*c1*c2) 1/(req*r3*c1*c2)];
h = tf([num2],[den2]);
%Bode plot of filter tf with calculated r and c values 
bode(h);
%grid on;
title('Bode Plot of 2nd Order Bandpass Filter');
%ltiview
%step response of calculated filter 
step(H);
grid on;
title('Theoretical Step Response of 2nd Order Bandpass');
xlabel('Time (s)');
ylabel('Amplitude');