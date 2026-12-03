import Levine.BookPairInteger.Part051B00
import Levine.BookPairInteger.Part051B01
import Levine.BookPairInteger.Part051B02
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core1433 : (catalogue 1433).count=11 ∧ (catalogue 1433).axis=0 ∧
    Numbers.base1433=Block.rawMatrix (catalogue 1433).count (catalogue 1433) := by decide +kernel

private theorem windows1433_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1433) PriceData.ledger1433 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1433) PriceData.ledger1433 11 0 Numbers.base1433
    (core1433).1 (core1433).2.1 (core1433).2.2 96 0 12 IntegerChecks.batch1433_0000 k

theorem numeric1433 (i : Fin PriceData.ledger1433.ticketCount) :
    Supported (catalogue 1433) (PriceData.ledger1433.ticket i).terms
      (PriceData.ledger1433.ticket i).price (PriceData.ledger1433.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1433_0000 k

private theorem core1434 : (catalogue 1434).count=11 ∧ (catalogue 1434).axis=0 ∧
    Numbers.base1434=Block.rawMatrix (catalogue 1434).count (catalogue 1434) := by decide +kernel

private theorem windows1434_0000 (k : Fin 17) :
    Arithmetic.window (catalogue 1434) PriceData.ledger1434 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1434) PriceData.ledger1434 11 0 Numbers.base1434
    (core1434).1 (core1434).2.1 (core1434).2.2 96 0 17 IntegerChecks.batch1434_0000 k

theorem numeric1434 (i : Fin PriceData.ledger1434.ticketCount) :
    Supported (catalogue 1434) (PriceData.ledger1434.ticket i).terms
      (PriceData.ledger1434.ticket i).price (PriceData.ledger1434.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 17 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1434_0000 k

private theorem core1435 : (catalogue 1435).count=12 ∧ (catalogue 1435).axis=0 ∧
    Numbers.base1435=Block.rawMatrix (catalogue 1435).count (catalogue 1435) := by decide +kernel

private theorem windows1435_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1435) PriceData.ledger1435 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1435) PriceData.ledger1435 12 0 Numbers.base1435
    (core1435).1 (core1435).2.1 (core1435).2.2 96 0 14 IntegerChecks.batch1435_0000 k

theorem numeric1435 (i : Fin PriceData.ledger1435.ticketCount) :
    Supported (catalogue 1435) (PriceData.ledger1435.ticket i).terms
      (PriceData.ledger1435.ticket i).price (PriceData.ledger1435.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1435_0000 k

private theorem core1437 : (catalogue 1437).count=12 ∧ (catalogue 1437).axis=0 ∧
    Numbers.base1437=Block.rawMatrix (catalogue 1437).count (catalogue 1437) := by decide +kernel

private theorem windows1437_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1437) PriceData.ledger1437 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1437) PriceData.ledger1437 12 0 Numbers.base1437
    (core1437).1 (core1437).2.1 (core1437).2.2 96 0 14 IntegerChecks.batch1437_0000 k

theorem numeric1437 (i : Fin PriceData.ledger1437.ticketCount) :
    Supported (catalogue 1437) (PriceData.ledger1437.ticket i).terms
      (PriceData.ledger1437.ticket i).price (PriceData.ledger1437.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1437_0000 k

private theorem core1438 : (catalogue 1438).count=12 ∧ (catalogue 1438).axis=0 ∧
    Numbers.base1438=Block.rawMatrix (catalogue 1438).count (catalogue 1438) := by decide +kernel

private theorem windows1438_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1438) PriceData.ledger1438 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1438) PriceData.ledger1438 12 0 Numbers.base1438
    (core1438).1 (core1438).2.1 (core1438).2.2 96 0 14 IntegerChecks.batch1438_0000 k

theorem numeric1438 (i : Fin PriceData.ledger1438.ticketCount) :
    Supported (catalogue 1438) (PriceData.ledger1438.ticket i).terms
      (PriceData.ledger1438.ticket i).price (PriceData.ledger1438.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1438_0000 k

private theorem core1441 : (catalogue 1441).count=12 ∧ (catalogue 1441).axis=0 ∧
    Numbers.base1441=Block.rawMatrix (catalogue 1441).count (catalogue 1441) := by decide +kernel

private theorem windows1441_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1441) PriceData.ledger1441 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1441) PriceData.ledger1441 12 0 Numbers.base1441
    (core1441).1 (core1441).2.1 (core1441).2.2 96 0 14 IntegerChecks.batch1441_0000 k

theorem numeric1441 (i : Fin PriceData.ledger1441.ticketCount) :
    Supported (catalogue 1441) (PriceData.ledger1441.ticket i).terms
      (PriceData.ledger1441.ticket i).price (PriceData.ledger1441.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1441_0000 k

private theorem core1442 : (catalogue 1442).count=12 ∧ (catalogue 1442).axis=0 ∧
    Numbers.base1442=Block.rawMatrix (catalogue 1442).count (catalogue 1442) := by decide +kernel

private theorem windows1442_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1442) PriceData.ledger1442 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1442) PriceData.ledger1442 12 0 Numbers.base1442
    (core1442).1 (core1442).2.1 (core1442).2.2 96 0 14 IntegerChecks.batch1442_0000 k

theorem numeric1442 (i : Fin PriceData.ledger1442.ticketCount) :
    Supported (catalogue 1442) (PriceData.ledger1442.ticket i).terms
      (PriceData.ledger1442.ticket i).price (PriceData.ledger1442.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1442_0000 k

private theorem core1444 : (catalogue 1444).count=10 ∧ (catalogue 1444).axis=0 ∧
    Numbers.base1444=Block.rawMatrix (catalogue 1444).count (catalogue 1444) := by decide +kernel

private theorem windows1444_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1444) PriceData.ledger1444 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1444) PriceData.ledger1444 10 0 Numbers.base1444
    (core1444).1 (core1444).2.1 (core1444).2.2 96 0 10 IntegerChecks.batch1444_0000 k

theorem numeric1444 (i : Fin PriceData.ledger1444.ticketCount) :
    Supported (catalogue 1444) (PriceData.ledger1444.ticket i).terms
      (PriceData.ledger1444.ticket i).price (PriceData.ledger1444.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1444_0000 k

private theorem core1448 : (catalogue 1448).count=11 ∧ (catalogue 1448).axis=0 ∧
    Numbers.base1448=Block.rawMatrix (catalogue 1448).count (catalogue 1448) := by decide +kernel

private theorem windows1448_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1448) PriceData.ledger1448 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1448) PriceData.ledger1448 11 0 Numbers.base1448
    (core1448).1 (core1448).2.1 (core1448).2.2 96 0 12 IntegerChecks.batch1448_0000 k

theorem numeric1448 (i : Fin PriceData.ledger1448.ticketCount) :
    Supported (catalogue 1448) (PriceData.ledger1448.ticket i).terms
      (PriceData.ledger1448.ticket i).price (PriceData.ledger1448.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1448_0000 k

private theorem core1449 : (catalogue 1449).count=11 ∧ (catalogue 1449).axis=0 ∧
    Numbers.base1449=Block.rawMatrix (catalogue 1449).count (catalogue 1449) := by decide +kernel

private theorem windows1449_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1449) PriceData.ledger1449 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1449) PriceData.ledger1449 11 0 Numbers.base1449
    (core1449).1 (core1449).2.1 (core1449).2.2 96 0 12 IntegerChecks.batch1449_0000 k

theorem numeric1449 (i : Fin PriceData.ledger1449.ticketCount) :
    Supported (catalogue 1449) (PriceData.ledger1449.ticket i).terms
      (PriceData.ledger1449.ticket i).price (PriceData.ledger1449.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1449_0000 k

private theorem core1454 : (catalogue 1454).count=11 ∧ (catalogue 1454).axis=0 ∧
    Numbers.base1454=Block.rawMatrix (catalogue 1454).count (catalogue 1454) := by decide +kernel

private theorem windows1454_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1454) PriceData.ledger1454 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1454) PriceData.ledger1454 11 0 Numbers.base1454
    (core1454).1 (core1454).2.1 (core1454).2.2 96 0 12 IntegerChecks.batch1454_0000 k

theorem numeric1454 (i : Fin PriceData.ledger1454.ticketCount) :
    Supported (catalogue 1454) (PriceData.ledger1454.ticket i).terms
      (PriceData.ledger1454.ticket i).price (PriceData.ledger1454.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1454_0000 k

private theorem core1459 : (catalogue 1459).count=11 ∧ (catalogue 1459).axis=0 ∧
    Numbers.base1459=Block.rawMatrix (catalogue 1459).count (catalogue 1459) := by decide +kernel

private theorem windows1459_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1459) PriceData.ledger1459 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1459) PriceData.ledger1459 11 0 Numbers.base1459
    (core1459).1 (core1459).2.1 (core1459).2.2 96 0 12 IntegerChecks.batch1459_0000 k

theorem numeric1459 (i : Fin PriceData.ledger1459.ticketCount) :
    Supported (catalogue 1459) (PriceData.ledger1459.ticket i).terms
      (PriceData.ledger1459.ticket i).price (PriceData.ledger1459.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1459_0000 k

private theorem core1462 : (catalogue 1462).count=11 ∧ (catalogue 1462).axis=0 ∧
    Numbers.base1462=Block.rawMatrix (catalogue 1462).count (catalogue 1462) := by decide +kernel

private theorem windows1462_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1462) PriceData.ledger1462 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1462) PriceData.ledger1462 11 0 Numbers.base1462
    (core1462).1 (core1462).2.1 (core1462).2.2 96 0 12 IntegerChecks.batch1462_0000 k

theorem numeric1462 (i : Fin PriceData.ledger1462.ticketCount) :
    Supported (catalogue 1462) (PriceData.ledger1462.ticket i).terms
      (PriceData.ledger1462.ticket i).price (PriceData.ledger1462.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1462_0000 k

private theorem core1465 : (catalogue 1465).count=11 ∧ (catalogue 1465).axis=0 ∧
    Numbers.base1465=Block.rawMatrix (catalogue 1465).count (catalogue 1465) := by decide +kernel

private theorem windows1465_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1465) PriceData.ledger1465 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1465) PriceData.ledger1465 11 0 Numbers.base1465
    (core1465).1 (core1465).2.1 (core1465).2.2 96 0 12 IntegerChecks.batch1465_0000 k

theorem numeric1465 (i : Fin PriceData.ledger1465.ticketCount) :
    Supported (catalogue 1465) (PriceData.ledger1465.ticket i).terms
      (PriceData.ledger1465.ticket i).price (PriceData.ledger1465.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1465_0000 k

private theorem core1468 : (catalogue 1468).count=12 ∧ (catalogue 1468).axis=0 ∧
    Numbers.base1468=Block.rawMatrix (catalogue 1468).count (catalogue 1468) := by decide +kernel

private theorem windows1468_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1468) PriceData.ledger1468 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1468) PriceData.ledger1468 12 0 Numbers.base1468
    (core1468).1 (core1468).2.1 (core1468).2.2 96 0 14 IntegerChecks.batch1468_0000 k

theorem numeric1468 (i : Fin PriceData.ledger1468.ticketCount) :
    Supported (catalogue 1468) (PriceData.ledger1468.ticket i).terms
      (PriceData.ledger1468.ticket i).price (PriceData.ledger1468.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1468_0000 k

private theorem core1469 : (catalogue 1469).count=12 ∧ (catalogue 1469).axis=0 ∧
    Numbers.base1469=Block.rawMatrix (catalogue 1469).count (catalogue 1469) := by decide +kernel

private theorem windows1469_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1469) PriceData.ledger1469 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1469) PriceData.ledger1469 12 0 Numbers.base1469
    (core1469).1 (core1469).2.1 (core1469).2.2 96 0 14 IntegerChecks.batch1469_0000 k

theorem numeric1469 (i : Fin PriceData.ledger1469.ticketCount) :
    Supported (catalogue 1469) (PriceData.ledger1469.ticket i).terms
      (PriceData.ledger1469.ticket i).price (PriceData.ledger1469.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1469_0000 k

end Levine.BookPair.PriceArithmetic
