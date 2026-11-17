test_functions(){

   _pass(){ true; }
   _fail(){ false; }
   _args() { return $1; }
   _mirror() { echo "$1"; }


   # Functions without variables.
   assert ! _fail
   assert _pass

   # Functions with variables.
   assert _args 0
   assert ! _args 1
   assert $(_mirror 52) -eq 52
   assert $(_mirror string) = string
}


test_emptyVariables(){
   local empty

   assert -z "$empty"
   assert ! "$empty" = 0
}


test_strings(){
   text=string

   assert -n "$text"
   assert "$text" = string
}


test_files(){
   assert -f "$0"
}


test_numbers(){
   number=5
   assert -n "$number"
   assert "$number" -eq 5
}


# Just to see what failure looks like.
test_failure(){
   assert false
   assert true  # Shouldn't get here.
}

