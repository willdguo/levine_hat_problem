import Levine.BookPairClassModels.Part3
import Levine.BookPairPackedBridge
import Levine.ResidualTransfers.OrbitWindow8133Part000
import Levine.ResidualTransfers.OrbitWindow8133Part001
import Levine.ResidualTransfers.OrbitWindow8133Part002
import Levine.ResidualTransfers.OrbitWindow8133Part003
import Levine.ResidualTransfers.OrbitWindow8133Part004
import Levine.ResidualTransfers.OrbitData8133
import Levine.BookPairProjectedSound

namespace Levine.BookPair.ResidualTransfers.Row8133
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem rest : routing.Approved 8192 35554 :=
  (Packed.join (mid := 24576) (Packed.join (mid := 16384) paid8192to16384
    paid16384to24576)
    (Packed.join (mid := 32768) paid24576to32768
    paid32768to35554))

theorem paid0to35554 : orbitPlan.Approved base cutLedger 0 35554 :=
  Plan.join (mid := 8192) paid0to8192 (Fast.pack dictionary rest)

theorem verifiedPrices (i : Fin cutLedger.ticketCount) :
    Supported (catalogue 8133) (cutLedger.ticket i).terms (cutLedger.ticket i).price
      (cutLedger.ticket i).ceiling := by
  have model := ClassModels.verified8133
  refine Plan.paid (P := orbitPlan) model.2.2.2 ?_ i
  rw [model.1, ← model.2.2.1, show cutLedger.ticketCount = 35554 from by decide +kernel]
  exact paid0to35554

#print axioms verifiedPrices

end Levine.BookPair.ResidualTransfers.Row8133
