syntax term " ◂ " term : term
macro_rules
  | `($x ◂ $h) => `($h ▸ $x)

syntax term " ◂s " term : term
macro_rules
  | `($x ◂s $h) => `($x ◂ Eq.symm ($h))

syntax "iconst " ident+ : tactic
macro_rules
  | `(tactic| iconst $h:ident*) => `(tactic| constructor <;> intro $h:ident*)

syntax "get " ident+ "from" ident : tactic
macro_rules
  | `(tactic| get $a:ident* from $b:ident) => `(tactic| have ⟨$a,*⟩ := $b; clear $b)
