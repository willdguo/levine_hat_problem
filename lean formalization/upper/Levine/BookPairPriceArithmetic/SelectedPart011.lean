import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairInteger.Part011B00
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0030 : (catalogue 30).count=12 ∧ (catalogue 30).axis=0 ∧
    Numbers.base0030=Block.rawMatrix (catalogue 30).count (catalogue 30) := by decide +kernel

private theorem windows0030_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 30) PriceData.ledger0030 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 30) PriceData.ledger0030 12 0 Numbers.base0030
    (core0030).1 (core0030).2.1 (core0030).2.2 96 0 15 IntegerChecks.batch0030_0000 k

theorem numeric0030 (i : Fin PriceData.ledger0030.ticketCount) :
    Supported (catalogue 30) (PriceData.ledger0030.ticket i).terms
      (PriceData.ledger0030.ticket i).price (PriceData.ledger0030.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0030_0000 k

end Levine.BookPair.PriceArithmetic
