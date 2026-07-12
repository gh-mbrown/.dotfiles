local code = require("vscode")
vim.opt.guicursor = "n-v-c-i:block"
if vim.fn.has("win32") == 0 then
    code.update_config("keyboard.dispatch", "keyCode", "global")
end
code.update_config({
        "editor.codeActionWidget.showHeaders",
        "editor.hover.above",
        "editor.scrollbar.horizontal",
        "editor.insertSpaces",
        "editor.inlayHints.enabled",
        "editor.lineHeight",
        "editor.cursorBlinking",
        "editor.hover.enabled",
        "editor.codeLens",
        "editor.bracketPairColorization.enabled",
        "editor.stickyScroll.enabled",
        "editor.minimap.enabled",
        "editor.fontSize",
        "editor.peekWidgetDefaultFocus",
        "editor.renderLineHighlight",
        "editor.guides.bracketPairs",
        "editor.guides.bracketPairsHorizontal",
        "editor.guides.highlightActiveBracketPair",
        "editor.selectionHighlight",
        "editor.occurrencesHighlight",
        "editor.guides.indentation",
        "editor.lineNumbers",
        "editor.wordWrap",
        "editor.lightbulb.enabled",
        "editor.formatOnSave",
        "editor.formatOnType",
        "editor.hover.delay",
        "editor.scrollbar.vertical",
        "editor.quickSuggestions",
        "editor.comments.insertSpace"
    },
    {
        false,
        false,
        "hidden",
        false,
        "off",
        0,
        "solid",
        "off",
        false,
        false,
        false,
        false,
        14,
        "tree",
        "none",
        false,
        false,
        true,
        false,
        "off",
        false,
        "relative",
        "on",
        "off",
        false,
        false,
        0,
        "hidden",
        {
            other = "on",
            comments = "off",
            strings = "off",
        },
        true
    }, "global")
code.update_config({
        "workbench.editor.useModal",
        "workbench.navigationControl.enabled",
        "workbench.startupEditor",
        "workbench.editor.enablePreview",
        "workbench.editor.showTabs",
        "workbench.editor.editorActionsLocation",
        "workbench.panel.showLabels",
        "workbench.notifications.position",
        "workbench.editor.titleScrollbarVisibility",
        "workbench.activityBar.autoHide",
        "workbench.secondarySideBar.defaultVisibility",
        "workbench.browser.showInTitleBar",
        "workbench.layoutControl.enabled",
        "workbench.notifications.showInTitleBar",
        "workbench.activityBar.location",
        "workbench.colorTheme",
        "workbench.iconTheme",
        "workbench.editor.enablePreviewFromQuickOpen"
    },
    {
        "off",
        false,
        "none",
        false,
        "none",
        "hidden",
        false,
        "top-right",
        "hidden",
        true,
        "hidden",
        false,
        false,
        false,
        "hidden",
        "Catppuccin Mocha",
        "catppuccin-mocha",
        false
    }, "global")
code.update_config({
        "window.titleBarStyle",
        "window.menuBarVisibility",
        "window.commandCenter",
        "window.title"
    },
    {
        "custom",
        "compact",
        false,
        "${folderName}${separator}${activeFolderMedium}${separator}${activeEditorShort} ${dirty}"
    }, "global")
code.update_config({
        "terminal.integrated.allowChords",
        "terminal.integrated.hideOnStartup",
        "terminal.integrated.scrollback",
        "terminal.integrated.stickyScroll.enabled",
        "terminal.integrated.suggest.enabled",
    },
    {
        false,
        "always",
        5000,
        false,
        false,
    }, "global")
code.update_config({
        "search.showLineNumbers",
        "search.smartCase",
        "search.searchEditor.defaultNumberOfContextLines",
        "search.searchEditor.focusResultsOnSearch",
        "search.quickOpen.includeHistory",
        "search.quickOpen.history.filterSortOrder",
        "search.useIgnoreFiles",
        "search.exclude",
    },
    {
        true,
        true,
        0,
        false,
        false,
        "recency",
        true,
        {
            ["**/node_modules"] = true,
            ["**/bower_components"] = true,
            ["**/*.code-search"] = true,
            ["**/obj"] = true,
            ["**/Properties"] = true,
            ["**/bin"] = true,
        }
    }, "global")
code.update_config({
        "errorLens.fontWeight",
        "errorLens.fontStyleItalic",
        "errorLens.messageBackgroundMode",
    },
    {
        "bold",
        true,
        "none",
    }, "global")
-- code.update_config({
--     "[python]",
--     "python.analysis.typeCheckingMode",
--     "powershell.integratedConsole.startInBackground",
-- },
-- {
--     {
--
--         ["diffeditor.ignoreTrimWhitespace"] = false,
--         ["editor.defaultColorDecorators"] = "never",
--         ["editor.formatOnType"] = false,
--         ["editor.wordBasedSuggestions"] = "off",
--     },
--     "standard",
--     true
-- }, "global")
code.update_config({
        "breadcrumbs.enabled",
        "chat.titleBar.signIn.enabled",
        "extensions.experimental.affinity",
        "git.enabled"
    },
    {
        false,
        false,
        {
            ["asvetliakov.vscode-neovim"] = 1
        },
        true
    }, "global")
