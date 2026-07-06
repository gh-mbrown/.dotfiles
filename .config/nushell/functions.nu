def backup [file: path] {
  cp $file $"($file).bak"
}

def copy [...args] {
  if ($args | length) == 2 and (($args | first) | path type) == "dir" {
    cp -r $args.0 $args.1
  } else {
    cp ...$args
  }
}

def mc [dir: string] {
  mkdir $dir
  cd $dir
}

def z [query: string] {
  cd (zoxide query $query)
}
