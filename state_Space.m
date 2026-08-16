%% Ayberk Tuncel - TEI Control Systems Directorate Internship Capstone Project
% 1. Aircraft Physical Model (Transfer Function to State-Space)
num = [1.151 0.1774];
den = [1 0.739 0.921];
sys_tf = tf(num, den);
sys_ss = ss(sys_tf);
A = sys_ss.A; B = sys_ss.B; C = sys_ss.C; D = sys_ss.D;

% 2. Bryson's Rule for Q and R Matrices
max_pitch_error = 0.0174;
max_elevator_angle = 1;
max_pitch_rate = 0.1;

Q = [1/(max_pitch_error^2) 0;
0 1/(max_pitch_rate^2)];
% R: Physical actuator constraint
R = 1/(max_elevator_angle^2);

% 3. Augmented LQI Formulation (zero steady-state error)
% Matrices adapted for 2-state system
A_aug = [A, zeros(2,1);
-C, 0];
B_aug = [B; 0];
R_aug = R;

% --- GAIN SCHEDULING (SMART MATRIX) CONFIGURATION ---

% 1. Normal Mode
% LQI augmentation results in a 3x3 Q_norm matrix
Q_norm = [Q, zeros(2,1); zeros(1,2), 1/(0.005^2)];
K_aug_norm = lqr(A_aug, B_aug, Q_norm, R_aug);
% Note: K_x is a 2-element vector; K_i is the 3rd element
K_x_norm = K_aug_norm(1:2);
K_i_norm = -K_aug_norm(3);
% 2. Turbulence Rejection Mode
Q_agr = [Q, zeros(2,1); zeros(1,2), 1/(0.001^2)];
K_aug_agr = lqr(A_aug, B_aug, Q_agr, R_aug);
K_x_gs = K_aug_agr(1:2);
K_i_gs = -K_aug_agr(3);

% --- 5. CONVENTIONAL PIDF CONTROLLER COEFFICIENTS (ANALYTICAL) ---
opts = pidtuneOptions('PhaseMargin', 88);
% Forced bandwidth to 15 rad/s to reject turbulence (2 rad/s)

C_pid = pidtune(sys_tf, 'PIDF', 15, opts);
Kp_val = C_pid.Kp;
Ki_val = C_pid.Ki;
Kd_val = C_pid.Kd;
N_val = 1 / C_pid.Tf;
disp('Kp:'); disp(Kp_val);
disp('Ki:'); disp(Ki_val);
disp('Kd:'); disp(Kd_val);
disp('Filter (N):'); disp(N_val);

% --- 6. Root Locus Analysis ---
figure;
rlocus(sys_tf);
grid on;
title('Open-Loop Root Locus of the Aircraft Plant');