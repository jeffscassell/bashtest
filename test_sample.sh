. sample.sh

test_scripts(){
   assert ./sample-script.sh 0
   assert ! ./sample-script.sh 1
}


test_functions(){
   # Functions without arguments.
   assert ! _fail
   assert _pass

   # Functions with arguments.
   assert _return 0
   assert ! _return 1
   assert $(_echo 52) -eq 52
   assert $(_echo string) = string
}


test_emptyVariables(){
   local empty

   assert -z "$empty"
   assert ! "$empty" = 0
}


test_strings(){
   text=string

   assert -n "$text"
   assert ! -n ""
   assert -z ""
   assert "$text" = string
}


test_files(){
   assert -e "$0"
   assert -f "$0"
   assert -d .
   assert -k /tmp
}


test_numbers(){
   number=5
   assert -n "$number"
   assert "$number" -eq 5
   assert ! "$number" -eq 1
}


# Just to see what failure looks like.
test_failure(){
   assert false
   assert true  # Shouldn't get here.
}

