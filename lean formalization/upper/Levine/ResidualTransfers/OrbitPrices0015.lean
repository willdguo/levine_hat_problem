import Levine.BookPairPackedBridge
import Levine.ResidualTransfers.OrbitWindow0015Part000
import Levine.ResidualTransfers.OrbitWindow0015Part001
import Levine.ResidualTransfers.OrbitWindow0015Part002
import Levine.ResidualTransfers.OrbitWindow0015Part003
import Levine.ResidualTransfers.OrbitWindow0015Part004
import Levine.ResidualTransfers.OrbitWindow0015Part005
import Levine.ResidualTransfers.OrbitData0015
import Levine.BookPairProjectedSound

namespace Levine.BookPair.ResidualTransfers.Row0015
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem rest : routing.Approved 8192 44408 :=
  (Packed.join (mid := 24576) (Packed.join (mid := 16384) paid8192to16384
    paid16384to24576)
    (Packed.join (mid := 32768) paid24576to32768
    (Packed.join (mid := 40960) paid32768to40960
    paid40960to44408)))

theorem paid0to44408 : orbitPlan.Approved base cutLedger 0 44408 :=
  Plan.join (mid := 8192) paid0to8192 (Fast.pack dictionary rest)

theorem verifiedPrices (i : Fin cutLedger.ticketCount) :
    Supported (catalogue 15) (cutLedger.ticket i).terms (cutLedger.ticket i).price
      (cutLedger.ticket i).ceiling := by
  have model : Projected.Bounded (catalogue 15) cap := by
    apply Projected.bounded_of_checked _ _ raw0 raw1 <;> decide +kernel
  refine Plan.paid (P := orbitPlan) model ?_ i
  rw [show Projected.baseline (catalogue 15).count cap = base from by decide +kernel,
    show cutLedger.ticketCount = 44408 from by decide +kernel]
  exact paid0to44408

#print axioms verifiedPrices

end Levine.BookPair.ResidualTransfers.Row0015
