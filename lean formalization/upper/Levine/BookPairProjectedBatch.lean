import Levine.BookPairProjectedMachine

/-! Consecutive verified intervals can be joined without reducing the
same ticket twice. -/
namespace Levine.BookPair.Projected
open PriceSearch

def batch (n : Nat) (a : Fin 3) (b : Int) (L : PriceLedger) (step start : Nat) : Nat → Bool
  | 0 => true
  | i+1 => batch n a b L step start i && window n a b L step (start+i)

theorem grow {n : Nat} {a : Fin 3} {b : Int} {L : PriceLedger} {step start i : Nat}
    (old : batch n a b L step start i=true) (next : window n a b L step (start+i)=true) :
    batch n a b L step start (i+1)=true := by simp only [batch,old,next,Bool.and_self]

end Levine.BookPair.Projected
