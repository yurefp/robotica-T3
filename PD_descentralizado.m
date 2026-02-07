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

thetad = [-0.75*cos(pi*t)-0.75;
      -0.75*cos(1.2*pi*t)+3.75];

dthetad = [0.75*pi*sin(pi*t);
       0.75*1.2*pi*sin(1.2*pi*t)];

ddthetad = [0.75*(pi^2)*cos(pi*t);
            0.75*((1.2*pi)^2)*cos(1.2*pi*t)];

%ql = [-0.75*cos(0.5*pi*t)-0.75;
%      -0.75*cos(0.6*pi*t)+3.75];

%dql = [0.75*0.5*pi*sin(0.5*pi*t);
%      0.75*0.6*pi*sin(0.6*pi*t)];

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

Kp_val = [100 0;
          0 100];
Kd_val = [20 0;
          0 20];
Ka = [0 0;
      0 0];

for i = 1:length(t)
    if i == 1
        theta_m(:,1) = theta0;
    end 
    
    M11 = I_l1 + m_l1*l1^2 + m_l2*(a1^2 + l2^2 + 2*m_l2*a1*l2*cos(kr2*theta(2,i))) + I_l2 + I_m1*kr1^2 + m_m2*a1^2 + I_m2;
    M22 = I_l2 + m_l2*l2^2 + I_m2*kr2^2;
    M12 = m_l2*(l2^2 + a1*l2*cos(kr2*theta(2,i))) + I_l2 + kr2*I_m2;
    
    M = [M11 M12; 
         M12 M22];

    Ka = M;

    Kp = M * Kp_val;
    Kd = M * Kd_val;
%-------------------------------------------------------------------------
    DM11 = 2*m_l2*a1*l2*cos(kr2*theta(2,i));
    DM12 = m_l2*(l2^2 + a1*l2*cos(kr2*theta(2,i))) + I_l2 + kr2*I_m2;

    DM = [DM11 DM12;
          DM12 0];

    h = - kr2 * m_l2 * a1 * l2 * sin(kr2*theta(2,i));

    C = [h*dtheta(2,i) h*(dtheta(1,i)+dtheta(2,i));
         h*dtheta(1,i) 0];

    G1 = kr1*(m_l1*l1 + m_l2*a1 + m_m2*a1)*cos(kr1*theta(1,i))*g + kr1*m_l2*l2*cos(kr1*theta(1,i) + kr2*theta(2,i))*g;
    G2 =  kr2 * m_l2 * l2 * cos(kr1*theta(1,i) + kr2*theta(2,i)) * g;

    G = [G1;
         G2];

    d(:,i) = C*dtheta(:,i) + G;
 %-------------------------------------------------------------------------        
    % Controle
    e(:,i) = thetad(:,i) - theta(:,i);
    de(:,i) = dthetad(:,i) - dtheta(:,i);
    
    tau = Kp * e(:,i) + Kd * de(:,i) + Ka * ddthetad(:,i);
    
    if i < length(t)
        ddtheta(:,i) = pinv(M) * (tau);
        
        dtheta(:,i+1) = dtheta(:,i) +  ddtheta(:,i) * dt;
        theta(:,i+1) = theta(:,i) + dtheta(:,i+1) * dt;
    end
end

% CORREÇÃO NA PLOTAGEM
figure;
%subplot(4,1,1);
plot(t, e, 'LineWidth', 1.5);
grid on; ylabel('Radiano (rad)'); xlabel('Tempo (s)');
legend('$\theta_1$', '$\theta_2$', 'interpreter', 'latex');

%subplot(4,1,2);
%plot(t, thetad, 'LineWidth', 1.5);
%grid on; ylabel('dtheta (rad/s)');

%subplot(4,1,3);
%plot(t, e', 'LineWidth', 1.5);
%grid on; ylabel('Erro (rad)');
%legend('Erro 1', 'Erro 2');

%subplot(4,1,4);
%plot(t, d', 'LineWidth', 1.5);
%grid on; ylabel('disturbio');
%legend('d1', 'd2');