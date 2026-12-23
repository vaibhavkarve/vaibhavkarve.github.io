-- Wrap each table so that a wide one scrolls on its own instead of widening the page.
function Table(tbl)
  return pandoc.Div({ tbl }, pandoc.Attr('', { 'table-wrapper' }))
end
