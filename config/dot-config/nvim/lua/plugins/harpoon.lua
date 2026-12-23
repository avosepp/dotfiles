local function list()
  return require("harpoon"):list()
end

local keys = {
  { "<leader>a", function() list():add() end, desc = "Harpoon: add this file" },
  {
    "<leader>h",
    function()
      local harpoon = require("harpoon")
      harpoon.ui:toggle_quick_menu(harpoon:list())
    end,
    desc = "Harpoon: show the list",
  },
}
for i = 1, 4 do
  table.insert(keys, { "<leader>" .. i, function() list():select(i) end, desc = "Harpoon: go to file " .. i })
end

return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = keys,
  config = function()
    require("harpoon"):setup()
  end,
}
