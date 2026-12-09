module cache

fn test_memory_cache() {
	mut c := new_cache()
	c.put('k', 'v', 60)
	assert (c.get[string]('k') or { '' }) == 'v'
	assert c.has('k')
	c.forget('k')
	assert !c.has('k')
}

fn test_tagged_cache_and_lock() {
	mut inner := new_cache()
	mut t := new_tagged_cache(mut inner, 'pages')
	t.put('home', 'html', 60)
	assert (t.get('home') or { '' }) == 'html'
	assert t.has('home')
	t.flush_tag()
	assert !t.has('home')
	mut l := new_cache_lock(mut inner, 'deploy', 60)
	assert l.acquire('owner-a')
	assert !l.acquire('owner-b')
	assert l.release('owner-a')
	assert l.acquire('owner-b')
}

fn test_redis_live_or_skip() {
	mut c := new_redis_cache('127.0.0.1', 6379)
	c.connect() or {
		// No server here (CI without services): skip, do not fail.
		return
	}
	c.put('laravel_v_pkg', 'v', 60) or { panic(err) }
	assert (c.get('laravel_v_pkg') or { '' }) == 'v'
	assert (c.increment('laravel_v_pkg_n') or { 0 }) >= 1
	c.forget('laravel_v_pkg') or {}
	c.forget('laravel_v_pkg_n') or {}
	mut first := new_redis_lock(mut c.conn, 'laravel_v_pkg_lock', 10, 'a')
	assert first.acquire() or { panic(err) }
	assert !(first.acquire() or { false })
	assert first.release() or { panic(err) }
	assert redis_throttle_hit(mut c.conn, 'laravel_v_pkg_thr', 1, 60) or { panic(err) }
	assert !(redis_throttle_hit(mut c.conn, 'laravel_v_pkg_thr', 1, 60) or { panic(err) })
	c.forget('laravel_v_pkg_thr') or {}
}
