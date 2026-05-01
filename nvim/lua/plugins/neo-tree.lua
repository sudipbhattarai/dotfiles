return {
    {
        "nvim-neo-tree/neo-tree.nvim",
        lazy = false,
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        },
        config = function()
            -- Persistent diff state
            local diff_node = nil
            local diff_name = nil

            require("nvim-web-devicons").set_icon({
                root = {
                    icon = "√",
                    color = "#E5533D", -- Orange-red
                    name = "RootFile",
                },
            })

            require("neo-tree").setup({
                filesystem = {
                    use_trash_can = true,

                    filtered_items = {
                        visible = true,
                        hide_dotfiles = false,
                        hide_gitignored = false,
                        never_show = { ".DS_Store" },
                    },
                    window = {
                        mappings = {
                            ["o"] = "system_open", -- external open
                            ["D"] = "diff_files", -- diff two files
                            ["d"] = "trash_files", -- move to trash
                        },
                    },
                },

                commands = {
                    trash_files = function(state)
                        local node = state.tree:get_node()
                        if not node then
                            return
                        end

                        local path = node:get_id()
                        local confirm = vim.fn.confirm("Trash " .. node.name .. "?", "&Yes\n&No", 2)

                        if confirm ~= 1 then
                            return
                        end

                        vim.fn.jobstart({
                            "/bin/zsh",
                            "-lc",
                            string.format('trash "%s"', path),
                        }, {
                            detach = true,
                            on_exit = function()
                                vim.schedule(function()
                                    require("neo-tree.sources.manager").refresh(state.name)
                                end)
                            end,
                        })
                    end,
                    --------------------------------------------------------------------
                    -- External open (macOS + ROOT)
                    --------------------------------------------------------------------
                    system_open = function(state)
                        local node = state.tree:get_node()
                        if not node or node.type ~= "file" then
                            return
                        end

                        local path = node:get_id()

                        if path:sub(-5) == ".root" then
                            vim.fn.jobstart({ "rootbrowse", "--web", "chrome", path }, { detach = true })
                        else
                            vim.fn.jobstart({ "open", path }, { detach = true })
                        end
                    end,

                    --------------------------------------------------------------------
                    -- Diff files
                    --------------------------------------------------------------------
                    diff_files = function(state)
                        local node = state.tree:get_node()
                        if not node or node.type ~= "file" then
                            return
                        end

                        local log = require("neo-tree.log")
                        local utils = require("neo-tree.utils")
                        local renderer = require("neo-tree.ui.renderer")

                        state.clipboard = state.clipboard or {}

                        -- Second file selected → perform diff
                        if diff_node and diff_node ~= tostring(node.id) then
                            local current_diff = node.id

                            utils.open_file(state, diff_node, "open")
                            vim.cmd("vert diffs " .. vim.fn.fnameescape(current_diff))

                            log.info("Diffing " .. diff_name .. " against " .. node.name)

                            diff_node = nil
                            diff_name = nil
                            state.clipboard = {}
                            renderer.redraw(state)
                            return
                        end

                        -- First file selected → mark as diff source
                        local existing = state.clipboard[node.id]
                        if existing and existing.action == "diff" then
                            state.clipboard[node.id] = nil
                            diff_node = nil
                            diff_name = nil
                            renderer.redraw(state)
                        else
                            state.clipboard[node.id] = { action = "diff", node = node }
                            diff_node = tostring(node.id)
                            diff_name = node.name

                            log.info("Diff source file: " .. diff_name)
                            renderer.redraw(state)
                        end
                    end,
                },
            })

            -- Neo-tree toggles
            vim.keymap.set("n", "<leader>ee", "<cmd>Neotree filesystem position=left toggle=true<CR>")
            vim.keymap.set("n", "<leader>er", "<cmd>Neotree filesystem reveal position=left toggle=true<CR>")
            vim.keymap.set("n", "<leader>eb", "<cmd>Neotree buffers reveal position=right toggle=true<CR>")
        end,
    },
}
