import Levine.SingleCutMasks

/-! A cut space of codimension at most two is an intersection of two
hyperplanes if the zero normal is allowed. The first four coordinates
of both normals come from the verified list of simplex restrictions. -/
namespace Levine.DoubleCutMasks

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalCutMasks
open GraphicMinor.Codes (Code)
open SingleCutMasks (normalIndex)

def pairs (r : ℕ) : List Normal → List (Code (r+4) × Code (r+4))
  | [] => [(0, 0)]
  | [s] => (List.finRange (2^r)).map (fun u => (normalIndex s u, 0))
  | [s,t] => (List.finRange (2^r)).flatMap fun u =>
      (List.finRange (2^r)).map (fun v => (normalIndex s u, normalIndex t v))
  | _ => []

def pairMask {r : ℕ} (normal : Code (r+4) → ℕ) (p : Code (r+4) × Code (r+4)) :=
  normal p.1 &&& (normal p.2 &&& (2^(2^(r+4)) - 1))

private theorem covers {r : ℕ} (normal : Code (r+4) → ℕ) (zero : normal 0 = 2^(2^(r+4)) - 1)
    (ss : List Normal) (length : ss.length ≤ 2) (m : ℕ)
    (member : m ∈ possible (fun s u => normal (normalIndex s u)) ss) :
    ∃ p ∈ pairs r ss, pairMask normal p = m := by
  cases ss with
  | nil =>
    have h : m = 2^(2^(r+4)) - 1 := List.mem_singleton.mp member
    exact ⟨(0,0), by simp [pairs], by simp [pairMask, zero, h]⟩
  | cons s ss =>
    obtain ⟨u, _, hu⟩ := List.mem_flatMap.mp member
    obtain ⟨tail, ht, rfl⟩ := List.mem_map.mp hu
    cases ss with
    | nil =>
      have h : tail = 2^(2^(r+4)) - 1 := List.mem_singleton.mp ht
      exact ⟨(normalIndex s u,0), List.mem_map_of_mem (List.mem_finRange u),
        by simp [pairMask, zero, h]⟩
    | cons t ss =>
      have len : ss.length = 0 := by simpa using length
      have empty := List.length_eq_zero_iff.mp len
      subst ss
      obtain ⟨v, _, hv⟩ := List.mem_flatMap.mp ht
      obtain ⟨full, hf, rfl⟩ := List.mem_map.mp hv
      have h : full = 2^(2^(r+4)) - 1 := List.mem_singleton.mp hf
      refine ⟨(normalIndex s u, normalIndex t v), ?_, ?_⟩
      · exact List.mem_flatMap.mpr ⟨u, List.mem_finRange _, List.mem_map_of_mem (List.mem_finRange v)⟩
      · simp [pairMask, h]

/-- No ambient hats are removed when passing to the two physical normals. -/
theorem high {r k n : ℕ} (i j : Point → Fin n) (d : ∀ v, i v ≠ j v)
    (odd : ¬ ∃ side : Fin n → Bool, ∀ v, side (i v) ≠ side (j v))
    (normal : Code (r+4) → ℕ) (good : Columns r (fun s u => normal (normalIndex s u)))
    (zero : normal 0 = 2^(2^(r+4)) - 1)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r) (lower : ℕ)
    (enough : (lower : ℤ) ≤ mass (decode (Archive.basis r k)))
    (dimension : ∀ a : FourSubspaces.Index,
      PhysicalMaskRanks.allowed r lower (r+4-(FourSubspaces.basis a).length) = true →
      (FourSubspaces.basis a).length ≤ 2)
    (f : Word n → Four →ₗ[Bit] Bit) (large : GraphRelabel.High i j f) :
    ∃ a : FourSubspaces.Index, ∃ p ∈ pairs r (FourSubspaces.basis a), Represents r k (pairMask normal p) i j := by
  obtain ⟨a, allowed, m, hm, rep⟩ := PhysicalMaskRanks.high_mask i j d odd _ good image rank lower enough f large
  obtain ⟨p, hp, eq⟩ := covers normal zero _ (dimension a allowed) m hm
  exact ⟨a, p, hp, by simpa only [eq] using rep⟩

end Levine.DoubleCutMasks
