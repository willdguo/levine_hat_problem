import Levine.TetrahedronParity

/-! A physical tetrahedron gives a stronger necessary cut-space test.
In a high graph one of the three penalized cut averages must exceed six.
The remaining nine formal edges may have any physical endpoints. -/

namespace Levine.Tetrahedron

open Anchor CutSpace FiniteGame QuotientBridge WeightedCuts Finset
open scoped BigOperators Classical

def penalized (slot : Fin 6 → Point) (s : Fin 3) (c : Point → Bool) (t : Four) : ℤ :=
  hits c t - if ∀ v, c (slot v)=splitMask s v ∧ member t (slot v)=splitMask s v then 2 else 0

def penalizedMax (slot : Fin 6 → Point) (s : Fin 3) (c : Point → Bool) : ℤ :=
  univ.sup' univ_nonempty (penalized slot s c)

private theorem changeLabel (a b : Four) (v : Point) :
    (member a v != member b v)=member (a+b) v := by
  have bit : ∀ r s : Bit, (decide (r≠0) != decide (s≠0))=decide (r+s≠0) := by decide
  simp only [member,QuotientBridge.dot_add,bit]

private def ones (_ : Point) : ℕ := 1

private theorem all_weights (v : Point) : edgeWeight ones v=8 := by
  simpa only [ones,edgeWeight,indicator,Nat.cast_one] using incidence_eight v

theorem genuine_screen {n : ℕ} (slot : Fin 6 → Point)
    (formal : ∀ t : Four, evenTriangles (fun v => member t (slot v)))
    (i j : Point → Fin n) (placed : Placed simplex (fun v => (i (slot v),j (slot v))))
    (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) :
    ∃ s : Fin 3, 6*(Nat.card (LinearMap.range (cutMap i j)) : ℤ) <
      QuotientBridge.rangeSum (cutMap i j) (fun c => penalizedMax slot s (bits c)) := by
  obtain ⟨s,hs⟩ := loss_on_split _ placed
  refine ⟨s,?_⟩
  have upper (x : Word n) (a b : Four) :
      hitsAt ones i j x a-hitsAt ones i j x b ≤ 8*penalizedMax slot s (active i j x) := by
    let c := active i j x
    let loss (v : Point) := positiveHit (x (i v)) (x (j v)) (member a v)-
      positiveHit (x (i v)) (x (j v)) (member b v)
    let hit (v : Point) := indicator (c v && member (a+b) v)
    have z : ∀ p q u t : Bool, positiveHit p q u-positiveHit p q t ≤ indicator ((p != q) && (u != t)) := by decide
    have weak (v : Point) : loss v≤hit v := by
      simp only [loss,hit,c,active,←changeLabel]
      exact z _ _ _ _
    simp only [hitsAt,all_weights,←Finset.mul_sum,←mul_sub,←sum_sub_distrib]
    apply mul_le_mul_of_nonneg_left _ (by decide)
    change (∑ v, loss v)≤penalizedMax slot s c
    apply le_trans ?_ (le_sup' (penalized slot s c) (mem_univ (a+b)))
    unfold penalized
    split
    next matched =>
      obtain ⟨v,split,penalty⟩ := hs x (fun v => (matched v).1)
        (fun u => member a (slot u)) (fun u => member b (slot u)) (formal a)
        (fun v => (changeLabel a b (slot v)).trans (matched v).2)
      have eh : hit (slot v)=1 := by simp only [hit,(matched v).1,(matched v).2,split,indicator]; rfl
      have sharp (u : Point) : loss u≤hit u-(if u=slot v then 2 else 0) := by
        by_cases eq : u=slot v
        · subst u
          change loss (slot v)=-1 at penalty
          simp [eh,penalty]
        · simpa [eq] using weak u
      have bound := sum_le_sum (s:=univ) (fun u _ => sharp u)
      simpa only [sum_sub_distrib,Finset.sum_ite_eq',mem_univ,if_true,hit,hits] using bound
    next _ =>
      simpa only [sub_zero,hits,hit] using sum_le_sum (s:=univ) (fun u _ => weak u)
  have pos : ∃ t, 0<ones t := ⟨⟨(0,1),by decide⟩,Nat.zero_lt_one⟩
  have bound := cut_space_screen ones pos i j f high (fun c => 8*penalizedMax slot s c) upper
  simp only [ones,Nat.cast_one,sum_const,card_univ,point_count,nsmul_eq_mul,mul_one,
    Nat.cast_ofNat,QuotientBridge.rangeSum,←Finset.mul_sum] at bound ⊢
  linarith

end Levine.Tetrahedron
