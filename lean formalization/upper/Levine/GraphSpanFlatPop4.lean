import Levine.GraphSpanFlatPop
import Levine.GraphSpanTarget
import Batteries.Tactic.OpenPrivate

/-! Rank-four population count. The packed byte sum modulo 255 is exact
except when the residue is zero or one and the true count is 255 or 256.
Using the established byte-by-byte count in those two cases gives a
transparent equality with the original score comparisons. -/
namespace Levine.GraphCutSpan.ByteSum

open private lanes stripe packed count_mod bound from Levine.GraphSpanFlatPop

private def laneMask32 : Nat := 0x101010101010101010101010101010101010101010101010101010101010101

private theorem laneMask32_eq : laneMask32 = lanes 32 := by decide +kernel

private def stripe32 (x : Nat) := x &&& laneMask32

private def packed32 (x : Nat) :=
    stripe32 (x >>> 0) +
    stripe32 (x >>> 1) +
    stripe32 (x >>> 2) +
    stripe32 (x >>> 3) +
    stripe32 (x >>> 4) +
    stripe32 (x >>> 5) +
    stripe32 (x >>> 6) +
    stripe32 (x >>> 7)

private theorem packed32_eq (x : Nat) : packed32 x = packed 32 x := by
  simp only [packed32, stripe32, packed, stripe, laneMask32_eq]


def pop256 (x : Nat) :=
  let q := packed32 x % 255
  if q ≤ 1 then pop 32 x else q

theorem pop256_eq (x : Nat) : pop256 x = pop 32 x := by
  unfold pop256
  rw [packed32_eq, count_mod]
  dsimp only
  split
  · rfl
  · have size := bound 32 x
    omega

private def sumOver4 (p : Peaks) (m : Nat) :=
  pop256 (m &&& p.one) + 2 * pop256 (m &&& p.two) +
    4 * pop256 (m &&& p.four) + 8 * pop256 (m &&& p.eight)

def scored4 (c : Chart 4) (m : Nat) :=
  c.marks.any fun a =>
    decide (5 * (sumOver4 c.peaks m + pop256 (m &&& a.2)) ≤
      (if a.1.val = 0 then 30 else 32) * pop256 m)

theorem scored4_eq (c : Chart 4) (m : Nat) : scored4 c m = c.scored m := by
  simp only [scored4, sumOver4, pop256_eq]
  rfl

end Levine.GraphCutSpan.ByteSum

namespace Levine.GraphCutSpan.Kernel.Table

def quickStop (c : Chart 4) (terminal : Nat → List Nat → Bool) (m : Nat) (xs : List Nat) :=
  !fibers 4 m || c.bipartite m || ByteSum.scored4 c m || terminal m xs

def quickSlot4 (t : Table 4) (allowed : Nat) (terminal : Nat → List Nat → Bool) (j : Nat) :=
  (t.bucket 0)[j]?.all fun p =>
    t.skipKnown allowed (fun m xs => withNat m (fun n => quickStop t.chart terminal n xs))
      29 p.1 0 p.1 (Interval.grow 1 p.2.val) [p.1]

private theorem quickStop_eq (c : Chart 4) (terminal : Nat → List Nat → Bool) :
    quickStop c terminal = c.stop terminal := by
  funext m xs
  rw [quickStop, ByteSum.scored4_eq]
  rfl

theorem quickSlot4_eq (t : Table 4) (allowed : Nat) (terminal : Nat → List Nat → Bool) :
    t.quickSlot4 allowed terminal = t.targetSlot allowed terminal := by
  unfold quickSlot4 targetSlot
  rw [quickStop_eq]

end Levine.GraphCutSpan.Kernel.Table
