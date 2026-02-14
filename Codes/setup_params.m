% Project Parameter Initialization and PID Tuning
A = 100;           % Tank surface area (m^2)
Cv = 2.5;          % Discharge coefficient
H_set = 5;         % Target Water Level (m)

% --- Linearization & System Structure (Task 3) ---
% G(s) = 1 / (A*s + K_lin)
K_lin = Cv / (2 * sqrt(H_set));
s = tf('s');
G_plant = 1 / (A*s + K_lin);

% System Info
sys_order = order(G_plant);
sys_type = 0; % No poles at origin for this plant
fprintf('System Order: %d | System Type: %d\n', sys_order, sys_type);

% --- Controller Tuning ---
opts = pidtuneOptions('PhaseMargin', 51, 'DesignFocus', 'reference-tracking');
C_pid = pidtune(G_plant, 'pid', 1.45, opts); 
Kp = C_pid.Kp; Ki = C_pid.Ki; Kd = C_pid.Kd;

% --- Closed-Loop System ---
L = C_pid * G_plant;      % Open-loop transfer function
T = feedback(L, 1);       % Closed-loop transfer function

% --- Stability Analysis (Task 1 & 2) ---
% 1. Bode & Nyquist
figure('Name', 'Frequency Domain Analysis', 'Color', 'w');
subplot(1,2,1); margin(L); grid on; % Bode with Stability Margins
subplot(1,2,2); nyquist(L); grid on; % Nyquist Diagram

% 2. Pole-Zero Map
figure('Name', 'Pole-Zero Map', 'Color', 'w');
pzmap(T); grid on;
title('Closed-Loop Pole-Zero Map');

% 3. Routh-Hurwitz Stability
% Characteristic Equation: 1 + L(s) = 0
[num, den] = tfdata(T, 'v');
fprintf('\n--- Routh-Hurwitz Analysis ---\n');
disp('Characteristic Equation Coefficients:');
disp(den);
% For a 2nd order system (as a result of PID + 1st order plant): 
% s^2 terms must all be positive for stability.
if all(den > 0)
    fprintf('System is stable per Routh-Hurwitz (All coefficients > 0 for 2nd order).\n');
else
    fprintf('System is potentially UNSTABLE per Routh-Hurwitz.\n');
end