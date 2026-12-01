const cacheName = "twordle-v4.7123";
self.addEventListener("activate", event => {event.waitUntil(caches.keys().then(keys => Promise.all(keys.filter(key => key !== cacheName).map(key => caches.delete(key)))));});
self.addEventListener("install", event=>{event.waitUntil(caches.open(cacheName).then(cache=>cache.addAll(["./", "./index.html", "./manifest.json", "./Definitions.json", "./SOWPODS5.txt", "./Twordle.txt", "./icon-192.png", "./icon-512.png"])));});
self.addEventListener("fetch", event=>{event.respondWith(caches.match(event.request).then(response=>response || fetch(event.request)));});
