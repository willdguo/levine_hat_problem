import Levine.GraphSpanKernel

/-! The root bucket splits the kernel computation into independent intervals
of first vertices. Its full length is checked when assembling the intervals. -/
namespace Levine.GraphCutSpan.Kernel

private theorem force (n : Nat) (f : Nat → Bool) : withNat n f = f n := by cases n <;> rfl

def Table.first {r : Nat} (t : Table r) (endpoints : Nat → List Nat → Bool)
    (p : Nat × Fin (2^(r+4))) :=
  t.visit (t.chart.stop endpoints) 29 p.1 0 0 p.1 (1 ||| shift p.2.val 1 11) [p.1]

def Table.slot {r : Nat} (t : Table r) (endpoints : Nat → List Nat → Bool) (j : Nat) :=
  (t.bucket 0)[j]?.all (t.first endpoints)

theorem Table.run_of_first {r : Nat} (t : Table r) (endpoints : Nat → List Nat → Bool)
    (firsts : ∀ p ∈ t.bucket 0, t.first endpoints p = true) : t.run endpoints = true := by
  unfold Table.run
  rw [Table.visit, if_neg (by decide : (0:Nat) ≠ 32767)]
  change (true && (t.bucket 0).all _) = true
  rw [Bool.true_and]
  apply List.all_eq_true.mpr
  rintro ⟨w,c⟩ hw
  simpa only [Nat.and_zero, beq_self_eq_true, bne_iff_ne, ne_eq, Nat.reduceEqDiff,
    not_false_eq_true, Bool.true_or, Bool.true_and, if_true, Nat.zero_xor, Nat.zero_and,
    Nat.or_zero, force, Table.first] using firsts (w,c) hw

def Segment (f : Nat → Bool) (a b : Nat) := ∀ j, a ≤ j → j < b → f j = true

theorem segment {f : Nat → Bool} {a n : Nat} (h : (List.range n).all (fun j => f (a+j)) = true) : Segment f a (a+n) := by
  intro j lo hi
  have eq := List.all_eq_true.mp h (j-a) (List.mem_range.mpr (by omega))
  simpa only [show a+(j-a)=j by omega] using eq

theorem combine {f : Nat → Bool} {a b c : Nat} (left : Segment f a b) (right : Segment f b c) : Segment f a c := by
  intro j low hi
  by_cases split : j < b
  · exact left j low split
  · exact right j (by omega) hi

theorem Table.run_of_segment {r : Nat} (t : Table r) (endpoints : Nat → List Nat → Bool) {n : Nat}
    (size : (t.bucket 0).length ≤ n) (ok : Segment (t.slot endpoints) 0 n) : t.run endpoints = true := by
  apply t.run_of_first endpoints
  intro p hp
  obtain ⟨j, hj, h⟩ := List.mem_iff_getElem.mp hp
  have checked := ok j (Nat.zero_le _) (Nat.lt_of_lt_of_le hj size)
  simpa only [Table.slot, List.getElem?_eq_getElem hj, h, Option.all_some] using checked

end Levine.GraphCutSpan.Kernel
