-- Projects with a small logo, pandoc/icons/NAME.svg, shown in front of links that mention them.
-- Case matters: graphsat is the package, and GraphSAT is the problem that papers and talks are about.
local projects = {
  'distribution-algebra', 'graphsat', 'kaprekar', 'Kaprekar', 'multihypergraph', 'mutatest2', 'normal-form', 'orrery',
}

-- The project named in the text of a link, if any.
local function project(link)
  local text = pandoc.utils.stringify(link)
  for _, name in ipairs(projects) do
    if text:find(name, 1, true) then return name:lower() end
  end
end

-- True for a link around a picture, such as a banner or a drawing, which needs no logo.
local function has_image(link)
  local found = false
  local function find() found = true end
  link:walk { Image = find, RawInline = find }
  return found
end

-- The logo as HTML on one line.
local function logo(name)
  local file = assert(io.open('pandoc/icons/' .. name .. '.svg', 'r'))
  local svg = file:read('a'):gsub('%s*\n%s*', '')
  file:close()
  return svg
end

function Link(link)
  -- Point links between pages at the generated HTML: [Git](git_workflow.md) -> git_workflow.html
  if not link.target:match('^%a[%w+.-]*:') then
    link.target = link.target:gsub('%.md$', '.html'):gsub('%.md#', '.html#')
  end

  local name = not has_image(link) and project(link)
  if name then
    -- Part of the page, not an image file, so that its colors follow the theme button.
    link.content:insert(1, pandoc.RawInline('html', logo(name)))
    link.classes:insert('with-icon')
  end
  return link
end
