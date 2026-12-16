-- Make a spoken vocabulary deck
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.vocabulary (id TEXT PRIMARY KEY, word TEXT, meaning TEXT, box_no BIGINT);

INSERT INTO unishop.vocabulary VALUES ('A', 'shore', 'beach', 1), ('B', 'swift', 'fast', 3), ('C', 'tiny', 'small', 1);

SELECT word, box_no
FROM unishop.vocabulary
ORDER BY box_no, word;

SELECT word, meaning
FROM unishop.vocabulary
WHERE box_no = 1
ORDER BY word;
