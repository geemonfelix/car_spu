% --- 1. Setup the Simulation Environment ---
close all; % Close any existing figures
clear;     % Clear the workspace

% Create a figure for our animation
figure('Name', 'Automotive Radar Simulation', 'Position', [100, 100, 1000, 800]);
axis([-50 200 -100 100]); % Set plot limits [xmin xmax ymin ymax]
hold on;
grid on;
xlabel('X Position (m)');
ylabel('Y Position (m)');
title('Multi-Radar Simulation');

% --- Define the Ego-Vehicle (our car) ---
car_width = 2;
car_length = 4;
% Position is [x, y, width, height], with x,y being the bottom-left corner
car_position = [-car_length/2, -car_width/2, car_length, car_width]; 
rectangle('Position', car_position, 'FaceColor', [0 0.4470 0.7410], 'EdgeColor', 'k');

% --- Define the Radar Sensors ---
% We'll define them by their position on the car, angle, range, and Field of View (FOV)
radars(1) = struct('Name', 'LRR', 'Position', [car_length/2, 0], 'Angle', 0, 'RangeMax', 180, 'FOV', 15);
radars(2) = struct('Name', 'MRR_L', 'Position', [car_length/2, car_width/2], 'Angle', 45, 'RangeMax', 60, 'FOV', 45);
radars(3) = struct('Name', 'MRR_R', 'Position', [car_length/2, -car_width/2], 'Angle', -45, 'RangeMax', 60, 'FOV', 45);
radars(4) = struct('Name', 'SRR_FL', 'Position', [car_length/2, car_width/2], 'Angle', 90, 'RangeMax', 20, 'FOV', 90);
radars(5) = struct('Name', 'SRR_FR', 'Position', [car_length/2, -car_width/2], 'Angle', -90, 'RangeMax', 20, 'FOV', 90);

% Plot the radar FOV cones
for i = 1:length(radars)
    plot(radars(i).Position(1), radars(i).Position(2), 'kx', 'MarkerSize', 10, 'LineWidth', 2); % Mark radar position
    % Create and plot the FOV wedge
    theta = linspace(radars(i).Angle - radars(i).FOV/2, radars(i).Angle + radars(i).FOV/2, 50);
    x_fov = [radars(i).Position(1), radars(i).RangeMax * cosd(theta) + radars(i).Position(1), radars(i).Position(1)];
    y_fov = [radars(i).Position(2), radars(i).RangeMax * sind(theta) + radars(i).Position(2), radars(i).Position(2)];
    fill(x_fov, y_fov, 'y', 'FaceAlpha', 0.1, 'EdgeColor', 'none');
end