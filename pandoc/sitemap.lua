-- Print the sitemap page as Markdown.
-- Usage (from inside md/): pandoc lua ../pandoc/sitemap.lua index.md de/verbs.md ...
local dirs, pages = {}, {}

for _, path in ipairs(arg) do
  local dir = path:match('^(.*)/[^/]*$') or ''
  local file = assert(io.open(path, 'r'))
  local title = pandoc.utils.stringify(pandoc.read(file:read('a'), 'markdown').meta.title or path)
  file:close()
  if not pages[dir] then
    pages[dir] = {}
    table.insert(dirs, dir)
  end
  table.insert(pages[dir], { title = title, path = path })
end

table.sort(dirs)
print('---\ntitle: Sitemap\ndescription: "All the pages on this website."\n---\n')
for _, dir in ipairs(dirs) do
  local indent = ''
  if dir ~= '' then
    print('- ' .. dir)
    indent = '  '
  end
  table.sort(pages[dir], function(a, b) return a.title:lower() < b.title:lower() end)
  for _, page in ipairs(pages[dir]) do
    print(('%s- [%s](%s)'):format(indent, page.title, page.path))
  end
end
