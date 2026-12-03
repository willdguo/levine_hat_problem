import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part015B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part015
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0044 : (catalogue 44).count=10 ∧ (catalogue 44).axis=0 ∧
    Numbers.base0044=Block.rawMatrix (catalogue 44).count (catalogue 44) := by decide +kernel

private theorem windows0044_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 44) PriceData.ledger0044 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 44) PriceData.ledger0044 10 0 Numbers.base0044
    (core0044).1 (core0044).2.1 (core0044).2.2 96 0 13 IntegerChecks.batch0044_0000 k

theorem numeric0044 (i : Fin PriceData.ledger0044.ticketCount) :
    Supported (catalogue 44) (PriceData.ledger0044.ticket i).terms
      (PriceData.ledger0044.ticket i).price (PriceData.ledger0044.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0044_0000 k

end Levine.BookPair.Verified.Numeric
