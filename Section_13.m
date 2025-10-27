clc

% Define the plant transfer function
numerator = [200];
denominator = [0.0001,0.011,0.24,10.4,0];
G_plant = tf(numerator, denominator);

% Define the Lead-Lag controller transfer function
s = tf('s');
C = (0.18758*((s+4)*(s+6)))/((s+5)*(s+4.9));
Closed_L = (C*G_plant)/(1+C*G_plant);
info = stepinfo(Closed_L);

rise_time = info.RiseTime;
T_sample = 0.1*rise_time;

% ZOH Approx
s=tf('s');
G_zoh = 1/(1+0.5*T_sample*s);
Plant_N = G_zoh*G_plant;

% New Lead-Lag Design
C_zoh = (0.2205*(s+2)*(s+5))/((s+3)*(s+4.9));
CL = (C_zoh*Plant_N)/(1+C_zoh*Plant_N);
info = stepinfo(Closed_L);
rise_time = info.RiseTime
Overshoot = info.Overshoot
settle_time = info.SettlingTime
% Discretesation

C_d = c2d(C_zoh,T_sample,'tustin')
Plant_d = c2d(G_zoh*G_plant,T_sample,'tustin');
Closed_L2 = feedback(Plant_d*C_d,1);

figure;
step(Closed_L)
hold on
step(Closed_L2)
legend('Analog','Digital')