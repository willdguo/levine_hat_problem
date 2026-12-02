import Levine.Quotient.Transform
import Levine.Finite

/-! Summing the support function of sixteen integer linear forms on a
Boolean cube. Branching fixes one physical hat at a time. A common choice
of four-bit label at a leaf is bounded by the largest entry at that leaf. -/

namespace Levine.Terminal

open Quotient Finset FiniteGame
open scoped BigOperators

abbrev Scores := Table 4

def maximum : (d : ℕ) → Table d → ℤ
  | 0, t => t
  | d+1, t => max (maximum d t.1) (maximum d t.2)

theorem lookup_le_maximum (d : ℕ) (t : Table d) (r : Cube d) : lookup d t r ≤ maximum d t := by
  induction d with
  | zero => rfl
  | succ d ih =>
    by_cases h : r 0 = 0
    · exact (show lookup (d+1) t r = lookup d t.1 (Fin.tail r) by simp [lookup,h]).le.trans
        ((ih _ _).trans (le_max_left _ _))
    · exact (show lookup (d+1) t r = lookup d t.2 (Fin.tail r) by simp [lookup,h]).le.trans
        ((ih _ _).trans (le_max_right _ _))

def supportSum : List Scores → Scores → ℤ
  | [], base => maximum 4 base
  | v :: vs, base => supportSum vs base + supportSum vs (zipWith (·+·) 4 base v)

def tableAt : (n : ℕ) → (Fin n → Scores) → Scores → Word n → Scores
  | 0, _, base, _ => base
  | n+1, vs, base, x =>
    tableAt n (fun j => vs j.succ) (if x 0 then zipWith (·+·) 4 base (vs 0) else base) (Fin.tail x)

theorem supportSum_ofFn {n : ℕ} (vs : Fin n → Scores) (base : Scores) :
    supportSum (List.ofFn vs) base = ∑ x, maximum 4 (tableAt n vs base x) := by
  induction n generalizing base with
  | zero => simp [List.ofFn_zero, supportSum, tableAt]
  | succ n ih =>
    let e := Fin.consEquiv (fun _ : Fin (n+1) => Bool)
    have he := e.sum_comp (fun x => maximum 4 (tableAt (n+1) vs base x))
    rw [Fintype.sum_prod_type] at he
    change (∑ b : Bool, ∑ q : Word n, maximum 4 (tableAt (n+1) vs base (Fin.cons b q))) = _ at he
    rw [List.ofFn_succ, supportSum, ih, ih, ← he]
    have hbool : (univ : Finset Bool) = {false,true} := by decide
    simp [hbool, tableAt, Fin.tail_cons]

theorem lookup_tableAt {n : ℕ} (vs : Fin n → Scores) (base : Scores) (x : Word n) (r : Cube 4) :
    lookup 4 (tableAt n vs base x) r =
      lookup 4 base r + ∑ j, if x j then lookup 4 (vs j) r else 0 := by
  induction n generalizing base with
  | zero => simp [tableAt]
  | succ n ih =>
    rw [tableAt, ih, Fin.sum_univ_succ]
    cases x 0 <;> simp [lookup_zipWith,Fin.tail,add_assoc]

end Levine.Terminal
