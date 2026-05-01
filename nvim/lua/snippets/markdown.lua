local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local fmt = require("luasnip.extras.fmt").fmt
local f = ls.function_node

-- Helper function to generate ISO week and date range
local function week_info()
    local current_time = os.time()
    local day_of_week = tonumber(os.date("%w", current_time)) -- Sunday=0
    if day_of_week == 0 then
        day_of_week = 7
    end -- Treat Sunday as 7

    -- Calculate Monday and Sunday timestamps
    local monday_time = current_time - (day_of_week - 1) * 86400
    local sunday_time = current_time + (7 - day_of_week) * 86400

    local monday = os.date("*t", monday_time)
    local sunday = os.date("*t", sunday_time)

    local week_num = os.date("%V", current_time) -- ISO week number

    local range_str = string.format(
        "(%s %d – %s %d, %d)",
        os.date("%b", monday_time),
        monday.day,
        os.date("%b", sunday_time),
        sunday.day,
        sunday.year
    )

    return string.format("## Week %s %s", week_num, range_str)
end

ls.add_snippets("markdown", {
    -- YAML header
    s(
        "yhdr",
        fmt(
            [[
        ---
        title: {}
        date: {}
        author: {}
        ---
        {}
      ]],
            { i(1, "Some title"), t(os.date("%Y-%m-%d %H:%M")), t("Sudip Bhattarai"), i(0) }
        )
    ),

    -- TOML header (e.g., for Hugo)
    s(
        "thdr",
        fmt(
            [[
        +++
        title  = "{}"
        date   = "{}"
        author = "{}"
        +++
        {}
      ]],
            { i(1, "Some title"), t(os.date("%Y-%m-%d %H:%M")), t("Sudip Bhattarai"), i(0) }
        )
    ),

    -- Time-stamp bullet
    s(
        "dt",
        fmt("{}> ", {
            f(function()
                return os.date("%H:%M")
            end),
        })
    ),

    -- TODO / DONE
    s("DONE", t("- [x] ")),
    s("TODO1", t("- [ ] ")),
    s("TODO2", t("    * [ ] ")),

    -- Image block (JupyterBook-style)
    s("fig", {
        t({ "```{figure} " }),
        i(1, "../path/to/image.png"),
        t({ "", "---" }),
        t({ "", "height: " }),
        i(2, "300px"),
        t({ "", "name: " }),
        i(3, "figure-name"),
        t({ "", "---" }),
        t({ "", "" }),
        i(4, "This is the figure caption."),
        t({ "", "```" }),
    }),

    -- Week number and range header
    s("hdrweek", {
        f(week_info, {}),
    }),

    -- todo entry
    s(
        "hdrtoday",
        fmt(
            [[
    ### {} {}

    {}
    ]],
            {
                f(function()
                    return os.date("%m/%d/%Y")
                end, {}),
                f(function()
                    return os.date("%A")
                end),
                i(0),
            }
        )
    ),
})
