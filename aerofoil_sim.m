% Aerofoil Simulation Script
% Calculates lift coefficients and pressure distributions for wing profiles
% Started Sep 2009

% Basic skeleton - to be filled in

function [Cl, Cp] = aerofoil_sim(profile, alpha, V_inf)
    % Inputs: profile (e.g., 'NACA0012'), alpha (angle of attack in deg), V_inf (freestream velocity)
    
% Function to generate NACA 4-digit aerofoil coordinates
function [x, y] = generate_naca_profile(m, p, t, c, n)
    % m: max camber (first digit/100)
    % p: position of max camber (second digit/10)
    % t: thickness (last two digits/100)
    % c: chord length
    % n: number of points
    
    x = linspace(0, c, n);
    yt = 5*t*c * (0.2969*sqrt(x/c) - 0.1260*(x/c) - 0.3516*(x/c).^2 + 0.2843*(x/c).^3 - 0.1015*(x/c).^4);
    
    if m == 0 && p == 0
        y = yt;  % Symmetric
    else
        yc = zeros(size(x));
        idx = x < p*c;
        yc(idx) = m/p^2 * (2*p*(x(idx)/c) - (x(idx)/c).^2);
        yc(~idx) = m/(1-p)^2 * ((1-2*p) + 2*p*(x(~idx)/c) - (x(~idx)/c).^2);
        theta = atan(gradient(yc, x));
        y_upper = yc + yt .* cos(theta);
        y_lower = yc - yt .* cos(theta);
        y = [y_upper; y_lower];
        x = [x; x];  % For upper and lower
    end
end

% Basic vortex panel method for lift coefficient
function Cl = calculate_lift(x, y, alpha, V_inf)
    alpha_rad = deg2rad(alpha);
    n = length(x)/2;  % Assuming upper and lower are equal
    x_upper = x(1:n); y_upper = y(1:n);
    x_lower = x(n+1:end); y_lower = y(n+1:end);
    
    % Panel centers and lengths (simple approximation)
    xc = (x(1:end-1) + x(2:end))/2;
    yc = (y(1:end-1) + y(2:end))/2;
    dx = diff(x); dy = diff(y);
    panel_length = sqrt(dx.^2 + dy.^2);
    
    % Vortex strengths (placeholder - solve system)
    gamma = ones(length(xc), 1) * V_inf * sin(alpha_rad);  % Dummy for now
    
    % Calculate velocity and Cl
    Cl = 2 * sum(gamma .* panel_length) / V_inf;  % Simplified
end

% Main function body
% Parse NACA profile (assuming NACAxxxx)
if startsWith(profile, 'NACA')
    code = str2num(profile(5:end));
    m = floor(code/1000)/100;
    p = mod(floor(code/100),10)/10;
    t = mod(code,100)/100;
    c = 1; n = 100;  % Defaults
    [x, y] = generate_naca_profile(m, p, t, c, n);
    Cl = calculate_lift(x, y, alpha, V_inf);
else
    error('Unsupported profile');
end

% Function to calculate pressure distribution (Cp)
function Cp = calculate_pressure(x, y, alpha, V_inf)
    alpha_rad = deg2rad(alpha);
    n = length(x)/2;
    
    % Simple velocity calculation (placeholder - from panels)
    V = V_inf * ones(n*2-1, 1);  % Dummy tangential velocity
    
    Cp = 1 - (V / V_inf).^2;  % Bernoulli approximation
end

% Main function body
% Parse NACA profile (assuming NACAxxxx)
if startsWith(profile, 'NACA')
    code = str2num(profile(5:end));
    m = floor(code/1000)/100;
    p = mod(floor(code/100),10)/10;
    t = mod(code,100)/100;
    c = 1; n = 100;  % Defaults
    [x, y] = generate_naca_profile(m, p, t, c, n);
    Cl = calculate_lift(x, y, alpha, V_inf);
    Cp = calculate_pressure(x, y, alpha, V_inf);
else
    error('Unsupported profile');
end

% Plotting function
function plot_aerofoil(x, y, Cp, Cl)
    figure;
    subplot(2,1,1);
    plot(x, y);
    title('Aerofoil Shape');
    xlabel('Chord Position');
    ylabel('Thickness');
    grid on;
    
    subplot(2,1,2);
    plot(x(1:length(Cp)), Cp);
    title(['Pressure Distribution, Cl = ' num2str(Cl)]);
    xlabel('Chord Position');
    ylabel('Cp');
    grid on;
end

% Call plot
plot_aerofoil(x, y, Cp, Cl);

% Test function
function test_aerofoil()
    % Sample test for NACA0012 at alpha=0, should have Cl≈0
    [Cl, ~] = aerofoil_sim('NACA0012', 0, 1);
    disp(['Test Cl at 0 deg: ' num2str(Cl)]);
    % Expected: near 0
    
    % Another test at alpha=5 deg, approximate Cl≈0.55 (from known data)
    [Cl, ~] = aerofoil_sim('NACA0012', 5, 1);
    disp(['Test Cl at 5 deg: ' num2str(Cl)]);
    % Validate if within reasonable range
end

% Run test
test_aerofoil();
end