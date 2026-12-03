import Levine.BookPairPriceArithmetic.ReadyPart011
import Levine.BookPairPriceArithmetic.SelectedPart011
import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part1
import Levine.BookPairInteger.Part011B00
import Levine.BookPairInteger.Part011B01
import Levine.BookPairInteger.Slice0027_0000
import Levine.BookPairInteger.Slice0027_0096
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0027_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 27) PriceData.ledger0027 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 27) PriceData.ledger0027 10 0 ClassNumbers.base0027 ClassNumbers.cap0027
    ClassModels.verified0027.1 ClassModels.verified0027.2.1 ClassModels.verified0027.2.2.1 ClassModels.verified0027.2.2.2 96 0 96 IntegerChecks.batch0027_0000 k

private theorem windows0027_0096 (k : Fin 16) :
    Arithmetic.paidWindow (catalogue 27) PriceData.ledger0027 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 27) PriceData.ledger0027 10 0 ClassNumbers.base0027 ClassNumbers.cap0027
    ClassModels.verified0027.1 ClassModels.verified0027.2.1 ClassModels.verified0027.2.2.1 ClassModels.verified0027.2.2.2 96 96 16 IntegerChecks.batch0027_0096 k

theorem numeric0027 (i : Fin PriceData.ledger0027.ticketCount) :
    Supported (catalogue 27) (PriceData.ledger0027.ticket i).terms
      (PriceData.ledger0027.ticket i).price (PriceData.ledger0027.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 112 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0027_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0027_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.PriceArithmetic
