import Levine.BookPairPriceArithmetic.SelectedPart045
import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairInteger.Part041B00
import Levine.BookPairInteger.Part041B01
import Levine.BookPairInteger.Part041B02
import Levine.BookPairInteger.Part042B00
import Levine.BookPairInteger.Part042B01
import Levine.BookPairInteger.Part043B00
import Levine.BookPairInteger.Part043B01
import Levine.BookPairInteger.Part043B02
import Levine.BookPairInteger.Part043B03
import Levine.BookPairInteger.Part044B00
import Levine.BookPairInteger.Part044B01
import Levine.BookPairInteger.Part044B02
import Levine.BookPairInteger.Part044B03
import Levine.BookPairInteger.Part045B00
import Levine.BookPairInteger.Part045B01
import Levine.BookPairInteger.Part045B02
import Levine.BookPairInteger.Slice0988_0000
import Levine.BookPairInteger.Slice0988_0096
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem windows0988_0000 (k : Fin 96) :
    Arithmetic.paidWindow (catalogue 988) PriceData.ledger0988 96 (0+k.val) :=
  Projected.paidWindow_of_batch (catalogue 988) PriceData.ledger0988 9 0 ClassNumbers.base0988 ClassNumbers.cap0988
    ClassModels.verified0988.1 ClassModels.verified0988.2.1 ClassModels.verified0988.2.2.1 ClassModels.verified0988.2.2.2 96 0 96 IntegerChecks.batch0988_0000 k

private theorem windows0988_0096 (k : Fin 35) :
    Arithmetic.paidWindow (catalogue 988) PriceData.ledger0988 96 (96+k.val) :=
  Projected.paidWindow_of_batch (catalogue 988) PriceData.ledger0988 9 0 ClassNumbers.base0988 ClassNumbers.cap0988
    ClassModels.verified0988.1 ClassModels.verified0988.2.1 ClassModels.verified0988.2.2.1 ClassModels.verified0988.2.2.2 96 96 35 IntegerChecks.batch0988_0096 k

theorem numeric0988 (i : Fin PriceData.ledger0988.ticketCount) :
    Supported (catalogue 988) (PriceData.ledger0988.ticket i).terms
      (PriceData.ledger0988.ticket i).price (PriceData.ledger0988.ticket i).ceiling := by
  apply Arithmetic.supports_of_paid _ _ 96 131 (by decide) (by decide +kernel) _ i
  intro k
  by_cases h0 : k.val<96
  · have eq : 0+(k.val-0)=k.val := by omega
    simpa only [eq] using windows0988_0000 ⟨k.val-0,by omega⟩
  have eq : 96+(k.val-96)=k.val := by omega
  simpa only [eq] using windows0988_0096 ⟨k.val-96,by omega⟩

end Levine.BookPair.PriceArithmetic
