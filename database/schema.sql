DROP TABLE IF EXISTS blocks, topics, chapters;

CREATE TABLE chapters (
    id       SERIAL PRIMARY KEY,
    title    TEXT    NOT NULL,
    position INTEGER NOT NULL UNIQUE
);

CREATE TABLE topics (
    id         SERIAL PRIMARY KEY,
    chapter_id INTEGER NOT NULL REFERENCES chapters(id) ON DELETE CASCADE,
    slug       TEXT    NOT NULL UNIQUE,
    title      TEXT    NOT NULL,
    position   INTEGER NOT NULL,
    UNIQUE (chapter_id, position)
);

CREATE TABLE blocks (
    id       SERIAL PRIMARY KEY,
    topic_id INTEGER NOT NULL REFERENCES topics(id) ON DELETE CASCADE,
    kind     TEXT    NOT NULL CHECK (kind IN ('heading', 'text', 'code')),
    content  TEXT    NOT NULL,
    position INTEGER NOT NULL,
    UNIQUE (topic_id, position)
);
