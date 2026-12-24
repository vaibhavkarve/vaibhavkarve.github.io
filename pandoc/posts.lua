-- The posts in md/writing/: every page there with a date in its header, newest first.
--
-- As a Pandoc filter, fill each "posts" block of a page with the list of posts:
--   ::: {.posts prefix="writing/" limit=3}
--   :::
-- "prefix" is the path from the page to md/writing/, and "limit" is how many to show.
-- pandoc/feed.lua uses the same list for the RSS feed.
local folder = 'md/writing'

local function read_posts()
  local posts = {}
  for _, name in ipairs(pandoc.system.list_directory(folder)) do
    if name:match('^[^.].*%.md$') then
      local file = assert(io.open(folder .. '/' .. name, 'r'))
      local meta = pandoc.read(file:read('a'), 'markdown').meta
      file:close()
      if meta.date then
        local date = pandoc.utils.stringify(meta.date)
        assert(date:match('^%d%d%d%d%-%d%d%-%d%d$'), name .. ': write the date as 2026-01-31')
        table.insert(posts, {
          name = name,
          date = date,
          title = pandoc.utils.stringify(meta.title),
          description = pandoc.utils.stringify(meta.description),
        })
      end
    end
  end
  table.sort(posts, function(a, b)
    if a.date == b.date then return a.name < b.name end
    return a.date > b.date
  end)
  return posts
end

local function Div(div)
  if not div.classes:includes('posts') then return nil end
  local prefix = div.attributes.prefix or ''
  local limit = tonumber(div.attributes.limit) or math.huge
  local items = {}
  for i, post in ipairs(read_posts()) do
    if i > limit then break end
    table.insert(items, {
      pandoc.Plain({
        pandoc.Link(post.title, prefix .. post.name),
        pandoc.Str(' (' .. post.date .. ')'),
        pandoc.LineBreak(),
        pandoc.Str(post.description),
      }),
    })
  end
  return pandoc.BulletList(items)
end

return { { Div = Div }, read_posts = read_posts }
