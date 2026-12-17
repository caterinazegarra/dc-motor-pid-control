%% Control de velocidad de un motor DC con reguladores P, PI y PID
% Requiere: MATLAB + Control System Toolbox
% Objetivo: comparar como cambia la respuesta al escalon al pasar de P a PI y a PID.

clear; clc; close all;

%% 1. Parametros del motor (valores tipicos de un ejemplo clasico de motor DC)
J = 0.01;   % inercia del rotor           [kg*m^2]
b = 0.1;    % friccion viscosa            [N*m*s]
K = 0.01;   % constante del motor         [N*m/A = V*s/rad]
R = 1;      % resistencia del inducido    [ohm]
L = 0.5;    % inductancia del inducido    [H]

%% 2. Modelo: tension de entrada (V) -> velocidad angular (rad/s)
s = tf('s');
G = K / ((J*s + b)*(L*s + R) + K^2);

disp('Funcion de transferencia de la planta G(s):');
G
disp('Polos de la planta:');
disp(pole(G));

%% 3. Reguladores (ajusta estas ganancias y observa el efecto)
Kp = 100;   % ganancia proporcional
Ki = 200;   % ganancia integral
Kd = 10;    % ganancia derivativa

C_P   = pid(Kp, 0,  0);
C_PI  = pid(Kp, Ki, 0);
C_PID = pid(Kp, Ki, Kd);

%% 4. Lazos cerrados con realimentacion unitaria
T_P   = feedback(C_P   * G, 1);
T_PI  = feedback(C_PI  * G, 1);
T_PID = feedback(C_PID * G, 1);

%% 5. Respuesta al escalon (referencia = 1 rad/s)
t = 0:0.001:2;
figure('Name', 'Respuesta al escalon');
step(G, t, 'k--'); hold on;
step(T_P,   t, 'b');
step(T_PI,  t, 'r');
step(T_PID, t, 'g');
yline(1, ':');
grid on;
legend('Lazo abierto', 'P', 'PI', 'PID', 'Referencia', 'Location', 'southeast');
title('Control de velocidad de un motor DC');
xlabel('Tiempo'); ylabel('Velocidad (rad/s)');

% Guarda la figura para el README
saveas(gcf, 'respuesta_escalon.png');

%% 6. Metricas de la respuesta
nombres  = {'P', 'PI', 'PID'};
sistemas = {T_P, T_PI, T_PID};

fprintf('\nRegulador | valor final | sobreoscilacion | t. establecimiento | t. subida\n');
fprintf('----------+-------------+-----------------+--------------------+----------\n');
for k = 1:3
    info = stepinfo(sistemas{k});
    fprintf('%-9s | %11.3f | %13.1f %% | %15.3f s | %7.3f s\n', ...
        nombres{k}, dcgain(sistemas{k}), info.Overshoot, ...
        info.SettlingTime, info.RiseTime);
end