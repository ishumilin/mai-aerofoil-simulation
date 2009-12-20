Aerofoil Simulation Project

This is a MATLAB project for calculating lift coefficients and airflow pressure distributions on wing profiles.
Using basic methods like panel method for NACA aerofoils.

Setup: Run aerofoil_sim.m with input parameters, e.g.:
[Cl, Cp] = aerofoil_sim('NACA0012', 5, 1);

It generates plots and runs tests automatically.

Examples:
- For symmetric aerofoil at 0 deg: Cl should be 0
- For 5 deg: Cl around 0.5-0.6 (approx)

Started in Sep 2009, finished Dec 2009.

Note: Tests run automaticly when script is called.
