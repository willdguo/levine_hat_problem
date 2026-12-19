import Levine.BookPairPackedBridge
import Levine.ResidualTransfers.OrbitWindow0001Part000
import Levine.ResidualTransfers.OrbitWindow0001Part001
import Levine.ResidualTransfers.OrbitWindow0001Part002
import Levine.ResidualTransfers.OrbitWindow0001Part003
import Levine.ResidualTransfers.OrbitWindow0001Part004
import Levine.ResidualTransfers.OrbitWindow0001Part005
import Levine.ResidualTransfers.OrbitWindow0001Part006
import Levine.ResidualTransfers.OrbitWindow0001Part007
import Levine.ResidualTransfers.OrbitWindow0001Part008
import Levine.ResidualTransfers.OrbitWindow0001Part009
import Levine.ResidualTransfers.OrbitWindow0001Part010
import Levine.ResidualTransfers.OrbitWindow0001Part011
import Levine.ResidualTransfers.OrbitData0001
import Levine.BookPairProjectedSound

namespace Levine.BookPair.ResidualTransfers.Row0001
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem rest : routing.Approved 8192 91120 :=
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
    paid90112to91120))))

theorem paid0to91120 : orbitPlan.Approved base cutLedger 0 91120 :=
  Plan.join (mid := 8192) paid0to8192 (Fast.pack dictionary rest)

theorem verifiedPrices (i : Fin cutLedger.ticketCount) :
    Supported (catalogue 1) (cutLedger.ticket i).terms (cutLedger.ticket i).price
      (cutLedger.ticket i).ceiling := by
  have model : Projected.Bounded (catalogue 1) cap := by
    apply Projected.bounded_of_checked _ _ raw0 raw1 <;> decide +kernel
  refine Plan.paid (P := orbitPlan) model ?_ i
  rw [show Projected.baseline (catalogue 1).count cap = base from by decide +kernel,
    show cutLedger.ticketCount = 91120 from by decide +kernel]
  exact paid0to91120

#print axioms verifiedPrices

end Levine.BookPair.ResidualTransfers.Row0001
