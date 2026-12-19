import Levine.BookPairClassModels.Part1
import Levine.BookPairPackedBridge
import Levine.ResidualTransfers.OrbitWindow0032Part000
import Levine.ResidualTransfers.OrbitWindow0032Part001
import Levine.ResidualTransfers.OrbitWindow0032Part002
import Levine.ResidualTransfers.OrbitWindow0032Part003
import Levine.ResidualTransfers.OrbitData0032
import Levine.BookPairProjectedSound

namespace Levine.BookPair.ResidualTransfers.Row0032
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem rest : routing.Approved 8192 30605 :=
  (Packed.join (mid := 16384) paid8192to16384
    (Packed.join (mid := 24576) paid16384to24576
    paid24576to30605))

theorem paid0to30605 : orbitPlan.Approved base cutLedger 0 30605 :=
  Plan.join (mid := 8192) paid0to8192 (Fast.pack dictionary rest)

theorem verifiedPrices (i : Fin cutLedger.ticketCount) :
    Supported (catalogue 32) (cutLedger.ticket i).terms (cutLedger.ticket i).price
      (cutLedger.ticket i).ceiling := by
  have model := ClassModels.verified0032
  refine Plan.paid (P := orbitPlan) model.2.2.2 ?_ i
  rw [model.1, ← model.2.2.1, show cutLedger.ticketCount = 30605 from by decide +kernel]
  exact paid0to30605

#print axioms verifiedPrices

end Levine.BookPair.ResidualTransfers.Row0032
