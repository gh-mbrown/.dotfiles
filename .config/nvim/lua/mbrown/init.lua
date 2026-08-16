vim.iter(vim.split(vim.fn.glob(vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":h") .. "/*"), "\n",
    { trimempty = true }))
    :map(function(f)
        return vim.fn.fnamemodify(f, ":h:t") .. "." .. vim.fn.fnamemodify(f, ":t:r")
    end)
    :filter(function(f)
        return f ~= "mbrown.init"
    end)
    :each(require)
