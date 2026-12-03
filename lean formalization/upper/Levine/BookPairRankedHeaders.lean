import Levine.BookPairRankedSearch

/-! The pair comparisons in a search header use the same validated ordered singleton prices as its search tree. -/
namespace Levine.BookPair.PriceSearch.ProgramReplay
open Program

def Rack.pairTest (R : Rack) (L : PriceLedger) (u v : Fin 8) : Bool :=
  let bound := L.rawPair u v
  if L.rawHigh u+L.rawHigh v≤bound then true else
    scanCodes (bound-L.rawHigh v) (fun a => forSteps L.count L.count a.term fun f =>
      scanCodes (bound-a.fee) (fun b => forSteps L.count f.count b.term fun g =>
        within 0 (L.rawCost [f.edge u,g.edge v]) bound) v R.width (R.code v)) u R.width (R.code u)

theorem Rack.pair_eq (R : Rack) (L : PriceLedger) (data : Array Nat) (ok : R.valid L data=true)
    (u v : Fin 8) : R.pairTest L u v=L.rawTestPair data u v := by
  simp only [Rack.pairTest,PriceLedger.rawTestPair,scanCodes_eq,R.agrees L data ok,forSteps_eq]

theorem pair_of_codes (R : Rack) (L : PriceLedger) (data : Array Nat) (valid : R.valid L data=true)
    (u v : Fin 8) (ok : R.pairTest L u v=true) : L.rawTestPair data u v=true :=
  (R.pair_eq L data valid u v) ▸ ok

theorem pair_row_of_codes (R : Rack) (L : PriceLedger) (data : Array Nat) (valid : R.valid L data=true)
    (u : Fin 8) (ok : (List.finRange 8).all (R.pairTest L u)=true) :
    (List.finRange 8).all (L.rawTestPair data u)=true := by
  apply List.all_eq_true.mpr
  intro v hv
  exact pair_of_codes _ _ _ valid _ _ (List.all_eq_true.mp ok v hv)

end Levine.BookPair.PriceSearch.ProgramReplay
