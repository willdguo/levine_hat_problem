import Levine.BookPairClassModels.Part1
import Levine.BookPairPackedBridge
import Levine.ResidualTransfers.OrbitWindow0031Part000
import Levine.ResidualTransfers.OrbitWindow0031Part001
import Levine.ResidualTransfers.OrbitWindow0031Part002
import Levine.ResidualTransfers.OrbitWindow0031Part003
import Levine.ResidualTransfers.OrbitData0031
import Levine.BookPairProjectedSound

namespace Levine.BookPair.ResidualTransfers.Row0031
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem rest : routing.Approved 8192 31009 :=
  (Packed.join (mid := 16384) paid8192to16384
    (Packed.join (mid := 24576) paid16384to24576
    paid24576to31009))

theorem paid0to31009 : orbitPlan.Approved base cutLedger 0 31009 :=
  Plan.join (mid := 8192) paid0to8192 (Fast.pack dictionary rest)

theorem verifiedPrices (i : Fin cutLedger.ticketCount) :
    Supported (catalogue 31) (cutLedger.ticket i).terms (cutLedger.ticket i).price
      (cutLedger.ticket i).ceiling := by
  have model := ClassModels.verified0031
  refine Plan.paid (P := orbitPlan) model.2.2.2 ?_ i
  rw [model.1, ← model.2.2.1, show cutLedger.ticketCount = 31009 from by decide +kernel]
  exact paid0to31009

#print axioms verifiedPrices

end Levine.BookPair.ResidualTransfers.Row0031
