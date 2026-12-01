local CELL_STYLE = 'border: 1px solid black; padding: 4px 8px;'
local TABLE_STYLE = 'border-collapse: collapse; border: 1px solid black;'

local function style_rows(rows)
  for _, row in ipairs(rows) do
    for _, cell in ipairs(row.cells) do
      cell.attributes.style = CELL_STYLE
    end
  end
end

function Table(tbl)
  tbl.attributes.style = TABLE_STYLE
  style_rows(tbl.head.rows)
  for _, body in ipairs(tbl.bodies) do
    style_rows(body.head)
    style_rows(body.body)
  end
  style_rows(tbl.foot.rows)
  return tbl
end
