import Levine.ChartWalshPivot
import Levine.RankSevenSections
import Levine.PhysicalMinorReceipt

/-! A partial lift may already force four cuts and rule out all the
nonzero cuts missed by their pivots. This is enough to reject every
completion of the lift using the same non-graphic minor. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot

open Anchor CutSpace Quotient QuotientBridge RankSeven RankSeven.Ambient RankEight.Fourier
open SpaceCensus PhysicalChartRanks PhysicalCutMasks PhysicalMinorReceipt
open GraphicMinor.Codes (word vector)
open private normal_reads from Levine.ChartEdgeColumns
open private labels from Levine.ChartWalshSparse
open scoped Classical

variable {r : ℕ}

private def zeroSet (x : Cells r) := LocalDoubleCut.Parity.bits x.val (r+4)

def requiredAt (p : FourSubspaces.Index) (m : State) (x : Cells r) :=
  (labels p).all fun s => (m s &&& zeroSet (r:=r) x) == m s

def missingAt (p : FourSubspaces.Index) (m : State) (x : Cells r) :=
  (labels p).any fun s => (m s &&& zeroSet (r:=r) x) == 0

private theorem zero_read (patterns : Patterns r) (x : Cells r) (z : Cube (r+4)) :
    (zeroSet (r:=r) x).testBit (encode z) = decide (pairing (vector x) z = 0) := by
  have h := normal_reads r x (word z)
  rwa [patterns, word_val, GraphicMinor.Codes.vector_word] at h

private theorem in_labels (p : FourSubspaces.Index) (s : Fin 16) :
    s ∈ labels p ↔ s ∈ Spectrum.syndromes p := by
  simp [labels, Spectrum.syndromes]

variable {T : Submodule Bit (Cube (r+4))} {p : FourSubspaces.Index} {m : State}

theorem required_mem (patterns : Patterns r) (image : PhysicalFourierBounds.Image T p)
    (fits : Fits T m) {x : Cells r} (ok : requiredAt (r:=r) p m x = true) :
    vector x ∈ T := by
  rw [← RankSeven.Sections.double_orthogonal T, mem_orthogonal]
  intro z hz
  let s := syndrome (r:=r) z
  have member : s ∈ Spectrum.syndromes p :=
    image ▸ Finset.mem_image.mpr ⟨⟨z,hz⟩,Finset.mem_univ _,rfl⟩
  have included := List.all_eq_true.mp ok s ((in_labels p s).mpr member)
  have bit := congrArg (fun a : ℕ => a.testBit (encode z)) (beq_iff_eq.mp included)
  have hit : (m s).testBit (encode z) = true := fits ⟨z,hz⟩
  simpa only [Nat.testBit_and, hit, Bool.true_and, zero_read patterns, decide_eq_true_eq] using bit

theorem missing_not_mem (patterns : Patterns r) (image : PhysicalFourierBounds.Image T p)
    (fits : Fits T m) {x : Cells r} (ok : missingAt (r:=r) p m x = true) :
    vector x ∉ T := by
  intro present
  obtain ⟨s,hs,excluded⟩ := List.any_eq_true.mp ok
  have member := (in_labels p s).mp hs
  rw [← image] at member
  obtain ⟨z,_,rfl⟩ := Finset.mem_image.mp member
  have zero : pairing (vector x) z.val = 0 := by
    have h := (mem_orthogonal T z.val).mp z.property (vector x) present
    rwa [show pairing (vector x) z.val = pairing z.val (vector x) by
      simp [pairing, Quotient.dot, mul_comm]]
  have bit := congrArg (fun a : ℕ => a.testBit (encode z.val)) (beq_iff_eq.mp excluded)
  simp [fits z, zero_read patterns, zero] at bit

private def support (xs : List (Cells r)) := xs.foldr (fun x m => (2^x.val) ||| m) 0

private theorem support_mem (xs : List (Cells r)) {j : ℕ}
    (hj : (support (r:=r) xs).testBit j = true) : ∃ x ∈ xs, x.val = j := by
  induction xs with
  | nil => simp [support] at hj
  | cons x xs ih =>
    change ((2^x.val) ||| support (r:=r) xs).testBit j = true at hj
    rw [Nat.testBit_or, Nat.testBit_two_pow, Bool.or_eq_true, decide_eq_true_eq] at hj
    rcases hj with e | h
    · exact ⟨x,List.mem_cons_self,e⟩
    · obtain ⟨y,hy,e⟩ := ih h
      exact ⟨y,List.mem_cons_of_mem x hy,e⟩

structure Minor (r : ℕ) where
  witness : Witness r
  missing : List (Cells r)

def Minor.receipt (v : Minor r) : Witness.Receipt r :=
  ⟨v.witness, support (r:=r) (List.ofFn v.witness.rows), support (r:=r) v.missing⟩

def Minor.blocks (v : Minor r) (p : FourSubspaces.Index) (m : State) :=
  (List.ofFn v.witness.rows).all (requiredAt (r:=r) p m) &&
    v.missing.all (missingAt (r:=r) p m)

theorem Minor.excludes {n k : ℕ} {i j : Point → Fin n} (v : Minor r)
    (patterns : Patterns r)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (image : PhysicalFourierBounds.Image
      (physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) p)
    (fits : Fits (physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) m)
    (valid : v.receipt.static (field (r:=r) k) = true) (h : v.blocks p m = true) : False := by
  obtain ⟨_, space, _, rep⟩ := actual i j (direct r) (direct_columns r) chart rank
  obtain ⟨req,no⟩ := Bool.and_eq_true_iff.mp h
  have accept : v.receipt.accepts space = true := by
    rw [Witness.Receipt.accepts, Bool.and_eq_true, beq_iff_eq, beq_iff_eq]
    constructor
    · apply Nat.eq_of_testBit_eq
      intro t
      rw [Nat.testBit_and]
      cases ht : v.receipt.required.testBit t with
      | false => rfl
      | true =>
        obtain ⟨x,hx,rfl⟩ := support_mem (r:=r) (List.ofFn v.witness.rows) ht
        have mem := required_mem patterns image fits (List.all_eq_true.mp req x hx)
        rw [(rep x).mpr mem]
        rfl
    · apply Nat.eq_of_testBit_eq
      intro t
      rw [Nat.testBit_and, Nat.zero_testBit]
      cases ht : v.receipt.forbidden.testBit t with
      | false => rfl
      | true =>
        obtain ⟨x,hx,rfl⟩ := support_mem (r:=r) v.missing ht
        have miss := missing_not_mem patterns image fits (List.all_eq_true.mp no x hx)
        exact Bool.eq_false_iff.mpr (fun present => miss ((rep x).mp present))
  have proof := v.receipt.verified_of_accepts _ valid accept
  apply v.witness.excludes i j (field (r:=r) k) _ _ proof
  · intro c hc
    let e := cuts rep chart rank
    let x := e.symm ⟨c,hc⟩
    exact ⟨x.val,x.property,(field_read k x.val).trans (congrArg Subtype.val (e.apply_symm_apply ⟨c,hc⟩))⟩
  · intro x hx
    rw [field_read]
    exact (rep x).mp hx

end Levine.ChartWalshPrice.Adaptive.Pivot
