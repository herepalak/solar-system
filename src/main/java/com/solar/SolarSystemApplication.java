package com.solar;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * SolarSystemApplication.java
 * Main entry point for the Spring Boot Solar System application.
 *
 * Run this class to start the embedded Tomcat server on port 8080.
 * Then open: http://localhost:8080
 */
@SpringBootApplication
public class SolarSystemApplication {
    public static void main(String[] args) {
        SpringApplication.run(SolarSystemApplication.class, args);
    }
}
