import path from 'node:path';
import { resolveSiteRoot } from '../src/lib/server/site-root.ts';

export const PORTAL = path.resolve(import.meta.dirname, '..');
export const SITE = resolveSiteRoot(PORTAL);
