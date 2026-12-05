CREATE TABLE IF NOT EXISTS votes (id INTEGER PRIMARY KEY, spot TEXT NOT NULL, voter TEXT NOT NULL, voted_at TEXT NOT NULL DEFAULT (datetime('now')));
INSERT OR IGNORE INTO votes (id, spot, voter, voted_at) VALUES
  (1, 'Ramen House', 'Maya', '2026-11-17 10:02'),
  (2, 'Taco Stand', 'Sam', '2026-11-17 10:15'),
  (3, 'Ramen House', 'Priya', '2026-11-17 11:40'),
  (4, 'Green Bowl', 'Leo', '2026-11-17 12:05'),
  (5, 'Ramen House', 'Jordan', '2026-11-18 09:31'),
  (6, 'Taco Stand', 'Alex', '2026-11-18 09:58');
