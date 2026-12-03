import Levine.BookPairClassModels.Part0
import Levine.BookPairInteger.Slice0001_0000
import Levine.BookPairInteger.Slice0001_0096
import Levine.BookPairInteger.Slice0001_0192
import Levine.BookPairInteger.Slice0001_0288
import Levine.BookPairInteger.Slice0001_0384
import Levine.BookPairInteger.Slice0001_0480
import Levine.BookPairInteger.Slice0001_0576
import Levine.BookPairInteger.Slice0001_0672
import Levine.BookPairInteger.Slice0001_0864
import Levine.BookPairInteger.Slice0001_0960
import Levine.BookPairInteger.Slice0001_1056
import Levine.BookPairInteger.Slice0001_1152
import Levine.BookPairInteger.Slice0001_1248
import Levine.BookPairInteger.Slice0001_1344
import Levine.BookPairInteger.Slice0001_1440
import Levine.BookPairInteger.Slice0001_1536
import Levine.BookPairInteger.Slice0001_1632
import Levine.BookPairInteger.Slice0001_1728
import Levine.BookPairInteger.Slice0001_1824
import Levine.BookPairInteger.Slice0001_2016
import Levine.BookPairNumerals
import Levine.BookPairPriceData.Part001
import Levine.BookPairProgress.TicketOrbitReferences

namespace Levine.BookPair.Verified.Orbit0001
open SevenProduct PriceSearch TicketIsometry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def oldMask0 := book_nat% ((2^9216-1) <<< 0)
private theorem oldPaid0 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask0 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 0 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 0 96 IntegerChecks.batch0001_0000))
private def oldMask1 := book_nat% ((2^9216-1) <<< 9216)
private theorem oldPaid1 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask1 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 96 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 96 96 IntegerChecks.batch0001_0096))
private def oldMask2 := book_nat% ((2^9216-1) <<< 18432)
private theorem oldPaid2 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask2 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 192 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 192 96 IntegerChecks.batch0001_0192))
private def oldMask3 := book_nat% ((2^9216-1) <<< 27648)
private theorem oldPaid3 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask3 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 288 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 288 96 IntegerChecks.batch0001_0288))
private def oldMask4 := book_nat% ((2^9216-1) <<< 36864)
private theorem oldPaid4 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask4 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 384 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 384 96 IntegerChecks.batch0001_0384))
private def oldMask5 := book_nat% ((2^9216-1) <<< 46080)
private theorem oldPaid5 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask5 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 480 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 480 96 IntegerChecks.batch0001_0480))
private def oldMask6 := book_nat% ((2^9216-1) <<< 55296)
private theorem oldPaid6 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask6 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 576 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 576 96 IntegerChecks.batch0001_0576))
private def oldMask7 := book_nat% ((2^9216-1) <<< 64512)
private theorem oldPaid7 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask7 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 672 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 672 96 IntegerChecks.batch0001_0672))
private def oldMask8 := book_nat% ((2^9216-1) <<< 82944)
private theorem oldPaid8 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask8 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 864 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 864 96 IntegerChecks.batch0001_0864))
private def oldMask9 := book_nat% ((2^9216-1) <<< 92160)
private theorem oldPaid9 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask9 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 960 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 960 96 IntegerChecks.batch0001_0960))
private def oldMask10 := book_nat% ((2^9216-1) <<< 101376)
private theorem oldPaid10 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask10 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 1056 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1056 96 IntegerChecks.batch0001_1056))
private def oldMask11 := book_nat% ((2^9216-1) <<< 110592)
private theorem oldPaid11 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask11 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 1152 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1152 96 IntegerChecks.batch0001_1152))
private def oldMask12 := book_nat% ((2^9216-1) <<< 119808)
private theorem oldPaid12 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask12 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 1248 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1248 96 IntegerChecks.batch0001_1248))
private def oldMask13 := book_nat% ((2^9216-1) <<< 129024)
private theorem oldPaid13 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask13 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 1344 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1344 96 IntegerChecks.batch0001_1344))
private def oldMask14 := book_nat% ((2^9216-1) <<< 138240)
private theorem oldPaid14 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask14 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 1440 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1440 96 IntegerChecks.batch0001_1440))
private def oldMask15 := book_nat% ((2^9216-1) <<< 147456)
private theorem oldPaid15 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask15 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 1536 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1536 96 IntegerChecks.batch0001_1536))
private def oldMask16 := book_nat% ((2^9216-1) <<< 156672)
private theorem oldPaid16 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask16 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 1632 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1632 96 IntegerChecks.batch0001_1632))
private def oldMask17 := book_nat% ((2^9216-1) <<< 165888)
private theorem oldPaid17 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask17 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 1728 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1728 96 IntegerChecks.batch0001_1728))
private def oldMask18 := book_nat% ((2^9216-1) <<< 175104)
private theorem oldPaid18 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask18 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 1824 96 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 1824 96 IntegerChecks.batch0001_1824))
private def oldMask19 := book_nat% ((2^7392-1) <<< 193536)
private theorem oldPaid19 : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 oldMask19 :=
  shift (of_windows (catalogue 1) PriceData.ledger0001 96 2016 77 (by decide)
    (Projected.paidWindow_of_batch (catalogue 1) PriceData.ledger0001 10 0 ClassNumbers.base0001 ClassNumbers.cap0001
      ClassModels.verified0001.1 ClassModels.verified0001.2.1 ClassModels.verified0001.2.2.1 ClassModels.verified0001.2.2.2 96 2016 77 IntegerChecks.batch0001_2016))
def previousMask := book_nat% (((((oldMask0 ||| oldMask1) ||| (oldMask2 ||| oldMask3)) ||| ((oldMask4 ||| oldMask5) ||| (oldMask6 ||| oldMask7))) ||| (((oldMask8 ||| oldMask9) ||| (oldMask10 ||| oldMask11)) ||| ((oldMask12 ||| oldMask13) ||| (oldMask14 ||| oldMask15)))) ||| ((oldMask16 ||| oldMask17) ||| (oldMask18 ||| oldMask19)))
theorem previousPaid : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 previousMask :=
  (Sibling.unite (Sibling.unite (Sibling.unite (Sibling.unite (Sibling.unite oldPaid0 oldPaid1) (Sibling.unite oldPaid2 oldPaid3)) (Sibling.unite (Sibling.unite oldPaid4 oldPaid5) (Sibling.unite oldPaid6 oldPaid7))) (Sibling.unite (Sibling.unite (Sibling.unite oldPaid8 oldPaid9) (Sibling.unite oldPaid10 oldPaid11)) (Sibling.unite (Sibling.unite oldPaid12 oldPaid13) (Sibling.unite oldPaid14 oldPaid15)))) (Sibling.unite (Sibling.unite oldPaid16 oldPaid17) (Sibling.unite oldPaid18 oldPaid19)))

def knownMask := book_nat% (previousMask ||| (previousMask >>> PriceData.ledger0001.ticketCount))
theorem knownPaid : Sibling.Covers (catalogue 1) PriceData.ledger0001 0 knownMask := include_wrap previousPaid

end Levine.BookPair.Verified.Orbit0001
