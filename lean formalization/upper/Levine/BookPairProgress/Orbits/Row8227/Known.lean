import Levine.BookPairClassModels.Part3
import Levine.BookPairInteger.Slice8227_1056
import Levine.BookPairNumerals
import Levine.BookPairPriceData.Part074
import Levine.BookPairProgress.TicketOrbitReferences

namespace Levine.BookPair.Verified.Orbit8227
open SevenProduct PriceSearch TicketIsometry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def oldMask0 := book_nat% ((2^8064-1) <<< 101376)
private theorem oldPaid0 : Sibling.Covers (catalogue 8227) PriceData.ledger8227 0 oldMask0 :=
  shift (of_windows (catalogue 8227) PriceData.ledger8227 96 1056 84 (by decide)
    (Projected.paidWindow_of_batch (catalogue 8227) PriceData.ledger8227 10 2 ClassNumbers.base8227 ClassNumbers.cap8227
      ClassModels.verified8227.1 ClassModels.verified8227.2.1 ClassModels.verified8227.2.2.1 ClassModels.verified8227.2.2.2 96 1056 84 IntegerChecks.batch8227_1056))
def previousMask := book_nat% oldMask0
theorem previousPaid : Sibling.Covers (catalogue 8227) PriceData.ledger8227 0 previousMask :=
  oldPaid0

def knownMask := book_nat% (previousMask ||| (previousMask >>> PriceData.ledger8227.ticketCount))
theorem knownPaid : Sibling.Covers (catalogue 8227) PriceData.ledger8227 0 knownMask := include_wrap previousPaid

end Levine.BookPair.Verified.Orbit8227
