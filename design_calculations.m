%% HEMS - 4 kW Grid-Connected Solar PV System
% PV array and boost DC-DC converter design calculations
% B.Tech EEE, Anurag University - Renewable Energy Technology (Batch 17)
%
% Run this script in MATLAB to reproduce the design values used in the
% Simulink model. Duty cycles are truncated to 2 decimals and the worst-case
% current is rounded to 2 decimals, matching the hand calculations.

clc; clear;

%% PV module data (200 W module)
Vm = 26.4;      % Module voltage at MPP (V)
Im = 7.58;      % Module current at MPP (A)
Ns = 10;        % Modules in series
Np = 2;         % Parallel strings
Fs = 25e3;      % Switching frequency (Hz)

%% Step 1: PV array at STC and worst condition
Vmp  = Vm * Ns;                 % Array voltage at MPP (V)
Imp  = Im * Np;                 % Array current at MPP (A)
Pmp  = Vmp * Imp;               % Array power at MPP (W)
Rmp  = Vmp / Imp;               % MPP resistance (ohm)

Vmpw = 0.9  * Vmp;              % Voltage at worst condition (V)
Pmpw = 0.05 * Pmp;              % Power at worst condition (W)
Impw = round(Pmpw / Vmpw, 2);   % Current at worst condition (A)
Rmpw = Vmpw / Impw;             % Resistance at worst condition (ohm)

%% Step 2: Load resistance
Ro = 2.5 * Rmpw;                % (ohm)

%% Step 3: Duty cycles (boost converter)
Dmp  = floor((1 - sqrt(Rmp  / Ro)) * 100) / 100;
Dmpw = floor((1 - sqrt(Rmpw / Ro)) * 100) / 100;

%% Step 4: Output voltage and current
Vo  = Vmp  / (1 - Dmp);         % Output voltage at MPP (V)
Io  = Vo   / Ro;                % Output current at MPP (A)
Vow = Vmpw / (1 - Dmpw);        % Output voltage at worst condition (V)
Iow = Vow  / Ro;                % Output current at worst condition (A)

%% Step 5: Ripple
dVi = 0.002 * Vmp;              % Input voltage ripple (V)
dVo = 0.002 * Vo;               % Output voltage ripple (V)
dIo = 0.4   * Iow;              % Inductor current ripple (A)

%% Step 6: Component values
Ri = Ro * (1 - Dmp)^2;                    % Input resistance (ohm)
Ci = (4 * Vmp * Dmp) / (dVi * Ri * Fs);   % Input capacitor (F)
Co = (2 * Vo  * Dmp) / (dVo * Ro * Fs);   % Output capacitor (F)
L  = (Vmpw * Dmpw)   / (2 * dIo * Fs);    % Inductor (H)

%% Results
fprintf('--- PV Array ---\n');
fprintf('Vmp  = %.1f V\n',   Vmp);
fprintf('Imp  = %.2f A\n',   Imp);
fprintf('Pmp  = %.2f W\n',   Pmp);
fprintf('Rmp  = %.2f ohm\n', Rmp);
fprintf('Vmpw = %.1f V,  Pmpw = %.2f W,  Impw = %.2f A,  Rmpw = %.2f ohm\n', ...
        Vmpw, Pmpw, Impw, Rmpw);

fprintf('\n--- Boost Converter ---\n');
fprintf('Ro   = %.2f ohm\n', Ro);
fprintf('Dmp  = %.2f,  Dmpw = %.2f\n', Dmp, Dmpw);
fprintf('Vo   = %.2f V,  Io  = %.3f A\n', Vo, Io);
fprintf('Vow  = %.2f V,  Iow = %.3f A\n', Vow, Iow);
fprintf('Ri   = %.2f ohm\n', Ri);
fprintf('Ci   = %.2f mF\n',  Ci * 1e3);
fprintf('Co   = %.1f uF\n',  Co * 1e6);
fprintf('L    = %.2f mH\n',  L  * 1e3);
