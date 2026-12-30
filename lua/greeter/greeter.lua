local greeter = {};

local set_opt = vim.api.nvim_set_option_value

local logo_lines = {
	"                                              ░▄                ",
	"                                             ▄█░                ",
	"▄▄▄ ▄▄▄       ▄▄▄▄▄      ▄▄▄▄     ▄▄▄  ▄▄▄▄ ▐▒▓▌ ▄▄▄ ▄▄▄   ▄▄   ",
	"▐░░░░░░░▄   ▄▒▒▒▒▒▒▒▄  ▄▒▒▒▒▒▒▄  ▐░▒▒ ▐▒▒▒▓  ▀░  ▐░░░░░░░▄░░░░▄ ",
	"▐▒▒▒▀░░▒▒▒ ▐▒▒▒▀▐▒▒▒▓ ▐▒▒▒▀▐▒▒▒▌ ▐▒▒▒ ▐▒▒▒▓  ▄▄▄ ▐▒▒▒▀░░▒▒▀░░▒▒▒",
	"▐▓▓▒ ▐▒▒▓▓ ▐▓▓▓ ▐▓▓▓▓ ▐▓▓▓ ▐▓▓▓█ ▐▓▓▓ ▐▓▓▓█ ▐▒▒▒ ▐▓▓▒ ▐▒▒▓ ▐▒▒▓▓",
	"▐██▓ ▐▓▓██ ▐███ ▐██▀▀ ▐███ ▐████ ▐███ ▐████ ▐▓▓▒ ▐██▓ ▐▓▓█ ▐▓▓██",
	"▐███ ▐████ ▐███▄▀▀▀   ▐███ ▐████ ▐███ ▐████ ▐██▓ ▐███ ▐███ ▐████",
	"▐▓▓█ ▐█▓▓▓ ▐▓▓▓  ▄▄▄▄ ▐▓▓▓ ▐▓▓██ ▐▓▓▓ ▐▓▓██ ▐███ ▐▓▓█ ▐█▓▓ ▐█▓▓▓",
	"▐▒▓▓ ▐▓▓▒▒ ▐▒▒▒  ▒▓▓▓ ▐▒▒▒ ▐▒▓▓▓ ▐▒▒▒ ▐▒▓▓▌ ▐███ ▐▒▓▓ ▐▓▓▒ ▐▓▓▒▒",
	"▐▒▒▒ ▐▒▒▒░ ▐░░░▄▓▒▒▒▌ ▐░░░▄█▒▒▒▌  ▐░░▄█▒▒▌  ▐▓▓▓ ▐▒▒▒      ▐▒▒▒░",
	"▐░░░ ▐░░░░  ▀▓█░░░▓▀   ▀▓█░░░▓▀    ▀▀░░▀▀   ▐▒▒▒ ▐░░░      ▐░░░░",
};

local function should_skip_greet()
    -- don't start when opening a file
    if vim.fn.argc() > 0 then return true end

    -- Do not open alpha if the current buffer has any lines (something opened explicitly).
    local lines = vim.api.nvim_buf_get_lines(0, 0, 2, false)
    if #lines > 1 or (#lines == 1 and lines[1]:len() > 0) then return true end

    -- Skip when there are other listed buffers in windows.
    local curr_buf = vim.api.nvim_get_current_buf()
    for _, win in pairs(vim.api.nvim_list_wins()) do
        local buf = vim.api.nvim_win_get_buf(win)
        if buf ~= curr_buf and vim.bo[buf].buflisted then return true end
    end

    -- Handle nvim -M
    if not vim.o.modifiable then return true end

    ---@diagnostic disable-next-line: undefined-field
    for _, arg in pairs(vim.v.argv) do
        -- whitelisted arguments
        -- always open
        if arg == "--startuptime"
        then return false
        end

        -- blacklisted arguments
        -- always skip
        if arg == "-b"
            -- commands, typically used for scripting
            or arg == "-c" or vim.startswith(arg, "+")
            or arg == "-S"
        then return true
        end
    end

    -- base case: don't skip
    return false
end

--@param on_vimenter: ?bool optional
--@param fon: ?table optional
function greeter.start(on_vimenter, conf)
	if on_vimenter and should_skip_greet() then
		return;
	end

	local buffer = vim.api.nvim_get_current_buf();
	local curr_win = vim.api.nvim_get_current_win();

	local window_width = vim.api.nvim_win_get_width(curr_win);
	local horizontal_middle = window_width * 0.5;

	set_opt("modifiable", true, { buf = 0 })
    vim.api.nvim_buf_set_lines(0, 0, -1, true, {})
    --vim.api.nvim_buf_set_lines(0, 0, -1, false, "welcome to neovim broda")
    vim.cmd([[silent! %s/\s\+$//]]) -- clear trailing whitespace
    --[[ for linenr, line in ipairs(startup.lines) do
        vim.api.nvim_buf_add_highlight(0, 0, line[4], linenr - 1, 0, -1)
    end ]]--

	--[[for linenr, line in ipairs(logo_lines) do
		local width = string.len(line);
		local offset = horizontal_middle - (width * 0.5);
        --vim.api.nvim_buf_add_highlight(0, 0, -1, linenr, offset, -1)
    	vim.api.nvim_buf_set_lines(0, offset, -1, false, line);
	end ]]--

	local logo_centered = {}
	local width = string.len(logo_lines[1]);
	local offset = horizontal_middle - (width * 0.5);
	for linenr, line in ipairs(logo_lines) do
		logo_centered[linenr] = string.format("%-" .. (offset - 5) .. "s %s", " ", line);
	end

	--vim.api.nvim_buf_add_highlight(0, 0, -1, linenr, offset, -1)
	vim.api.nvim_buf_set_lines(0, 0, -1, false, logo_centered);

    set_opt("modifiable", false, { buf = 0 })
	vim.bo[buffer].buftype = "nofile"
	vim.bo[buffer].bufhidden = "wipe"
	vim.bo[buffer].swapfile = false
	vim.bo[buffer].modified = false
end

function greeter.setup()
	local group_id = vim.api.nvim_create_augroup("greeter_start", { clear = true })
    vim.api.nvim_create_autocmd("VimEnter", {
        group = group_id,
        pattern = "*",
        nested = true,
        callback = function()
			greeter.start(true, config)
        end,
    })
end

return greeter;
