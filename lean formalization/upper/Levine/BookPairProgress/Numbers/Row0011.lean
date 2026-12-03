import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part005B00
import Levine.BookPairMachineSound
import Levine.BookPairPriceData.Part005
import Levine.BookPairProjectedSound

namespace Levine.BookPair.Verified.Numeric

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0011 : (catalogue 11).count=9 ∧ (catalogue 11).axis=0 ∧
    Numbers.base0011=Block.rawMatrix (catalogue 11).count (catalogue 11) := by decide +kernel

private theorem windows0011_0000 (k : Fin 19) :
    Arithmetic.window (catalogue 11) PriceData.ledger0011 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 11) PriceData.ledger0011 9 0 Numbers.base0011
    (core0011).1 (core0011).2.1 (core0011).2.2 96 0 19 IntegerChecks.batch0011_0000 k

theorem numeric0011 (i : Fin PriceData.ledger0011.ticketCount) :
    Supported (catalogue 11) (PriceData.ledger0011.ticket i).terms
      (PriceData.ledger0011.ticket i).price (PriceData.ledger0011.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 19 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0011_0000 k

end Levine.BookPair.Verified.Numeric
