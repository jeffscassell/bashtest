returnarray() {
   local -n returnArray=$1
   [ "${#returnArray[@]}" -gt 0 ] || return
   printf "%s\n" "${returnArray[@]}"
}

main(){
   echo "creating an array..."
   local -a mainArray=(here is some stuff for an array)
   returnarray mainArray
}

array=$(main)
printf "%s\n" "${array[@]}"

