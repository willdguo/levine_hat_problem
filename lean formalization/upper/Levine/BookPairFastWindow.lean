import Levine.BookPairFast

namespace Levine.BookPair.Arithmetic
open PriceSearch
set_option maxRecDepth 8192

def fastWindow (D : Diagram) (core : ℤ) (L : PriceLedger) (step j : ℕ) : Bool :=
  (List.range step).all (fun i =>
    let t := L.ticket (wrap L (step*j+i))
    Block.fastPasses D core t.terms t.price t.ceiling)

theorem window_of_fast (D : Diagram) (L : PriceLedger) (step j : ℕ) (base : ℤ)
    (h : base=Block.rawMatrix D.count D) (yes : fastWindow D base L step j=true) :
    window D L step j=true := by
  simpa only [fastWindow,h,Block.fastPasses_eq,window,ticket] using yes

end Levine.BookPair.Arithmetic
