vim.o.number = true
vim.o.relativenumber = true
vim.g.mapleader = " "
vim.o.termguicolors = true

-- Persistencia de historial, búsqueda e interfaz
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = "yes"
vim.o.cursorline = true
vim.o.scrolloff = 8
vim.o.sidescrolloff = 8
vim.o.updatetime = 250
vim.o.timeoutlen = 300
vim.o.splitright = true
vim.o.splitbelow = true

-- Indentación base (ftplugin/lua.lua la ajusta a 2 espacios en Lua)
vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.softtabstop = 4

-- Solo activa unnamedplus si hay proveedor de portapapeles en el entorno,
-- evitando avisos en :checkhealth cuando no está instalado wl-copy/xclip.
if vim.fn.has("clipboard") == 1 then
  vim.o.clipboard = "unnamedplus"
end

-- Providers opcionales que no usas: evita los warnings de :checkhealth.
-- Si algún día instalas `pip install pynvim` o `npm i -g neovim`, borra la línea.
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

-- Iconos de diagnóstico (antes estaban mal colocados dentro de lazy.ui.icons)
vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  float = { border = "rounded", source = true },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = " ",
      [vim.diagnostic.severity.WARN] = " ",
      [vim.diagnostic.severity.HINT] = " ",
      [vim.diagnostic.severity.INFO] = " ",
    },
  },
})

-- Sin esto, Neovim puede tomar los .pl como Perl.
vim.filetype.add({ extension = { pl = "prolog", pro = "prolog" } })
