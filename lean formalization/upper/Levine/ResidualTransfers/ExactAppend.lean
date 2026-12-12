import Levine.ResidualTransfers.WindowRanges

/-! Keep the endpoints of long computations syntactically identical on both
sides of an application. Only the two equalities on indices need reduction. -/
namespace Levine.BookPair

theorem Machine.append_exact {n : Nat} {axis : Fin 3} {base : Int} {ledger : PriceSearch.PriceLedger}
    {step start middle a b total : Nat} (left : batch n axis base ledger step start a = true)
    (right : batch n axis base ledger step middle b = true)
    (adj : start + a = middle) (len : a + b = total) :
    batch n axis base ledger step start total = true := by
  subst middle total
  exact append_batch left right

theorem Projected.append_exact {n : Nat} {axis : Fin 3} {base : Int} {ledger : PriceSearch.PriceLedger}
    {step start middle a b total : Nat} (left : batch n axis base ledger step start a = true)
    (right : batch n axis base ledger step middle b = true)
    (adj : start + a = middle) (len : a + b = total) :
    batch n axis base ledger step start total = true := by
  subst middle total
  exact append_batch left right

end Levine.BookPair
