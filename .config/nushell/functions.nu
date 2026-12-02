def --env opam-env [] {
  let vars = (
    opam env --sexp
    | parse --regex '\("(?<k>[^"]+)" "(?<v>[^"]*)"\)'
    | reduce --fold {} {|it, acc| $acc | upsert $it.k $it.v}
  )

    let vars = if "PATH" in ($vars | columns) {
      $vars | update PATH ($vars.PATH | split row (char esep))
    } else { $vars }

  load-env $vars
}

# Make a directory (with parents) and cd into it
def --env mkcd [dir: path] {
  mkdir $dir
  cd $dir
}
