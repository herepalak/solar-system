package com.solar.model;

/**
 * Planet.java
 * Model class representing a planet with real NASA data.
 */
public class Planet {

    private String id;
    private String name;
    private String type;
    private double diameterKm;
    private double distanceFromSunMKm;
    private double orbitalPeriodDays;
    private int numberOfMoons;
    private double avgTempCelsius;
    private double orbitalSpeedKmS;
    private String color;
    private double displayRadius;     // A-Frame display size
    private double displayOrbitRadius; // A-Frame orbit distance
    private String nasaApiId;

    public Planet() {}

    public Planet(String id, String name, String type,
                  double diameterKm, double distanceFromSunMKm,
                  double orbitalPeriodDays, int numberOfMoons,
                  double avgTempCelsius, double orbitalSpeedKmS,
                  String color, double displayRadius, double displayOrbitRadius,
                  String nasaApiId) {
        this.id = id;
        this.name = name;
        this.type = type;
        this.diameterKm = diameterKm;
        this.distanceFromSunMKm = distanceFromSunMKm;
        this.orbitalPeriodDays = orbitalPeriodDays;
        this.numberOfMoons = numberOfMoons;
        this.avgTempCelsius = avgTempCelsius;
        this.orbitalSpeedKmS = orbitalSpeedKmS;
        this.color = color;
        this.displayRadius = displayRadius;
        this.displayOrbitRadius = displayOrbitRadius;
        this.nasaApiId = nasaApiId;
    }

    // ── Getters & Setters ──────────────────────────────────────────────

    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public double getDiameterKm() { return diameterKm; }
    public void setDiameterKm(double diameterKm) { this.diameterKm = diameterKm; }

    public double getDistanceFromSunMKm() { return distanceFromSunMKm; }
    public void setDistanceFromSunMKm(double distanceFromSunMKm) { this.distanceFromSunMKm = distanceFromSunMKm; }

    public double getOrbitalPeriodDays() { return orbitalPeriodDays; }
    public void setOrbitalPeriodDays(double orbitalPeriodDays) { this.orbitalPeriodDays = orbitalPeriodDays; }

    public int getNumberOfMoons() { return numberOfMoons; }
    public void setNumberOfMoons(int numberOfMoons) { this.numberOfMoons = numberOfMoons; }

    public double getAvgTempCelsius() { return avgTempCelsius; }
    public void setAvgTempCelsius(double avgTempCelsius) { this.avgTempCelsius = avgTempCelsius; }

    public double getOrbitalSpeedKmS() { return orbitalSpeedKmS; }
    public void setOrbitalSpeedKmS(double orbitalSpeedKmS) { this.orbitalSpeedKmS = orbitalSpeedKmS; }

    public String getColor() { return color; }
    public void setColor(String color) { this.color = color; }

    public double getDisplayRadius() { return displayRadius; }
    public void setDisplayRadius(double displayRadius) { this.displayRadius = displayRadius; }

    public double getDisplayOrbitRadius() { return displayOrbitRadius; }
    public void setDisplayOrbitRadius(double displayOrbitRadius) { this.displayOrbitRadius = displayOrbitRadius; }

    public String getNasaApiId() { return nasaApiId; }
    public void setNasaApiId(String nasaApiId) { this.nasaApiId = nasaApiId; }
}
