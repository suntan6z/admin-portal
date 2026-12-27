import fs from 'node:fs';
import path from 'node:path';

/**
 * Where the Hugo site lives on disk.
 *
 * The portal is its own repository, checked out next to personal-site:
 *
 *   github/admin-portal
 *   github/personal-site
 *
 * SITE_ROOT overrides that. A parent directory that already looks like the
 * site is accepted too, so an older nested checkout still works.
 */
export function resolveSiteRoot(portalRoot = process.cwd(), explicit = process.env.SITE_ROOT): string {
	if (explicit) return path.resolve(explicit);
	const sibling = path.resolve(portalRoot, '..', 'personal-site');
	if (fs.existsSync(path.join(sibling, 'hugo.toml'))) return sibling;
	const parent = path.resolve(portalRoot, '..');
	if (fs.existsSync(path.join(parent, 'hugo.toml'))) return parent;
	return sibling;
}
