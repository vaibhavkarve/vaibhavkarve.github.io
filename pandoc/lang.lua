-- With "emphasis-lang: de" in a page's header, mark *emphasized* text as German,
-- so that screen readers pronounce it correctly.
function Pandoc(doc)
  local lang = doc.meta['emphasis-lang']
  if not lang then return doc end
  return doc:walk({
    Emph = function(emph)
      return pandoc.Span({ emph }, { lang = pandoc.utils.stringify(lang) })
    end
  })
end
