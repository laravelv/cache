# laravelv/cache

[![CI](https://github.com/laravelv/cache/actions/workflows/ci.yml/badge.svg)](https://github.com/laravelv/cache/actions/workflows/ci.yml) [![Version](https://img.shields.io/github/v/tag/laravelv/cache)](https://github.com/laravelv/cache/releases)

Cache drivers for Laravel V (`import laravelv.cache`): in-memory `Cache`
(TTL, typed `get[T]`), `FileCache`, `TaggedCache`, `CacheLock`
(single-process), plus real Redis (`RedisCache`, atomic `RedisLock`,
`redis_throttle_hit` — server required). Facade: `cache.app_cache(app)`.

## Install

```sh
mkdir -p .vmodules/laravelv
git clone https://github.com/laravelv/cache .vmodules/laravelv/cache
git -C .vmodules/laravelv/cache checkout v0.7.1
git clone https://github.com/laravelv/laravel .vmodules/laravelv/laravel
git -C .vmodules/laravelv/laravel checkout v0.7.1
```

## Use

```v
import laravelv.cache

mut c := cache.new_cache()
c.put('k', 'v', 60)
v := c.get[string]('k') or { '' }
mut t := cache.new_tagged_cache(mut c, 'pages')
mut l := cache.new_cache_lock(mut c, 'deploy', 60)
```

`get[T]` supports `string/int/bool/f64`; anything else returns `none`.

## License

MIT — see [LICENSE](LICENSE).
