export async function onRequestGet({ env }) {
  const headers = { 'Cache-Control': 'no-store' };
  try {
    const [periods, settings] = await env.DB.batch([
      env.DB.prepare("SELECT starts_on, ends_on FROM reservations WHERE status='confirmada' AND ends_on >= date('now','-1 day') ORDER BY starts_on"),
      env.DB.prepare('SELECT coverage_end FROM calendar_settings WHERE id=1')
    ]);
    return Response.json({
      blocks: periods.results.map(row => [row.starts_on, row.ends_on]),
      coverageEnd: settings.results[0].coverage_end
    }, { headers });
  } catch {
    return Response.json({ error: 'Agenda temporariamente indisponível' }, { status: 503, headers });
  }
}
