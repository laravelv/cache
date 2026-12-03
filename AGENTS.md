# Agent Guide — laravel-v/cache

Standalone cache package. `Cache`/`FileCache`/`TaggedCache`/`CacheLock`
share the put/get/has/forget surface; keep them in sync when extending.

- `get[T]` is comptime-typed (`$if T is ...`); add types in `cache.v` only.
- Facade `app_cache` needs `laravel-v/framework` in `.vmodules/laravel`.
- Verify: `v vet . && v test .` (plus stock 0.5.2 loop before push).
