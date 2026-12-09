module cache

import laravelv.laravel

// app_cache resolves the shared Cache from the container.
// Bind it in a provider: `app.bind[cache.Cache](cache.new_cache())`.
pub fn app_cache(app &laravel.Application) &Cache {
	return app.make[Cache]()
}
