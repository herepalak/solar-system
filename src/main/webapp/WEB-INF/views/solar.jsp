<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>3D Solar System — NASA Data</title>

  <!-- A-Frame -->
  <script src="https://cdnjs.cloudflare.com/ajax/libs/aframe/1.4.2/aframe.min.js"></script>
  <!-- Google Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700;900&family=Share+Tech+Mono&display=swap" rel="stylesheet"/>

  <style>
    * { margin:0; padding:0; box-sizing:border-box; }
    body { background:#000; font-family:'Share Tech Mono',monospace; overflow:hidden; }

    #title-bar {
      position:fixed; top:0; left:0; right:0; padding:14px 24px;
      background:linear-gradient(180deg,rgba(0,0,0,0.92) 0%,transparent 100%);
      display:flex; align-items:center; justify-content:space-between;
      z-index:999; pointer-events:none;
    }
    #title-bar h1 { font-family:'Orbitron',sans-serif; font-size:17px; font-weight:900; color:#fff; letter-spacing:4px; }
    #title-bar h1 span { color:#4d96ff; }
    .badge { font-size:9px; letter-spacing:2px; color:#4d96ff; border:1px solid #4d96ff44; padding:4px 10px; border-radius:4px; }

    #info-panel {
      position:fixed; right:18px; top:50%; transform:translateY(-50%);
      width:230px; background:rgba(0,0,8,0.92);
      border:1px solid rgba(77,150,255,0.35); border-radius:14px; padding:18px;
      z-index:999; backdrop-filter:blur(12px); transition:all 0.3s ease;
    }
    #info-panel.hidden { opacity:0; pointer-events:none; }
    #planet-name { font-family:'Orbitron',sans-serif; font-size:15px; color:#fff; margin-bottom:3px; }
    #planet-type { font-size:9px; letter-spacing:2px; color:#4d96ff; text-transform:uppercase; margin-bottom:14px; }
    .stat { display:flex; justify-content:space-between; margin-bottom:9px; padding-bottom:9px; border-bottom:1px solid rgba(255,255,255,0.05); }
    .stat:last-child { border:none; margin-bottom:0; }
    .stat-label { font-size:9px; color:#555; letter-spacing:1px; text-transform:uppercase; }
    .stat-val { font-size:11px; color:#ddd; }
    #fun-fact { margin-top:12px; padding:10px; background:rgba(77,150,255,0.07); border-left:2px solid #4d96ff; font-size:10px; color:#7aadff; line-height:1.6; border-radius:0 6px 6px 0; }

    #selector {
      position:fixed; bottom:18px; left:50%; transform:translateX(-50%);
      display:flex; gap:6px; background:rgba(0,0,8,0.88);
      border:1px solid rgba(255,255,255,0.07); border-radius:50px; padding:10px 16px;
      z-index:999; backdrop-filter:blur(10px);
    }
    .p-btn {
      display:flex; flex-direction:column; align-items:center; gap:3px;
      background:transparent; border:1px solid transparent;
      color:#555; font-family:'Share Tech Mono',monospace;
      font-size:8px; letter-spacing:1px; text-transform:uppercase;
      padding:5px 8px; border-radius:8px; cursor:pointer; transition:all 0.2s;
    }
    .p-btn:hover, .p-btn.active { background:rgba(77,150,255,0.1); border-color:rgba(77,150,255,0.4); color:#fff; }
    .p-dot { width:9px; height:9px; border-radius:50%; }

    #speed-ctrl {
      position:fixed; left:18px; top:50%; transform:translateY(-50%);
      display:flex; flex-direction:column; align-items:center; gap:10px; z-index:999;
    }
    #speed-label { font-size:8px; color:#4d96ff; letter-spacing:2px; writing-mode:vertical-rl; text-transform:uppercase; }
    #speed-slider { writing-mode:vertical-lr; direction:rtl; width:4px; height:90px; cursor:pointer; accent-color:#4d96ff; }
    #speed-val { font-size:9px; color:#fff; }

    #hint { position:fixed; bottom:80px; left:20px; font-size:9px; color:#333; letter-spacing:1px; z-index:999; pointer-events:none; line-height:2; }
    #scanlines { position:fixed; inset:0; background:repeating-linear-gradient(0deg,transparent,transparent 2px,rgba(0,0,0,0.03) 2px,rgba(0,0,0,0.03) 4px); pointer-events:none; z-index:5; }

    a-scene { position:fixed; inset:0; }
  </style>
</head>
<body>

<div id="title-bar">
  <h1>☀ SOLAR <span>SYSTEM</span></h1>
  <div class="badge">NASA DATA · 8 PLANETS</div>
</div>

<div id="info-panel" class="hidden">
  <div id="planet-name">—</div>
  <div id="planet-type">—</div>
  <div class="stat"><span class="stat-label">Diameter</span><span class="stat-val" id="s-diameter">—</span></div>
  <div class="stat"><span class="stat-label">Distance</span><span class="stat-val" id="s-distance">—</span></div>
  <div class="stat"><span class="stat-label">Orbital Period</span><span class="stat-val" id="s-period">—</span></div>
  <div class="stat"><span class="stat-label">Moons</span><span class="stat-val" id="s-moons">—</span></div>
  <div class="stat"><span class="stat-label">Avg Temp</span><span class="stat-val" id="s-temp">—</span></div>
  <div class="stat"><span class="stat-label">Orbital Speed</span><span class="stat-val" id="s-speed">—</span></div>
  <div id="fun-fact"></div>
</div>

<div id="speed-ctrl">
  <span id="speed-label">Speed</span>
  <input type="range" id="speed-slider" min="0.1" max="5" step="0.1" value="1"/>
  <span id="speed-val">1x</span>
</div>

<div id="selector">
  <c:forEach var="p" items="${planets}">
    <button class="p-btn" data-id="${p.id}" onclick="selectPlanet('${p.id}')">
      <div class="p-dot" style="background:<c:out value='${p.color}'/>"></div>
      
      ${p.name}
    </button>
  </c:forEach>
</div>

<div id="hint">DRAG — Rotate<br/>SCROLL — Zoom<br/>CLICK PLANET — Info</div>
<div id="scanlines"></div>

<a-scene
  background="color:#000005"
  renderer="antialias:true;colorManagement:true;"
  vr-mode-ui="enabled:false"
  loading-screen="enabled:false"
>

  <a-entity id="cam-rig" position="0 20 80">
    <a-camera look-controls="reverseMouseDrag:false" wasd-controls="enabled:false" fov="60">
      <a-cursor
  fuse="false"
  raycaster="objects:.clickable"
  material="color:#ffffff;opacity:0;transparent:true"
  geometry="primitive:ring;radiusInner:0.001;radiusOuter:0.002">
    </a-cursor>
    </a-camera>
  </a-entity>

  <a-entity id="stars"></a-entity>

  <!-- SUN -->
  <a-sphere id="sun" position="0 0 0" radius="4"
    material="color:#FDB813;emissive:#FDB813;emissiveIntensity:1;shader:flat">
  </a-sphere>
  <a-sphere position="0 0 0" radius="4.8"
    material="color:#FDB813;opacity:0.1;transparent:true;shader:flat;side:back">
  </a-sphere>
  <a-sphere position="0 0 0" radius="6.2"
    material="color:#ff6600;opacity:0.04;transparent:true;shader:flat;side:back">
  </a-sphere>
  <a-light type="point" position="0 0 0" color="#FFF5E0" intensity="3" distance="600"></a-light>
  <a-light type="ambient" color="#0a0a22" intensity="0.5"></a-light>

  <!-- MERCURY -->
  <a-torus position="0 0 0" radius="8" radius-tubular="0.01" rotation="90 0 0"
    material="color:#fff;opacity:0.1;transparent:true;shader:flat"></a-torus>
  <a-entity id="pivot-mercury">
    <a-sphere id="planet-mercury" position="8 0 0" radius="0.3"
      material="color:#b5b5b5;roughness:0.9"
      class="clickable" data-planet="mercury">
    </a-sphere>
  </a-entity>

  <!-- VENUS -->
  <a-torus position="0 0 0" radius="12" radius-tubular="0.01" rotation="90 0 0"
    material="color:#fff;opacity:0.1;transparent:true;shader:flat"></a-torus>
  <a-entity id="pivot-venus">
    <a-sphere id="planet-venus" position="12 0 0" radius="0.6"
      material="color:#e8cda0;roughness:0.8"
      class="clickable" data-planet="venus">
    </a-sphere>
  </a-entity>

  <!-- EARTH + MOON -->
  <a-torus position="0 0 0" radius="17" radius-tubular="0.01" rotation="90 0 0"
    material="color:#fff;opacity:0.1;transparent:true;shader:flat"></a-torus>
  <a-entity id="pivot-earth">
    <a-sphere id="planet-earth" position="17 0 0" radius="0.65"
      material="color:#2e86de;roughness:0.7"
      class="clickable" data-planet="earth">
    </a-sphere>
    <a-entity id="pivot-moon" position="17 0 0">
      <a-sphere position="1.6 0 0" radius="0.18"
        material="color:#aaaaaa;roughness:0.95">
      </a-sphere>
    </a-entity>
  </a-entity>

  <!-- MARS -->
  <a-torus position="0 0 0" radius="22" radius-tubular="0.01" rotation="90 0 0"
    material="color:#fff;opacity:0.1;transparent:true;shader:flat"></a-torus>
  <a-entity id="pivot-mars">
    <a-sphere id="planet-mars" position="22 0 0" radius="0.45"
      material="color:#c0392b;roughness:0.85"
      class="clickable" data-planet="mars">
    </a-sphere>
  </a-entity>

  <!-- JUPITER -->
  <a-torus position="0 0 0" radius="32" radius-tubular="0.01" rotation="90 0 0"
    material="color:#fff;opacity:0.1;transparent:true;shader:flat"></a-torus>
  <a-entity id="pivot-jupiter">
    <a-sphere id="planet-jupiter" position="32 0 0" radius="1.8"
      material="color:#c88b3a;roughness:0.6"
      class="clickable" data-planet="jupiter">
    </a-sphere>
  </a-entity>

  <!-- SATURN + RINGS -->
  <a-torus position="0 0 0" radius="44" radius-tubular="0.01" rotation="90 0 0"
    material="color:#fff;opacity:0.1;transparent:true;shader:flat"></a-torus>
  <a-entity id="pivot-saturn">
    <a-sphere id="planet-saturn" position="44 0 0" radius="1.5"
      material="color:#e4d191;roughness:0.6"
      class="clickable" data-planet="saturn">
    </a-sphere>
    <a-torus position="44 0 0" radius="2.6" radius-tubular="0.5" rotation="70 0 0"
      material="color:#c8a96e;opacity:0.6;transparent:true;shader:flat"></a-torus>
    <a-torus position="44 0 0" radius="3.3" radius-tubular="0.3" rotation="70 0 0"
      material="color:#b89356;opacity:0.35;transparent:true;shader:flat"></a-torus>
  </a-entity>

  <!-- URANUS -->
  <a-torus position="0 0 0" radius="56" radius-tubular="0.01" rotation="90 0 0"
    material="color:#fff;opacity:0.1;transparent:true;shader:flat"></a-torus>
  <a-entity id="pivot-uranus">
    <a-sphere id="planet-uranus" position="56 0 0" radius="1.1"
      material="color:#7de8e8;roughness:0.5"
      class="clickable" data-planet="uranus">
    </a-sphere>
  </a-entity>

  <!-- NEPTUNE -->
  <a-torus position="0 0 0" radius="68" radius-tubular="0.01" rotation="90 0 0"
    material="color:#fff;opacity:0.1;transparent:true;shader:flat"></a-torus>
  <a-entity id="pivot-neptune">
    <a-sphere id="planet-neptune" position="68 0 0" radius="1.0"
      material="color:#4169e1;roughness:0.5"
      class="clickable" data-planet="neptune">
    </a-sphere>
  </a-entity>

</a-scene>

<script>
const PLANET_DATA = {
  mercury: { name:"Mercury", type:"Terrestrial Planet", diameterKm:4879,   distanceFromSunMKm:57.9,  orbitalPeriodDays:88,     numberOfMoons:0,   avgTempCelsius:167,  orbitalSpeedKmS:47.4, funFact:"A year on Mercury is just 88 Earth days." },
  venus:   { name:"Venus",   type:"Terrestrial Planet", diameterKm:12104,  distanceFromSunMKm:108.2, orbitalPeriodDays:224.7,  numberOfMoons:0,   avgTempCelsius:464,  orbitalSpeedKmS:35.0, funFact:"Venus is hotter than Mercury despite being farther from the Sun." },
  earth:   { name:"Earth",   type:"Terrestrial Planet", diameterKm:12742,  distanceFromSunMKm:149.6, orbitalPeriodDays:365.25, numberOfMoons:1,   avgTempCelsius:15,   orbitalSpeedKmS:29.8, funFact:"Earth is the only known planet to harbor life." },
  mars:    { name:"Mars",    type:"Terrestrial Planet", diameterKm:6779,   distanceFromSunMKm:227.9, orbitalPeriodDays:687,    numberOfMoons:2,   avgTempCelsius:-60,  orbitalSpeedKmS:24.1, funFact:"Mars has the tallest volcano in the Solar System — Olympus Mons." },
  jupiter: { name:"Jupiter", type:"Gas Giant",          diameterKm:139820, distanceFromSunMKm:778.5, orbitalPeriodDays:4333,   numberOfMoons:95,  avgTempCelsius:-110, orbitalSpeedKmS:13.1, funFact:"Jupiter's Great Red Spot is a storm larger than Earth." },
  saturn:  { name:"Saturn",  type:"Gas Giant",          diameterKm:116460, distanceFromSunMKm:1432,  orbitalPeriodDays:10759,  numberOfMoons:146, avgTempCelsius:-140, orbitalSpeedKmS:9.7,  funFact:"Saturn's rings span 282,000 km but are only 1 km thick." },
  uranus:  { name:"Uranus",  type:"Ice Giant",          diameterKm:50724,  distanceFromSunMKm:2867,  orbitalPeriodDays:30687,  numberOfMoons:28,  avgTempCelsius:-195, orbitalSpeedKmS:6.8,  funFact:"Uranus rotates on its side with an axial tilt of 98 degrees." },
  neptune: { name:"Neptune", type:"Ice Giant",          diameterKm:49244,  distanceFromSunMKm:4515,  orbitalPeriodDays:60190,  numberOfMoons:16,  avgTempCelsius:-200, orbitalSpeedKmS:5.4,  funFact:"Neptune has winds reaching 2,100 km/h — fastest in the Solar System." }
};

const SPEEDS = {
  mercury:0.24, venus:0.15, earth:0.10, mars:0.07,
  jupiter:0.03, saturn:0.018, uranus:0.010, neptune:0.007
};

let angles    = { mercury:0, venus:45, earth:90, mars:135, jupiter:200, saturn:270, uranus:320, neptune:10 };
let moonAngle = 0;
let speedMult = 1;

document.getElementById('speed-slider').addEventListener('input', function() {
  speedMult = parseFloat(this.value);
  document.getElementById('speed-val').textContent = speedMult.toFixed(1) + 'x';
});

function selectPlanet(id) {
  const p = PLANET_DATA[id];
  if (!p) return;
  document.getElementById('planet-name').textContent = p.name;
  document.getElementById('planet-type').textContent = p.type;
  document.getElementById('s-diameter').textContent  = p.diameterKm.toLocaleString() + ' km';
  document.getElementById('s-distance').textContent  = p.distanceFromSunMKm.toLocaleString() + 'M km';
  document.getElementById('s-period').textContent    = p.orbitalPeriodDays + ' days';
  document.getElementById('s-moons').textContent     = p.numberOfMoons;
  document.getElementById('s-temp').textContent      = p.avgTempCelsius + '°C';
  document.getElementById('s-speed').textContent     = p.orbitalSpeedKmS + ' km/s';
  document.getElementById('fun-fact').textContent    = p.funFact;
  document.getElementById('info-panel').classList.remove('hidden');
  document.querySelectorAll('.p-btn').forEach(b => b.classList.toggle('active', b.dataset.id === id));
}

function attachPlanetClicks() {
  document.querySelectorAll('.clickable').forEach(el => {
    el.addEventListener('click', function() {
      selectPlanet(this.getAttribute('data-planet'));
    });
  });
}

function buildStars() {
  const container = document.getElementById('stars');
  let html = '';
  for (let i = 0; i < 600; i++) {
    const theta = Math.random() * Math.PI * 2;
    const phi   = Math.acos(2 * Math.random() - 1);
    const r     = 300 + Math.random() * 200;
    const x     = (r * Math.sin(phi) * Math.cos(theta)).toFixed(1);
    const y     = (r * Math.sin(phi) * Math.sin(theta)).toFixed(1);
    const z     = (r * Math.cos(phi)).toFixed(1);
    const s     = (Math.random() * 0.12 + 0.04).toFixed(2);
    const c     = Math.random() > 0.85 ? '#ffffff' : '#8888bb';
    html += `<a-sphere position="${x} ${y} ${z}" radius="${s}" material="color:${c};shader:flat"></a-sphere>`;
  }
  container.innerHTML = html;
}

function animate() {
  Object.keys(angles).forEach(key => {
    angles[key] += SPEEDS[key] * speedMult;
    const pivot = document.getElementById('pivot-' + key);
    if (pivot && pivot.object3D) {
      pivot.object3D.rotation.y = THREE.MathUtils.degToRad(angles[key]);
    }
  });

  moonAngle += 0.5 * speedMult;
  const moonPivot = document.getElementById('pivot-moon');
  if (moonPivot && moonPivot.object3D) {
    moonPivot.object3D.rotation.y = THREE.MathUtils.degToRad(moonAngle);
  }

  const sun = document.getElementById('sun');
  if (sun) {
    const r = 4 + Math.sin(Date.now() * 0.0008) * 0.1;
    sun.setAttribute('radius', r.toFixed(3));
  }

  requestAnimationFrame(animate);
}

document.querySelector('a-scene').addEventListener('loaded', function() {
  buildStars();
  attachPlanetClicks();
  animate();
  setTimeout(() => selectPlanet('earth'), 1000);
});
</script>

</body>
</html>