-- Public, human-readable volunteer names used by ?name= links.
ALTER TABLE volunteers ADD COLUMN name TEXT;

-- Give existing accounts a usable temporary link name based on their IDs.
UPDATE volunteers
SET name = lower(id)
WHERE name IS NULL;

CREATE UNIQUE INDEX IF NOT EXISTS idx_volunteers_name_nocase
ON volunteers(name COLLATE NOCASE);
