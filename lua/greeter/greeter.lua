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
    if vim.fn.argc() > 0 then return true end

    local lines = vim.api.nvim_buf_get_lines(0, 0, 2, false)
    if #lines > 1 or (#lines == 1 and lines[1]:len() > 0) then return true end

    local curr_buf = vim.api.nvim_get_current_buf()
    for _, win in pairs(vim.api.nvim_list_wins()) do
        local buf = vim.api.nvim_win_get_buf(win)
        if buf ~= curr_buf and vim.bo[buf].buflisted then return true end
    end

    if not vim.o.modifiable then return true end

    for _, arg in pairs(vim.v.argv) do
        if arg == "--startuptime"
        then return false
        end

        if arg == "-b"
            -- commands, typically used for scripting
            or arg == "-c" or vim.startswith(arg, "+")
            or arg == "-S"
        then return true
        end
    end

    return false
end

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
    vim.cmd([[silent! %s/\s\+$//]])

	local logo_centered = {}
	local width = string.len(logo_lines[1]);
	local offset = horizontal_middle - (width * 0.5);
	for linenr, line in ipairs(logo_lines) do
		logo_centered[linenr] = string.rep(" ", offset - 1) .. line;
	end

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
