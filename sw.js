const cacheName = "twordle-v5.0";
self.addEventListener("install",event=>{self.skipWaiting();
event.waitUntil(caches.open(cacheName).then(cache=>cache.addAll(["./", "./index.html", "./manifest.json", "./Definitions.json", "./SOWPODS5.txt", "./Twordle.txt", "./Basic.txt", "./icon-192.png", "./icon-512.png"])));});
self.addEventListener("activate",event=>{event.waitUntil(caches.keys().then(keys=> Promise.all(keys.filter(key=>key !== cacheName).map(key=>caches.delete(key)))));
self.clients.claim();});
self.addEventListener("fetch",event=>{if(event.request.mode === "navigate"){event.respondWith(fetch(event.request).then(response=>{const copy = response.clone();
caches.open(cacheName).then(cache=>cache.put("./index.html",copy));
return response;}).catch(()=>caches.match("./index.html")));
return;}
event.respondWith(caches.match(event.request).then(response=>response || fetch(event.request)));});
