// GET /api/s/:id  →  { name, doc, assets }   Cached for a day; links expire after a year.
import { json, KEEP } from './_lib.js';

export async function onRequestGet({ params, env }) {
  const id = String(params.id || '');
  if (!/^[a-z0-9]{4,16}$/.test(id)) return json({ error: 'not_found' }, 404);
  const row = await env.DB.prepare('SELECT name, doc FROM shares WHERE id = ? AND created >= ?').bind(id, Date.now() - KEEP).first();
  if (!row) return json({ error: 'not_found' }, 404);
  const d = JSON.parse(row.doc);
  return json({ name: row.name, doc: d.doc, assets: d.assets || {} }, 200, { 'cache-control': 'public, max-age=86400' });
}
