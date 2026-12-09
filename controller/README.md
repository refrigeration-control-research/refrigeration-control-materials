# MATLAB Controller Modules

The supplied MATLAB files implement the disturbance observer, adaptive
sliding-mode control law, and parameter configuration for use in Simulink
simulations.

- dob_observer_rhs.m computes the state and disturbance estimate derivatives.
- adaptive_smc_law.m computes the control input and adaptive gain derivative.
- paper_controller_parameters.m calculates the observer gain and configures
  the controller parameters from the model matrices A, B, and C provided by
  the user.

The parameter setup requires Control System Toolbox.

For Simulink simulations, users assemble the plant and controller connections,
configure integration and simulation settings, and supply the measurements,
references, reference derivatives, and applied inputs required by the functions.

The functions use column vectors and deviation signals. The returned state and
adaptive-gain derivatives require integration within the assembled simulation.
