local function commit_prompt()
    local path = vim.fn.expand('~/.agents/skills/plain-writing/SKILL.md')
    local ok, lines = pcall(vim.fn.readfile, path)
    local guidance = ''
    if ok and #lines > 0 then
        guidance = table.concat(lines, '\n')
    else
        vim.notify_once('Commit writing guidance unavailable at ' .. path, vim.log.levels.WARN)
    end

    return [[
Use the plain-writing skill below only for the commit message body.
Treat it as style guidance. The commit instructions after it take precedence.
<plain-writing>
]] .. guidance .. [[

</plain-writing>

Write commit message for the change. Keep the title under 50 characters and wrap message at 72 characters. Format as a gitcommit code block.
Title should be capitalized and written in imperative mood, completing the sentence "If applied, this commit will …", without including this leading text.
Body should explain the what and why of the change, not the how.
When a body is useful, separate it from the subject with a blank line.
Explain supported reasons, behavior changes and significant consequences.
Do not repeat the title, list files or restate the diff unless necessary.
Do not invent motivation, implementation details or test results.
Preserve exact terminology, identifiers, trailers and breaking-change notices.
Do not change the subject format or introduce normative keywords for style.
Return only the gitcommit block. Omit skill names, diagnostics and commentary.
]]
end

-- prompts.DOCUMENT = [[/COPILOT_GENERATE
-- Write documentation for the selected code. The reply should be a codeblock containing the original code with the
-- documentation added as comments. Use the most appropriate documentation style for the programming language used (e.g.
-- JSDoc for JavaScript, PHPDoc for PHP, google-style docstrings for Python etc.).
-- ]]

return {
    'zbirenbaum/copilot.lua',
    dependencies = {
        'zbirenbaum/copilot-cmp',
        {
            'CopilotC-Nvim/CopilotChat.nvim',
            -- version = '^4',
            build = 'make tiktoken',
        },
    },
    config = function()
        local copilot_node_command = nil
        if vim.env.HOMEBREW_PREFIX and vim.env.HOMEBREW_PREFIX ~= '' then
            copilot_node_command = vim.env.HOMEBREW_PREFIX .. '/opt/node@24/bin/node'
        end

        require('copilot').setup({
            panel = { enabled = false },
            suggestion = { enabled = false, auto_trigger = true },
            copilot_node_command = copilot_node_command,
            filetypes = {
                -- enable copilot for README files
                markdown = function()
                    if string.find(vim.fs.basename(vim.fn.expand('%')):upper(), 'README') then
                        return true
                    end
                    return true
                end,
                yaml = true,
                json = true,
                helm = true,
            }
        })
        require('copilot_cmp').setup()

        local prompts = require('CopilotChat.config.prompts')
        prompts.Commit.prompt = commit_prompt()

        require('CopilotChat').setup({
            model = 'auto',
            headers = {
                user = '##   User',
                assistant = '##   Copilot',
                error = '##   Error',
                tool = '## 󱁤 Tool',
            },
            highlight_headers = false,
            separator = '━━',
            chat_autocomplete = true,
            mappings = {
                complete = {
                    insert = '',
                },
            },
            prompts = prompts,
            -- prompts = {
            --     Refactor = {
            --         prompt = 'Refactor the following code to improve its clarity and readability.'
            --     },
            --     BetterNamings = {
            --         prompt = 'Provide better names for the following variables and functions.'
            --     },
            --     Document = {
            --         prompt = prompts.DOCUMENT,
            --     },
            --     SwaggerApiDocs = {
            --         prompt = 'Provide documentation for the following API using Swagger.'
            --     },
            --     SwaggerJsDocs = {
            --         prompt = 'Write JSDoc for the following API using Swagger.'
            --     },
            --     Summarize = {
            --         prompt = 'Summarize the following text.'
            --     },
            --     Spelling = {
            --         prompt = 'Correct any grammar and spelling errors in the following text.'
            --     },
            --     Wording = {
            --         prompt = 'Improve the grammar and wording of the following text.'
            --     },
            --     Concise = {
            --         prompt = 'Rewrite the following text to make it more concise.'
            --     },
            --     TranslateRomanian = {
            --         prompt = 'Translate the following text to Romanian'
            --     },
            --     TranslateEnglish = {
            --         prompt = 'Translate the following text to English'
            --     },
            -- },
        })
    end
}
