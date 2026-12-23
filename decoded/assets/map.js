window.startOnline=function () {
  var mapElement = document.getElementById('map');
  var status = document.getElementById('status');
  var message = document.getElementById('map-message');
  var retryButton = document.getElementById('retry-map');
  var map, marker, position, pin;
  var raster = false;
  var following = true;
  var centered = false;
  var fallbackTimer, vectorErrorTimer, tileCheckTimer, tileFrame;
  var rasterTiles;
  var visibleTiles = new Map();
  var visible = true;
  var retryDelays = [4000, 12000, 30000];
  var tileWait = 12000;
  var route = [];
  var rasterRoute;
  var routeSource = 'trinity-live-route';
  var routeStyles = [
    { id: 'trinity-route-border', color: '#132740', width: 9 },
    { id: 'trinity-route-line', color: '#50aaff', width: 5 }
  ];

  function showStatus(text, canRetry) {
    status.hidden = !text;
    message.textContent = text;
    retryButton.hidden = !canRetry;
  }

  function checkTiles(retryNow) {
    clearTimeout(tileCheckTimer);
    if (!rasterTiles || !visible) return;
    var boundary = mapElement.getBoundingClientRect();
    var now = Date.now();
    var nextCheck = Infinity;
    var loaded = 0, missing = 0;
    visibleTiles.forEach(function (tile, image) {
      if (tile.zoom !== map.getZoom()) return;
      var rect = image.getBoundingClientRect();
      if (rect.right <= boundary.left || rect.left >= boundary.right ||
          rect.bottom <= boundary.top || rect.top >= boundary.bottom) return;
      if (tile.loaded) {
        loaded++;
        return;
      }
      if (tile.failed) {
        missing++;
        if (navigator.onLine === false) return;
        if (retryNow) tile.retries = 0;
        var automatic = tile.retries < retryDelays.length;
        var due = retryNow ? tile.requested + 1500 :
          automatic ? tile.failedAt + retryDelays[tile.retries] : Infinity;
        if (due <= now) {
          tile.failed = false;
          tile.requested = now;
          tile.retries = retryNow ? 0 : tile.retries + 1;
          // Reuse the original URL so the WebView and tile server can honour HTTP caching.
          image.src = image.src;
          nextCheck = Math.min(nextCheck, now + tileWait);
        } else if (automatic) {
          nextCheck = Math.min(nextCheck, due);
        }
        return;
      }
      if (now >= tile.requested + tileWait) missing++;
      else nextCheck = Math.min(nextCheck, tile.requested + tileWait);
    });
    if (missing) {
      showStatus(navigator.onLine === false ? 'Map offline' :
        loaded ? 'Some map tiles are missing' : 'Street map unavailable', true);
    } else {
      showStatus(loaded ? '' : 'Loading map…', false);
    }
    if (nextCheck < Infinity) {
      tileCheckTimer = setTimeout(checkTiles, Math.max(100, nextCheck - now));
    }
  }

  function queueTileCheck() {
    if (tileFrame) return;
    tileFrame = requestAnimationFrame(function () {
      tileFrame = null;
      checkTiles(false);
    });
  }

  function retryMap(allowRedraw) {
    if (rasterTiles) {
      var stalled = false;
      visibleTiles.forEach(function (tile) {
        if (!tile.loaded && !tile.failed && Date.now() >= tile.requested + tileWait) stalled = true;
      });
      if (stalled && allowRedraw === true) rasterTiles.redraw();
      checkTiles(true);
    } else if (!raster) {
      useRaster();
    }
  }

  retryButton.addEventListener('click', function () { retryMap(true); });
  window.addEventListener('online', function () { if (visible && rasterTiles) retryMap(); });
  window.addEventListener('offline', queueTileCheck);

  function makePin() {
    var dot = document.createElement('div');
    dot.className = 'pin';
    dot.setAttribute('aria-label', 'Device location');
    return dot;
  }

  function renderPosition() {
    if (!map || !position) return;
    var where = raster ? [position.lat, position.lng] : [position.lng, position.lat];
    if (!marker) {
      pin = makePin();
      if (raster) {
        var icon = L.divIcon({ html: pin, className: '', iconSize: [20, 20], iconAnchor: [10, 10] });
        marker = L.marker(where, { icon: icon, interactive: false }).addTo(map);
      } else {
        marker = new maplibregl.Marker({ element: pin }).setLngLat(where).addTo(map);
      }
    }
    pin.classList.toggle('stale', position.stale);
    if (raster) marker.setLatLng(where);
    else marker.setLngLat(where);
    if (following) {
      var zoom = centered ? map.getZoom() : 15;
      if (raster) map.setView(where, zoom, { animate: false });
      else map.jumpTo({ center: where, zoom: zoom, pitch:window.tilt||0,bearing:window.course||0 });
      centered = true;
    }
  }

  function renderRoute() {
    if (!map) return;
    var active = route.length >= 2;
    if (raster) {
      if (rasterRoute) rasterRoute.remove();
      rasterRoute = undefined;
      if (active) {
        var latLngs = route.map(function (point) { return [point[1], point[0]]; });
        rasterRoute = L.layerGroup(routeStyles.map(function (style) {
          return L.polyline(latLngs, {
            color: style.color, weight: style.width, opacity: 1, interactive: false
          });
        })).addTo(map);
      }
    } else {
      var source = map.getSource(routeSource);
      if (!source) return;
      source.setData({ type: 'FeatureCollection', features: active ? [{
        type: 'Feature', properties: {}, geometry: { type: 'LineString', coordinates: route }
      }] : [] });
    }
    if (active && !position && following && !centered) {
      var first = route[0];
      if (raster) map.setView([first[1], first[0]], 15, { animate: false });
      else map.jumpTo({ center: first, zoom: 15 });
    }
  }

  function stopFollowing() { following = false; }

  window.onlineMap = {
    setVisible: function (shown) {
      visible = shown;
      if (shown && rasterTiles) retryMap();
      else if (!shown) clearTimeout(tileCheckTimer);
    },
    networkAvailable: function () {
      if (visible && rasterTiles) retryMap();
    },
    update: function (lat, lng, stale) {
      if (!isFinite(lat) || !isFinite(lng)) return;
      position = { lat: lat, lng: lng, stale: stale };
      renderPosition();
    },
    route: function (coordinates) {
      route = coordinates;
      renderRoute();
    },
    locate: function () {
      following = true;
      centered = false;
      renderPosition();
    },
    zoom: function (delta) {
      if (map) {
        if (raster) map.setZoom(map.getZoom() + delta);
        else map.jumpTo({ zoom: map.getZoom() + delta });
      }
    },
    clear: function () {
      position = undefined;
      if (marker) marker.remove();
      marker = undefined;
      centered = false;
    }
  };

  function useRaster() {
    if (raster) return;
    clearTimeout(fallbackTimer);
    clearTimeout(vectorErrorTimer);
    var center = [24, 0];
    var zoom = 2;
    if (map) {
      var lastCenter = map.getCenter();
      center = [lastCenter.lat, lastCenter.lng];
      zoom = Math.round(map.getZoom());
      if (marker) marker.remove();
      map.remove();
    }
    mapElement.className = '';
    mapElement.textContent = '';
    marker = undefined;
    raster = true;
    try {
      map = L.map('map', { zoomControl: false, worldCopyJump: true, doubleClickZoom: false,
        minZoom: 1, maxZoom: 19, fadeAnimation: false }).setView(center, zoom);
      map.attributionControl.setPosition('bottomleft').setPrefix(false);
      rasterTiles = L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
        attribution: '<a href="https://www.openstreetmap.org/copyright">© OpenStreetMap contributors</a>',
        maxZoom: 19, updateWhenIdle: false
      });
      rasterTiles.on('tileloadstart', function (event) {
        visibleTiles.set(event.tile, { requested: Date.now(), retries: 0, zoom: event.coords.z });
        queueTileCheck();
      });
      rasterTiles.on('tileload', function (event) {
        var tile = visibleTiles.get(event.tile);
        if (tile) {
          tile.loaded = true;
          tile.failed = false;
        }
        queueTileCheck();
      });
      rasterTiles.on('tileerror', function (event) {
        var tile = visibleTiles.get(event.tile);
        if (tile) {
          tile.failed = true;
          tile.failedAt = Date.now();
        }
        queueTileCheck();
      });
      rasterTiles.on('tileunload tileabort', function (event) {
        visibleTiles.delete(event.tile);
        queueTileCheck();
      });
      map.on('dragstart', stopFollowing);
      map.on('moveend resize', queueTileCheck);
      // Set the camera before adding the tile layer to avoid fetching a second set of tiles
      // at the opening zoom when the driver's position or route is already available.
      renderPosition();
      renderRoute();
      rasterTiles.addTo(map);
      queueTileCheck();
    } catch (error) { showStatus('Street map unavailable', false); }
  }

  try {
    if (!window.maplibregl) {
      useRaster();
      return;
    }
    map = new maplibregl.Map({
      container: 'map', center: [0, 24], zoom: 1.6, minZoom: 1, maxZoom: 19,
      style: 'https://tiles.openfreemap.org/styles/dark', attributionControl: false,
      renderWorldCopies: true, dragRotate: false, pitchWithRotate: false,
      doubleClickZoom: false, refreshExpiredTiles: true
    });
    map.addControl(new maplibregl.AttributionControl({ compact: false }), 'bottom-left');
    map.touchZoomRotate.disableRotation();
    map.on('dragstart', stopFollowing);
    map.on('error', function (event) {
      if (event.sourceId === routeSource || vectorErrorTimer) return;
      if (event.tile || event.sourceId || !map.isStyleLoaded()) {
        vectorErrorTimer = setTimeout(useRaster, 3500);
      }
    });
    map.on('webglcontextlost', useRaster);
    map.once('idle', function () {
      clearTimeout(fallbackTimer);
      showStatus('', false);
    });
    map.on('style.load', function () {
      map.addSource(routeSource, { type: 'geojson', data: { type: 'FeatureCollection', features: [] } });
      routeStyles.forEach(function (style) {
        map.addLayer({
          id: style.id, type: 'line', source: routeSource,
          layout: { 'line-join': 'round', 'line-cap': 'round' },
          paint: { 'line-color': style.color, 'line-width': style.width }
        });
      });
      renderRoute();
    });
    fallbackTimer = setTimeout(useRaster, 12000);
  } catch (error) { useRaster(); }
};
