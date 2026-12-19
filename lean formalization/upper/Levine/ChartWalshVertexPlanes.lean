import Levine.ChartWalshVertex
import Levine.LocalDoubleFullGather

/-! Check all vertex scores in four bit planes. The first comparison
ensures that every remaining bit of every 32-bit field vanishes. The
other four comparisons read the units, twos, fours and eights. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot.Vertex

open SevenProduct GraphCutSpan LocalDoubleCut PhysicalCutMasks

private def plane (d w j : ℕ) := Full.gather d (w <<< (31-j))

private theorem plane_bit {d : ℕ} (w : ℕ) (x : Fin (2^d)) (j : ℕ) (hj : j < 32) :
    bit (plane d w j) x.val = bit (Packed.digit w x.val) j := by
  rw [bit, bit, plane, Full.gather_bit _ x, Nat.testBit_shiftLeft, ChartWalsh.Lanes.digit_bit]
  rw [decide_eq_true hj, Bool.true_and, decide_eq_true (by omega : 32*x.val+31 ≥ 31-j),
    Bool.true_and, show 32*x.val+31-(31-j) = 32*x.val+j by omega]

private theorem read_four {n : ℕ} (w : ℕ) (zero : Spectrum.extract n w 4 28 = 0)
    (x : Fin n) : Packed.digit w x.val < 16 := by
  have drop := Spectrum.read_extract (n:=n) (b:=4) (k:=28) (by decide) w x
  have small : Packed.digit w x.val < 2^32 := Nat.mod_lt _ (by decide)
  have none : Packed.digit 0 x.val = 0 := by simp [Packed.digit]
  rw [zero, none, Nat.shiftRight_eq_div_pow] at drop
  omega

private theorem four_bits (n : ℕ) (hn : n < 16) :
    n = bit n 0 + 2 * bit n 1 + 4 * bit n 2 + 8 * bit n 3 :=
  (by decide +kernel : ∀ i : Fin 16, i.val =
    bit i.val 0 + 2 * bit i.val 1 + 4 * bit i.val 2 + 8 * bit i.val 3) ⟨n, hn⟩

def Table.planes (r k : ℕ) (z : Table) :=
  let w := Spectrum.stars r k z.weights
  let d := r+4
  Spectrum.ready z.weights &&
    (Spectrum.extract (2^d) w 4 28 == 0) &&
    (z.scores.one == plane d w 0) && (z.scores.two == plane d w 1) &&
    (z.scores.four == plane d w 2) && (z.scores.eight == plane d w 3)

theorem Table.test_of_planes {r k : ℕ} {z : Table} (ok : z.planes r k = true) :
    z.test r k = true := by
  simp only [Table.planes, Bool.and_eq_true, beq_iff_eq] at ok
  obtain ⟨⟨⟨⟨⟨ready, zero⟩, a⟩, b⟩, c⟩, e⟩ := ok
  refine Bool.and_eq_true_iff.mpr ⟨ready, List.all_eq_true.mpr ?_⟩
  intro x _
  apply beq_iff_eq.mpr
  rw [Peaks.atCut, a, b, c, e, plane_bit _ x 0 (by decide), plane_bit _ x 1 (by decide),
    plane_bit _ x 2 (by decide), plane_bit _ x 3 (by decide)]
  exact four_bits _ (read_four _ zero x)

theorem plane_tests {r k : ℕ} {xs : List Table} (ok : xs.all (Table.planes r k) = true) :
    xs.all (Table.test r k) = true :=
  List.all_eq_true.mpr fun z mem => Table.test_of_planes (List.all_eq_true.mp ok z mem)

end Levine.ChartWalshPrice.Adaptive.Pivot.Vertex
