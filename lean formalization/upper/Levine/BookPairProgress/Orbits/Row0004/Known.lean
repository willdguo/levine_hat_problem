import Levine.BookPairClassModels.Part0
import Levine.BookPairInteger.Slice0004_0672
import Levine.BookPairNumerals
import Levine.BookPairPriceData.Part003
import Levine.BookPairProgress.TicketOrbitReferences

namespace Levine.BookPair.Verified.Orbit0004
open SevenProduct PriceSearch TicketIsometry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def oldMask0 := book_nat% ((2^3072-1) <<< 64512)
private theorem oldPaid0 : Sibling.Covers (catalogue 4) PriceData.ledger0004 0 oldMask0 :=
  shift (of_windows (catalogue 4) PriceData.ledger0004 96 672 32 (by decide)
    (Projected.paidWindow_of_batch (catalogue 4) PriceData.ledger0004 11 0 ClassNumbers.base0004 ClassNumbers.cap0004
      ClassModels.verified0004.1 ClassModels.verified0004.2.1 ClassModels.verified0004.2.2.1 ClassModels.verified0004.2.2.2 96 672 32 IntegerChecks.batch0004_0672))
def previousMask := book_nat% oldMask0
theorem previousPaid : Sibling.Covers (catalogue 4) PriceData.ledger0004 0 previousMask :=
  oldPaid0

def knownMask := book_nat% (previousMask ||| (previousMask >>> PriceData.ledger0004.ticketCount))
theorem knownPaid : Sibling.Covers (catalogue 4) PriceData.ledger0004 0 knownMask := include_wrap previousPaid

end Levine.BookPair.Verified.Orbit0004
