% problem1.m
clear; clc; close all;

% 1. 仿真设置
tspan = [0, 10];      % 仿真时间 10秒
z0 = [0; 0; 0; 0];    % 初始条件 [x1, v1, x2, v2]

% 2. 调用求解器
options = odeset('RelTol', 1e-6, 'AbsTol', 1e-6);
[t, z] = ode45(@rhs, tspan, z0, options);

% 3. 绘图结果
figure;

% 位移对比图
subplot(2,1,1);
plot(t, z(:,1), 'b-', 'LineWidth', 1.5); hold on;
plot(t, z(:,3), 'r--', 'LineWidth', 1.5);
title('Position Response (位移响应)');
legend('Box x_1', 'Object x_2');
xlabel('Time (s)'); ylabel('Position (m)');
grid on;

% 速度对比图
subplot(2,1,2);
plot(t, z(:,2), 'b-', 'LineWidth', 1.5); hold on;
plot(t, z(:,4), 'r--', 'LineWidth', 1.5);
title('Velocity Response (速度响应)');
legend('Box v_1', 'Object v_2');
xlabel('Time (s)'); ylabel('Velocity (m/s)');
grid on;