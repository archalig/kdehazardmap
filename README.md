# Municipality-Level Seismic Hazard Map (Philippines)

This repository hosts an interactive web map that visualizes **municipality-level seismic hazard scores** across the Philippines.

The map is designed as a **static web application** and is deployed using **GitHub Pages**.

# Overview

- Hazard values are **precomputed** at the municipality level
- Scores are **normalized from 0 (lowest hazard) to 1 (highest hazard)**
- Municipalities are classified into:
  - Low
  - Moderate
  - High
  - Very High hazard levels
- The map is fully interactive and viewable in any modern web browser

# Methodology (Summary)
1. Earthquake hazard was quantified using a **Magnitude–Depth Weighted Kernel Density Estimation (MDWKDE)** framework.
2. Continuous hazard surfaces were **aggregated to municipalities**.
3. Municipality-level hazard scores were **normalized to a 0–1 scale**.
4. Hazard classes were derived from normalized scores for interpretability.
5. Results were joined to administrative boundaries and exported as GeoJSON.

# Web Map Features
- Interactive municipality polygons
- Color-coded hazard levels
- Clickable popups showing:
  - Municipality name
  - Region
  - Hazard class
  - Normalized hazard score
- Legend for hazard classification