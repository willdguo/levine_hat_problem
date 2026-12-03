import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part015B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part015
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0042 : (catalogue 42).count=11 ∧ (catalogue 42).axis=0 ∧
    Numbers.base0042=Block.rawMatrix (catalogue 42).count (catalogue 42) := by decide +kernel

private theorem windows0042_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 42) PriceData.ledger0042 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 42) PriceData.ledger0042 11 0 Numbers.base0042
    (core0042).1 (core0042).2.1 (core0042).2.2 96 0 16 IntegerChecks.batch0042_0000 k

theorem numeric0042 (i : Fin PriceData.ledger0042.ticketCount) :
    Supported (catalogue 42) (PriceData.ledger0042.ticket i).terms
      (PriceData.ledger0042.ticket i).price (PriceData.ledger0042.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0042_0000 k

end Levine.BookPair.Verified.Numeric
