 🌌 3D Solar System Visualization

An interactive 3D Solar System simulator built with Java Spring Boot, A-Frame, JSP, and JSON — incorporating 100% real NASA planetary data. Planets orbit in real-time, moons revolve, and users can click any planet to explore scientific data.

![Java](https://img.shields.io/badge/Java-23-ED8B00?style=flat-square&logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring_Boot-3.5.10-6DB33F?style=flat-square&logo=spring&logoColor=white)
![A-Frame](https://img.shields.io/badge/A--Frame-1.4.2-EF2D5E?style=flat-square&logo=aframe&logoColor=white)
![JSON](https://img.shields.io/badge/JSON-NASA_Data-000000?style=flat-square&logo=json&logoColor=white)
![JSP](https://img.shields.io/badge/JSP-JSTL-007396?style=flat-square&logo=java&logoColor=white)

---

 🖼️ Preview

> *Add a screenshot here — drag and drop an image into this section on GitHub*

---

✨ Features

- 🪐 **All 8 Planets** orbiting the Sun in real-time with correct relative speeds
- 🌙 **Moon** orbiting Earth dynamically
- 💍 **Saturn's Rings** — double layered realistic rings
- ☀️ **Sun** with glowing pulse animation
- ⭐ **600 Stars** rendered in 3D space background
- 📊 **NASA Data Panel** — click any planet to see real scientific data
- 🎛️ **Speed Control Slider** — slow down or speed up all orbits
- 🔵 **Planet Selector Bar** — jump to any planet instantly
- 🖱️ **Interactive Controls** — drag to rotate, scroll to zoom
- 🌐 **REST API** — `/api/planets` endpoint returns all planetary data as JSON

---

 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| Java 23 | Backend language |
| Spring Boot 3.5.10 | Web framework & embedded Tomcat server |
| JSP + JSTL | Dynamic view rendering — planets rendered via `c:forEach` loop |
| A-Frame 1.4.2 | 3D WebGL rendering in the browser |
| JSON | NASA planetary data storage (`planets.json`) |
| Three.js | Low-level 3D object rotation via `object3D.rotation` |
| HTML/CSS/JS | Frontend UI, HUD overlay, info panel |
| Maven | Build and dependency management |

---

 📁 Project Structure
```
solar-system/
├── pom.xml                              ← Maven build file
└── src/main/
    ├── java/com/solar/
    │   ├── SolarSystemApplication.java  ← Spring Boot entry point
    │   ├── controller/
    │   │   ├── SolarController.java     ← MVC Controller & REST API
    │   │   └── PlanetService.java       ← NASA data service layer
    │   └── model/
    │       └── Planet.java              ← Planet model class
    ├── resources/
    │   ├── planets.json                 ← Real NASA planetary data
    │   └── application.properties      ← Server config
    └── webapp/WEB-INF/views/
        └── solar.jsp                    ← A-Frame 3D scene + UI
```

---

🚀 Getting Started

 Prerequisites

Make sure you have installed:
- [Java 23](https://adoptium.net/)
- [Maven 3.9+](https://maven.apache.org/download.cgi)

 Installation & Run

1. Clone the repository**
```bash
git clone https://github.com/herepalak/solar-system.git
cd solar-system
```

2. Run the project**
```bash
mvn spring-boot:run
```

3. Open in browser**
```
http://localhost:8080
```

---

🌐 API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | `/` | Main 3D Solar System view |
| GET | `/api/planets` | Returns all 8 planets as JSON |

 Sample API Response (`/api/planets`)
```json
[
  {
    "id": "earth",
    "name": "Earth",
    "type": "Terrestrial Planet",
    "diameterKm": 12742,
    "distanceFromSunMKm": 149.6,
    "orbitalPeriodDays": 365.25,
    "numberOfMoons": 1,
    "avgTempCelsius": 15,
    "orbitalSpeedKmS": 29.8
  }
]
```

---

🪐 NASA Planetary Data

All data sourced from **NASA Solar System Exploration**:

| Planet | Diameter | Distance | Moons | Temp |
|---|---|---|---|---|
| ☿ Mercury | 4,879 km | 57.9M km | 0 | 167°C |
| ♀ Venus | 12,104 km | 108.2M km | 0 | 464°C |
| 🌍 Earth | 12,742 km | 149.6M km | 1 | 15°C |
| ♂ Mars | 6,779 km | 227.9M km | 2 | -60°C |
| ♃ Jupiter | 139,820 km | 778.5M km | 95 | -110°C |
| ♄ Saturn | 116,460 km | 1,432M km | 146 | -140°C |
| ⛢ Uranus | 50,724 km | 2,867M km | 28 | -195°C |
| ♆ Neptune | 49,244 km | 4,515M km | 16 | -200°C |

---
 🎮 How to Use

| Action | Result |
|---|---|
| **Click a planet** | Shows NASA data in info panel |
| **Click bottom bar** | Jump to any planet |
| **Drag mouse** | Rotate the solar system |
| **Scroll** | Zoom in / out |
| **Speed slider** | Control orbit speed (0.1x to 5x) |

---

 🗺️ Roadmap

- [ ] Add texture maps for realistic planet surfaces
- [ ] Add asteroid belt between Mars and Jupiter
- [ ] Add more moons (Europa, Titan, Ganymede)
- [ ] Mobile touch support
- [ ] VR mode support

---

🤝 Contributing

Contributions are welcome!

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

 📄 License

This project is licensed under the MIT License — feel free to use, modify and build on it.

---

 👩‍💻 Author

**Palak**
- GitHub: [@herepalak](https://github.com/herepalak)

---

🙏 Acknowledgements

- [NASA Solar System Exploration](https://solarsystem.nasa.gov/) — for real planetary data
- [A-Frame](https://aframe.io/) — for the 3D WebVR framework
- [Spring Boot](https://spring.io/projects/spring-boot) — for the backend framework

---

> ***"The cosmos is within us. We are made of star-stuff." — Carl Sagan***
