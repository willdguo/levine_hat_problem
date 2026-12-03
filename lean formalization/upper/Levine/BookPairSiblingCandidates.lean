import Lean

/-! Produce a numeral for a candidate array of conditional bounds. The
kernel checks the defining inequalities for this numeral before any
theorem may use the bounds. -/

open Lean Elab Term

syntax (name := bookCandidateSyntax) "book_candidate% " term : term

@[term_elab bookCandidateSyntax] meta unsafe def bookCandidateElab : TermElab
  | `(book_candidate% $x), _ => do
    return mkNatLit (← Term.evalTerm Nat (mkConst ``Nat) x .safe)
  | _, _ => throwUnsupportedSyntax
