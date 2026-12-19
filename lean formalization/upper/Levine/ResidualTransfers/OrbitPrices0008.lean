import Levine.ResidualTransfers.OrbitWindow0008Part000
import Levine.ResidualTransfers.OrbitWindow0008Part001
import Levine.ResidualTransfers.OrbitWindow0008Part002
import Levine.ResidualTransfers.OrbitData0008
import Levine.BookPairProjectedSound

namespace Levine.BookPair.ResidualTransfers.Row0008
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem paid0to10647 : orbitPlan.Approved base ledger 0 10647 :=
  (Plan.join (mid := 4096) paid0to4096
    (Plan.join (mid := 8192) paid4096to8192
    paid8192to10647))

theorem verifiedPrices (i : Fin ledger.ticketCount) :
    Supported (catalogue 8) (ledger.ticket i).terms (ledger.ticket i).price
      (ledger.ticket i).ceiling := by
  have model : Projected.Bounded (catalogue 8) cap := by
    apply Projected.bounded_of_checked _ _ raw0 raw1 <;> decide +kernel
  refine Plan.paid (P := orbitPlan) model ?_ i
  rw [show Projected.baseline (catalogue 8).count cap = base from by decide +kernel,
    show ledger.ticketCount = 10647 from by decide +kernel]
  exact paid0to10647

#print axioms verifiedPrices

end Levine.BookPair.ResidualTransfers.Row0008
