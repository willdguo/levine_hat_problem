import Levine.Terminal.Model
import Levine.ObservedHats
import Mathlib.Algebra.Order.BigOperators.Expect

/-! Integer support bounds for the nonlinear competing-anchor prices.
Each rival supplies an arbitrary function of the old four-bit label for
each of its generators, and a directed pair for each formal point. -/

namespace Levine.AnchorPrice

open Terminal FiniteGame Quotient Finset
open scoped BigOperators

def maskSign (b : Fin 3 → Bool) (v : Fin 8) : ℤ :=
  if ((b 0 && v.val.testBit 0) != (b 1 && v.val.testBit 1)) != (b 2 && v.val.testBit 2) then -1 else 1

structure Rival (n : ℕ) where
  weight : ℕ
  free : Bool
  basis : Fin 3 → ℕ
  pair : Fin 8 → Fin n × Fin n

def Rival.phase {n : ℕ} (A : Rival n) (r : Label) (v : Fin 8) :=
  maskSign (fun i => (A.basis i).testBit r.val) v

def witness {n : ℕ} (p : Fin n × Fin n) (k : Fin n) : ℤ := (if k=p.1 then 1 else 0)-(if k=p.2 then 1 else 0)

def arrow {n : ℕ} (p : Fin n × Fin n) (x : Word n) (z : ℤ) := (CutSpace.indicator (x p.1)-CutSpace.indicator (x p.2))*z

def Rival.amount {n : ℕ} (A : Rival n) (x : Word n) (r : Label) := ∑ v, arrow (A.pair v) x (A.phase r v)

def Rival.column {n : ℕ} (A : Rival n) (k : Fin n) (r : Label) := ∑ v, witness (A.pair v) k*A.phase r v

structure Model (n a : ℕ) where
  edge : Slot → Fin n × Fin n
  normal : Slot → ℕ
  rival : Fin a → Rival n
  base : Slot → ℤ
  coeff : Fin n → Scores

variable {n a : ℕ}

def Model.row (m : Model n a) (t : Slot) (x : Word n) (r : Label) :=
  ∑ v, if SevenHat.inside t v then arrow (m.edge v) x (Terminal.phase r v) else 0

def Model.chart (m : Model n a) (x : Word n) (r : Label) := ∑ v, arrow (m.edge v) x (Terminal.phase r v)

def Model.mass (m : Model n a) : ℕ := (∑ t, m.normal t)+∑ i,(m.rival i).weight

def Model.freeWeight (m : Model n a) : ℕ := ∑ i, if (m.rival i).free then (m.rival i).weight else 0

def Model.weighted (m : Model n a) (x : Word n) (r : Label) :=
  (∑ t, (m.normal t:ℤ)*m.row t x r)+∑ i, ((m.rival i).weight:ℤ)*(m.chart x r-(m.rival i).amount x r)

def Model.weightsCorrect (m : Model n a) : Prop := ∀ v,
  (∑ t, if SevenHat.inside t v then (m.normal t:ℤ) else 0)+(∑ i, ((m.rival i).weight:ℤ))=m.base v

def Model.coefficientsCorrect (m : Model n a) : Prop := ∀ k r,
  lookup 4 (m.coeff k) (labelVector r) =
    (∑ v, witness (m.edge v) k*(m.base v*Terminal.phase r v))-
      ∑ i, ((m.rival i).weight:ℤ)*(m.rival i).column k r

def Model.cutoff (m : Model n a) : Prop :=
  5*supportSum (List.ofFn m.coeff) zeros ≤ (2:ℤ)^n*(16*(m.mass:ℤ)+8*(m.freeWeight:ℤ))

private theorem atom {n : ℕ} (p : Fin n × Fin n) (x : Word n) (z : ℤ) :
    (∑ k, CutSpace.indicator (x k)*(witness p k*z))=arrow p x z := by
  simp only [← mul_assoc,← Finset.sum_mul]
  simp [witness,CutSpace.indicator,arrow,mul_sub,mul_ite,Finset.sum_sub_distrib]

private theorem rival_atom (A : Rival n) (x : Word n) (r : Label) :
    (∑ k, CutSpace.indicator (x k)*A.column k r)=A.amount x r := by
  simp only [Rival.column,Finset.mul_sum]
  rw [Finset.sum_comm]
  simp only [atom,Rival.amount]

theorem Model.lookup_score (m : Model n a) (h₁ : m.weightsCorrect) (h₂ : m.coefficientsCorrect)
    (x : Word n) (r : Label) : lookup 4 (tableAt n m.coeff zeros x) (labelVector r)=m.weighted x r := by
  rw [lookup_tableAt,show lookup 4 zeros (labelVector r)=0 from lookup_tabulate ..,zero_add]
  have lift (k : Fin n) : (if x k then lookup 4 (m.coeff k) (labelVector r) else 0) =
      CutSpace.indicator (x k)*lookup 4 (m.coeff k) (labelVector r) := by cases x k <;> simp [CutSpace.indicator]
  simp only [lift]
  simp only [fun k => h₂ k r,mul_sub,Finset.sum_sub_distrib,Finset.mul_sum]
  rw [Finset.sum_comm (f:=fun (k : Fin n) (v : Slot) => _)]
  rw [Finset.sum_comm (f:=fun (k : Fin n) (i : Fin a) => _)]
  have scaled (i : Fin a) : (∑ k,CutSpace.indicator (x k)*(((m.rival i).weight:ℤ)*(m.rival i).column k r)) =
      ((m.rival i).weight:ℤ)*(m.rival i).amount x r := by
    simp_rw [mul_left_comm (CutSpace.indicator _) _,← Finset.mul_sum,rival_atom]
  simp only [atom,scaled,Model.weighted,Model.row,Model.chart,Certificate.sum_exterior_weights,
    mul_sub,Finset.sum_sub_distrib,← Finset.sum_mul]
  simp_rw [Finset.mul_sum (a:=∑ i,((m.rival i).weight:ℤ))]
  have applyBase (v : Slot) : arrow (m.edge v) x (m.base v*Terminal.phase r v) =
      (∑ t,if SevenHat.inside t v then (m.normal t:ℤ) else 0)*arrow (m.edge v) x (Terminal.phase r v)+
      (∑ i,((m.rival i).weight:ℤ))*arrow (m.edge v) x (Terminal.phase r v) := by
    rw [← h₁ v]
    unfold arrow
    ring
  simp_rw [applyBase]
  rw [Finset.sum_add_distrib]
  ring

structure Verified where
  hats : ℕ
  count : ℕ
  orientation : ℕ
  stars : List ℕ
  model : Model hats count
  size : stars.length=hats
  edges : ∀ v : Slot, GraphRecord.ends orientation stars (v.val+1) =
    [(model.edge v).1.val,(model.edge v).2.val]
  positive : 0<model.mass
  unused : ∀ i, (model.rival i).free=true → ∀ v : Fin 8, 4≤v.val → ((model.rival i).pair v).1=((model.rival i).pair v).2
  weights : model.weightsCorrect
  coefficients : model.coefficientsCorrect
  bound : model.cutoff

end Levine.AnchorPrice
