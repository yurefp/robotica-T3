clear; clc; close all;

%========================================================================
% Trajetoria
%========================================================================

tf = 5;
pps = 200;
t = linspace(0, tf, tf*pps);

%ql = [-0.75*cos(pi*t)-0.75;
%      -0.75*cos(1.2*pi*t)+3.75];

%dql = [0.75*pi*sin(pi*t);
%       0.75*1.2*pi*sin(1.2*pi*t)];

%ddql = [0.75*(pi^2)*cos(pi*t);
%        0.75*((1.2*pi)^2)*cos(1.2*pi*t)];

ql = [-0.75*cos(0.5*pi*t)-0.75;
      -0.75*cos(0.6*pi*t)+3.75];

dql = [0.75*0.5*pi*sin(0.5*pi*t);
      0.75*0.6*pi*sin(0.6*pi*t)];


figure('Position', [100, 100, 800, 400]);
plot(t, dql, 'LineWidth', 1.5);
grid on;
ylabel('Velocidade das Juntas (rad/s)');
xlabel('Tempo (s)');
legend('$\theta_1$', '$\theta_2$', 'interpreter', 'latex');
