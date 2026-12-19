import Levine.RankSixSigned.ChartPages
import Levine.RankSixSigned.Screen
import Levine.LowSigned

/-! Delete the four edges off the pages. For each of the two colours
of the central cut, every active page edge has a known sign up to
simultaneous reversal. This holds even when different pages use the
same third vertex. -/
namespace Levine.RankSixSigned

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus GradientMask
open GradientOrientation GradientMixture GradientDistance

def free : List (Fin 15) := [0,2,4,6]

def hub : Point := numbered 1

set_option maxHeartbeats 1500000

private theorem positions (u : Fin 15) (hu : u ∉ free) :
    u = 1 ∨ ∃ q, u = leftPage q ∨ u = rightPage q := by
  exact (by decide +kernel : ∀ a : Fin 15, a ∉ free →
    a = 1 ∨ ∃ q, a = leftPage q ∨ a = rightPage q) u hu

variable {n : ℕ} {i j : Point → Fin n}

private theorem touches (different : ∀ v, i v ≠ j v)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 251))
    (u : Fin 15) (hu : u ∉ free) :
    i (numbered u) = i hub ∨ i (numbered u) = j hub ∨
      j (numbered u) = i hub ∨ j (numbered u) = j hub := by
  rcases positions u hu with rfl | ⟨q, eq⟩
  · exact Or.inl rfl
  obtain ⟨v, _, _, edges⟩ := chart_pages i j different chart q
  simp only [connects] at edges
  unfold hub
  rcases eq with rfl | rfl <;> grind

/-- The hub cut is the only bit of the ambient word needed to select a
sign pattern on the eleven page edges. The offset is the first hub's
colour, common to all active edges. -/
theorem hub_signs (different : ∀ v, i v ≠ j v)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 251)) :
    ∃ b : Bit → Point → Bit, ∀ (X : Observations n) (u : Fin 15), u ∉ free →
      cutMap i j X (numbered u) ≠ 0 →
      X (i (numbered u)) = b (cutMap i j X hub) (numbered u) + X (i hub) := by
  let b (h : Bit) (v : Point) : Bit :=
    if i v = i hub then 0 else if i v = j hub then h else if j v = i hub then 1 else h+1
  refine ⟨b, ?_⟩
  intro X u hu cross
  change X (i (numbered u)) + X (j (numbered u)) ≠ 0 at cross
  change _ = b (X (i hub)+X (j hub)) _ + _
  have hit := touches different chart u hu
  unfold b
  split
  · rename_i eq
    rw [eq,zero_add]
  split
  · rename_i eq
    rw [eq]
    exact (by decide : ∀ a b : Bit, b = a + b + a) _ _
  split
  · rename_i eq
    rw [eq] at cross
    exact (by decide : ∀ a b : Bit, a+b ≠ 0 → a = 1+b) _ _ cross
  · have eq : j (numbered u) = j hub := by tauto
    rw [eq] at cross
    exact (by decide : ∀ a b c : Bit, a+c ≠ 0 → a = b+c+1+b) _ _ _ cross

end Levine.RankSixSigned
