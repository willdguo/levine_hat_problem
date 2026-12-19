import Levine.GraphSpanKernel

/-! Insertion sort for the short lists of physical stars. The
corresponding lookup equality is proved once in the chart assembly. -/
namespace Levine.GraphCutSpan.LayoutIndex

private def place (a : Nat) : List Nat → List Nat
  | [] => [a]
  | b :: xs => if a ≤ b then a :: b :: xs else b :: place a xs

private def ordered : List Nat → List Nat
  | [] => []
  | b :: xs => place b (ordered xs)

def findStars (l : LayoutIndex) (record : Nat → List Nat) (s : List Nat) : Bool :=
  let sorted := ordered s
  record (l.find sorted) == sorted

end Levine.GraphCutSpan.LayoutIndex
