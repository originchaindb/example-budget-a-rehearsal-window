-- Budget a rehearsal window
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.cues (id TEXT PRIMARY KEY, start_sec BIGINT, end_sec BIGINT);

INSERT INTO unishop.cues VALUES ('Open', 0, 25), ('Fade', 25, 30), ('Finale', 90, 105);

SELECT id, end_sec - start_sec AS length
FROM unishop.cues
ORDER BY id;

SELECT MAX(end_sec) - MIN(start_sec) AS span
FROM unishop.cues;
