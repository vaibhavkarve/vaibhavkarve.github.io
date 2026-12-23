-- Point links between pages at the generated HTML: [Git](git_workflow.md) -> git_workflow.html
function Link(link)
  if not link.target:match('^%a[%w+.-]*:') then
    link.target = link.target:gsub('%.md$', '.html'):gsub('%.md#', '.html#')
  end
  return link
end
