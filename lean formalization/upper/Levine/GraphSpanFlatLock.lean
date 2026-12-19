import Levine.GraphSpanFlatGrow
import Levine.GraphSpanFlatPop

/-! Each chart checks the allowed closed-edge masks once. The root
intervals share that exact result. A byte-wise population count speeds
up the terminal price comparison on the 128-bit rank-three span. -/
namespace Levine.GraphCutSpan.Kernel.Table

variable (t : Table 3)

def lightStop (c : Chart 3) (terminal : Nat → List Nat → Bool) (m : Nat) (xs : List Nat) :=
  !fibers 3 m || c.bipartite m || ByteSum.scored c m || terminal m xs

def fixedSlot (allowed : Nat) (accept : Nat → List Nat → Bool) (j : Nat) :=
  (t.bucket 0)[j]?.all fun p =>
    t.skipKnown allowed (fun m xs => withNat m (fun n => accept n xs))
      29 p.1 0 p.1 (Interval.grow 1 p.2.val) [p.1]

def lightSlot (allowed : Nat) (terminal : Nat → List Nat → Bool) :=
  t.fixedSlot allowed (lightStop t.chart terminal)

private theorem lightStop_eq (c : Chart 3) (terminal : Nat → List Nat → Bool) :
    lightStop c terminal = c.stop terminal := by
  funext m xs
  rw [lightStop, ByteSum.scored_eq]
  rfl

theorem lightSlot_eq (allowed : Nat) (cert : (t.flats == allowed) = true)
    (terminal : Nat → List Nat → Bool) :
    t.lightSlot allowed terminal = t.fastSlot terminal := by
  rw [lightSlot, lightStop_eq, ← beq_iff_eq.mp cert]
  rfl

theorem run_of_light_segment (allowed : Nat) (cert : (t.flats == allowed) = true)
    (terminal : Nat → List Nat → Bool) {n : Nat}
    (size : (t.bucket 0).length ≤ n) (good : t.wellFormed = true)
    (ok : Segment (t.lightSlot allowed terminal) 0 n) : t.run terminal = true := by
  rw [t.lightSlot_eq allowed cert terminal] at ok
  exact t.run_of_fast_segment (by decide) terminal size good ok

end Levine.GraphCutSpan.Kernel.Table
