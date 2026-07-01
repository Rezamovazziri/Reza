Flower Constellation Design for Continuous Regional Access

Overview: 
This repository contains the MATLAB implementation of a Flower Constellation design framework for continuous regional coverage. The project focuses on mission planning, constellation generation, visibility analysis, and continuous access evaluation over a specified target region.


Objectives:
- Design Flower Constellations based on the Wilkins formulation.
- Generate satellite constellations using orbital parameters.
- Perform orbit propagation using the Two-Body dynamic model.
- Compute satellite visibility and elevation angle.
- Evaluate continuous access over a target region.
- Validate simulation results using published reference examples.
- Visualize constellation geometry and coverage performance.


Features:
- Flower Constellation Generator
- Orbit Propagation
- ECI / ECEF Coordinate Transformations
- Ground Station Visibility Analysis
- Continuous Access Evaluation
- Coverage Analysis
- MATLAB Visualization Tools
- Validation using Wilkins Reference Cases


Repository Structure

Flower-Constellation-Continuous-Access/
docs/
src/
validation/
data/
figures/
examples/
tests/


Simulation Assumptions:
Parameter| Value
Mission| Communication
Target Region| Tehran
Dynamic Model| Two-Body
Coordinate Frames| ECI / ECEF
Elevation Mask| 10°
Initial Altitude| 600 km
Continuous Access Constraint| A(t) ≥ 1


Validation:
The implementation is validated against the numerical examples presented in the Wilkins Flower Constellation reference paper.

Validation includes:

- Orbit Geometry
- Ground Track
- Repeat Cycle
- Petal Closure
- Continuous Access
- Coverage Performance


Requirements:
- MATLAB R2023a or newer
- Aerospace Toolbox (recommended)
- Mapping Toolbox (optional)


Future Work:
- J2 Perturbation Model
- Genetic Algorithm Optimization
- Multi-objective Mission Planning
- Regional Coverage Optimization
- Multi-ground Station Support


Author:
Reza M.
M.Sc. Student in Aerospace Engineering
