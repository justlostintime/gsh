# restart clears the cached subs and starts gsh again in place: same pid, the shell variables stay,
# a sub in memory is gone, --NoSave does not save it, --AutoSave does, the image is saved before gsh starts
# again. Its own segment, zqrst. In a script it refuses. ~/vars/subs is put back by run.sh
. "$REGRESSION/pty.inc"
GSH="$GSHBIN -s zqrst"
pty_run '
key "echo PID \$\$"; pause 0.6
key "\$zqkeep = 42"; pause 0.6
key "sharedmem[\"sub.zqrs\"] = \"Sub zqrs()\\nend\\n\""; pause 0.6
key "restart --bogus"; pause 1.5
key "restart --NoSave"; pause 6
key "echo PID \$\$"; pause 0.6
key "print \"K=\" & \$zqkeep"; pause 0.6
key "print \"S=\" & sharedmem.exist(\"sub.zqrs\")"; pause 0.8
key "sharedmem[\"sub.zqrs2\"] = \"Sub zqrs2()\\nend\\n\""; pause 0.6
key "\$zqimgmark = 7"; pause 0.6
key "restart --AutoSave"; pause 6
grep -c zqimgmark "$HOME/vars/zqrst.image" > img.txt 2>/dev/null
key "echo PID \$\$"; pause 0.6
key "print \"S2=\" & sharedmem.exist(\"sub.zqrs2\")"; pause 0.8
' > out.txt
grep -E "^(restart:|Use :|gsh restarting)" out.txt
pids=$(grep -E "^PID [0-9]+" out.txt | awk '{print $2}' | sort -u | wc -l)
[ "$pids" = 1 ] && echo "same pid after the restart" || echo "pid changed or missing: $(grep -E '^PID' out.txt | tr '\n' ' ')"
grep -E "^(K|S|S2)=" out.txt
[ -e "$HOME/vars/subs/zqrs" ] && echo "zqrs saved" || echo "zqrs not saved"
[ -e "$HOME/vars/subs/zqrs2" ] && echo "zqrs2 saved" || echo "zqrs2 not saved"
rm -f "$HOME/vars/subs/zqrs" "$HOME/vars/subs/zqrs2"
[ "$(cat img.txt 2>/dev/null)" -gt 0 ] 2>/dev/null && echo "image saved at the restart" || echo "image not saved at the restart"
printf 'restart\nprint "after"\n' > zqrs.gsh
$GSH zqrs.gsh 2>&1
rm -f "$HOME/vars/zqrst.image" /dev/shm/"$USER"zqrst /dev/shm/"$USER"zqrstCol
