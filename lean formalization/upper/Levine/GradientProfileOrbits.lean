import Levine.GradientOrbitData
import Levine.GradientProfileRoots

/-! Every fifteen-bit cut support is one of the 46 listed supports
after an invertible change of the four formal coordinates. Such a
change permutes the sixteen characters. After normalizing the signs,
the table at the corresponding representative bounds the original
signed distance range. -/

namespace Levine.GradientProfileOrbits

open Anchor
open CutSpace (Point)
open GradientMask GradientPacked GradientPackedTable GradientOrbitData QuotientBridge QuotientOrbitData
open QuotientSymmetry SpaceCensus.PackedActions
open private packedRange le_range from Levine.GradientMask
open scoped BigOperators

set_option maxRecDepth 65536
set_option exponentiation.threshold 65536
set_option maxHeartbeats 0

abbrev Mask := Fin 32768

def step (g : G) (x : Mask) : Mask := ⟨(run (program g) x.val) % 32768, Nat.mod_lt _ (by decide)⟩

private def origins (p : List ShiftMask) (j : ℕ) : List ℕ := p.filterMap fun s => s.origin j

private def parity (x : ℕ) (l : List ℕ) := l.foldr (fun j b => x.testBit j != b) false

private theorem read (p : List ShiftMask) (x j : ℕ) : (run p x).testBit j = parity x (origins p j) := by
  induction p with
  | nil => rfl
  | cons s t ih =>
    cases h : s.origin j <;> simp [run, ShiftMask.bit, h, Nat.testBit_xor, ih, parity, origins]

private theorem address : ∀ (g : G) (j : Fin 15), origins (program g) j.val =
    [(numbered.symm (points (QuotientRankOne.generator g) (numbered j))).val] := by decide

theorem step_at (g : G) (x : Mask) (v : Point) :
    cutBits (step g x).val v = cutBits x.val (points (QuotientRankOne.generator g) v) := by
  let j := numbered.symm v
  change ((run (program g) x.val) % 2^15).testBit j.val = _
  rw [Nat.testBit_mod_two_pow,decide_eq_true j.isLt,Bool.true_and,read,address]
  simp [parity, j, cutBits]

private def check (w : ℕ) : Bool :=
  if level w = 0 then GradientProfileRoots.tables.any (fun a => a.1==w)
  else decide (level ((run (program (route w)) w) % 32768) < level w)

private theorem checks :
    (List.range 128).all (fun t => (List.range 256).all (fun j => check (256*t+j))) = true := by kernel_check_true

private theorem check_at (w : Mask) : check w.val=true := by
  have a := List.all_eq_true.mp checks (w.val / 256) (List.mem_range.mpr (by omega))
  have b := List.all_eq_true.mp a (w.val % 256) (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  simpa only [Nat.div_add_mod] using b

/-- Coverage of arbitrary fifteen-point support sets by the concrete
representative table, with the physical relabeling exhibited. -/
theorem covers (w : Mask) : ∃ rec ∈ GradientProfileRoots.tables, ∃ e : Four ≃ₗ[Bit] Four, ∀ v,
    cutBits rec.1 v = cutBits w.val (points e v) := by
  generalize hn : level w.val=d
  induction d using Nat.strong_induction_on generalizing w with
  | h d ih =>
    have h := check_at w
    by_cases hz : level w.val=0
    · have mem : GradientProfileRoots.tables.any (fun a => a.1==w.val)=true := by simpa [check,hz] using h
      obtain ⟨r,hr,eq⟩ := List.any_eq_true.mp mem
      have eq' := beq_iff_eq.mp eq
      exact ⟨r,hr,LinearEquiv.refl _ _,fun v => by rw [eq']; rfl⟩
    · let g := route w.val
      have smaller : level (step g w).val < d := by simpa only [check,hz,if_false,decide_eq_true_eq,step,←hn,g] using h
      obtain ⟨r,hr,e,terms⟩ := ih _ smaller (step g w) rfl
      refine ⟨r,hr,e.trans (QuotientRankOne.generator g),fun v => ?_⟩
      exact (terms v).trans (step_at g w (points e v))

private theorem ordinary_move {c d n : ℕ} (e : Four ≃ₗ[Bit] Four)
    (cuts : ∀ v, cutBits d v = cutBits c (points e v)) (r : Four) :
    ∃ t : Four, GradientDistance.ordinary (cutBits c) (signBits n) r =
      GradientDistance.ordinary (cutBits d) (fun v => signBits n (points e v)) t := by
  obtain ⟨t,h⟩ := simplex_reorder e r
  have label (v : Point) : dot t v.val = dot r (points e v).val := (congrFun h v).symm
  refine ⟨t, ?_⟩
  unfold GradientDistance.ordinary
  rw [← Equiv.sum_comp (points e) (fun v => CutSpace.indicator (cutBits c v && decide (signBits n v ≠ dot r v.val)))]
  apply Finset.sum_congr rfl
  intro v _
  rw [cuts, label]

/-- Each signed orientation on any fifteen-bit cut is bounded by a
kernel-checked table entry on its representative. The same coordinate
change works for the complete family of orientations of that cut. -/
theorem lookup (w : Mask) : ∃ rec ∈ GradientProfileRoots.tables, ∃ e : Four ≃ₗ[Bit] Four,
    (∀ v, cutBits rec.1 v = cutBits w.val (points e v)) ∧
    ∀ n : ℕ, ∃ z : Fin 1024, distanceRange w.val n ≤ (SpaceCensus.Packed.value rec.2 (code z) : ℤ) := by
  obtain ⟨r,hr,e,terms⟩ := covers w
  refine ⟨r,hr,e,terms,fun n => ?_⟩
  let mask := pack (fun v => signBits n (points e v))
  obtain ⟨z,t,d,normalized⟩ := CensusOrientation.bits_cover (fun v => signBits n (points e v))
  have same : distanceRange r.1 (pack (CensusOrientation.bitRepresentative z)) = distanceRange r.1 mask := by
    apply GradientColumn.same_syndrome _ _ _ t d
    intro v _
    simpa only [mask,read_pack,GradientOrientation.phase] using normalized v
  refine ⟨z, le_trans ?_ (GradientProfileRoots.upper hr z)⟩
  rw [same,← packedRange,← packedRange]
  apply le_range
  intro a b
  obtain ⟨i,hi⟩ := ordinary_move e terms (n:=n) a
  obtain ⟨j,hj⟩ := ordinary_move e terms (n:=n) b
  exact ⟨i,j,by simp only [mask,read_pack,hi,hj]⟩

end Levine.GradientProfileOrbits
