import Levine.BookPairClassModels.Part3
import Levine.BookPairInteger.Slice8225_0960
import Levine.BookPairNumerals
import Levine.BookPairPriceData.Part072
import Levine.BookPairProgress.TicketOrbitReferences

namespace Levine.BookPair.Verified.Orbit8225
open SevenProduct PriceSearch TicketIsometry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def oldMask0 := book_nat% ((2^5760-1) <<< 92160)
private theorem oldPaid0 : Sibling.Covers (catalogue 8225) PriceData.ledger8225 0 oldMask0 :=
  shift (of_windows (catalogue 8225) PriceData.ledger8225 96 960 60 (by decide)
    (Projected.paidWindow_of_batch (catalogue 8225) PriceData.ledger8225 9 2 ClassNumbers.base8225 ClassNumbers.cap8225
      ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 96 960 60 IntegerChecks.batch8225_0960))
def previousMask := book_nat% oldMask0
theorem previousPaid : Sibling.Covers (catalogue 8225) PriceData.ledger8225 0 previousMask :=
  oldPaid0

def knownMask := book_nat% (previousMask ||| (previousMask >>> PriceData.ledger8225.ticketCount))
theorem knownPaid : Sibling.Covers (catalogue 8225) PriceData.ledger8225 0 knownMask := include_wrap previousPaid

end Levine.BookPair.Verified.Orbit8225
