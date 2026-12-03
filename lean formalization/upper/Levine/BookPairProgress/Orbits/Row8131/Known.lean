import Levine.BookPairClassModels.Part2
import Levine.BookPairInteger.Slice8131_0960
import Levine.BookPairNumerals
import Levine.BookPairPriceData.Part065
import Levine.BookPairProgress.TicketOrbitReferences

namespace Levine.BookPair.Verified.Orbit8131
open SevenProduct PriceSearch TicketIsometry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def oldMask0 := book_nat% ((2^2496-1) <<< 92160)
private theorem oldPaid0 : Sibling.Covers (catalogue 8131) PriceData.ledger8131 0 oldMask0 :=
  shift (of_windows (catalogue 8131) PriceData.ledger8131 96 960 26 (by decide)
    (Projected.paidWindow_of_batch (catalogue 8131) PriceData.ledger8131 9 1 ClassNumbers.base8131 ClassNumbers.cap8131
      ClassModels.verified8131.1 ClassModels.verified8131.2.1 ClassModels.verified8131.2.2.1 ClassModels.verified8131.2.2.2 96 960 26 IntegerChecks.batch8131_0960))
def previousMask := book_nat% oldMask0
theorem previousPaid : Sibling.Covers (catalogue 8131) PriceData.ledger8131 0 previousMask :=
  oldPaid0

def knownMask := book_nat% (previousMask ||| (previousMask >>> PriceData.ledger8131.ticketCount))
theorem knownPaid : Sibling.Covers (catalogue 8131) PriceData.ledger8131 0 knownMask := include_wrap previousPaid

end Levine.BookPair.Verified.Orbit8131
