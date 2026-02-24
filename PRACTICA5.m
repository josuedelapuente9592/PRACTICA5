
R1 = 1000;     
R2 = 1000;     
R3 = 10000;    
R4 = 15000;    
C1 = 0.1e-6;   
C2 = 0.1e-6;   

G = 1 + (R4/R3); 

num = [G];
den = [(R1*R2*C1*C2), (R1*C1 + R2*C1 + R1*C2*(1-G)), 1];

sys = tf(num, den); 


t = 0:0.0001:0.05;          
u = ones(size(t));          
[y, t] = lsim(sys, u, t);   


plot(t, y, 'LineWidth', 2);
grid on;
title('Respuesta al Escalón Unitario - Sistema Dinámico');
xlabel('Tiempo (s)');
ylabel('Voltaje de Salida Vo (V)');