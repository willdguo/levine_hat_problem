import Levine.LocalDoubleExterior
import Levine.LocalDoublePolarSum

/-! Route an allowed physical mask to a signed parity argument, a
weighted exterior, or a forbidden minor. Only the expensive signed
arguments need to specify the whole mask explicitly. -/
namespace Levine.LocalDoubleCut.Polar

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks PhysicalCutMasks RankSeven
open PhysicalCutMasks.Exterior ChartWalshPrice.Adaptive LocalDoubleCut.Outer
open MarkedCutTable SpaceCensus.CensusTable
open private covers from Levine.DoubleCutMasks
open private high_allowed from Levine.PhysicalMaskRanks
open private lookup_eq from Levine.RankFiveMass
open private index from Levine.LocalDoubleRouting
open private same_pairs from Levine.LocalDoubleFastSound
open private hit pays validated from Levine.LocalDoubleExterior

variable {r : ℕ} {g : Geometry r}

abbrev Report (r : ℕ) := ℕ × List (Group r)

def test (L : ℕ) (w : Receipt r) (ts : List Ticket) (ss : List (Report r))
    (t : Routing) (a : FourSubspaces.Index) :=
  let bs := FourSubspaces.basis a
  !PhysicalMaskRanks.allowed r L (r+4-bs.length) ||
    (decide (bs.length ≤ 2) && (Fast.pairs r bs).all fun v =>
      ss.any (fun z => z.1 == DoubleCutMasks.pairMask Fast.normal v) ||
      hit w ts (index t a v) v)

set_option maxHeartbeats 1000000 in
theorem checked {k L : ℕ} (agree : Fast.Agrees g) (patterns : Patterns r)
    (rk : Archive.rankTest r k = true)
    (fits : (2^(r+4) : ℕ)*(1048576 : ℤ) < SevenProduct.Packed.marker)
    (all : Holds verifiedTest 0 32768)
    (w : Receipt r) (ts : List Ticket) (t : Routing) (localOK : Fast.data L k w = true)
    (outerOK : ts.all (Outer.valid r k) = true) (ss : List (Report r))
    (signedOK : ss.all (fun v => paid k v.1 v.2) = true)
    (rows : ∀ a, test L w ts ss t a = true) :
    Checked (Archive.basis r k) := by
  intro n i j nonloop odd image f high
  exfalso
  rw [Fast.data_eq agree] at localOK
  simp only [LocalDoubleCut.data, Bool.and_eq_true, decide_eq_true_eq] at localOK
  obtain ⟨⟨number, _⟩, minors⟩ := localOK
  rw [lookup_eq, ← Packed.cost_value] at number
  have lower : (L:ℤ) ≤ mass (decode (Archive.basis r k)) := by
    rw [PhysicalLeaderMass.packed_mass rk]
    exact_mod_cast number
  have rank := Archive.dim_of_rank rk
  obtain ⟨a, size, m, mem, rep⟩ := PhysicalMaskRanks.actual i j _ g.columns image rank
  let d := (FourSubspaces.basis a).length
  have dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = r+4-d := by
    change Module.finrank Bit (LinearMap.range (cutMap i j)) + d = r+4 at size
    omega
  have allowed := high_allowed i j nonloop odd image rank L lower f high
  rw [dim] at allowed
  have seen := rows a
  simp only [test, same_pairs, show PhysicalMaskRanks.allowed r L
    (r+4-(FourSubspaces.basis a).length) = true from allowed, Bool.not_true, Bool.false_or,
    Bool.and_eq_true, decide_eq_true_eq] at seen
  obtain ⟨v, belongs, eq⟩ := covers g.normal g.zero _ seen.1 m mem
  subst m
  have h := List.all_eq_true.mp seen.2 v belongs
  let id := index t a v
  rcases Bool.or_eq_true_iff.mp h with h | h
  · obtain ⟨z,hz,same⟩ := List.any_eq_true.mp h
    have ok : paid k z.1 z.2 = true := List.all_eq_true.mp signedOK z hz
    have eq : z.1 = DoubleCutMasks.pairMask g.normal v := by
      rw [funext agree.bits]
      exact beq_iff_eq.mp same
    rw [eq] at ok
    exact rejects patterns all rep image rank _ ok high
  change hit w ts id v = true at h
  unfold hit at h
  split at h
  · cases eq : ts[id/2]? with
    | none => simp [eq] at h
    | some z =>
      have paid : pays v z = true := by simpa [eq] using h
      have verified := validated agree patterns fits z (List.all_eq_true.mp outerOK z
        (List.mem_of_getElem? eq)) v paid
      exact z.1.rejects rep image rank (field k) (field_read k) _
        (ChartPackedColumns.columns_read r k) verified f high
  · cases eq : w.minors[id/2]? with
    | none => simp [eq] at h
    | some z =>
      have accepted : z.accepts (DoubleCutMasks.pairMask g.normal v) = true := by
        simpa only [eq, Option.any_some, funext agree.bits] using h
      have verified := z.verified_of_accepts _ (List.all_eq_true.mp minors z
        (List.mem_of_getElem? eq)) accepted
      apply z.witness.excludes i j (field (r:=r) k) _ _ verified
      · intro c hc
        let e := cuts rep image rank
        let x := e.symm ⟨c,hc⟩
        exact ⟨x.val,x.property,(field_read k x.val).trans (congrArg Subtype.val (e.apply_symm_apply ⟨c,hc⟩))⟩
      · intro x hx
        rw [field_read]
        exact (rep x).mp hx

end Levine.LocalDoubleCut.Polar
