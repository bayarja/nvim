-- Гаднаас (AI, git) өөрчлөгдсөн файлыг автоматаар дахин унших
vim.o.autoread = true

local group = vim.api.nvim_create_augroup("bb_autoread", { clear = true })

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  group = group,
  callback = function()
    -- Command-line горимд checktime дуудвал алдаа өгнө
    if vim.fn.mode() ~= "c" then
      vim.cmd("checktime")
    end
  end,
})

-- Дахин уншигдсан үед мэдэгдэх
vim.api.nvim_create_autocmd("FileChangedShellPost", {
  group = group,
  callback = function()
    vim.notify("Файл диск дээр өөрчлөгдсөн тул дахин уншлаа", vim.log.levels.INFO)
  end,
})
