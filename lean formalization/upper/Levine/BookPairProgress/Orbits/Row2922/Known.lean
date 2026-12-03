import Levine.BookPairClassModels.Part2
import Levine.BookPairInteger.Slice2922_0384
import Levine.BookPairNumerals
import Levine.BookPairPriceData.Part056
import Levine.BookPairProgress.TicketOrbitReferences

namespace Levine.BookPair.Verified.Orbit2922
open SevenProduct PriceSearch TicketIsometry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def oldMask0 := book_nat% ((2^5088-1) <<< 36864)
private theorem oldPaid0 : Sibling.Covers (catalogue 2922) PriceData.ledger2922 0 oldMask0 :=
  shift (of_windows (catalogue 2922) PriceData.ledger2922 96 384 53 (by decide)
    (Projected.paidWindow_of_batch (catalogue 2922) PriceData.ledger2922 10 0 ClassNumbers.base2922 ClassNumbers.cap2922
      ClassModels.verified2922.1 ClassModels.verified2922.2.1 ClassModels.verified2922.2.2.1 ClassModels.verified2922.2.2.2 96 384 53 IntegerChecks.batch2922_0384))
def previousMask := book_nat% oldMask0
theorem previousPaid : Sibling.Covers (catalogue 2922) PriceData.ledger2922 0 previousMask :=
  oldPaid0

def knownMask := book_nat% (previousMask ||| (previousMask >>> PriceData.ledger2922.ticketCount))
theorem knownPaid : Sibling.Covers (catalogue 2922) PriceData.ledger2922 0 knownMask := include_wrap previousPaid

end Levine.BookPair.Verified.Orbit2922
