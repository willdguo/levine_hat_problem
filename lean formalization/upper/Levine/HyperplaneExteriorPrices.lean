import Levine.PhysicalExteriorCertificates
import Levine.SingleMarkedCharts

/-! An exterior price supplies a bound at each cut. Applying the transpose of
the hyperplane incidence matrix to those bounds tests every possible normal
at once. Different normals may use different exterior prices. -/
namespace Levine.PhysicalCutMasks.Exterior

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks SevenProduct
open GradientMask RankSeven.Ambient
open GraphicMinor.Codes (Code vector)
open Finset

/-- The contribution of one cut to an exterior certificate. -/
def margin {r : ℕ} (p : Certificate) (x : Cells r) := 16*(p.mass : ℤ)-5*p.top x

def verified {r : ℕ} (columns : Fin 15 → ℤ) (p : Certificate) : Bool :=
  p.valid (r:=r) 0 columns &&
  (List.finRange (2^(r+4))).all fun x => decide (|margin (r:=r) p x| ≤ 8000000)

def signs {r : ℕ} (matrix : Cells r → ℤ) (ps : List Certificate) :=
  (ps.map (fun p => budget (b:=2^(r+4)) matrix (margin p))).foldr (· ||| ·) 0

private theorem gain_total {r : ℕ} (p : Certificate) (m : ℕ) :
    p.gain (r:=r) m = total m (margin (r:=r) p) := by
  simp only [Certificate.gain, List.sum_ofFn, total]
  apply sum_congr rfl
  intro x _
  cases h : m.testBit x.val <;> simp [margin, switch, h]

private theorem of_gain {r m : ℕ} {p : Certificate} {columns : Fin 15 → ℤ}
    (base : p.valid (r:=r) 0 columns = true) (pos : 0 ≤ p.gain (r:=r) m) :
    p.valid (r:=r) m columns = true := by
  simp only [Certificate.valid, Bool.and_eq_true] at base ⊢
  exact ⟨base.1, decide_eq_true pos⟩

private theorem choose {r : ℕ} (matrix : Cells r → ℤ) (ps : List Certificate) (j : ℕ)
    (h : (signs matrix ps).testBit j = true) :
    ∃ p ∈ ps, (budget (b:=2^(r+4)) matrix (margin p)).testBit j = true := by
  induction ps with
  | nil => simp [signs] at h
  | cons p ps ih =>
    simp only [signs, List.map_cons, List.foldr_cons, Nat.testBit_or, Bool.or_eq_true] at h
    rcases h with yes | tail
    · exact ⟨p, List.mem_cons_self, yes⟩
    · obtain ⟨q, hq, ok⟩ := ih tail
      exact ⟨q, List.mem_cons_of_mem p hq, ok⟩

/-- A finite bank of exterior prices covers all graphs over a row when its
mass permits at most one normal and every permitted normal has a price. -/
theorem checked {r k : ℕ} (normal : Code (r+4) → ℕ)
    (columnsGood : Columns r (fun s u => normal (SingleCutMasks.normalIndex s u)))
    (zero : normal 0 = SingleMarkedCharts.full r)
    (normalReads : NormalReads normal) (matrix : Cells r → ℤ)
    (entries : ∀ x, matrix x = incidence (fun b : Cells r => normal b &&& SingleMarkedCharts.full r) x)
    (field : Cells r → ℕ) (read : ∀ x, signBits (field x) = packed r k (vector x))
    (needed : ℕ) (guard : ∀ b : Cells r, (b=0 ∨ ∃ s≠0, ∃ u : Code r, b=SingleCutMasks.normalIndex s u) →
      needed.testBit (32*b.val+31)=true)
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r) (lower : ℕ)
    (enough : (lower : ℤ) ≤ SpaceCensus.mass (decode (Archive.basis r k)))
    (dimension : ∀ a : FourSubspaces.Index, PhysicalMaskRanks.allowed r lower
      (r+4-(FourSubspaces.basis a).length)=true → (FourSubspaces.basis a).length ≤ 1)
    (fits : (2^(r+4) : ℕ) * (8000000 : ℤ) < Packed.marker) (ps : List Certificate)
    (good : ps.all (verified (r:=r) (packedEdgeColumn matrix field)) = true)
    (covered : (signs matrix ps &&& needed) = needed) : Checked (Archive.basis r k) := by
  intro n i j distinct odd image f high
  exfalso
  obtain ⟨b, valid, rep⟩ := SingleCutMasks.high i j distinct odd normal columnsGood zero image
    rank lower enough dimension f high
  have hb := congrArg (fun a : ℕ => a.testBit (32*b.val+31)) covered
  change (signs matrix ps &&& needed).testBit (32*b.val+31) =
    needed.testBit (32*b.val+31) at hb
  rw [Nat.testBit_and, guard b valid, Bool.and_true] at hb
  obtain ⟨p, hp, bit⟩ := choose matrix ps _ hb
  obtain ⟨base, bounded⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp good p hp)
  have limit (x : Cells r) : |margin p x| ≤ 8000000 :=
    of_decide_eq_true (List.all_eq_true.mp bounded x (List.mem_finRange x))
  have totalOk := nonnegative (fun a => normal a &&& SingleMarkedCharts.full r)
    matrix entries (margin p) 8000000 (by decide) limit fits b bit
  have paid := of_gain base (by rw [gain_total]; exact totalOk)
  exact p.rejects rep image rank field read (packedEdgeColumn matrix field)
    (packedEdgeColumn_read normal normalReads matrix entries field read) paid f high

end Levine.PhysicalCutMasks.Exterior
