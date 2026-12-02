import Levine.CollisionEdges

/-! A seven-edge multigraph on the fixed anchor has a useful numerical
invariant. For each of its edges multiply the degrees of the two endpoints,
square the product, and sum over the seven slots. This quantity survives
all changes of formal coordinates and all injective placements of hats. -/

namespace Levine.AnchorDegrees

open Anchor CutSpace FiniteGame QuotientBridge QuotientSymmetry Terminal Finset
open scoped BigOperators

def degree {V I : Type*} [Fintype V] [DecidableEq I] (on : V → Bool) (edges : V → I × I) (k : I) : ℕ :=
  ∑ v, if on v && (k == (edges v).1 || k == (edges v).2) then 1 else 0

def invariant {V I : Type*} [Fintype V] [DecidableEq I] (on : V → Bool) (edges : V → I × I) : ℕ :=
  ∑ v, if on v then (degree on edges (edges v).1 * degree on edges (edges v).2)^2 else 0

theorem placement {V I J : Type*} [Fintype V] [DecidableEq I] [DecidableEq J]
    (e : I ↪ J) (on : V → Bool) (edge : V → I × I) :
    invariant on (fun v => (e (edge v).1,e (edge v).2)) = invariant on edge := by
  have degree_eq (k : I) : degree on (fun v => (e (edge v).1,e (edge v).2)) (e k) = degree on edge k := by
    unfold degree
    apply sum_congr rfl
    intro v _
    simp only [Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq,Function.Embedding.apply_eq_iff_eq]
  simp only [invariant,degree_eq]

theorem transport {V W I : Type*} [Fintype V] [Fintype W] [DecidableEq I]
    (p : V ≃ W) (on : V → Bool) (on' : W → Bool)
    (edge : V → I × I) (edge' : W → I × I) (ho : ∀ v, on v=on' (p v))
    (he : ∀ v, on v=true → edge v=edge' (p v) ∨ edge v=(edge' (p v)).swap) :
    invariant on edge = invariant on' edge' := by
  have eq (k : I) : degree on edge k=degree on' edge' k := by
    unfold degree
    rw [← p.sum_comp]
    apply sum_congr rfl
    intro v _
    rw [←ho]
    cases h : on v
    · rfl
    · rcases he v h with e|e
      · rw [e]
      · simp only [e,Prod.fst_swap,Prod.snd_swap,Bool.or_comm]
  unfold invariant
  rw [←p.sum_comp]
  apply sum_congr rfl
  intro v _
  rw [←ho]
  cases h : on v
  · rfl
  · rcases he v h with e|e
    · simp only [e,eq]
    · simp only [e,eq,Prod.fst_swap,Prod.snd_swap,mul_comm]

def on (s v : Slot) := !SevenHat.inside s v

def number (p : OldProfile.Screen) (s : Slot) := invariant (on s) p.edge

noncomputable def fixed {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n) :=
  invariant (fun v : Point => decide (v.val.2=0)) (Triangle.anchorEdges hn g T)

theorem actual {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (d : GraphRelabel.Change) (p : OldProfile.Screen)
    (hr : let i := OrderedChart.head hn g (extend T y)
          let j := OrderedChart.tail hn g (extend T y)
          p.row.Realizes (d.head i j) (d.head j i)) : number p (Triangle.oldSlot d)=fixed hn g T := by
  obtain ⟨e,he⟩ := p.placement hr
  let edges := Collision.edge hn g T y d
  have em : edges = (fun v => (e (p.edge v).1,e (p.edge v).2)) := funext
    (fun v => Prod.ext (he v).1 (he v).2)
  change invariant _ p.edge = invariant _ _
  rw [←placement e,←em]
  apply transport (Collision.point d)
  · intro v
    apply Bool.eq_iff_iff.mpr
    simpa only [on,Bool.not_eq_true',decide_eq_true_eq] using Triangle.oldSlot_old d v
  · intro v hv
    have h : (Collision.point d v).val.2=0 := (Triangle.oldSlot_old d v).mp (by
      simpa only [on,Bool.not_eq_true'] using hv)
    have obs : extend T y (points d.basis (numbered v)).val=T (Collision.point d v).val.1 := by
      change T (Collision.point d v).val.1 + (Collision.point d v).val.2 • y = _
      rw [h,zero_smul,add_zero]
    cases hd : d.swap (numbered v) <;>
      simp [edges,Collision.edge,GraphRelabel.Change.head,hd,OrderedChart.head,OrderedChart.tail,
        obs,Triangle.anchorEdges,Collision.point]
    exact Or.inr rfl

end Levine.AnchorDegrees
