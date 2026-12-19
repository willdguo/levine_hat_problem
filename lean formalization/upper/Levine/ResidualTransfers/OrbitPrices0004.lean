import Levine.BookPairPackedBridge
import Levine.ResidualTransfers.OrbitWindow0004Part000
import Levine.ResidualTransfers.OrbitWindow0004Part001
import Levine.ResidualTransfers.OrbitWindow0004Part002
import Levine.ResidualTransfers.OrbitWindow0004Part003
import Levine.ResidualTransfers.OrbitData0004
import Levine.BookPairProjectedSound

namespace Levine.BookPair.ResidualTransfers.Row0004
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem rest : routing.Approved 8192 31401 :=
  (Packed.join (mid := 16384) paid8192to16384
    (Packed.join (mid := 24576) paid16384to24576
    paid24576to31401))

theorem paid0to31401 : orbitPlan.Approved base cutLedger 0 31401 :=
  Plan.join (mid := 8192) paid0to8192 (Fast.pack dictionary rest)

theorem verifiedPrices (i : Fin cutLedger.ticketCount) :
    Supported (catalogue 4) (cutLedger.ticket i).terms (cutLedger.ticket i).price
      (cutLedger.ticket i).ceiling := by
  have model : Projected.Bounded (catalogue 4) cap := by
    apply Projected.bounded_of_checked _ _ raw0 raw1 <;> decide +kernel
  refine Plan.paid (P := orbitPlan) model ?_ i
  rw [show Projected.baseline (catalogue 4).count cap = base from by decide +kernel,
    show cutLedger.ticketCount = 31401 from by decide +kernel]
  exact paid0to31401

#print axioms verifiedPrices

end Levine.BookPair.ResidualTransfers.Row0004
