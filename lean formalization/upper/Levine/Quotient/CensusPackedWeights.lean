import Levine.Quotient.CensusPackedDefs

namespace Levine.SpaceCensus.Packed

open Anchor Quotient SpaceCensus
open scoped BigOperators Classical

open QuotientOrbitData PackedActions

private def toCode (i : ℕ) : Code := ⟨i%2048,Nat.mod_lt _ (by decide)⟩
private def hop (w : Code) : Code := (generatorMap (pick w.val)).apply w

private theorem hop_eq (w : Code) : hop w=symStep (pick w.val) w := realized (generator_ok _) w

private theorem actual_invariant (g : Generator) (w : Code) : leaderNat (symStep g w).val=leaderNat w.val := by
  have he := QuotientSymmetry.leader_action (QuotientRankOne.generator g) (vector w)
  rw [← vector_step,leader_vector,leader_vector] at he
  exact_mod_cast he

set_option maxRecDepth 16384 in
set_option maxHeartbeats 8000000 in
private theorem invariantTiles : ∀ a : Fin 32, (List.range 64).all (fun b =>
    let w := toCode (64*a.val+b)
    value leaders w == value leaders (hop w))=true := by decide

private theorem claimed_invariant (w : Code) : value leaders w=value leaders (symStep (pick w.val) w) := by
  have hh := List.all_eq_true.mp (invariantTiles ⟨w.val/64,by have := w.isLt; omega⟩) (w.val%64)
    (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  have he : toCode (64*(w.val/64)+w.val%64)=w := Fin.ext (by change (64*(w.val/64)+w.val%64)%2048=w.val; have := w.isLt; omega)
  exact beq_iff_eq.mp (by simpa only [he,hop_eq] using hh)

private def roots := 0::1207::representatives

set_option maxRecDepth 16384 in
private theorem roots_ok : roots.all (fun t => value leaders (toCode t) == leaderNat t)=true := by decide

/-- It suffices to evaluate ordinary Hamming minima on the twelve nontrivial
orbits and two exceptional words. The checked orbit descent preserves both
those minima and the three claimed bit planes. -/
theorem leaders_spec (w : Code) : value leaders w=leaderNat w.val := by
  by_cases hr : w.val∈roots
  · have hh := beq_iff_eq.mp (List.all_eq_true.mp roots_ok w.val hr)
    have he : toCode w.val=w := Fin.ext (Nat.mod_eq_of_lt w.isLt)
    simpa only [he] using hh
  · have h0 : w.val≠0 := fun he => hr (by simp [roots,he])
    have hb : w.val≠1207 := fun he => hr (by simp [roots,he])
    have ho : w.val∉representatives := fun h => hr (by simp [roots,h])
    obtain ⟨hp,_,_,hlt⟩ := descending_step w.val w.isLt h0 hb ho
    let y := symStep (pick w.val) w
    have hy : y.val=step (pick w.val) w.val := Nat.mod_eq_of_lt hp
    have hdesc : height y.val < height w.val := by rw [hy]; exact hlt
    exact (claimed_invariant w).trans ((leaders_spec y).trans (actual_invariant _ _))
termination_by height w.val
decreasing_by exact hdesc

end Levine.SpaceCensus.Packed
