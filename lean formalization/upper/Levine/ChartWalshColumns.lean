import Levine.ChartWalshAdaptive
import Levine.LocalDoubleParity

/-! Build all the digits of a linear edge column by doubling. Comparing
the incidence masks once for each dimension suffices for every archive
row and all choices of exterior prices. -/
namespace Levine.ChartWalshPrice.Adaptive

open PhysicalCutMasks SevenProduct ChartPackedColumns
open LocalDoubleCut.Parity
open private lookupCost from Levine.RankFiveMass

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def Patterns (r : ℕ) : Prop := ∀ a : Cells r, normal r a = bits a.val (r+4)

def fastColumn (r k : ℕ) (e : Fin 15) : ℤ :=
  (Packed.ones (2^(r+4)) : ℤ) - lanes (edgeKey (field (r:=r) k) e).val (r+4)

theorem fastColumn_eq {r : ℕ} (h : Patterns r) (k : ℕ) :
    fastColumn r k = columns r k := by
  funext e
  have ones : (Packed.ones (2^(r+4)) : ℤ) =
      Packed.vector (fun _ : Cells r => (1 : ℤ)) := by simp [Packed.constant]
  rw [fastColumn, ones, lanes_eq, ← Packed.vector_sub, columns, spread_eq]
  apply congrArg Packed.vector
  funext x
  simp only [switch, edgeColumn, h _, Nat.testBit_xor, Nat.testBit_two_pow_sub_one,
    decide_eq_true x.isLt, CutSpace.indicator]
  cases (bits (edgeKey (field (r:=r) k) e).val (r+4)).testBit x.val <;> decide

def fastValid (r k : ℕ) (w : Plan) :=
  decide (w.lower ≤ lookupCost (SpaceCensus.Archive.basis r k) 0) &&
    w.prices.all (shape r (fastColumn r k))

theorem valid_of_fast {r k : ℕ} {w : Plan} (p : Patterns r)
    (h : fastValid r k w = true) : valid r k w = true := by
  simpa only [fastValid, valid, fastColumn_eq p] using h

theorem patterns4 : Patterns 4 := by unfold Patterns; decide +kernel
theorem patterns5 : Patterns 5 := by unfold Patterns; decide +kernel
theorem patterns6 : Patterns 6 := by unfold Patterns; decide +kernel

end Levine.ChartWalshPrice.Adaptive
