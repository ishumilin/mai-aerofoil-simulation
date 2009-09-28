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

    % TODO: Implement panel method or theory
    
    Cl = 0;  % Placeholder
    Cp = []; % Placeholder
end