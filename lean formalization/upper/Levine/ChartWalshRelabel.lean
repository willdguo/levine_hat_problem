import Levine.ChartWalshFixed
import Levine.LowUnsignedTransport

/-! Cut spaces related by a symmetry of a quotient chart need only one
graph search. The permutation of the binary addresses is supplied as a
hint. Checking it on all words proves that it is bijective and carries
the full physical cut space to the chosen representative. -/
namespace Levine.GraphCutSpan.Fixed

open Anchor CutSpace QuotientBridge QuotientSymmetry GraphRankOne GraphRelabel
open ChartWalshPrice.Adaptive.Pivot PhysicalCutMasks RankSeven.Ambient
open GraphicMinor.Codes (Code vector fromNat word vector_word vector_injective)
open SpaceCensus (decode Archive.basis)
open private word_bit from Levine.LowUnsignedTransport
open private odd_change distinct_change from Levine.ArchivePhysicalBase
open private compose from Levine.CensusPruning

variable {r k src dst : ℕ}

def values (table : ℕ) (x : Code (r+4)) := (table >>> (15*x.val)) % 32768

def correct (r k table : ℕ) :=
  (List.finRange (2^(r+4))).all fun x => values (r:=r) table x == field k x

def permute (hint : ℕ) (x : Code (r+4)) : Code (r+4) :=
  fromNat (r+4) (hint >>> ((r+4)*x.val))

def matchesSpace (r table src dst hint : ℕ) (w : List (Fin 4)) :=
  (List.finRange (2^(r+4))).all fun x =>
    let y := permute (r:=r) hint x
    LowUnsigned.maskWord w (values (r:=r) table x) == values table y &&
      src.testBit x.val == dst.testBit y.val

private theorem cuts {n : ℕ} (c : Change) (i j : Point → Fin n) (y : Observations n) :
    cutMap (c.head i j) (c.head j i) y = reorder c.basis (cutMap i j y) := by
  funext v
  change y (c.head i j v) + y (c.head j i v) = y (i (points c.basis v)) + y (j (points c.basis v))
  cases h : c.swap v <;> simp [Change.head,h,add_comm]

private theorem permuted {table hint : ℕ} {w : List (Fin 4)}
    (ok : correct r k table = true)
    (test : matchesSpace r table src dst hint w = true) (x : Code (r+4)) :
    packed r k (vector (permute hint x)) = reorder (basisWord w) (packed r k (vector x)) ∧
      src.testBit x.val = dst.testBit (permute hint x).val := by
  have hv (z : Code (r+4)) : values table z = field k z :=
    beq_iff_eq.mp (List.all_eq_true.mp ok z (List.mem_finRange z))
  obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp test x (List.mem_finRange x))
  refine ⟨?_,beq_iff_eq.mp b⟩
  have h : LowUnsigned.maskWord w (values table x) = values table (permute hint x) :=
    beq_iff_eq.mp a
  rw [hv,hv] at h
  rw [←field_read, ←field_read, ←h]
  funext v
  obtain ⟨u,rfl⟩ := numbered.surjective v
  change GradientMask.signBits _ (numbered u) =
    GradientMask.signBits _ (points (basisWord w) (numbered u))
  rw [←slot_word]
  simp only [GradientMask.signBits, GradientMask.cutBits, Equiv.symm_apply_apply, word_bit]

private theorem reorder_inj (c : Change) : Function.Injective (reorder c.basis) := by
  intro x y eq
  funext v
  obtain ⟨a,rfl⟩ := (points c.basis).surjective v
  exact congrFun eq a

/-- A coordinate change can be verified independently of the two
particular cut masks to which it is applied. -/
theorem relabel_of {w : List (Fin 4)} {φ : Code (r+4) → Code (r+4)}
    (map : ∀ x, packed r k (vector (φ x)) = reorder (basisWord w) (packed r k (vector x)))
    (bits : ∀ x, src.testBit x.val = dst.testBit (φ x).val)
    (proof : Spaces.Safe r k (gate dst)) : Spaces.Safe r k (gate src) := by
  intro n i j distinct odd image rank a b given matchSrc f high
  have eq : b = src := beq_iff_eq.mp matchSrc
  subst b
  let c : Change := ⟨basisWord w,0,false⟩
  have moved (x : Code (r+4)) : packed r k (vector (φ x)) =
      reorder c.basis (packed r k (vector x)) := map x
  have onto : Function.Surjective φ := by
    apply Finite.surjective_of_injective
    intro x y he
    apply vector_injective
    apply packed_injective rank
    apply reorder_inj c
    rw [←moved,←moved,he]
  have im : LinearMap.range (projected (c.head i j) (c.head j i)) =
      decode (SpaceCensus.Archive.basis r k) := by
    ext q
    constructor
    · rintro ⟨y,rfl⟩
      have read : coordinates (cutMap i j y) ∈ decode (SpaceCensus.Archive.basis r k) := by
        rw [←image]
        exact LinearMap.mem_range_self _ y
      obtain ⟨z,hz⟩ := (packed_range _).mpr read
      apply (packed_range (cutMap (c.head i j) (c.head j i) y)).mp
      exact ⟨vector (φ (word z)), by rw [moved,vector_word,hz,cuts]⟩
    · intro hq
      obtain ⟨z,hz⟩ := (packed_range (zeroSection q)).mpr
        (by rw [coordinates_section]; exact hq : coordinates (zeroSection q) ∈
          decode (SpaceCensus.Archive.basis r k))
      obtain ⟨x,hx⟩ := onto (word z)
      have hm := moved x
      rw [hx,vector_word,hz] at hm
      have old := (packed_range (r:=r) (k:=k) _).mp ⟨vector x,rfl⟩
      rw [←image] at old
      obtain ⟨y,hy⟩ := old
      exact ⟨y, by rw [ArchivePhysical.change_projected,hy,action_coordinates,←hm,coordinates_section]⟩
  have repr : Represents r k dst (c.head i j) (c.head j i) := by
    intro y
    obtain ⟨x,rfl⟩ := onto y
    rw [←bits x, given, moved]
    constructor
    · rintro ⟨z,hz⟩
      exact ⟨z,by rw [cuts,hz]⟩
    · rintro ⟨z,hz⟩
      rw [cuts] at hz
      exact ⟨z,reorder_inj c hz⟩
  obtain ⟨s,hs,d,real⟩ := proof _ _ (distinct_change c i j distinct) (odd_change c i j odd)
    im rank a dst repr (by simp [gate]) _ (high_change c i j f high)
  obtain ⟨e,same⟩ := compose c d
  exact ⟨s,hs,e,by rw [same,same]; exact real⟩

theorem relabel {table hint : ℕ} {w : List (Fin 4)}
    (ok : correct r k table = true)
    (test : matchesSpace r table src dst hint w = true)
    (proof : Spaces.Safe r k (gate dst)) : Spaces.Safe r k (gate src) := by
  exact relabel_of (w:=w) (φ:=permute hint)
    (fun x => (permuted ok test x).1) (fun x => (permuted ok test x).2) proof

end Levine.GraphCutSpan.Fixed
