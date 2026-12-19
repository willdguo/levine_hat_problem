import Levine.ChartWalshPivotMinor

/-! When the remaining frequency masks are singletons, their orthogonal
complement gives the entire physical cut space. A graph certificate can
then test that space directly, with no search over vertex labels. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot

open Anchor CutSpace Quotient QuotientBridge RankSeven RankSeven.Ambient RankEight.Fourier
open PhysicalCutMasks
open GraphicMinor.Codes (word vector fromNat)
open private labels from Levine.ChartWalshSparse
open private zeroSet in_labels from Levine.ChartWalshPivotMinor
open private normal_reads from Levine.ChartEdgeColumns
open scoped Classical

private def pick (r : ℕ) (v : ℕ) : Cells r := fromNat (r+4) v.log2

def resolved (r : ℕ) (p : FourSubspaces.Index) (m : State) :=
  (labels p).all fun s => m s == 2^(pick r (m s)).val

private def intersect (r : ℕ) (m : State) : List (Fin 16) → ℕ
  | [] => 2^(2^(r+4)) - 1
  | s :: ss => zeroSet (r:=r) (pick r (m s)) &&& intersect r m ss

def cutMask (r : ℕ) (p : FourSubspaces.Index) (m : State) :=
  intersect r m (labels p)

variable {r : ℕ}

private theorem hit_iff (patterns : Patterns r) (m : State) (x : Cells r)
    (ss : List (Fin 16)) :
    (intersect r m ss).testBit x.val = true ↔
      ∀ s ∈ ss, pairing (vector (pick r (m s))) (vector x) = 0 := by
  induction ss with
  | nil => simp [intersect, Nat.testBit_two_pow_sub_one, x.isLt]
  | cons s ss ih =>
    have read := normal_reads r (pick r (m s)) x
    rw [patterns] at read
    simp only [intersect, Nat.testBit_and, Bool.and_eq_true, zeroSet, read,
      decide_eq_true_eq, ih, List.forall_mem_cons]

theorem cutMask_iff (patterns : Patterns r) {T : Submodule Bit (Cube (r+4))}
    {p : FourSubspaces.Index} {m : State} (image : PhysicalFourierBounds.Image T p)
    (fits : Fits T m) (done : resolved r p m = true) (x : Cells r) :
    (cutMask r p m).testBit x.val = true ↔ vector x ∈ T := by
  have member (z : orthogonal T) : syndrome (r:=r) z.val ∈ labels p := by
    rw [in_labels, ← image]
    exact Finset.mem_image.mpr ⟨z, Finset.mem_univ _, rfl⟩
  have chosen (z : orthogonal T) :
      vector (pick r (m (syndrome (r:=r) z.val))) = z.val := by
    have bit := fits z
    rw [beq_iff_eq.mp (List.all_eq_true.mp done _ (member z)), Nat.testBit_two_pow,
      decide_eq_true_eq] at bit
    have eq : pick r (m (syndrome (r:=r) z.val)) = word z.val := by
      apply Fin.ext
      rw [word_val]
      exact bit
    rw [eq, GraphicMinor.Codes.vector_word]
  rw [cutMask, hit_iff patterns, ← RankSeven.Sections.double_orthogonal T, mem_orthogonal]
  have comm (a b : Cube (r+4)) : pairing a b = pairing b a := by
    simp [pairing, Quotient.dot, mul_comm]
  constructor
  · intro h z hz
    have eq := h _ (member ⟨z, hz⟩)
    rw [chosen] at eq
    exact (comm _ _).trans eq
  · intro h s hs
    rw [in_labels, ← image] at hs
    obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp hs
    rw [chosen z, comm]
    exact h _ z.property

theorem represents_of_resolved (patterns : Patterns r) {n k : ℕ} {i j : Point → Fin n}
    {p : FourSubspaces.Index} {m : State}
    (image : PhysicalFourierBounds.Image
      (physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) p)
    (fits : Fits (physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) m)
    (done : resolved r p m = true) :
    Represents r k (cutMask r p m) i j :=
  cutMask_iff patterns image fits done

end Levine.ChartWalshPrice.Adaptive.Pivot
