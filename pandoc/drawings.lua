-- Replace []{.drawing name="torus"} by the drawing in pandoc/drawings/torus.svg. The drawing
-- becomes part of the page, not an image file, so that its colors follow the theme button.
function Span(span)
  if not span.classes:includes('drawing') then return nil end
  local file = assert(io.open('pandoc/drawings/' .. span.attributes.name .. '.svg', 'r'))
  local svg = file:read('a'):gsub('%s*\n%s*', '')
  file:close()
  return pandoc.RawInline('html', svg)
end
