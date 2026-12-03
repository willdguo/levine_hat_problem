import Levine.BookJoint.PrunedSeats
import Levine.BookJoint.SeatSegments

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

namespace Levine.BookPair.Joint

private abbrev T (a : Fin 3) (i : Fin 155) := Singles.template a i

def prunedInterval (a : Fin 3) (i j : Fin 155) (k first : ℕ)
    (h : k ≤ (T a i).last+1) (start len : ℕ) : Bool :=
  QuickSeating.segment (q:=(T a j).last) FastCatalogue.diagram frame receipt a
    (T a i).chart (T a j).chart first
    (Seatings.pruned ((T a i).last+1) ((T a j).last+1) k h) start len

theorem prunedInterval_eq (a : Fin 3) (i j : Fin 155) (k first : ℕ)
    (h : k ≤ (T a i).last+1) (start len : ℕ) :
    prunedInterval a i j k first h start len = interval a i j k first h start len := by
  unfold prunedInterval interval
  rw [Seatings.pruned_eq]

theorem row148_shared_size
    (h : 5≤(T 0 148).last+1) (rightNine : (T 0 j).last=9) :
    (Seatings.fastAll ((T 0 148).last+1) ((T 0 j).last+1) 5 h).length=1546 := by
  rw [rightNine,←Seatings.pruned_eq]
  exact (by decide +kernel : (Seatings.pruned 10 10 5 (by decide)).length=1546)

end Levine.BookPair.Joint
