import Levine.BookPairInteger.Part064B00
import Levine.BookPairInteger.Part064B01
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core7947 : (catalogue 7947).count=9 ∧ (catalogue 7947).axis=0 ∧
    Numbers.base7947=Block.rawMatrix (catalogue 7947).count (catalogue 7947) := by decide +kernel

private theorem windows7947_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 7947) PriceData.ledger7947 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7947) PriceData.ledger7947 9 0 Numbers.base7947
    (core7947).1 (core7947).2.1 (core7947).2.2 96 0 10 IntegerChecks.batch7947_0000 k

theorem numeric7947 (i : Fin PriceData.ledger7947.ticketCount) :
    Supported (catalogue 7947) (PriceData.ledger7947.ticket i).terms
      (PriceData.ledger7947.ticket i).price (PriceData.ledger7947.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7947_0000 k

private theorem core7958 : (catalogue 7958).count=8 ∧ (catalogue 7958).axis=0 ∧
    Numbers.base7958=Block.rawMatrix (catalogue 7958).count (catalogue 7958) := by decide +kernel

private theorem windows7958_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 7958) PriceData.ledger7958 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 7958) PriceData.ledger7958 8 0 Numbers.base7958
    (core7958).1 (core7958).2.1 (core7958).2.2 96 0 10 IntegerChecks.batch7958_0000 k

theorem numeric7958 (i : Fin PriceData.ledger7958.ticketCount) :
    Supported (catalogue 7958) (PriceData.ledger7958.ticket i).terms
      (PriceData.ledger7958.ticket i).price (PriceData.ledger7958.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows7958_0000 k

private theorem core8000 : (catalogue 8000).count=8 ∧ (catalogue 8000).axis=0 ∧
    Numbers.base8000=Block.rawMatrix (catalogue 8000).count (catalogue 8000) := by decide +kernel

private theorem windows8000_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8000) PriceData.ledger8000 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8000) PriceData.ledger8000 8 0 Numbers.base8000
    (core8000).1 (core8000).2.1 (core8000).2.2 96 0 10 IntegerChecks.batch8000_0000 k

theorem numeric8000 (i : Fin PriceData.ledger8000.ticketCount) :
    Supported (catalogue 8000) (PriceData.ledger8000.ticket i).terms
      (PriceData.ledger8000.ticket i).price (PriceData.ledger8000.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8000_0000 k

private theorem core8023 : (catalogue 8023).count=8 ∧ (catalogue 8023).axis=0 ∧
    Numbers.base8023=Block.rawMatrix (catalogue 8023).count (catalogue 8023) := by decide +kernel

private theorem windows8023_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 8023) PriceData.ledger8023 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8023) PriceData.ledger8023 8 0 Numbers.base8023
    (core8023).1 (core8023).2.1 (core8023).2.2 96 0 15 IntegerChecks.batch8023_0000 k

theorem numeric8023 (i : Fin PriceData.ledger8023.ticketCount) :
    Supported (catalogue 8023) (PriceData.ledger8023.ticket i).terms
      (PriceData.ledger8023.ticket i).price (PriceData.ledger8023.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8023_0000 k

private theorem core8024 : (catalogue 8024).count=9 ∧ (catalogue 8024).axis=0 ∧
    Numbers.base8024=Block.rawMatrix (catalogue 8024).count (catalogue 8024) := by decide +kernel

private theorem windows8024_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8024) PriceData.ledger8024 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8024) PriceData.ledger8024 9 0 Numbers.base8024
    (core8024).1 (core8024).2.1 (core8024).2.2 96 0 10 IntegerChecks.batch8024_0000 k

theorem numeric8024 (i : Fin PriceData.ledger8024.ticketCount) :
    Supported (catalogue 8024) (PriceData.ledger8024.ticket i).terms
      (PriceData.ledger8024.ticket i).price (PriceData.ledger8024.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8024_0000 k

private theorem core8050 : (catalogue 8050).count=8 ∧ (catalogue 8050).axis=0 ∧
    Numbers.base8050=Block.rawMatrix (catalogue 8050).count (catalogue 8050) := by decide +kernel

private theorem windows8050_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8050) PriceData.ledger8050 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8050) PriceData.ledger8050 8 0 Numbers.base8050
    (core8050).1 (core8050).2.1 (core8050).2.2 96 0 10 IntegerChecks.batch8050_0000 k

theorem numeric8050 (i : Fin PriceData.ledger8050.ticketCount) :
    Supported (catalogue 8050) (PriceData.ledger8050.ticket i).terms
      (PriceData.ledger8050.ticket i).price (PriceData.ledger8050.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8050_0000 k

private theorem core8077 : (catalogue 8077).count=8 ∧ (catalogue 8077).axis=0 ∧
    Numbers.base8077=Block.rawMatrix (catalogue 8077).count (catalogue 8077) := by decide +kernel

private theorem windows8077_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 8077) PriceData.ledger8077 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8077) PriceData.ledger8077 8 0 Numbers.base8077
    (core8077).1 (core8077).2.1 (core8077).2.2 96 0 14 IntegerChecks.batch8077_0000 k

theorem numeric8077 (i : Fin PriceData.ledger8077.ticketCount) :
    Supported (catalogue 8077) (PriceData.ledger8077.ticket i).terms
      (PriceData.ledger8077.ticket i).price (PriceData.ledger8077.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8077_0000 k

private theorem core8078 : (catalogue 8078).count=9 ∧ (catalogue 8078).axis=0 ∧
    Numbers.base8078=Block.rawMatrix (catalogue 8078).count (catalogue 8078) := by decide +kernel

private theorem windows8078_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8078) PriceData.ledger8078 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8078) PriceData.ledger8078 9 0 Numbers.base8078
    (core8078).1 (core8078).2.1 (core8078).2.2 96 0 10 IntegerChecks.batch8078_0000 k

theorem numeric8078 (i : Fin PriceData.ledger8078.ticketCount) :
    Supported (catalogue 8078) (PriceData.ledger8078.ticket i).terms
      (PriceData.ledger8078.ticket i).price (PriceData.ledger8078.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8078_0000 k

private theorem core8089 : (catalogue 8089).count=8 ∧ (catalogue 8089).axis=0 ∧
    Numbers.base8089=Block.rawMatrix (catalogue 8089).count (catalogue 8089) := by decide +kernel

private theorem windows8089_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8089) PriceData.ledger8089 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8089) PriceData.ledger8089 8 0 Numbers.base8089
    (core8089).1 (core8089).2.1 (core8089).2.2 96 0 9 IntegerChecks.batch8089_0000 k

theorem numeric8089 (i : Fin PriceData.ledger8089.ticketCount) :
    Supported (catalogue 8089) (PriceData.ledger8089.ticket i).terms
      (PriceData.ledger8089.ticket i).price (PriceData.ledger8089.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8089_0000 k

end Levine.BookPair.PriceArithmetic
