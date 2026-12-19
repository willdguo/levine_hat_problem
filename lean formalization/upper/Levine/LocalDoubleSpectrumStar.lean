import Levine.LocalDoubleSpectrumWords

/-! Star prices with zero scale use the truncated difference between a
threshold and a weighted sum of edge bits. Compute the sum on entire
packed columns and use the high bit as a nonnegativity test. -/
namespace Levine.LocalDoubleCut.Spectrum

open SevenProduct ChartWalsh PhysicalCutMasks BookPair.Block LocalStarPrice
open WeightedStarBudget ChartWalshPrice.Adaptive
open private singleton from Levine.LocalDoubleSpectrum

set_option maxHeartbeats 1100000

/-- Subtract the high bit from each digit if present, setting the other
digits to zero. Multiplying one selected low bit by 2^31-1 expands the
selector to a mask of the lower 31 bits of that digit. -/
def clip (n w : ℕ) : ℕ := w &&& ((Packed.marker-1) * extract n w 31 1)

private theorem read_mask {n : ℕ} (w : ℕ) (i : Fin n) :
    Packed.digit ((Packed.marker-1) * extract n w 31 1) i.val =
      if (Packed.digit w i.val).testBit 31 then Packed.marker-1 else 0 := by
  let f := fun j : Fin n => Packed.digit (extract n w 31 1) j.val
  let g := fun j : Fin n => (Packed.marker-1)*f j
  have eq : (Packed.marker-1) * extract n w 31 1 = pack g := by
    apply Int.ofNat_injective
    change (((Packed.marker-1) * extract n w 31 1 : ℕ) : ℤ) = (pack g : ℤ)
    rw [Nat.cast_mul, of_pack]
    simp only [g, Nat.cast_mul, Packed.vector_mul, f,
      Packed.decode_vector n _ (extract_small _ _ _)]
  have h (j : Fin n) : g j < Packed.wordBase := by
    dsimp only [g,f]
    rw [read_bit (by decide)]
    split <;> decide
  rw [eq, read_pack _ h]
  dsimp only [g, f]
  rw [read_bit (by decide)]
  split <;> simp

theorem read_clip {n : ℕ} (w : ℕ) (i : Fin n) :
    Packed.digit (clip n w) i.val = Packed.digit w i.val - Packed.marker := by
  rw [clip, digit_and, read_mask, Nat.testBit_eq_decide_div_mod_eq]
  let v := Packed.digit w i.val
  have small : v < 2^32 := Nat.mod_lt _ (by decide)
  have lim : v / 2^31 < 2 := by
    rw [Nat.div_lt_iff_lt_mul (by decide)]
    exact small
  change v &&& (if decide (v/2^31%2=1) then 2^31-1 else 0) = v - 2^31
  rw [Nat.mod_eq_of_lt lim]
  simp only [decide_eq_true_eq]
  have div := Nat.mod_add_div v (2^31)
  have rem := Nat.mod_lt v (by decide : 0 < 2^31)
  split
  · rw [Nat.and_two_pow_sub_one_eq_mod]
    omega
  · rw [Nat.and_zero]
    omega

private theorem cost_le (a : WeightedStarBudget.Certificate) (m : ℕ) : cost a m ≤ edgeSum a := by
  simp only [cost, edgeSum, List.finRange, List.map_ofFn, Function.comp_apply, List.sum_ofFn]
  refine Finset.sum_le_sum (fun i _ => ?_)
  split <;> simp

private theorem cost_zero (a : WeightedStarBudget.Certificate) : cost a 0 = 0 := by
  simp [cost]

private def charges (r k : ℕ) (a : WeightedStarBudget.Certificate) :=
  (List.ofFn (fun e => (a.edges e : ℤ) * fastColumn r k e)).sum

private theorem charges_eq {r : ℕ} (p : Patterns r) (k : ℕ) (a : WeightedStarBudget.Certificate) :
    charges r k a = Packed.vector (fun x : Cells r => (cost a (cachedField k x) : ℤ)) := by
  simp only [charges, fastColumn_eq p, ChartPackedColumns.columns_read, cachedField_eq, cost,
    List.finRange, List.map_ofFn, Function.comp_apply, List.sum_ofFn, Nat.cast_sum,
    Packed.vector_sum, ← Packed.vector_mul]
  apply Finset.sum_congr rfl
  intro e _
  apply congrArg Packed.vector
  funext x
  cases (field k x).testBit e.val <;> simp [CutSpace.indicator]

def stars (r k : ℕ) (a : WeightedStarBudget.Certificate) :=
  let n := 2^(r+4)
  clip n ((((Packed.marker + a.threshold : ℕ):ℤ)*Packed.ones n - a.threshold -
      charges r k a).toNat)

def ready (a : WeightedStarBudget.Certificate) :=
  decide (a.scale = 0 ∧ a.threshold < Packed.marker ∧ edgeSum a < Packed.marker)

theorem read_stars {r k : ℕ} (p : Patterns r) (rk : SpaceCensus.Archive.rankTest r k = true)
    (zero : cachedField (r:=r) k 0 = 0) (a : WeightedStarBudget.Certificate)
    (ok : ready a = true) (x : Cells r) :
    value (.star a) (cachedField k x) =
      0 - 1 * (Packed.digit (stars r k a) x.val : ℤ) := by
  obtain ⟨scale, ht, hw⟩ := of_decide_eq_true ok
  have eq0 : cachedField k x = 0 ↔ x.val = 0 := by
    constructor
    · intro h
      have h' : field k x = field (r:=r) k 0 := by
        rw [← cachedField_eq, h, zero]
      have e : x = 0 := GraphicMinor.Codes.vector_injective
        (RankSeven.Ambient.packed_injective (SpaceCensus.Archive.dim_of_rank rk)
          (by rw [← field_read k x, ← field_read k 0, h']))
      simp [e]
    · intro e
      rw [show x = 0 from Fin.ext e, zero]
  let input := fun y : Cells r =>
    Packed.marker + a.threshold - (if y.val = 0 then a.threshold else 0) - cost a (cachedField k y)
  have small (y : Cells r) : input y < Packed.wordBase := by
    unfold input
    unfold Packed.marker at *
    unfold Packed.wordBase
    omega
  have eq : stars r k a = clip (2^(r+4)) (pack input) := by
    have terms (y : Cells r) :
        (input y : ℤ) = ((Packed.marker + a.threshold : ℕ) : ℤ) -
          (if y.val = 0 then (a.threshold : ℤ) else 0) - cost a (cachedField k y) := by
      have h := cost_le a (cachedField k y)
      unfold input
      split <;> omega
    unfold stars pack
    simp only [terms, Packed.vector_sub, Packed.constant, singleton, charges_eq p]
  rw [eq, read_clip, read_pack _ small, value, loss, scale, zero_mul, add_zero, one_mul,
    zero_sub]
  simp only [eq0, input]
  split
  · rename_i h
    rw [show x = 0 from Fin.ext h, zero, cost_zero]
    simp
  · omega

end Levine.LocalDoubleCut.Spectrum
