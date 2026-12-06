. bashtest

test_parseExclusiveTests(){
   local string="test_functionFoo,test_functionBar,test_functionBaz"
   local derps=()

   assert parseExclusiveTests $string derps
   assert ${#derps[@]} -eq 3
   
   local words
   IFS=, read -ra words <<< "$string"

   local count=0
   local test word
   for test in "${EXCLUSIVE_TESTS[@]}"; do
      for word in "${words[@]}"; do
         [ "$word" == "$test" ] && (( count++ ))
      done
   done

   assert $count -eq 3
}

