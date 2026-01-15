% Code to plot simulation results from IPMSMTorqueBasedLoad
%% Plot Description:
%
% The plot shows the requested and measured torque for the
% test, as well as the rotor speed in the electric drive.

% Copyright 2017-2023 The MathWorks, Inc.

% Generate simulation results if they don't exist
if ~exist('simlog_IPMSMTorqueBasedLoad', 'var')
    sim('IPMSMTorqueBasedLoad')
end

% Reuse figure if it exists, else create new figure
if ~exist('h1_IPMSMTorqueBasedLoad', 'var') || ...
        ~isgraphics(h1_IPMSMTorqueBasedLoad, 'figure')
    h1_IPMSMTorqueBasedLoad = figure('Name', 'IPMSMTorqueBasedLoad');
end
figure(h1_IPMSMTorqueBasedLoad)
clf(h1_IPMSMTorqueBasedLoad)

temp_colororder = get(gca,'defaultAxesColorOrder');

% Get simulation results
simlog_t = simlog_IPMSMTorqueBasedLoad.Sensing_w_a.Motion_Sensor.W.series.time;
simlog_rpmMot = simlog_IPMSMTorqueBasedLoad.Sensing_w_a.Motion_Sensor.W.series.values('rpm');
simlog_trq_ref = logsout_IPMSMTorqueBasedLoad.get('torque_ref');
simlog_trq_meas = logsout_IPMSMTorqueBasedLoad.get('torque_meas');
simlog_trq_estim = logsout_IPMSMTorqueBasedLoad.get('torque_estim');

% Plot results
simlog_handles(1) = subplot(2, 1, 1);
plot(simlog_trq_meas.Values.Time, simlog_trq_meas.Values.Data, 'LineWidth', 1)
hold on
plot(simlog_trq_estim.Values.Time, simlog_trq_estim.Values.Data, 'LineWidth', 1)
plot(simlog_trq_ref.Values.Time, simlog_trq_ref.Values.Data, 'LineWidth', 1)
hold off
grid on
title('Motor Torque')
ylabel('Torque (Nm)')
legend({'Measured','Estimated','Reference'},'Location','Best');

simlog_handles(2) = subplot(2, 1, 2);
plot(simlog_t, simlog_rpmMot)
grid on
title('Rotor Speed')
ylabel('Speed (rpm)')
xlabel('Time (s)')

linkaxes(simlog_handles, 'x')

