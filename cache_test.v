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
