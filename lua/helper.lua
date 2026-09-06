function RequireDir(dirname)
  local files = vim.fn.readdir(vim.fn.stdpath("config") .. "/lua/" .. dirname)
  if not files then
    return
  end

  for _, name in ipairs(files) do
    ---@cast name string
    local path = dirname .. "/" .. name:sub(0, -5)
    require(path)
  end
end
