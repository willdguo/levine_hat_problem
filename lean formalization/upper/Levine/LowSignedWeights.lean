import Levine.LowSigned
import Levine.LowSignedWeightProfile

/-! A nonnegative exterior price assigns one weight to each physical
edge. Two short tables sum the edge weights selected by the lower and
upper bits of a mask. Their values are checked against the actual
fifteen exterior incidences before use. -/
namespace Levine.LowSigned

open Anchor CutSpace GradientMixture GradientMask Finset
open scoped BigOperators

set_option maxRecDepth 8192
set_option maxHeartbeats 2400000

private theorem Price.edge_eq (p : Price) (ok : p.valid=true) (u : Fin 15) :
    (field p.edgeWeights u:ℤ)=GradientMixture.edge (field p.weights) u := by
  have e := (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp ok).1).1
  rw [beq_iff_eq.mp (List.all_eq_true.mp e u (List.mem_finRange u))]
  unfold Price.edge GradientMixture.edge
  rw [List.sum_ofFn,Nat.cast_sum]
  apply sum_congr rfl
  intro a _
  change ((if (simplex (a.val+1)).testBit u.val then field p.weights a else 0 : ℕ):ℤ)=
    if (simplex (a.val+1)).testBit u.val then (field p.weights a:ℤ) else 0
  split <;> simp

private theorem Price.cost_eq (p : Price) (ok : p.valid=true) (m : ℕ) :
    (p.cost m:ℤ)=GradientMixture.cost (field p.weights) m := by
  have lo := (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp ok).1).2
  have hi := (Bool.and_eq_true_iff.mp ok).2
  rw [Price.cost,beq_iff_eq.mp (List.all_eq_true.mp lo (m%256) (List.mem_range.mpr (Nat.mod_lt _ (by decide)))),
    beq_iff_eq.mp (List.all_eq_true.mp hi ((m >>> 8)%128) (List.mem_range.mpr (Nat.mod_lt _ (by decide))))]
  simp only [Price.direct,List.sum_ofFn,Nat.cast_add,Nat.cast_sum,←Finset.sum_add_distrib,GradientMixture.cost]
  apply sum_congr rfl
  intro j _
  have eq := p.edge_eq ok j
  change ((if (m%2^8).testBit j.val then field p.edgeWeights j else 0 : ℕ):ℤ)+
    ((if ((((m >>> 8)%2^7) <<< 8).testBit j.val) then field p.edgeWeights j else 0 : ℕ):ℤ)=_
  rw [Nat.testBit_mod_two_pow,Nat.testBit_shiftLeft,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight]
  by_cases lower : j.val<8
  · have h : ¬8≤j.val := by omega
    cases m.testBit j.val <;> simp_all
  · have h : 8≤j.val := by omega
    have short : j.val-8<7 := by omega
    have idx : 8+(j.val-8)=j.val := by omega
    cases hit : m.testBit j.val <;> simp [lower,h,short,idx,hit,eq]

private theorem ge_min {k : ℕ} {l : List ℕ} {x : ℕ} (has : x∈l) : l.foldr min k≤x := by
  induction l with
  | nil => simp at has
  | cons a l ih =>
    rcases List.mem_cons.mp has with rfl | h
    · exact min_le_left ..
    · exact (min_le_right ..).trans (ih h)

private theorem le_max {l : List ℕ} {x : ℕ} (has : x∈l) : x≤l.foldr max 0 := by
  induction l with
  | nil => simp at has
  | cons a l ih =>
    rcases List.mem_cons.mp has with rfl | h
    · exact le_max_left ..
    · exact (ih h).trans (le_max_right ..)

theorem Price.spread_le (p : Price) (ok : p.valid=true) (c n : ℕ) :
    spreadBound (field p.weights) c n≤(p.width c n:ℤ) := by
  let f := p.dist c n
  let vals := List.ofFn f
  have atFrequency (r : Fin 16) : GradientMixture.entry (field p.weights) c n r=(f r:ℤ) :=
    (p.cost_eq ok _).symm
  obtain ⟨a,_,ha⟩ := Finset.exists_mem_eq_sup' univ_nonempty (GradientMixture.entry (field p.weights) c n)
  obtain ⟨b,_,hb⟩ := Finset.exists_mem_eq_inf' univ_nonempty (GradientMixture.entry (field p.weights) c n)
  have low := ge_min (k:=f 0) (List.mem_ofFn.mpr ⟨b,rfl⟩ : f b∈vals)
  have top := le_max (List.mem_ofFn.mpr ⟨a,rfl⟩ : f a∈vals)
  rw [spreadBound,GradientMask.range,ha,hb,atFrequency,atFrequency]
  change (f a:ℤ)-(f b:ℤ)≤((vals.foldr max 0-vals.foldr min (f 0):ℕ):ℤ)
  dsimp only [vals]
  omega

theorem Price.paid_sound (p : Price) (ok : p.valid=true) (L : Layout) (z : Fin 1024)
    (pass : p.paid L z=true) : (∃ u,0<field p.weights u) ∧ L.Paid (field p.weights) z := by
  obtain ⟨pos,allow⟩ := of_decide_eq_true pass
  have mass : (p.mass:ℤ)=∑ u,(field p.weights u:ℤ) := by
    rw [Price.mass,List.sum_ofFn,Nat.cast_sum]
  constructor
  · by_contra! empty
    have all (u : Fin 15) : field p.weights u=0 := by
      have := empty u
      omega
    simp [Price.mass,all] at pos
  · rw [List.sum_ofFn] at allow
    have h := Finset.sum_le_sum (s:=univ) (fun x : Fin (2^L.count) => fun _ =>
      p.spread_le ok (L.cutAt x.val) (orientation z.val ^^^ L.negAt x.val))
    apply (mul_le_mul_of_nonneg_left h (by decide : (0:ℤ)≤5)).trans
    rw [←mass]
    exact_mod_cast allow

end Levine.LowSigned
