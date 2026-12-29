{:cmd [:fsautocomplete :--adaptive-lsp-server-enabled]
 :filetypes [:fsharp]
 :root_dir (fn [bufnr on_dir]
             (on_dir (vim.fs.root bufnr
                                  (fn [name]
                                    (or (name:match "%.slnx?$")
                                        (name:match "%.fsproj$") (= name :.git))))))
 :init_options {:AutomaticWorkspaceInit true}
 :settings {:FSharp {:keywordsAutocomplete true
                     :ExternalAutocomplete false
                     :Linter true
                     :UnionCaseStubGeneration true
                     :UnionCaseStubGenerationBody "failwith \"Not Implemented\""
                     :RecordStubGeneration true
                     :RecordStubGenerationBody "failwith \"Not Implemented\""
                     :InterfaceStubGeneration true
                     :InterfaceStubGenerationObjectIdentifier "this"
                     :InterfaceStubGenerationMethodBody "failwith \"Not Implemented\""
                     :UnusedOpensAnalyzer true
                     :UnusedDeclartionsAnalyzer true
                     :UseSdkScripts true
                     :SimplifyNameAnalyzer true
                     :ResolveNamespaces true
                     :EnableReferenceCodeLens true}}}
