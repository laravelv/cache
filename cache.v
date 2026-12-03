module cache

import time

// CacheEntry stores a cached value and its expiry.
struct CacheEntry {
	value      string
	expires_at i64
}

// Cache is an in-memory cache.
@[heap]
pub struct Cache {
mut:
	store map[string]CacheEntry
}

pub fn new_cache() Cache {
	return Cache{
		store: map[string]CacheEntry{}
	}
}

pub fn (mut c Cache) put(key string, value string, seconds int) {
	mut expires := i64(0)
	if seconds > 0 {
		expires = time.now().unix() + seconds
	}
	c.store[key] = CacheEntry{
		value:      value
		expires_at: expires
	}
}

pub fn (c Cache) get[T](key string) ?T {
	entry := c.store[key] or { return none }
	if entry.expires_at > 0 && time.now().unix() > entry.expires_at {
		return none
	}
	val := entry.value
	$if T is string {
		return val
	} $else $if T is int {
		mut ok := val.len > 0
		mut has_digit := false
		for ch in val {
			if ch >= `0` && ch <= `9` {
				has_digit = true
			} else if !(ch == `+` || ch == `-`) {
				ok = false
				break
			}
		}
		if !ok || !has_digit {
			return none
		}
		return val.int()
	} $else $if T is bool {
		return val == 'true'
	} $else $if T is f64 {
		mut ok := val.len > 0
		mut has_digit := false
		for ch in val {
			if ch >= `0` && ch <= `9` {
				has_digit = true
			} else if !(ch == `+` || ch == `-` || ch == `.`) {
				ok = false
				break
			}
		}
		if !ok || !has_digit {
			return none
		}
		return val.f64()
	} $else {
		_ = val
		return none
	}
}

pub fn (mut c Cache) forget(key string) {
	c.store.delete(key)
}

pub fn (mut c Cache) flush() {
	c.store.clear()
}

pub fn (c Cache) keys() []string {
	mut out := []string{}
	for k, _ in c.store {
		out << k
	}
	return out
}

pub fn (c Cache) has(key string) bool {
	if entry := c.store[key] {
		if entry.expires_at > 0 && time.now().unix() > entry.expires_at {
			return false
		}
		return true
	}
	return false
}
