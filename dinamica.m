clear; clc; close all;

%========================================================================
% Manipulador
%========================================================================
a1 = 1;
a2 = 1;
l1 = 0.5;
l2 = 0.5;
m_l1 = 50;
m_l2 = 50;
I_l1 = 10;
I_l2 = 10;
kr1 = 100;
kr2 = 100;
kr = [kr1 0;
      0 kr2];
m_m1 = 5;
m_m2 = 5;
I_m1 = 0.01;
I_m2 = 0.01;
g = 9.8;

%========================================================================
% Trajetoria
%========================================================================
tf = 10;
pps = 200;
t = linspace(0, tf, tf*pps);

%thetad = [-0.75*cos(pi*t)-0.75;
%      -0.75*cos(1.2*pi*t)+3.75];

%dthetad = [0.75*pi*sin(pi*t);
%       0.75*1.2*pi*sin(1.2*pi*t)];

%ddthetad = [0.75*(pi^2)*cos(pi*t);
%            0.75*((1.2*pi)^2)*cos(1.2*pi*t)];

thetad = [-0.75*cos(0.5*pi*t)-0.75;
          -0.75*cos(0.6*pi*t)+3.75];

dthetad = [0.75*0.5*pi*sin(0.5*pi*t);
           0.75*0.6*pi*sin(0.6*pi*t)];

ddthetad = [0.75*((0.5*pi)^2)*cos(0.5*pi*t);
            0.75*((0.6*pi)^2)*cos(0.6*pi*t)];

%========================================================================
% Controlador
%========================================================================
theta0 = [0; 0];
theta = zeros(length(theta0), length(t));
dtheta = zeros(length(theta0), length(t));
ddtheta = zeros(length(theta0), length(t));
e = zeros(length(theta0), length(t));
de = zeros(length(theta0), length(t));
d = zeros(length(theta0), length(t));
dt = t(2) - t(1);

Kp = 100;
Kd = 20;


% ... (mantenha as definições iniciais)

for i = 1:length(t)
    if i == 1
        theta_m(:,1) = theta0;
    end 
         
    % Controle
    e(:,i) = thetad(:,i) - theta(:,i);
    de(:,i) = dthetad(:,i) - dtheta(:,i);
    
    u = Kp * e(:,i) + Kd * de(:,i) + ddthetad(:,i);
    
    if i < length(t)
        ddtheta(:,i) = u;
        
        dtheta(:,i+1) = dtheta(:,i) +  ddtheta(:,i) * dt;
        theta(:,i+1) = theta(:,i) + dtheta(:,i+1) * dt;
    end
end

% CORREÇÃO NA PLOTAGEM
figure('Position', [100, 100, 800, 400]);
%subplot(4,1,1);
plot(t, theta, 'LineWidth', 1.5);
grid on; ylabel('Radiano (rad)'); xlabel('Tempo (s)');
legend('$\theta_1$', '$\theta_2$', 'interpreter', 'latex');

%figure;
%subplot(3,1,1);
%plot(t, theta, 'LineWidth', 1.5); % Transposta para plotar as 2 colunas vs tempo
%grid on; ylabel('theta (rad)');
%legend('Junta 1', 'Junta 2');

%subplot(3,1,2);
%plot(t, thetad, 'LineWidth', 1.5);
%grid on; ylabel('theta_d (rad)');

%subplot(3,1,3);
%plot(t, e, 'LineWidth', 1.5);
%grid on; ylabel('Erro (rad)');
%legend('Erro 1', 'Erro 2');
