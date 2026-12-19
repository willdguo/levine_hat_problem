import Levine.BookPairGroup

/-! A family of tickets may differ only in the two endpoints of one
slot. At a fixed input word the varying edge contributes just one of
three values. The hypothesis of `supported` bounds all three once for
the entire family. A ticket then needs only the budget comparison. -/

namespace Levine.BookPair.PriceSearch.EndpointFamily
open Anchor CutSpace FiniteGame SevenProduct Finset
open Books.EdgeSearch (PrefixEdge)
open scoped BigOperators Classical

/-- Codes 0, 1 and 2 represent the differences −1, 0 and +1. -/
def difference (x y : Bool) : Fin 3 :=
  if x then (if y then 1 else 2) else (if y then 0 else 1)

private theorem difference_value (x y : Bool) :
    ((difference x y).val : ℤ) - 1 = indicator x - indicator y := by
  cases x <;> cases y <;> decide

variable {m : ℕ}

/-- The part of the doubled cost determined by a single endpoint. -/
def bias (cost : Word m → Fin 3 → ℤ) (a : Fin m) :=
  ∑ w : Word m, indicator (w a) * (cost w 2 - cost w 0)

/-- This contribution is symmetric in the endpoints. -/
def disagreement (cost : Word m → Fin 3 → ℤ) (a b : Fin m) :=
  ∑ w : Word m, if w a = w b then 0 else cost w 2 + cost w 0 - 2 * cost w 1

def twiceCost (cost : Word m → Fin 3 → ℤ) (a b : Fin m) :=
  2 * (∑ w, cost w 1) + bias cost a - bias cost b + disagreement cost a b

theorem twiceCost_eq (cost : Word m → Fin 3 → ℤ) (a b : Fin m) :
    twiceCost cost a b = 2 * ∑ w, cost w (difference (w a) (w b)) := by
  unfold twiceCost bias disagreement
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro w _
  cases ha : w a <;> cases hb : w b <;> simp [difference,indicator] <;> ring

variable {D : Diagram}

def index (h : D.count ≤ m) (a : ℕ) : Fin m :=
  ⟨a%m,Nat.mod_lt _ ((Nat.zero_lt_succ D.last).trans_le h)⟩

def common (h : D.count ≤ m) (ts : List PrefixEdge) (p : ℕ) (w : Word m) (i : State) : ℤ :=
  96 * (ts.map (fun t =>
    (indicator (w (index h t.head)) - indicator (w (index h t.tail))) * sign D.axis t.slot i)).sum +
    (p : ℤ) * D.raw (SevenProduct.restrict (Fin.castLEEmb h) w) i

/-- No endpoint indices occur in this part of the certificate. -/
def Bounds (h : D.count ≤ m) (ts : List PrefixEdge) (u : Square) (p : ℕ)
    (cost : Word m → Fin 3 → ℤ) : Prop :=
  ∀ w i (r : Fin 3), common h ts p w i + 96 * (((r.val : ℤ) - 1) * sign D.axis u i) ≤ cost w r

theorem supported (h : D.count ≤ m) (pre post : List PrefixEdge) (u : Square)
    (p : ℕ) (hp : 2 ≤ p) (cost : Word m → Fin 3 → ℤ)
    (bounds : Bounds h (pre ++ post) u p cost)
    (a b : ℕ) (ceiling : ℤ) (dim : width D (pre ++ ⟨u,a,b⟩ :: post) = m)
    (budget : unit * (5 * twiceCost cost (index h a) (index h b) -
      2688 * (p : ℤ) * inputCount m) ≤ 2 * ceiling * inputCount m) :
    Supported D (pre ++ ⟨u,a,b⟩ :: post) p ceiling := by
  subst m
  let ts : List PrefixEdge := pre ++ ⟨u,a,b⟩ :: post
  have point (w : Word (width D ts)) :
      localSupport D ts p w ≤ cost w (difference (w (index h a)) (w (index h b))) := by
    apply Finset.sup'_le
    intro i _
    have bound := bounds w i (difference (w (index h a)) (w (index h b)))
    rw [difference_value] at bound
    apply le_trans _ bound
    apply le_of_eq
    simp only [localScore, common, ts, List.map_append, List.map_cons, List.sum_append,
      List.sum_cons, position, index, core]
    ring
  have total := Finset.sum_le_sum (s := univ) (fun w _ => point w)
  rw [twiceCost_eq] at budget
  refine ⟨hp, ?_⟩
  unfold unit at budget ⊢
  dsimp only [ts] at total
  linarith only [budget, total]

end Levine.BookPair.PriceSearch.EndpointFamily
