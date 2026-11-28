%% MODELOS Y SIMULACIÓN - LABORATORIO 1
% Autores: Elías Zúñiga y Benjamín Sandoval

%% COMPLEMENTOS REQUERIDOS
% Control System Toolbox
% DSP System Toolbox
% Model Predictive Control Toolbox
% Signal Processing Toolbox

%% Pregunta 1: Subsistema de Inyección y Alivio de Presión
% Análisis de Respuesta Transitoria: RENC, RESC y Respuesta Total

clear;
clc;
close all;

%% 1. Definición del Sistema en Espacio de Estados (ss)
% Ecuación diferencial normalizada: y'' + 2y' + 5y = 10u(t)
A = [0, 1; -5, -2];
B = [0; 10];
C = [1, 0];
D = 0;

sys = ss(A, B, C, D);

% Condiciones iniciales: y(0) = -2, y'(0) = 4
x0 = [-2; 4];

% Vector de tiempo para la simulación (0 a 8 segundos)
t = 0:0.01:8;

%% 2. Simulaciones Numéricas en MATLAB
% Respuesta de Entrada Cero (RENC) mediante initial
y_renc_num = initial(sys, x0, t);

% Respuesta de Estado Cero (RESC) ante escalón unitario mediante step
y_resc_num = step(sys, t);

% Respuesta Total Numérica (Principio de Superposición)
y_total_num = y_renc_num + y_resc_num;

%% 3. Evaluación de las Curvas Teóricas (Ecuaciones a mano)
y_renc_teo  = -2 * exp(-t) .* cos(2*t) + exp(-t) .* sin(2*t);
y_resc_teo  = 2 - 2 * exp(-t) .* cos(2*t) - exp(-t) .* sin(2*t);
y_total_teo = 2 - 4 * exp(-t) .* cos(2*t);

%% 4. Gráficos Comparativos (Numérico vs. Teórico)
figure('Name', 'Pregunta 1: Comparación Analítica vs. Numérica', 'Color', 'w', 'Position', [100, 100, 800, 750]);

% --- Gráfico 1: RENC ---
subplot(3, 1, 1);
plot(t, y_renc_num, 'b-', 'LineWidth', 2); hold on;
plot(t, y_renc_teo, 'r--', 'LineWidth', 1.5);
grid on;
title('Respuesta de Entrada Cero (RENC)');
xlabel('Tiempo [s]');
ylabel('Desviación angular y_{renc}(t)');
legend('Numérica (MATLAB - initial)', 'Teórica (Analítica)', 'Location', 'northeast');

% --- Gráfico 2: RESC ---
subplot(3, 1, 2);
plot(t, y_resc_num, 'b-', 'LineWidth', 2); hold on;
plot(t, y_resc_teo, 'r--', 'LineWidth', 1.5);
grid on;
title('Respuesta de Estado Cero (RESC) ante Escalón Unitario');
xlabel('Tiempo [s]');
ylabel('Desviación angular y_{resc}(t)');
legend('Numérica (MATLAB - step)', 'Teórica (Analítica)', 'Location', 'southeast');

% --- Gráfico 3: Respuesta Total ---
subplot(3, 1, 3);
plot(t, y_total_num, 'k-', 'LineWidth', 2); hold on;
plot(t, y_total_teo, 'g--', 'LineWidth', 1.5);
grid on;
title('Respuesta Total del Actuador: y(t) = y_{renc}(t) + y_{resc}(t)');
xlabel('Tiempo [s]');
ylabel('Desviación angular y(t)');
legend('Numérica (MATLAB)', 'Teórica (Analítica)', 'Location', 'southeast');

%% 5. Verificación rápida de polos en consola
disp('Polos del sistema calculados por MATLAB:');
disp(pole(sys));