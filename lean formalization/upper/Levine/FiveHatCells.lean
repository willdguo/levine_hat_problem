import Levine.FiveHatJoint

/-! The five mixed reference cells of a cyclic chart on a common six-hat input. -/

namespace Levine.FiveHats.Joint

open FiniteGame

def cyclicWord (s : Bool) (x : FlipPattern) : FlipPattern :=
  if s then (#[0,16,4,20,1,17,5,21,2,18,6,22,3,19,7,23,8,24,12,28,9,25,13,29,10,26,14,30,11,27,15,31] : Array FlipPattern)[x.val]!
  else (#[0,16,1,17,4,20,5,21,2,18,3,19,6,22,7,23,8,24,9,25,12,28,13,29,10,26,11,27,14,30,15,31] : Array FlipPattern)[x.val]!

theorem cyclic_word_correct : ∀ (s : Bool) (x : FlipPattern), (if s then Distinct.graphWord else FirstCycle.graphWord)
    (cyclicWord s x) = x := by decide +kernel

def View.cell (d : View) (fresh : Bool) (x : Word 6) : Option Head :=
  let c := referenceCell d.second (cyclicWord d.second (d.word fresh x))
  if h : c < 5 then some ⟨c,h⟩ else none

def View.projected (d : View) (fresh : Bool) (x : Word 6) : Option ℕ :=
  (d.cell fresh x).map (fun i => d.old (Paired.rawLabel d.second i))

/-- The fifth physical hat agrees and the two projected prescriptions
and unordered partitions agree on every physical input. -/
def Pair.Aligned (q : Pair) : Prop := q.fresh = false ∧ ∃ e : Head ≃ Head, ∀ x : Word 6,
  q.left.projected false x = q.right.projected q.fresh x ∧
    (q.left.cell false x).map e = q.right.cell q.fresh x

end Levine.FiveHats.Joint
