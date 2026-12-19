import Levine.BookPairClassModels.Part2
import Levine.BookPairPackedBridge
import Levine.ResidualTransfers.OrbitWindow8131Part000
import Levine.ResidualTransfers.OrbitWindow8131Part001
import Levine.ResidualTransfers.OrbitWindow8131Part002
import Levine.ResidualTransfers.OrbitWindow8131Part003
import Levine.ResidualTransfers.OrbitWindow8131Part004
import Levine.ResidualTransfers.OrbitWindow8131Part005
import Levine.ResidualTransfers.OrbitWindow8131Part006
import Levine.ResidualTransfers.OrbitWindow8131Part007
import Levine.ResidualTransfers.OrbitWindow8131Part008
import Levine.ResidualTransfers.OrbitWindow8131Part009
import Levine.ResidualTransfers.OrbitWindow8131Part010
import Levine.ResidualTransfers.OrbitWindow8131Part011
import Levine.ResidualTransfers.OrbitData8131
import Levine.BookPairProjectedSound

namespace Levine.BookPair.ResidualTransfers.Row8131
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem rest : routing.Approved 8192 94642 :=
  (Packed.join (mid := 49152) (Packed.join (mid := 24576) (Packed.join (mid := 16384) paid8192to16384
    paid16384to24576)
    (Packed.join (mid := 32768) paid24576to32768
    (Packed.join (mid := 40960) paid32768to40960
    paid40960to49152)))
    (Packed.join (mid := 73728) (Packed.join (mid := 57344) paid49152to57344
    (Packed.join (mid := 65536) paid57344to65536
    paid65536to73728))
    (Packed.join (mid := 81920) paid73728to81920
    (Packed.join (mid := 90112) paid81920to90112
    paid90112to94642))))

theorem paid0to94642 : orbitPlan.Approved base ledger 0 94642 :=
  Plan.join (mid := 8192) paid0to8192 (Fast.pack dictionary rest)

theorem verifiedPrices (i : Fin ledger.ticketCount) :
    Supported (catalogue 8131) (ledger.ticket i).terms (ledger.ticket i).price
      (ledger.ticket i).ceiling := by
  have model := ClassModels.verified8131
  refine Plan.paid (P := orbitPlan) model.2.2.2 ?_ i
  rw [model.1, ← model.2.2.1, show ledger.ticketCount = 94642 from by decide +kernel]
  exact paid0to94642

#print axioms verifiedPrices

end Levine.BookPair.ResidualTransfers.Row8131
