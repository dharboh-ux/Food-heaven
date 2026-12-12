// Food Heaven v4.1: retire legacy worker without deleting recipe storage.
self.addEventListener('install',e=>e.waitUntil(self.skipWaiting()));
self.addEventListener('activate',e=>e.waitUntil((async()=>{for(const k of await caches.keys())if(/^mise-shell-v[123]$/.test(k))await caches.delete(k);await self.clients.claim();await self.registration.unregister()})()));
