package com.solar.controller;

import com.solar.model.Planet;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.List;

/**
 * SolarController.java
 * Spring MVC Controller — handles routes for the Solar System app.
 *
 * Routes:
 *   GET /          → renders solar.jsp (main 3D view)
 *   GET /api/planets → returns JSON list of all planets (NASA data)
 */
@Controller
public class SolarController {

    private final PlanetService planetService = new PlanetService();

    /**
     * Main page — passes planet data to solar.jsp via Model.
     * JSP uses this to dynamically render A-Frame planet entities.
     */
    @GetMapping("/")
    public String index(Model model) {
        List<Planet> planets = planetService.getAllPlanets();
        model.addAttribute("planets", planets);
        return "solar"; // → WEB-INF/views/solar.jsp
    }

    /**
     * REST API endpoint — returns all planets as JSON.
     * Called by frontend JavaScript to populate the info panel.
     * Simulates NASA API data response.
     */
    @GetMapping("/api/planets")
    @ResponseBody
    public List<Planet> getPlanetsJson() {
        return planetService.getAllPlanets();
    }
}
