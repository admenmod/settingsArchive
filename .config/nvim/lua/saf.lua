-- SAF Mojo синхронизация
local MOJO_URI = vim.env.MOJO_URI or ""

-- Автозагрузка из SAF при открытии ~/saf/mojo/*
vim.api.nvim_create_autocmd("BufReadPre", {
  pattern = "~/saf/mojo/**",
  callback = function(ev)
    local filename = vim.fn.fnamemodify(ev.file, ":t")
    local saf_cmd = "termux-saf-read '" .. MOJO_URI .. "/" .. filename .. "'"
    local content = vim.fn.system(saf_cmd)
    if vim.v.shell_error == 0 then
      vim.api.nvim_buf_set_lines(ev.buf, 0, -1, false, vim.split(content, "\n"))
      print("🔄 Загружен из Mojo: " .. filename)
    end
  end,
})

-- Автосохранение в SAF при записи
vim.api.nvim_create_autocmd("BufWritePost", {
  pattern = "~/saf/mojo/**",
  callback = function(ev)
    local filename = vim.fn.fnamemodify(ev.file, ":t")
    vim.fn.system("cat " .. ev.file .. " | termux-saf-write '" .. MOJO_URI .. "/" .. filename .. "'")
    print("✅ Синхронизировано в Mojo: " .. filename)
  end,
})

-- Создать буфер-менеджер Mojo файлов
vim.keymap.set("n", "<leader>mm", ":edit ~/saf/mojo/", { desc = "Mojo Files" })
