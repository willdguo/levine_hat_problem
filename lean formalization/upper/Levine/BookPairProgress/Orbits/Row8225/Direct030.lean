import Levine.BookPairClassModels.Part3
import Levine.BookPairNumerals
import Levine.BookPairPriceData.Part072
import Levine.BookPairProgress.Orbits.Row8225.Direct030Numbers
import Levine.BookPairProgress.TicketOrbitChecks

namespace Levine.BookPair.Verified.Orbit8225
open SevenProduct PriceSearch TicketIsometry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def marks480 := book_nat% Sibling.marks indices480
private theorem exact480 : Sibling.Covers (catalogue 8225) PriceData.ledger8225 0 marks480 :=
  Sibling.from_direct (catalogue 8225) PriceData.ledger8225 ClassNumbers.cap8225 9 2 ClassNumbers.base8225 ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 0 indices480 amount480

private def marks481 := book_nat% Sibling.marks indices481
private theorem exact481 : Sibling.Covers (catalogue 8225) PriceData.ledger8225 0 marks481 :=
  Sibling.from_direct (catalogue 8225) PriceData.ledger8225 ClassNumbers.cap8225 9 2 ClassNumbers.base8225 ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 0 indices481 amount481

private def marks482 := book_nat% Sibling.marks indices482
private theorem exact482 : Sibling.Covers (catalogue 8225) PriceData.ledger8225 0 marks482 :=
  Sibling.from_direct (catalogue 8225) PriceData.ledger8225 ClassNumbers.cap8225 9 2 ClassNumbers.base8225 ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 0 indices482 amount482

private def marks483 := book_nat% Sibling.marks indices483
private theorem exact483 : Sibling.Covers (catalogue 8225) PriceData.ledger8225 0 marks483 :=
  Sibling.from_direct (catalogue 8225) PriceData.ledger8225 ClassNumbers.cap8225 9 2 ClassNumbers.base8225 ClassModels.verified8225.1 ClassModels.verified8225.2.1 ClassModels.verified8225.2.2.1 ClassModels.verified8225.2.2.2 0 indices483 amount483

def Direct030Mask := book_nat% ((marks480 ||| marks481) ||| (marks482 ||| marks483))
theorem Direct030Paid : Sibling.Covers (catalogue 8225) PriceData.ledger8225 0 Direct030Mask :=
  (Sibling.unite (Sibling.unite exact480 exact481) (Sibling.unite exact482 exact483))


end Levine.BookPair.Verified.Orbit8225
