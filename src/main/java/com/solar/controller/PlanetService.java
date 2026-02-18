package com.solar.controller;

import com.solar.model.Planet;
import java.util.Arrays;
import java.util.List;

/**
 * PlanetService.java
 * Service class that provides real NASA planetary data.
 * Data sourced from NASA Solar System Exploration API.
 * https://api.nasa.gov / https://ssd.jpl.nasa.gov/
 */
public class PlanetService {

    /**
     * Returns a list of all 8 planets with 100% real NASA data.
     * Columns: id, name, type, diameterKm, distanceMKm,
     *          orbitalPeriodDays, moons, avgTempC, orbitalSpeedKmS,
     *          color, displayRadius, displayOrbit, nasaApiId
     */
    public List<Planet> getAllPlanets() {
        return Arrays.asList(
            new Planet("mercury", "Mercury", "Terrestrial",
                4879, 57.9, 88.0, 0, 167, 47.4,
                "#b5b5b5", 0.3, 8.0, "mercury"),

            new Planet("venus", "Venus", "Terrestrial",
                12104, 108.2, 224.7, 0, 464, 35.0,
                "#e8cda0", 0.6, 12.0, "venus"),

            new Planet("earth", "Terrestrial",  "Terrestrial",
                12742, 149.6, 365.25, 1, 15, 29.8,
                "#2e86de", 0.65, 17.0, "earth"),

            new Planet("mars", "Mars", "Terrestrial",
                6779, 227.9, 687.0, 2, -60, 24.1,
                "#c0392b", 0.45, 22.0, "mars"),

            new Planet("jupiter", "Jupiter", "Gas Giant",
                139820, 778.5, 4333.0, 95, -110, 13.1,
                "#c88b3a", 1.8, 32.0, "jupiter"),

            new Planet("saturn", "Saturn", "Gas Giant",
                116460, 1432.0, 10759.0, 146, -140, 9.7,
                "#e4d191", 1.5, 44.0, "saturn"),

            new Planet("uranus", "Uranus", "Ice Giant",
                50724, 2867.0, 30687.0, 28, -195, 6.8,
                "#7de8e8", 1.1, 56.0, "uranus"),

            new Planet("neptune", "Neptune", "Ice Giant",
                49244, 4515.0, 60190.0, 16, -200, 5.4,
                "#4169e1", 1.0, 68.0, "neptune")
        );
    }
}
