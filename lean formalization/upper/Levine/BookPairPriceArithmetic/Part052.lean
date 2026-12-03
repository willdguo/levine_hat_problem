import Levine.BookPairInteger.Part052B00
import Levine.BookPairInteger.Part052B01
import Levine.BookPairInteger.Part052B02
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core1473 : (catalogue 1473).count=10 ∧ (catalogue 1473).axis=0 ∧
    Numbers.base1473=Block.rawMatrix (catalogue 1473).count (catalogue 1473) := by decide +kernel

private theorem windows1473_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1473) PriceData.ledger1473 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1473) PriceData.ledger1473 10 0 Numbers.base1473
    (core1473).1 (core1473).2.1 (core1473).2.2 96 0 10 IntegerChecks.batch1473_0000 k

theorem numeric1473 (i : Fin PriceData.ledger1473.ticketCount) :
    Supported (catalogue 1473) (PriceData.ledger1473.ticket i).terms
      (PriceData.ledger1473.ticket i).price (PriceData.ledger1473.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1473_0000 k

private theorem core1475 : (catalogue 1475).count=11 ∧ (catalogue 1475).axis=0 ∧
    Numbers.base1475=Block.rawMatrix (catalogue 1475).count (catalogue 1475) := by decide +kernel

private theorem windows1475_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1475) PriceData.ledger1475 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1475) PriceData.ledger1475 11 0 Numbers.base1475
    (core1475).1 (core1475).2.1 (core1475).2.2 96 0 12 IntegerChecks.batch1475_0000 k

theorem numeric1475 (i : Fin PriceData.ledger1475.ticketCount) :
    Supported (catalogue 1475) (PriceData.ledger1475.ticket i).terms
      (PriceData.ledger1475.ticket i).price (PriceData.ledger1475.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1475_0000 k

private theorem core1476 : (catalogue 1476).count=11 ∧ (catalogue 1476).axis=0 ∧
    Numbers.base1476=Block.rawMatrix (catalogue 1476).count (catalogue 1476) := by decide +kernel

private theorem windows1476_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1476) PriceData.ledger1476 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1476) PriceData.ledger1476 11 0 Numbers.base1476
    (core1476).1 (core1476).2.1 (core1476).2.2 96 0 12 IntegerChecks.batch1476_0000 k

theorem numeric1476 (i : Fin PriceData.ledger1476.ticketCount) :
    Supported (catalogue 1476) (PriceData.ledger1476.ticket i).terms
      (PriceData.ledger1476.ticket i).price (PriceData.ledger1476.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1476_0000 k

private theorem core1519 : (catalogue 1519).count=11 ∧ (catalogue 1519).axis=0 ∧
    Numbers.base1519=Block.rawMatrix (catalogue 1519).count (catalogue 1519) := by decide +kernel

private theorem windows1519_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1519) PriceData.ledger1519 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1519) PriceData.ledger1519 11 0 Numbers.base1519
    (core1519).1 (core1519).2.1 (core1519).2.2 96 0 12 IntegerChecks.batch1519_0000 k

theorem numeric1519 (i : Fin PriceData.ledger1519.ticketCount) :
    Supported (catalogue 1519) (PriceData.ledger1519.ticket i).terms
      (PriceData.ledger1519.ticket i).price (PriceData.ledger1519.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1519_0000 k

private theorem core1546 : (catalogue 1546).count=11 ∧ (catalogue 1546).axis=0 ∧
    Numbers.base1546=Block.rawMatrix (catalogue 1546).count (catalogue 1546) := by decide +kernel

private theorem windows1546_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1546) PriceData.ledger1546 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1546) PriceData.ledger1546 11 0 Numbers.base1546
    (core1546).1 (core1546).2.1 (core1546).2.2 96 0 12 IntegerChecks.batch1546_0000 k

theorem numeric1546 (i : Fin PriceData.ledger1546.ticketCount) :
    Supported (catalogue 1546) (PriceData.ledger1546.ticket i).terms
      (PriceData.ledger1546.ticket i).price (PriceData.ledger1546.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1546_0000 k

private theorem core1563 : (catalogue 1563).count=11 ∧ (catalogue 1563).axis=0 ∧
    Numbers.base1563=Block.rawMatrix (catalogue 1563).count (catalogue 1563) := by decide +kernel

private theorem windows1563_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1563) PriceData.ledger1563 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1563) PriceData.ledger1563 11 0 Numbers.base1563
    (core1563).1 (core1563).2.1 (core1563).2.2 96 0 12 IntegerChecks.batch1563_0000 k

theorem numeric1563 (i : Fin PriceData.ledger1563.ticketCount) :
    Supported (catalogue 1563) (PriceData.ledger1563.ticket i).terms
      (PriceData.ledger1563.ticket i).price (PriceData.ledger1563.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1563_0000 k

private theorem core1567 : (catalogue 1567).count=11 ∧ (catalogue 1567).axis=0 ∧
    Numbers.base1567=Block.rawMatrix (catalogue 1567).count (catalogue 1567) := by decide +kernel

private theorem windows1567_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1567) PriceData.ledger1567 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1567) PriceData.ledger1567 11 0 Numbers.base1567
    (core1567).1 (core1567).2.1 (core1567).2.2 96 0 12 IntegerChecks.batch1567_0000 k

theorem numeric1567 (i : Fin PriceData.ledger1567.ticketCount) :
    Supported (catalogue 1567) (PriceData.ledger1567.ticket i).terms
      (PriceData.ledger1567.ticket i).price (PriceData.ledger1567.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1567_0000 k

private theorem core1585 : (catalogue 1585).count=11 ∧ (catalogue 1585).axis=0 ∧
    Numbers.base1585=Block.rawMatrix (catalogue 1585).count (catalogue 1585) := by decide +kernel

private theorem windows1585_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1585) PriceData.ledger1585 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1585) PriceData.ledger1585 11 0 Numbers.base1585
    (core1585).1 (core1585).2.1 (core1585).2.2 96 0 12 IntegerChecks.batch1585_0000 k

theorem numeric1585 (i : Fin PriceData.ledger1585.ticketCount) :
    Supported (catalogue 1585) (PriceData.ledger1585.ticket i).terms
      (PriceData.ledger1585.ticket i).price (PriceData.ledger1585.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1585_0000 k

private theorem core1592 : (catalogue 1592).count=11 ∧ (catalogue 1592).axis=0 ∧
    Numbers.base1592=Block.rawMatrix (catalogue 1592).count (catalogue 1592) := by decide +kernel

private theorem windows1592_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1592) PriceData.ledger1592 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1592) PriceData.ledger1592 11 0 Numbers.base1592
    (core1592).1 (core1592).2.1 (core1592).2.2 96 0 12 IntegerChecks.batch1592_0000 k

theorem numeric1592 (i : Fin PriceData.ledger1592.ticketCount) :
    Supported (catalogue 1592) (PriceData.ledger1592.ticket i).terms
      (PriceData.ledger1592.ticket i).price (PriceData.ledger1592.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1592_0000 k

private theorem core1601 : (catalogue 1601).count=11 ∧ (catalogue 1601).axis=0 ∧
    Numbers.base1601=Block.rawMatrix (catalogue 1601).count (catalogue 1601) := by decide +kernel

private theorem windows1601_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1601) PriceData.ledger1601 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1601) PriceData.ledger1601 11 0 Numbers.base1601
    (core1601).1 (core1601).2.1 (core1601).2.2 96 0 12 IntegerChecks.batch1601_0000 k

theorem numeric1601 (i : Fin PriceData.ledger1601.ticketCount) :
    Supported (catalogue 1601) (PriceData.ledger1601.ticket i).terms
      (PriceData.ledger1601.ticket i).price (PriceData.ledger1601.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1601_0000 k

private theorem core1612 : (catalogue 1612).count=12 ∧ (catalogue 1612).axis=0 ∧
    Numbers.base1612=Block.rawMatrix (catalogue 1612).count (catalogue 1612) := by decide +kernel

private theorem windows1612_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1612) PriceData.ledger1612 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1612) PriceData.ledger1612 12 0 Numbers.base1612
    (core1612).1 (core1612).2.1 (core1612).2.2 96 0 14 IntegerChecks.batch1612_0000 k

theorem numeric1612 (i : Fin PriceData.ledger1612.ticketCount) :
    Supported (catalogue 1612) (PriceData.ledger1612.ticket i).terms
      (PriceData.ledger1612.ticket i).price (PriceData.ledger1612.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1612_0000 k

private theorem core1613 : (catalogue 1613).count=12 ∧ (catalogue 1613).axis=0 ∧
    Numbers.base1613=Block.rawMatrix (catalogue 1613).count (catalogue 1613) := by decide +kernel

private theorem windows1613_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1613) PriceData.ledger1613 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1613) PriceData.ledger1613 12 0 Numbers.base1613
    (core1613).1 (core1613).2.1 (core1613).2.2 96 0 14 IntegerChecks.batch1613_0000 k

theorem numeric1613 (i : Fin PriceData.ledger1613.ticketCount) :
    Supported (catalogue 1613) (PriceData.ledger1613.ticket i).terms
      (PriceData.ledger1613.ticket i).price (PriceData.ledger1613.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1613_0000 k

private theorem core1627 : (catalogue 1627).count=12 ∧ (catalogue 1627).axis=0 ∧
    Numbers.base1627=Block.rawMatrix (catalogue 1627).count (catalogue 1627) := by decide +kernel

private theorem windows1627_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 1627) PriceData.ledger1627 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1627) PriceData.ledger1627 12 0 Numbers.base1627
    (core1627).1 (core1627).2.1 (core1627).2.2 96 0 14 IntegerChecks.batch1627_0000 k

theorem numeric1627 (i : Fin PriceData.ledger1627.ticketCount) :
    Supported (catalogue 1627) (PriceData.ledger1627.ticket i).terms
      (PriceData.ledger1627.ticket i).price (PriceData.ledger1627.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1627_0000 k

private theorem core1694 : (catalogue 1694).count=10 ∧ (catalogue 1694).axis=0 ∧
    Numbers.base1694=Block.rawMatrix (catalogue 1694).count (catalogue 1694) := by decide +kernel

private theorem windows1694_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1694) PriceData.ledger1694 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1694) PriceData.ledger1694 10 0 Numbers.base1694
    (core1694).1 (core1694).2.1 (core1694).2.2 96 0 11 IntegerChecks.batch1694_0000 k

theorem numeric1694 (i : Fin PriceData.ledger1694.ticketCount) :
    Supported (catalogue 1694) (PriceData.ledger1694.ticket i).terms
      (PriceData.ledger1694.ticket i).price (PriceData.ledger1694.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1694_0000 k

private theorem core1695 : (catalogue 1695).count=10 ∧ (catalogue 1695).axis=0 ∧
    Numbers.base1695=Block.rawMatrix (catalogue 1695).count (catalogue 1695) := by decide +kernel

private theorem windows1695_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1695) PriceData.ledger1695 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1695) PriceData.ledger1695 10 0 Numbers.base1695
    (core1695).1 (core1695).2.1 (core1695).2.2 96 0 11 IntegerChecks.batch1695_0000 k

theorem numeric1695 (i : Fin PriceData.ledger1695.ticketCount) :
    Supported (catalogue 1695) (PriceData.ledger1695.ticket i).terms
      (PriceData.ledger1695.ticket i).price (PriceData.ledger1695.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1695_0000 k

private theorem core1780 : (catalogue 1780).count=10 ∧ (catalogue 1780).axis=0 ∧
    Numbers.base1780=Block.rawMatrix (catalogue 1780).count (catalogue 1780) := by decide +kernel

private theorem windows1780_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1780) PriceData.ledger1780 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1780) PriceData.ledger1780 10 0 Numbers.base1780
    (core1780).1 (core1780).2.1 (core1780).2.2 96 0 11 IntegerChecks.batch1780_0000 k

theorem numeric1780 (i : Fin PriceData.ledger1780.ticketCount) :
    Supported (catalogue 1780) (PriceData.ledger1780.ticket i).terms
      (PriceData.ledger1780.ticket i).price (PriceData.ledger1780.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1780_0000 k

end Levine.BookPair.PriceArithmetic
