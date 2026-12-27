{:cmd {1 :ocamllsp}
 :filetypes {1 :ocaml
             2 :ocaml.interface
             3 :ocaml.menhir
             4 :ocaml.ocamllex
             5 :dune
             6 :reason}
 :root_markers {1 {1 :dune-project 2 :dune-workspace}
                2 {1 :*.opam 2 :esy.json 3 :package.json}
                3 :.git}
 :settings {}
 :on_init (fn [client]
            (local request client.request)
            (set client.request
                 (fn [self method params handler ...]
                   (let [wrapped (if (and (= method :textDocument/signatureHelp)
                                          handler)
                                     (fn [err result ...]
                                       (when (= (type result) :table)
                                         (when (= result.activeSignature
                                                  vim.NIL)
                                           (set result.activeSignature nil))
                                         (when (= result.activeParameter
                                                  vim.NIL)
                                           (set result.activeParameter nil))
                                         (each [_ sig (ipairs (or result.signatures
                                                                  {}))]
                                           (when (= sig.activeParameter vim.NIL)
                                             (set sig.activeParameter nil))))
                                       (handler err result ...))
                                     handler)]
                     (request self method params wrapped ...)))))}
