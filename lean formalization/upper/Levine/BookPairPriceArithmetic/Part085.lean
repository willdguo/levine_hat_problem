import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part085B00
import Levine.BookPairInteger.Part085B01
import Levine.BookPairMachineSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core8351 : (catalogue 8351).count=9 ∧ (catalogue 8351).axis=2 ∧
    Numbers.base8351=Block.rawMatrix (catalogue 8351).count (catalogue 8351) := by decide +kernel

private theorem windows8351_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8351) PriceData.ledger8351 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8351) PriceData.ledger8351 9 2 Numbers.base8351
    (core8351).1 (core8351).2.1 (core8351).2.2 96 0 9 IntegerChecks.batch8351_0000 k

theorem numeric8351 (i : Fin PriceData.ledger8351.ticketCount) :
    Supported (catalogue 8351) (PriceData.ledger8351.ticket i).terms
      (PriceData.ledger8351.ticket i).price (PriceData.ledger8351.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8351_0000 k

private theorem core8352 : (catalogue 8352).count=9 ∧ (catalogue 8352).axis=2 ∧
    Numbers.base8352=Block.rawMatrix (catalogue 8352).count (catalogue 8352) := by decide +kernel

private theorem windows8352_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8352) PriceData.ledger8352 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8352) PriceData.ledger8352 9 2 Numbers.base8352
    (core8352).1 (core8352).2.1 (core8352).2.2 96 0 8 IntegerChecks.batch8352_0000 k

theorem numeric8352 (i : Fin PriceData.ledger8352.ticketCount) :
    Supported (catalogue 8352) (PriceData.ledger8352.ticket i).terms
      (PriceData.ledger8352.ticket i).price (PriceData.ledger8352.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8352_0000 k

private theorem core8353 : (catalogue 8353).count=9 ∧ (catalogue 8353).axis=2 ∧
    Numbers.base8353=Block.rawMatrix (catalogue 8353).count (catalogue 8353) := by decide +kernel

private theorem windows8353_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8353) PriceData.ledger8353 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8353) PriceData.ledger8353 9 2 Numbers.base8353
    (core8353).1 (core8353).2.1 (core8353).2.2 96 0 11 IntegerChecks.batch8353_0000 k

theorem numeric8353 (i : Fin PriceData.ledger8353.ticketCount) :
    Supported (catalogue 8353) (PriceData.ledger8353.ticket i).terms
      (PriceData.ledger8353.ticket i).price (PriceData.ledger8353.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8353_0000 k

private theorem core8357 : (catalogue 8357).count=9 ∧ (catalogue 8357).axis=2 ∧
    Numbers.base8357=Block.rawMatrix (catalogue 8357).count (catalogue 8357) := by decide +kernel

private theorem windows8357_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8357) PriceData.ledger8357 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8357) PriceData.ledger8357 9 2 Numbers.base8357
    (core8357).1 (core8357).2.1 (core8357).2.2 96 0 8 IntegerChecks.batch8357_0000 k

theorem numeric8357 (i : Fin PriceData.ledger8357.ticketCount) :
    Supported (catalogue 8357) (PriceData.ledger8357.ticket i).terms
      (PriceData.ledger8357.ticket i).price (PriceData.ledger8357.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8357_0000 k

private theorem core8359 : (catalogue 8359).count=9 ∧ (catalogue 8359).axis=2 ∧
    Numbers.base8359=Block.rawMatrix (catalogue 8359).count (catalogue 8359) := by decide +kernel

private theorem windows8359_0000 (k : Fin 19) :
    Arithmetic.window (catalogue 8359) PriceData.ledger8359 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8359) PriceData.ledger8359 9 2 Numbers.base8359
    (core8359).1 (core8359).2.1 (core8359).2.2 96 0 19 IntegerChecks.batch8359_0000 k

theorem numeric8359 (i : Fin PriceData.ledger8359.ticketCount) :
    Supported (catalogue 8359) (PriceData.ledger8359.ticket i).terms
      (PriceData.ledger8359.ticket i).price (PriceData.ledger8359.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 19 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8359_0000 k

private theorem core8361 : (catalogue 8361).count=9 ∧ (catalogue 8361).axis=2 ∧
    Numbers.base8361=Block.rawMatrix (catalogue 8361).count (catalogue 8361) := by decide +kernel

private theorem windows8361_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8361) PriceData.ledger8361 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8361) PriceData.ledger8361 9 2 Numbers.base8361
    (core8361).1 (core8361).2.1 (core8361).2.2 96 0 8 IntegerChecks.batch8361_0000 k

theorem numeric8361 (i : Fin PriceData.ledger8361.ticketCount) :
    Supported (catalogue 8361) (PriceData.ledger8361.ticket i).terms
      (PriceData.ledger8361.ticket i).price (PriceData.ledger8361.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8361_0000 k

private theorem core8363 : (catalogue 8363).count=8 ∧ (catalogue 8363).axis=2 ∧
    Numbers.base8363=Block.rawMatrix (catalogue 8363).count (catalogue 8363) := by decide +kernel

private theorem windows8363_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8363) PriceData.ledger8363 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8363) PriceData.ledger8363 8 2 Numbers.base8363
    (core8363).1 (core8363).2.1 (core8363).2.2 96 0 11 IntegerChecks.batch8363_0000 k

theorem numeric8363 (i : Fin PriceData.ledger8363.ticketCount) :
    Supported (catalogue 8363) (PriceData.ledger8363.ticket i).terms
      (PriceData.ledger8363.ticket i).price (PriceData.ledger8363.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8363_0000 k

private theorem core8366 : (catalogue 8366).count=8 ∧ (catalogue 8366).axis=2 ∧
    Numbers.base8366=Block.rawMatrix (catalogue 8366).count (catalogue 8366) := by decide +kernel

private theorem windows8366_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8366) PriceData.ledger8366 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8366) PriceData.ledger8366 8 2 Numbers.base8366
    (core8366).1 (core8366).2.1 (core8366).2.2 96 0 9 IntegerChecks.batch8366_0000 k

theorem numeric8366 (i : Fin PriceData.ledger8366.ticketCount) :
    Supported (catalogue 8366) (PriceData.ledger8366.ticket i).terms
      (PriceData.ledger8366.ticket i).price (PriceData.ledger8366.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8366_0000 k

private theorem core8367 : (catalogue 8367).count=8 ∧ (catalogue 8367).axis=2 ∧
    Numbers.base8367=Block.rawMatrix (catalogue 8367).count (catalogue 8367) := by decide +kernel

private theorem windows8367_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8367) PriceData.ledger8367 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8367) PriceData.ledger8367 8 2 Numbers.base8367
    (core8367).1 (core8367).2.1 (core8367).2.2 96 0 11 IntegerChecks.batch8367_0000 k

theorem numeric8367 (i : Fin PriceData.ledger8367.ticketCount) :
    Supported (catalogue 8367) (PriceData.ledger8367.ticket i).terms
      (PriceData.ledger8367.ticket i).price (PriceData.ledger8367.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8367_0000 k

private theorem core8369 : (catalogue 8369).count=8 ∧ (catalogue 8369).axis=2 ∧
    Numbers.base8369=Block.rawMatrix (catalogue 8369).count (catalogue 8369) := by decide +kernel

private theorem windows8369_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8369) PriceData.ledger8369 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8369) PriceData.ledger8369 8 2 Numbers.base8369
    (core8369).1 (core8369).2.1 (core8369).2.2 96 0 9 IntegerChecks.batch8369_0000 k

theorem numeric8369 (i : Fin PriceData.ledger8369.ticketCount) :
    Supported (catalogue 8369) (PriceData.ledger8369.ticket i).terms
      (PriceData.ledger8369.ticket i).price (PriceData.ledger8369.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8369_0000 k

end Levine.BookPair.PriceArithmetic
