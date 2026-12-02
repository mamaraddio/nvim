-- Wraps a Lua function + optional arguments into a zero-argument callback.
-- Passes through raw keystroke strings (like "<C-w>h") untouched.
_G.bind = function(fn, ...)
  local count = select("#", ...)
  if type(fn) == "string" or count == 0 then return fn end -- Return the function directly if no arguments were passed (zero wrapper overhead) or if it is a string (Neovim built-in command)
  local args = { ... }
  return function() fn(unpack(args, 1, count)) end -- Return a closure that calls 'fn' with the bound arguments when the key is pressed
end

-- Custom function to move current or selected lines up/down
_G.move_lines = function(direction)
  local is_visual = vim.fn.mode():find("[vV\22]") ~= nil
  if is_visual then vim.cmd.normal({ "\27", bang = true }) end
  local start_line, end_line = vim.fn.line(is_visual and "'<" or "."), vim.fn.line(is_visual and "'>" or ".")
  local destination = direction > 0 and math.min(vim.fn.line("$"), end_line + vim.v.count1) or math.max(0, start_line - 1 - vim.v.count1)
  if (direction > 0 and end_line < vim.fn.line("$")) or (direction < 0 and start_line > 1) then
    vim.cmd.move({ range = { start_line, end_line }, args = { tostring(destination) } })
    vim.cmd.normal({ is_visual and "gv=gv" or "==", bang = true })
  elseif is_visual then
    vim.cmd.normal({ "gv", bang = true })
  end
end

-- Valuta vim.v.count1 dinamicamente alla pressione del tasto e lo concatena al comando
_G.counted_cmd = function(keys)
  return function() return vim.v.count1 .. keys end
end
