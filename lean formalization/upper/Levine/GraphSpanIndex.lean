import Levine.GraphSpanKernel
import Mathlib.Data.List.Sort

/-! The layout key uses the sorted list of vertex stars, with multiplicity.
Insertion sort on these short lists reduces by structural recursion in the
kernel. A hit still compares the entire recovered list with the input. -/
namespace Levine.GraphCutSpan.LayoutIndex

def lookupStars (l : LayoutIndex) (record : Nat → List Nat) (s : List Nat) : Bool :=
  let sorted := List.insertionSort (· ≤ ·) s
  record (l.find sorted) == sorted

theorem lookupStars_eq (l : LayoutIndex) (record : Nat → List Nat) (s : List Nat) :
    l.lookupStars record s = l.hits record s := by
  unfold lookupStars hits
  rw [List.mergeSort_eq_insertionSort (· ≤ ·)]

end Levine.GraphCutSpan.LayoutIndex
