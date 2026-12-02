import Levine.TrianglePrice

namespace Levine.Triangle.Price

open Finset FiniteGame Terminal Quotient
open scoped BigOperators Classical

def supportWith : List (Option Bool × Scores) → Scores → ℤ
  | [], base => maximum 4 base
  | (none, v) :: vs, base => supportWith vs base + supportWith vs (zipWith (·+·) 4 base v)
  | (some false, _) :: vs, base => supportWith vs base
  | (some true, v) :: vs, base => supportWith vs (zipWith (·+·) 4 base v)

def fits {n : ℕ} (pin : Fin n → Option Bool) (x : Word n) : Prop :=
  ∀ i : Fin n, ∀ a : Bool, pin i = some a → x i = a

theorem fits_cons {n : ℕ} (pin : Fin (n+1) → Option Bool) (x : Word n) (b : Bool) :
    fits pin (Fin.cons b x) ↔ (∀ a, pin 0 = some a → b = a) ∧ fits (Fin.tail pin) x := by
  simp only [fits, Fin.forall_fin_succ, Fin.cons_zero, Fin.cons_succ, Fin.tail]

theorem supportWith_spec {n : ℕ} (pin : Fin n → Option Bool) (vs : Fin n → Scores) (base : Scores) :
    supportWith (List.ofFn (fun i => (pin i, vs i))) base =
      ∑ x : Word n, if fits pin x then maximum 4 (tableAt n vs base x) else 0 := by
  classical
  induction n generalizing base with
  | zero => simp [List.ofFn_zero, supportWith, fits, tableAt]
  | succ n ih =>
    let e := Fin.consEquiv (fun _ : Fin (n+1) => Bool)
    have he := e.sum_comp (fun x => if fits pin x then maximum 4 (tableAt (n+1) vs base x) else 0)
    rw [Fintype.sum_prod_type] at he
    change (∑ b : Bool, ∑ q : Word n, if fits pin (Fin.cons b q) then
      maximum 4 (tableAt (n+1) vs base (Fin.cons b q)) else 0) = _ at he
    have hb : (univ : Finset Bool) = {false,true} := by decide
    rw [← he, List.ofFn_succ]
    cases h : pin 0 with
    | none =>
      simp [supportWith, ih, hb, fits_cons, h, tableAt, Fin.tail_cons]
      rfl
    | some b =>
      cases b <;> simp [supportWith, ih, hb, fits_cons, h, tableAt, Fin.tail_cons] <;> rfl

def pinAt {n : ℕ} (heads : Fin 3 → Fin n) (h : Word 3) (i : Fin n) : Option Bool :=
  if i = heads 0 then some (h 0) else if i = heads 1 then some (h 1)
  else if i = heads 2 then some (h 2) else none

theorem fits_heads {n : ℕ} (heads : Fin 3 → Fin n) (hinj : Function.Injective heads)
    (h : Word 3) (x : Word n) : fits (pinAt heads h) x ↔ hats heads x = h := by
  constructor
  · intro hf
    funext j
    have h10 : heads 1 ≠ heads 0 := hinj.ne (by decide)
    have h20 : heads 2 ≠ heads 0 := hinj.ne (by decide)
    have h21 : heads 2 ≠ heads 1 := hinj.ne (by decide)
    apply hf (heads j) (h j)
    fin_cases j <;> simp [pinAt,h10,h20,h21]
  · intro hfit i a hi
    have hh (j : Fin 3) : x (heads j) = h j := congrFun hfit j
    unfold pinAt at hi
    split at hi
    · next he => simp_all
    · split at hi
      · next he => simp_all
      · split at hi <;> simp_all

def fastCost {n : ℕ} (m : Model n) (heads : Fin 3 → Fin n) (b : Bonus) : ℤ :=
  wordTotal 3 (fun h => supportWith (List.ofFn (fun i => (pinAt heads h i, m.coeff i))) (bonusTable b h))

theorem fastCost_eq {n : ℕ} (m : Model n) (heads : Fin 3 → Fin n) (hinj : Function.Injective heads)
    (b : Bonus) : fastCost m heads b = wordTotal n (cap m heads b) := by
  classical
  unfold fastCost
  rw [wordTotal_eq, wordTotal_eq]
  simp_rw [supportWith_spec, fits_heads heads hinj]
  rw [sum_comm]
  apply sum_congr rfl
  intro x _
  simp [cap]

end Levine.Triangle.Price
