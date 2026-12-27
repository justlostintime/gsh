# a compile error names the script and its own line: past empty lines, continued and split lines, here documents,
# and in a sub, a class or a struct of the script
try() {     # the script's error line is the one marked ERR
    printf '%s\n' "$2" > "$1"
    want="$1:$(grep -n ERR "$1" | cut -d: -f1): "
    if $GSH "./$1" 2>&1 </dev/null | sed 's/\x1b\[[0-9;]*m//g' | grep -qF "$want"; then echo "$1 ok"; else echo "$1: not $want"; fi
}
cd "$WORK"
try plain 'Print "a"

Prnt 5 '"' ERR"
try block 'For i As Integer = 1 To 2

  Print \
    i
  ls / | head -1 > /dev/null
  Print 1 :; Prnt 7 '"' ERR
Next"
try heredoc 'cat << EOF > /dev/null
one

Prnt 9
EOF

Prnt 9 '"' ERR"
try insub "Sub zqfoo(a As Integer)

  Dim i As Integer

  Prnt i ' ERR

End"
try inclass "Class zqcl

  Public Sub Go()

    Prnt 3 ' ERR

  End

End Class"
try instruct "Struct zqpt

  x As Integer
  y As zqnone ' ERR

End Struct

Print 1"
try background 'Do
  Print "in"
  Prnt 4 '"' ERR
  Break
Loop &"
