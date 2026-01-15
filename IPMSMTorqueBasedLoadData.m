%% Parameters for IPMSM Torque-Based Load Control Example

% This example shows how to control the torque in an interior permanent
% magnet synchronous motor (IPMSM) based drive. A high-voltage battery
% feeds the IPMSM through a controlled three-phase inverter. A ramp of
% torque request is provided to the motor controller. The load torque is
% quadratically dependent on the rotor speed. The Control subsystem uses 
% an open-loop approach to control the IPMSM torque and a closed-loop 
% approach to control the current. At each sample instant, the torque 
% request is converted to relevant current references. The current control 
% is PI-based and uses a sample rate that is faster than the rate that is 
% used for torque control. The task scheduling is designed in 
% Stateflow(R). The Scopes subsystem contains scopes that allow you to 
% see the simulation results.

% Copyright 2017-2023 The MathWorks, Inc.

%% Machine Parameters
Pmax = 35000;      % Maximum power                      [W]
Tmax = 205;        % Maximum torque                     [N*m]
Ld   = 0.00018858; % Stator d-axis inductance           [H]
Lq   = 0.00029758; % Stator q-axis inductance           [H]
L0   = 0.00012184; % Stator zero-sequence inductance    [H]
Rs   = 0.01437;    % Stator resistance per phase        [Ohm]
psim = 0.036;    % Permanent magnet flux linkage      [Wb]
p    = 10;         % Number of pole pairs
Jm   = 0.00989;    % Rotor inertia                      [Kg*m^2]
tref = 100;        % Reference torque                   [Nm]

%% High-Voltage System Parameters
Cdc  = 75;      % DC-link capacitor [uF]
Vnom = 588;        % Nominal DC voltage[V] 
V1   = 290;        % Voltage V1(< Vnom)[V]

%% Control Parameters
Ts   = 5e-6;       % Fundamental sample time               [s]
fsw  = 10e3;       % PMSM drive switching frequency        [Hz]
Tsi  = 1e-4;       % Sample time for current control loops [s]

Kp_id = 0.8779;     % Proportional gain id controller
Ki_id = 710.3004;   % Integrator gain id controller
Kp_iq = 1.0744;     % Proportional gain iq controller
Ki_iq = 1.0615e+03; % Integrator gain iq controller
%% Zero-Cancellation Transfer Functions
numd_id = Tsi/(Kp_id/Ki_id);
dend_id = [1 (Tsi-(Kp_id/Ki_id))/(Kp_id/Ki_id)];
numd_iq = Tsi/(Kp_iq/Ki_iq);
dend_iq = [1 (Tsi-(Kp_iq/Ki_iq))/(Kp_iq/Ki_iq)];

%% Current references
load IPMSM35kWCurrentReferences;
