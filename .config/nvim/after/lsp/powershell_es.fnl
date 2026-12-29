(fn make-cmd []
  (local config vim.lsp.config.powershell_es)
  (local shell (or config.shell :pwsh))
  (local module "PowerShellEditorServices")
  (local script "Start-EditorServices.ps1")

  (fn find-module []
    (local stdout (vim.fn.system [shell
                                  "-NoProfile"
                                  "-Command"
                                  (string.format "(Get-Module -ListAvailable -Name %s).ModuleBase"
                                                 module)]))
    (if (not= vim.v.shell_error 0)
        (values nil (string.format "Failed to look up %s module via shell"
                                   module))
        (let [path (: (vim.trim (or stdout "")) :gsub "\\" "/")]
          (if (= path "")
              (values nil
                      (string.format "Powershell module '%s' was not found by '%s'. Please check your $env:PSModulePath."
                                     module shell))
              path))))

  (if (not= (vim.fn.executable shell) 1)
      (values nil (string.format "Executable '%s' not found in system PATH."
                                 shell))
      config.bundle_path
      (string.format "& '%s/%s/%s'" config.bundle_path module script)
      (let [(path err) (find-module)]
        (if path
            (string.format "& '%s/%s'" path script)
            (values nil err)))))

{:cmd (fn [dispatchers]
        (let [(cmd err) (make-cmd)]
          (if (not cmd)
              (vim.lsp.log.error (string.format "[powershell_es] %s" err))
              (vim.lsp.rpc.start cmd dispatchers))))
 :filetypes {1 :ps1}
 :root_markers {1 :PSScriptAnalyzerSettings.psd1 2 :.git}
 :init_options {:enableProfileLoading false}}
