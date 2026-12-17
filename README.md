# dc-motor-pid-control
Proyecto de control en MATLAB: modelado de un motor DC y comparación de reguladores P, PI y PID mediante la respuesta al escalón.

Qué hace:
- Define el modelo del motor (tensión de entrada → velocidad angular) como función de transferencia. 
- Diseña tres reguladores (P, PI y PID) con realimentación unitaria.
- Compara la respuesta al escalón y calcula sobreoscilación, tiempo de establecimiento, tiempo de subida y valor final.

Modelo: 
Con inercia J , fricción viscosa b , constante del motor K , resistencia R e inductancia L : 
G(s) = K / ((J·s + b)(L·s + R) + K²)

Parámetros usados : J = 0.01 , b = 0.1 , K = 0.01 , R = 1 , L = 0.5 . 

Cómo ejecutarlo: 
1. Abre MATLAB (se necesita Control System Toolbox ). 
2. Ejecuta motor_dc_pid.m . 
3. Se genera la gráfica respuesta_escalon.png y una tabla con las métricas en la ventana de comandos.
 
Resultados:

Respuesta al escalón 

Regulador            Valor final          Sobreoscilación       T. establecimiento     T. subida                             
P                      0.909                  24.9 %                  0.567 s            0.099 s

PI                     1.000                  30.5 %                  0.774 s            0.099 s

PID                    1.000                   1.0 %                  0.257 s            0.132 s

(Ganancias usadas: Kp = 100 , Ki = 200 , Kd = 10 .)

Conclusiones: 
El regulador P deja un error en régimen permanente: la velocidad no alcanza la referencia. La acción integral (PI) elimina ese error, pero aumenta la sobreoscilación. La acción derivativa (PID) reduce la sobreoscilación y acelera el establecimiento. Un derivativo ideal amplifica el ruido; en la práctica se usa con un filtro.
