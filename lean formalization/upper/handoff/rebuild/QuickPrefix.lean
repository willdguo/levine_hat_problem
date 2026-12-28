import Levine.GraphSpanFlatPop4
import Levine.GraphSpanUnsignedSplit

/-! Use the certified rank-four score for split suffix checks as well as whole slots. -/
namespace Levine.GraphCutSpan.Kernel.Table
open private prefixes finish from Levine.GraphSpanUnsignedSplit
open private quickStop_eq from Levine.GraphSpanFlatPop4

def quickPrefix4 (t : Table 4) (allowed : Nat) (terminal : Nat → List Nat → Bool)
    (depth j a : Nat) :=
  ((prefixes t allowed depth j)[a]?).all
    (finish t allowed (fun m xs => withNat m (fun n => quickStop t.chart terminal n xs)))

theorem quickPrefix4_eq (t : Table 4) (allowed : Nat) (terminal : Nat → List Nat → Bool)
    (depth j : Nat) :
    t.quickPrefix4 allowed terminal depth j = t.unsignedPrefixSlot allowed terminal depth j := by
  unfold quickPrefix4 unsignedPrefixSlot
  rw [quickStop_eq]

theorem quickSlot_of_prefixes4 (t : Table 4) (allowed : Nat)
    (terminal : Nat → List Nat → Bool) (depth j n : Nat)
    (size : (t.unsignedPrefixCount allowed depth j == n) = true)
    (checks : Segment (t.quickPrefix4 allowed terminal depth j) 0 n) :
    Segment (t.quickSlot4 allowed terminal) j (j + 1) := by
  rw [quickPrefix4_eq] at checks
  rw [quickSlot4_eq]
  exact t.target_of_unsigned_prefixes allowed terminal depth j n size checks

end Levine.GraphCutSpan.Kernel.Table

#print axioms Levine.GraphCutSpan.Kernel.Table.quickSlot_of_prefixes4
