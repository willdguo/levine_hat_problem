import Levine.BookPairClassModels.Part3
import Levine.BookPairPackedBridge
import Levine.ResidualTransfers.OrbitWindow8227Part000
import Levine.ResidualTransfers.OrbitWindow8227Part001
import Levine.ResidualTransfers.OrbitWindow8227Part002
import Levine.ResidualTransfers.OrbitWindow8227Part003
import Levine.ResidualTransfers.OrbitWindow8227Part004
import Levine.ResidualTransfers.OrbitWindow8227Part005
import Levine.ResidualTransfers.OrbitWindow8227Part006
import Levine.ResidualTransfers.OrbitData8227
import Levine.BookPairProjectedSound

namespace Levine.BookPair.ResidualTransfers.Row8227
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem rest : routing.Approved 8192 51090 :=
  (Packed.join (mid := 32768) (Packed.join (mid := 16384) paid8192to16384
    (Packed.join (mid := 24576) paid16384to24576
    paid24576to32768))
    (Packed.join (mid := 40960) paid32768to40960
    (Packed.join (mid := 49152) paid40960to49152
    paid49152to51090)))

theorem paid0to51090 : orbitPlan.Approved base cutLedger 0 51090 :=
  Plan.join (mid := 8192) paid0to8192 (Fast.pack dictionary rest)

theorem verifiedPrices (i : Fin cutLedger.ticketCount) :
    Supported (catalogue 8227) (cutLedger.ticket i).terms (cutLedger.ticket i).price
      (cutLedger.ticket i).ceiling := by
  have model := ClassModels.verified8227
  refine Plan.paid (P := orbitPlan) model.2.2.2 ?_ i
  rw [model.1, ← model.2.2.1, show cutLedger.ticketCount = 51090 from by decide +kernel]
  exact paid0to51090

#print axioms verifiedPrices

end Levine.BookPair.ResidualTransfers.Row8227
