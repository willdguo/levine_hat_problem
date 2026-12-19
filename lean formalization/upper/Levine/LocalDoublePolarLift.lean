import Levine.LocalDoublePolarScore
import Levine.ChartFieldCached
import Levine.PhysicalCutMaskBatch
import Levine.PhysicalCutMaskCoordinates

/-! A selector may use every observation, including all the bits that
are invisible to the cut map. Taking the best paired score in each
nonempty fiber gives a valid upper bound. All fibers have the same size. -/
namespace Levine.LocalDoubleCut.Polar

open Anchor CutSpace QuotientBridge GradientMask Finset FiniteGame
open RankSeven.Ambient SpaceCensus PhysicalCutMasks
open private sum_eq from Levine.PhysicalCutMaskPrice
open scoped BigOperators

variable {r k m n : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

theorem high_pairs (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (high : GraphRelabel.High i j f) :
    ∃ T : Cells r → Observations n,
      (∀ x, m.testBit x.val = true → signBits (cachedField k x) = cutMap i j (T x)) ∧
      12*(Fintype.card (Members r m) : ℤ) < ∑ x : Members r m, paired i j f (T x.val) := by
  classical
  let F := cutMap i j
  have choose (c : Point → Bit) : ∃ X,
      ∀ Y, F Y = c → F X = c ∧ paired i j f Y ≤ paired i j f X := by
    by_cases h : c ∈ LinearMap.range F
    · obtain ⟨Y,hy⟩ := h
      let s := univ.filter (fun X => F X = c)
      have inside (Z : Observations n) : Z ∈ s ↔ F Z = c := by simp [s]
      obtain ⟨X,hx,top⟩ := exists_mem_eq_sup' (show s.Nonempty from ⟨Y,(inside Y).mpr hy⟩)
        (paired i j f)
      exact ⟨X,fun Z hz => ⟨(inside X).mp hx, (Finset.le_sup' _ ((inside Z).mpr hz)).trans_eq top⟩⟩
    · exact ⟨0,fun Y hy => (h ⟨Y,hy⟩).elim⟩
  choose B hB using choose
  let g := fun c => paired i j f (B c)
  refine ⟨fun x => B (packed r k (GraphicMinor.Codes.vector x)), ?_, ?_⟩
  · intro x hx
    rw [cachedField_eq,field_read]
    obtain ⟨Y,hy⟩ := (cuts rep chart rank ⟨x,hx⟩).property
    exact (hB _ Y hy).1.symm
  have law := uniform_image_sum F g
  have comp := sum_le_sum (s:=univ) (fun X _ => (hB (F X) X rfl).2)
  change (∑ X, paired i j f X) ≤ ∑ X, g (F X) at comp
  rw [law] at comp
  let score := fun x => ∑ v, value i j f x v
  have count : (∑ X, paired i j f X) = (∑ x, score x) + (∑ x, score x) := by
    change (∑ X, (score (physicalWord n X) + score (flip (physicalWord n X)))) = _
    rw [sum_add_distrib, Equiv.sum_comp (physicalWord n) score,
      Equiv.sum_comp (physicalWord n) (fun x => score (flip x)), sum_flip score]
  rw [count] at comp
  have large : 6*(wordCount n : ℤ) < ∑ x, score x := FullCutCharts.high_total high
  have sizes := uniform_image_sum F (fun _ => (1 : ℤ))
  simp only [QuotientBridge.rangeSum,sum_const,card_univ,nsmul_eq_mul,mul_one,
    ←Nat.card_eq_fintype_card] at sizes
  have card : (wordCount n : ℤ) = (Nat.card (LinearMap.ker F) : ℤ)*Nat.card (LinearMap.range F) := by
    simpa only [Nat.card_eq_fintype_card,observation_count] using sizes
  have hk : (0 : ℤ) < Nat.card (LinearMap.ker F) := by
    rw [Nat.card_eq_fintype_card]
    exact_mod_cast Fintype.card_pos (α:=LinearMap.ker F)
  have screen : 12*(Nat.card (LinearMap.range F) : ℤ) < QuotientBridge.rangeSum F g := by
    rw [card] at large
    apply (mul_lt_mul_iff_right₀ hk).mp
    linarith only [large,comp]
  unfold F at screen
  rw [←sum_eq rep chart rank,←Nat.card_congr (cuts rep chart rank),Nat.card_eq_fintype_card] at screen
  exact screen

end Levine.LocalDoubleCut.Polar
