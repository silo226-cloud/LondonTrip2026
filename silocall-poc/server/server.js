// SiloCall POC server - stage 1. No dependencies: node server.js
const http = require('http');
const PORT = process.env.PORT || 8080;
const log = [];

http.createServer((req, res) => {
  const url = new URL(req.url, 'http://x');
  const entry = {
    time: new Date().toISOString(),
    path: url.pathname,
    query: Object.fromEntries(url.searchParams),
    ip: req.headers['cf-connecting-ip'] || req.headers['x-forwarded-for'] || req.socket.remoteAddress,
    userAgent: req.headers['user-agent'] || '',
  };

  if (url.pathname === '/ping') {
    log.push(entry);
    console.log('PING', JSON.stringify(entry));
    res.writeHead(200, { 'Content-Type': 'application/json' });
    return res.end(JSON.stringify({ ok: true, serverTime: entry.time }));
  }
  if (url.pathname === '/log') {
    res.writeHead(200, { 'Content-Type': 'application/json' });
    return res.end(JSON.stringify(log.slice(-50), null, 2));
  }
  res.writeHead(404); res.end();
}).listen(PORT, () => console.log(`SiloCall POC server on :${PORT}`));
