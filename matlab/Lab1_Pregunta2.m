%% Laboratorio de Modelos y Simulacion
% Pregunta 2: Modelo de estados en estanques clarificadores

clear;
clc;
close all;

%% 1. Parametros fisicos del sistema

A1 = 2;
A2 = 1;

R12 = 2;
Rs1 = 2;
Rs2 = 2;

%% 2. Matrices del espacio de estados

A = [
    -(1/(A1*Rs1) + 1/(A1*R12)), 1/(A1*R12);
    1/(A2*R12), -(1/(A2*R12) + 1/(A2*Rs2))
    ];

B = [1/A1; 0];

C = eye(2);

D = zeros(2,1);

%% 3. Construccion del sistema

sys = ss(A,B,C,D);

%% 4. Parametros de simulacion

t = (0:0.01:25)';

x0 = [0; 0];

%% 5. Respuesta al escalon unitario

[y_step, t_step] = step(sys, t);

figure;

plot(t_step, y_step(:,1), 'b', 'LineWidth', 1.5);
hold on;

plot(t_step, y_step(:,2), 'r', 'LineWidth', 1.5);

grid on;

xlabel('Tiempo [s]');
ylabel('Altura del agua [m]');
title('Respuesta al escalon unitario');

legend('Estanque 1', 'Estanque 2', ...
    'Location', 'best');

hold off;

%% 6. Respuesta al impulso unitario

[y_impulse, t_impulse] = impulse(sys, t);

figure;

plot(t_impulse, y_impulse(:,1), 'b', ...
    'LineWidth', 1.5);

hold on;

plot(t_impulse, y_impulse(:,2), 'r', ...
    'LineWidth', 1.5);

grid on;

xlabel('Tiempo [s]');
ylabel('Altura del agua [m]');
title('Respuesta al impulso unitario');

legend('Estanque 1', 'Estanque 2', ...
    'Location', 'best');

hold off;

%% 7. Respuesta ante una entrada variable

% Definicion de la entrada

u = 2*sin(0.4*t) + 2.5;

% Simulacion del sistema

[y_variable, t_variable] = lsim(sys, u, t, x0);

% Graficos

figure;

subplot(2,1,1);

plot(t, u, 'k', 'LineWidth', 1.5);

grid on;

xlabel('Tiempo [s]');
ylabel('Caudal [m^3/s]');
title('Caudal de entrada variable');

subplot(2,1,2);

plot(t_variable, y_variable(:,1), 'b', ...
    'LineWidth', 1.5);

hold on;

plot(t_variable, y_variable(:,2), 'r', ...
    'LineWidth', 1.5);

grid on;

xlabel('Tiempo [s]');
ylabel('Altura del agua [m]');
title('Respuesta de los estanques');

legend('Estanque 1', 'Estanque 2', ...
    'Location', 'best');

hold off;