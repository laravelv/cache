# Agent Guide — laravelv/cache

Standalone cache package. `Cache`/`FileCache`/`TaggedCache`/`CacheLock`
share the put/get/has/forget surface; keep them in sync when extending.

- `get[T]` is comptime-typed (`$if T is ...`); add types in `cache.v` only.
- Facade `app_cache` needs `laravelv/laravel` in `.vmodules/laravelv/laravel`.
- Verify: `v vet . && v test .` (plus stock 0.5.3 loop before push).
