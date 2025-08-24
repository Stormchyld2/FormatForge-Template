-- dropcaps.lua
-- Pandoc Lua filter to automatically add drop caps to first paragraph of each chapter

function Header(el)
  -- reset state whenever we hit a chapter-level header
  if el.level == 1 then
    first_para = true
  end
end

function Para(el)
  if first_para then
    first_para = false
    -- Only apply if paragraph is non-empty and has text
    if #el.content > 0 then
      local first = el.content[1]
      if first.t == "Str" then
        local text = first.text
        if #text > 1 then
          local first_letter = string.sub(text, 1, 1)
          local rest = string.sub(text, 2)
          -- Replace with lettrine LaTeX
          first.text = "\\lettrine[lines=3]{" .. first_letter .. "}{" .. rest .. "}"
        end
      end
    end
  end
  return el
end
