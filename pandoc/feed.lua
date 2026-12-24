-- Print the RSS feed of the posts in md/writing/.
-- Usage: pandoc lua pandoc/feed.lua
-- The format is described at https://www.rssboard.org/rss-specification
local site = 'https://vaibhavkarve.github.io/'
local posts = dofile('pandoc/posts.lua').read_posts()

local function escape(text)
  return (text:gsub('[&<>]', { ['&'] = '&amp;', ['<'] = '&lt;', ['>'] = '&gt;' }))
end

-- 2026-01-31 -> Sat, 31 Jan 2026 12:00:00 GMT, with English names on every computer.
local days = { 'Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat' }
local months = { 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec' }
local function rss_date(date)
  local year, month, day = date:match('^(%d+)-(%d+)-(%d+)$')
  local noon = os.date('*t', os.time({ year = year, month = month, day = day, hour = 12 }))
  return ('%s, %02d %s %d 12:00:00 GMT'):format(days[noon.wday], noon.day, months[noon.month], noon.year)
end

print('<?xml version="1.0" encoding="UTF-8"?>')
print('<rss version="2.0" xmlns:atom="http://www.w3.org/2005/Atom">')
print('<channel>')
print('  <title>Vaibhav Karve</title>')
print('  <link>' .. site .. 'writing/index.html</link>')
print('  <description>Writing by Vaibhav Karve on data science, mathematics and Python.</description>')
print('  <language>en</language>')
print('  <atom:link href="' .. site .. 'feed.xml" rel="self" type="application/rss+xml" />')
for _, post in ipairs(posts) do
  local address = site .. 'writing/' .. post.name:gsub('%.md$', '.html')
  print('  <item>')
  print('    <title>' .. escape(post.title) .. '</title>')
  print('    <link>' .. address .. '</link>')
  print('    <guid>' .. address .. '</guid>')
  print('    <pubDate>' .. rss_date(post.date) .. '</pubDate>')
  print('    <description>' .. escape(post.description) .. '</description>')
  print('  </item>')
end
print('</channel>')
print('</rss>')
