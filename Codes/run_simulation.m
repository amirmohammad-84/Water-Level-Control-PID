clear; clc; close all;
setup_params; % Load parameters and stability analysis

%% --- Task 3: Open-Loop & Standard Responses (Linear) ---
figure('Name', 'Standard Time Responses (Linear)', 'Color', 'w');

% Step Response
subplot(3,1,1);
step(G_plant); grid on; title('Open-Loop Step Response');
step_data = stepinfo(G_plant);

% Impulse Response
subplot(3,1,2);
impulse(G_plant); grid on; title('Open-Loop Impulse Response');

% Ramp Response
subplot(3,1,3);
t_ramp = 0:0.1:50;
lsim(G_plant, t_ramp, t_ramp); grid on; title('Open-Loop Ramp Response');

%% --- Main Non-linear Simulation ---
T_sim = 40; dt = 0.05; t = 0:dt:T_sim;
h = zeros(size(t)); u = zeros(size(t));
e_int = 0; e_prev = 0;

for i = 1:length(t)-1
    error = H_set - h(i);
    u_p = Kp * error;
    u_d = Kd * (error - e_prev) / dt;
    u_raw = u_p + Ki * (e_int + error*dt) + u_d;
    
    u(i) = max(0, min(u_raw, 100)); % Saturation
    if u_raw == u(i), e_int = e_int + error * dt; end % Anti-Windup
    
    [~, sol] = ode45(@(t_temp, h_temp) tank_model(t_temp, h_temp, u(i), A, Cv), ...
                     [t(i) t(i+1)], h(i));
    h(i+1) = sol(end);
    e_prev = error;
end

%% --- Analysis & Visualization ---
info = stepinfo(h, t, H_set);

figure('Color', 'w', 'Name', 'Non-linear System Performance');
subplot(2,1,1);
plot(t, h, 'b', 'LineWidth', 2.5); hold on;
yline(H_set, 'r--', 'Setpoint'); grid on;
title(['Non-linear Response | Settling: ', num2str(info.SettlingTime, '%.2f'), 's']);
ylabel('Level (m)');

subplot(2,1,2);
plot(t, u, 'r', 'LineWidth', 1.5); grid on;
ylabel('Valve (%)'); xlabel('Time (s)');

% Final Report
fprintf('\n--- Final Analysis ---\n');
fprintf('BIBO Stability: System is BIBO stable as it is a first-order stable plant with saturation.\n');
fprintf('Non-linear Effect: Large steps cause "Slew Rate" limiting due to Max_Inflow.\n');
fprintf('Settling Time: %.2f s | Overshoot: %.2f %%\n', info.SettlingTime, info.Overshoot);