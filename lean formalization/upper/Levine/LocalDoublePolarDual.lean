import Levine.LocalDoublePolar
import Levine.ChartWalshColumns
import Levine.PhysicalCutMaskPrice

/-! XOR of the incidence columns of a set of edges gives its parity
on every cut. A word is a cycle if its parity vanishes on the mask
of physical cuts. This does not require recovering the vertices. -/
namespace Levine.LocalDoubleCut.Polar

open Anchor CutSpace QuotientBridge SpaceCensus GradientMask PhysicalCutMasks
open RankSeven.Ambient ChartWalshPrice.Adaptive
open GraphicMinor.Codes (vector)
open private normal_reads from Levine.ChartEdgeColumns

private def stripe (r k : ℕ) (e : Fin 15) :=
  edgeColumn (r:=r) (fun a => Parity.bits a.val (r+4)) (field k) e

private def columns (r k h : ℕ) : List (Fin 15) → ℕ
  | [] => 0
  | e :: es => if h.testBit e.val then stripe r k e ^^^ columns r k h es
                else columns r k h es

private def edges := List.ofFn (id : Fin 15 → Fin 15)

def dual (r k m h : ℕ) : Bool := (m &&& columns r k h edges) == 0

private def bit (b : Bool) : Bit := if b then 1 else 0

private theorem read_stripe {r : ℕ} (patterns : Patterns r) (k : ℕ) (e : Fin 15)
    (x : Cells r) :
    bit ((stripe r k e).testBit x.val) = packed r k (vector x) (numbered e) := by
  have good : NormalReads (r:=r) (fun a => Parity.bits a.val (r+4)) := by
    intro a y
    dsimp only
    rw [← patterns a]
    exact normal_reads r a y
  rw [stripe, edgeColumn_read _ good _ (field_read (r:=r) k) e x]
  exact (by decide : ∀ b : Bit, bit (decide (b ≠ 0)) = b) _

private theorem read_columns {r : ℕ} (patterns : Patterns r) (k h : ℕ)
    (x : Cells r) (es : List (Fin 15)) :
    bit ((columns r k h es).testBit x.val) =
      (es.map fun e => signBits h (numbered e) * packed r k (vector x) (numbered e)).sum := by
  have add : ∀ a b : Bool, bit (a ^^ b) = bit a + bit b := by decide
  induction es with
  | nil => simp [columns, bit]
  | cons e es ih =>
    rw [columns, List.map_cons, List.sum_cons]
    rw [show signBits h (numbered e) = bit (h.testBit e.val) by
      simp only [signBits, cutBits, numbered.symm_apply_apply, bit]]
    cases hx : h.testBit e.val <;> simp [Nat.testBit_xor, add, read_stripe patterns, ih, show bit false = 0 from rfl, show bit true = 1 from rfl]

theorem cycle_of_dual {r k m n : ℕ} {i j : Point → Fin n} (patterns : Patterns r)
    (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (h : ℕ) (ok : dual r k m h = true) : Cycle i j h := by
  intro X
  let c : LinearMap.range (cutMap i j) := ⟨_, X, rfl⟩
  let e := cuts rep chart rank
  let x := e.symm c
  have agree : packed r k (vector x.val) = cutMap i j X :=
    congrArg Subtype.val (e.apply_symm_apply c)
  have zero := congrArg (fun t : ℕ => t.testBit x.val) (beq_iff_eq.mp ok)
  change (m &&& columns r k h edges).testBit x.val = (0 : ℕ).testBit x.val at zero
  rw [Nat.testBit_and, x.property, Bool.true_and, Nat.zero_testBit] at zero
  have read := read_columns patterns k h x.val edges
  rw [zero, edges, List.map_ofFn, List.sum_ofFn, agree] at read
  rw [pairing, ← Equiv.sum_comp numbered (fun v => signBits h v * cutMap i j X v)]
  exact read.symm

end Levine.LocalDoubleCut.Polar
