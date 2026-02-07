clear; clc; close all;

%========================================================================
% Manipulador
%========================================================================

% Definição dos elos (DH clássico)
L(1) = Link('d', 0, 'a', 1, 'alpha', 0, 'offset', 0);
L(2) = Link('d', 0, 'a', 0, 'alpha', pi/2, 'offset', pi/2);

% Criação do robô
robot = SerialLink(L, 'name', 'robot');

% Transformação Base -> Frame 0
robot.base = transl(0, 0, 0);

% Transformação Elo 2 -> Efetuador
robot.tool = transl(0, 0, 1);

q = [0 0];

robot.plot(q);
robot.teach(q);


