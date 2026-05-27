-- Set up the keybinding
vim.api.nvim_set_keymap("n", "<leader>r", ":lua RunCommandInTmux()<CR>", { noremap = true, silent = true })

function RunCommandInTmux()

    vim.cmd(":w")
    
    local filename = vim.fn.expand("%:p") -- get current path and expand to full path
    local run_sh = vim.fn.expand("%:p:h") .. "/run.sh" -- get dir of cur file

    -- check if run exists
    if vim.fn.filereadable(run_sh) == 1 then
        os.execute("bash " .. run_sh .. " >/dev/null 2>&1 &") -- run it directly

        return -- early return
    end

    local filetype = vim.bo.filetype
    
    local command
    if filetype == "javascript" or filetype == "typescript" then
        command = "node " .. filename
    elseif filetype == "cpp" then
        command = "g++ " .. filename .. " -o /tmp/output && /tmp/output"
    elseif filetype == "c" then
        command= "gcc " .. filename .. " -o /tmp/output && /tmp/output"
    elseif filetype == "python" then
        command = "python3 " .. filename
    elseif filetype == "lua" then
        command = "lua " .. filename
    elseif filetype == "html" then
        command = "explorer.exe $(wslpath -w " .. filename .. ")"
    elseif filetype == "cs" then
        command = "dotnet run"
    else
        print("No command configured for this file type: " .. filetype)
        return
    end
    
    local tmux_command = "tmux split-window -v '" .. command .. "; echo \"Press q to close...\"; while read -n 1 0s key; do [[ \"$key\" == \"q\" ]] && break; done; tmux kill-pane'"
    os.execute(tmux_command)
end

