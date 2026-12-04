import Levine.RankSevenPacked
import Levine.LowSignedBits

/-! An entire physical cut space above a quotient chart can be stored as
one membership mask. The possible masks are the same for every chart of a
given rank. Each lifted equation intersects the previous mask with the
kernel of its binary dot product. -/
namespace Levine.PhysicalCutMasks

open Anchor CutSpace Quotient QuotientBridge SpaceCensus RankSeven.Ambient RankEight.Fourier
open GraphicMinor.Codes (Code vector word vector_word)

abbrev Normal := Fin 16

def column {r : ℕ} (s : Normal) (u : Code r) (x : Code (r+4)) : Bit :=
  pairing (join (pointOfNat s.val) (vector u)) (vector x)

/-- The bit at `x` says whether this fixed equation vanishes at `x`. -/
def Columns (r : ℕ) (mask : Normal → Code r → ℕ) : Prop :=
  ∀ s u (x : Code (r+4)), (mask s u).testBit x.val=true ↔ column s u x=0

def direct (r : ℕ) (s : Normal) (u : Code r) :=
  LowSigned.bits (fun x : Code (r+4) => decide (column s u x=0))

theorem direct_columns (r : ℕ) : Columns r (direct r) := by
  intro s u x
  rw [direct, LowSigned.bits_read, decide_eq_true_eq]

def intersection {r : ℕ} (mask : Normal → Code r → ℕ) (u : Normal → Code r) : List Normal → ℕ
  | [] => 2^(2^(r+4))-1
  | s::ss => mask s (u s) &&& intersection mask u ss

theorem intersection_bit {r : ℕ} {mask : Normal → Code r → ℕ} (good : Columns r mask)
    (u : Normal → Code r) (ss : List Normal) (x : Code (r+4)) :
    (intersection mask u ss).testBit x.val=true ↔ ∀ s∈ss,column s (u s) x=0 := by
  induction ss with
  | nil => simp [intersection,Nat.testBit_two_pow_sub_one,x.isLt]
  | cons s ss ih => simp [intersection,Nat.testBit_and,good s (u s) x,ih]

def possible {r : ℕ} (mask : Normal → Code r → ℕ) : List Normal → List ℕ
  | [] => [2^(2^(r+4))-1]
  | s::ss => let tail := possible mask ss
             (List.finRange (2^r)).flatMap fun u => tail.map (fun t => mask s u &&& t)

private theorem intersection_mem {r : ℕ} (mask : Normal → Code r → ℕ) (u : Normal → Code r)
    (ss : List Normal) : intersection mask u ss ∈ possible mask ss := by
  induction ss with
  | nil => simp [intersection,possible]
  | cons s ss ih =>
    exact List.mem_flatMap.mpr ⟨u s, List.mem_finRange _, List.mem_map.mpr ⟨_,ih,rfl⟩⟩

def Represents {n : ℕ} (r k m : ℕ) (i j : Point → Fin n) : Prop :=
  ∀ x : Code (r+4), m.testBit x.val=true ↔ packed r k (vector x)∈LinearMap.range (cutMap i j)

/-- The actual projected range identifies a membership mask for all
physical cuts, including graphs with unused ambient hats. -/
theorem actual {r k n : ℕ} (i j : Point → Fin n) (mask : Normal → Code r → ℕ)
    (good : Columns r mask) (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) :
    ∃ p : FourSubspaces.Index, ∃ m∈possible mask (FourSubspaces.basis p), Represents r k m i j := by
  obtain ⟨p, tails, characterization⟩ := generator_tails i j image rank
  let u (s : Normal) := word (tails s)
  let ss := FourSubspaces.basis p
  refine ⟨p, intersection mask u ss, intersection_mem mask u ss, fun x => ?_⟩
  rw [intersection_bit good,characterization]
  simp only [column,u,GraphicMinor.Codes.vector_word,ss]

end Levine.PhysicalCutMasks
