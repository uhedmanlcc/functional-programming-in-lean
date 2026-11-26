def bufsize : USize := 20 * 1024

def help : String :=
  "Usage: feline [FILE]...\n" ++
  "Concatenate FILE(s) to standard output.\n" ++
  "With no FILE, or when FILE is -, read standard input."

partial def dump (stream: IO.FS.Stream) : IO Unit := do
  let buf <- stream.read bufsize
  if buf.isEmpty
  then
    pure ()
  else
    let stdout <- IO.getStdout
    stdout.write buf
    dump stream

def fileStream (filename: System.FilePath) : IO (Option IO.FS.Stream) := do
  let fileExists <- filename.pathExists
  if fileExists
  then
    let handle <- IO.FS.Handle.mk filename IO.FS.Mode.read
    pure (some (IO.FS.Stream.ofHandle handle))
  else
    let stderr <- IO.getStderr
    stderr.putStrLn s!"File not found: {filename}"
    pure none

def process (exitCode : UInt32) (args : List String) : IO UInt32 := do
  match args with
  | [] => pure exitCode
  | "-" :: args =>
    let stdin <- IO.getStdin
    dump stdin
    process exitCode args
  | "--help" :: args =>
    let stdout <- IO.getStdout
    stdout.putStrLn help
    process exitCode args
  | filename :: args =>
    let stream <- fileStream filename
    match stream with
    | none =>
      process 1 args
    | some stream =>
      dump stream
      process exitCode args

def main (args : List String): IO UInt32 := do
  if args.elem "--help"
  then
    let stdout <- IO.getStdout
    stdout.putStrLn help
    pure 0
  else
    match args with
    | [] => process 0 ["-"]
    | _ =>  process 0 args
