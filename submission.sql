-- 1) April 2048 forum posts mentioning EmptyStack
--    Found the brag post: author = smart-money-44
SELECT id, author, date, title, content
FROM forum_posts
WHERE date >= '2048-04-01' AND date < '2048-05-01'
  AND (title ILIKE '%emptystack%' OR content ILIKE '%emptystack%');

-- 2) Get that forum author's name
--    Result: first/last name = Brad Steele
SELECT username, first_name, last_name
FROM forum_accounts
WHERE username = 'smart-money-44';

-- 3) Other forum accounts with last name Steele (find the relative/dad)
SELECT username, first_name, last_name
FROM forum_accounts
WHERE last_name = 'Steele';

-- 4) EmptyStack employee with last name Steele (the insider)
SELECT *
FROM emptystack_accounts
WHERE last_name = 'Steele';

-- 5) Insider credentials used to log into `node mainframe`
SELECT username, password
FROM emptystack_accounts
WHERE last_name = 'Steele';

-- 6) Message about the taxi project (reveals admin + project code)
--    Found subject "Project TAXI"; sender ("from") = your-boss-99
SELECT id, "from", "to", subject, body
FROM emptystack_messages
WHERE subject ILIKE '%taxi%' OR body ILIKE '%taxi%';

-- 7) Admin credentials (sender from Step 6)
SELECT username, password
FROM emptystack_accounts
WHERE username = 'your-boss-99';

-- 8) Project ID for code 'TAXI' (used in `node mainframe -stop`)
SELECT id, code
FROM emptystack_projects
WHERE code ILIKE 'TAXI';