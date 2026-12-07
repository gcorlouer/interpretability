-- Start appendices on a new page; mark the end of the main body.
function Header(el)
  if el.level == 1 and pandoc.utils.stringify(el.content):match("^Appendices") then
    return {
      pandoc.RawBlock("latex", "\\clearpage\\appendix"),
      el
    }
  end
end
