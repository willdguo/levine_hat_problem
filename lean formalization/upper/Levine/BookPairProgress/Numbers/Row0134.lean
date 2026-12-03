import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part022B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part022
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0134 : (catalogue 134).count=11 ∧ (catalogue 134).axis=0 ∧
    Numbers.base0134=Block.rawMatrix (catalogue 134).count (catalogue 134) := by decide +kernel

private theorem windows0134_0000 (k : Fin 17) :
    Arithmetic.window (catalogue 134) PriceData.ledger0134 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 134) PriceData.ledger0134 11 0 Numbers.base0134
    (core0134).1 (core0134).2.1 (core0134).2.2 96 0 17 IntegerChecks.batch0134_0000 k

theorem numeric0134 (i : Fin PriceData.ledger0134.ticketCount) :
    Supported (catalogue 134) (PriceData.ledger0134.ticket i).terms
      (PriceData.ledger0134.ticket i).price (PriceData.ledger0134.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 17 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0134_0000 k

end Levine.BookPair.Verified.Numeric
