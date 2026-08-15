// Admin API (no auth for speed — add basic auth later if wanted)
app.get('/adminapi/list', (req, res) => {
  try {
    const lines = fs.readFileSync(path.join(DATA_DIR, 'captures.jsonl'), 'utf8').trim().split('\n').filter(Boolean);
    const data = lines.map(l => JSON.parse(l));
    res.json(data.slice(-200));
  } catch(e) { res.json([]); }
});
app.get('/adminapi/get/:id', (req, res) => {
  try {
    const f = path.join(DATA_DIR, `session_${req.params.id}.json`);
    res.json(JSON.parse(fs.readFileSync(f, 'utf8')));
  } catch(e) { res.status(404).json({error:'not found'}); }
});
