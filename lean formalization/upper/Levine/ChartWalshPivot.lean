import Levine.ChartWalshSparse

/-! Each node may ask for the value of any linear form on the tail
coordinates. On an actual annihilator that value is a linear function
of the syndrome. The checker considers every such function. This allows
a different order, or even a different basis, in each subtree. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot

open Anchor Quotient QuotientBridge RankSeven RankSeven.Ambient RankEight.Fourier
open SpaceCensus PhysicalChartRanks ChartWalsh PhysicalCutMasks.Exterior
open GraphicMinor.Codes (word vector fromNat)
open private dir_read from Levine.ChartWalshBranch
open private normal_reads from Levine.ChartEdgeColumns
open private force force_eq add labels sum_eq from Levine.ChartWalshSparse
open private lookupCost lookup_eq from Levine.RankFiveMass
open scoped BigOperators

set_option maxHeartbeats 800000

abbrev State := Fin 16 → ℕ

private def band (xs : List ℕ) (s : Fin 16) :=
  xs.foldr (fun i m => (2^(16*i+s.val)) ||| m) 0

def start (r : ℕ) : State := band (List.range (2^r))

private theorem in_band (xs : List ℕ) (s : Fin 16) {i : ℕ} (hi : i ∈ xs) :
    (band xs s).testBit (16*i+s.val) = true := by
  induction xs with
  | nil => simp at hi
  | cons x xs ih =>
    change ((2^(16*x+s.val)) ||| band xs s).testBit _ = _
    rw [Nat.testBit_or, Bool.or_eq_true]
    rcases List.mem_cons.mp hi with rfl | h
    · exact Or.inl (by simp)
    · exact Or.inr (ih h)

def Fits {r : ℕ} (T : Submodule Bit (Cube (r+4))) (m : State) :=
  ∀ z : orthogonal T, (m (syndrome (r:=r) z.val)).testBit (encode z.val) = true

theorem initial {r : ℕ} (T : Submodule Bit (Cube (r+4))) : Fits T (start r) := by
  intro z
  have size : encode z.val < 2^r*16 := by
    rw [← word_val, ← show 2^4 = (16 : ℕ) by rfl, ← pow_add]
    exact (word z.val).isLt
  have h := in_band (List.range (2^r)) (syndrome (r:=r) z.val)
    (List.mem_range.mpr ((Nat.div_lt_iff_lt_mul (by decide : 0 < 16)).mpr size))
  rwa [← syndrome_code, Nat.div_add_mod] at h

/-- The proposed normal is truncated to the available tail. Even a
zero or repeated normal is safe. Such a split merely wastes fuel. -/
def normal (r d : ℕ) := fromNat (r+4) (16*d)

def branch (r d : ℕ) (m : State) (a : ℕ) : State := fun s =>
  let lo := LocalDoubleCut.Parity.bits (normal r d).val (r+4)
  if a.testBit s.val then m s ^^^ (m s &&& lo) else m s &&& lo

theorem split_cover {r : ℕ} (patterns : Patterns r) (T : Submodule Bit (Cube (r+4)))
    (cover : T ⊔ LinearMap.range (formal r) = ⊤)
    (p : FourSubspaces.Index) (image : PhysicalFourierBounds.Image T p)
    {m : State} (h : Fits T m) (d : ℕ) :
    ∃ a ∈ choices p, Fits T (branch r d m a) := by
  classical
  let u := vector (normal r d)
  have hu : u ∈ T ⊔ LinearMap.range (formal r) := by simp [cover]
  obtain ⟨x, hx, _, ⟨v, rfl⟩, decomp⟩ := Submodule.mem_sup.mp hu
  refine ⟨_, choice_mem p (fourCode v), fun z => ?_⟩
  let s := syndrome (r:=r) z.val
  have value := congrArg (pairing z.val) decomp
  rw [map_add, (mem_orthogonal T z.val).mp z.property x hx, zero_add] at value
  have read : FourSubspaces.functional s v = pairing u z.val := by
    rw [← syndrome_restriction (r:=r) z.val, show pairing u z.val = pairing z.val u by
      simp [pairing, Quotient.dot, mul_comm]]
    exact value
  have member : s ∈ Spectrum.syndromes p :=
    image ▸ Finset.mem_image.mpr ⟨z, Finset.mem_univ _, rfl⟩
  have yes : (FourSubspaces.masks[p.val]?.getD 0).testBit s.val = true :=
    (Finset.mem_filter.mp member).2
  have lo := normal_reads r (normal r d) (word z.val)
  rw [patterns, word_val, GraphicMinor.Codes.vector_word] at lo
  change _ = decide (pairing u z.val = 0) at lo
  change (branch r d m (direction (fourCode v) &&& _) s).testBit _ = true
  have bit : (m s).testBit (encode z.val) = true := h z
  simp only [branch, Nat.testBit_and, yes, Bool.and_true, dir_read, point_code, read]
  by_cases eq : pairing u z.val = 0 <;>
    simp [eq, Nat.testBit_xor, Nat.testBit_and, lo, bit]

/-- Scan just the indicated coefficients. The fallback is a proven
global minimum, so soundness does not rely on a bound on the fuel. -/
private def least (d : ℕ) (t : Table d) : ℕ → ℕ → ℤ
  | 0, _ => minimum d t
  | n+1, m =>
    force m.log2 fun x =>
      let w := entry d t x
      force (m ^^^ (2^x)) fun rest =>
        if rest = 0 then w else min w (least d t n rest)

private theorem least_le (d : ℕ) (t : Table d) (n m x : ℕ) (hit : m.testBit x = true) :
    least d t n m ≤ entry d t x := by
  induction n generalizing m with
  | zero => exact minimum_le _ _ _
  | succ n ih =>
    simp only [least, force_eq]
    by_cases h : m.log2 = x
    · rw [h]
      split
      · exact le_rfl
      · exact min_le_left _ _
    · have bit : (m ^^^ 2^m.log2).testBit x = true := by
        rw [Nat.testBit_xor, hit, Nat.testBit_two_pow_of_ne h]
        rfl
      have nz : m ^^^ 2^m.log2 ≠ 0 := by
        intro z
        simp [z] at bit
      rw [if_neg nz]
      exact (min_le_right _ _).trans (ih _ bit)

def bound (r : ℕ) (c : Certificate) (m : State) (s : Fin 16) : ℤ :=
  let t := ChartWalsh.spectrum r (profit c)
  if s = 0 then entry (r+4) t 0 else force (m s) (least (r+4) t (2^r))

theorem bound_le {r : ℕ} (T : Submodule Bit (Cube (r+4)))
    (cover : T ⊔ LinearMap.range (formal r) = ⊤)
    {m : State} (h : Fits T m) (c : Certificate) (z : orthogonal T) :
    bound r c m (syndrome (r:=r) z.val) ≤
      coefficient (fun x => profit c (encode x)) z.val := by
  simp only [bound, force_eq]
  split
  · rename_i hz
    have trivial : z = 0 := Ambient.syndrome_injective T cover
      (hz.trans (show syndrome (r:=r) (0 : Cube (r+4)) = 0 from rfl).symm)
    subst z
    exact floor_zero _ _
  · rw [← spectrum_entry]
    exact least_le _ _ _ _ _ (h z)

end Levine.ChartWalshPrice.Adaptive.Pivot
