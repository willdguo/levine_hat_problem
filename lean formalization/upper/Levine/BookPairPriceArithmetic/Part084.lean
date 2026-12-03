import Levine.BookPairPriceArithmetic.Row8325
import Levine.BookPairInteger.Part084B00
import Levine.BookPairInteger.Part084B01
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core8319 : (catalogue 8319).count=9 ∧ (catalogue 8319).axis=2 ∧
    Numbers.base8319=Block.rawMatrix (catalogue 8319).count (catalogue 8319) := by decide +kernel

private theorem windows8319_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8319) PriceData.ledger8319 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8319) PriceData.ledger8319 9 2 Numbers.base8319
    (core8319).1 (core8319).2.1 (core8319).2.2 96 0 8 IntegerChecks.batch8319_0000 k

theorem numeric8319 (i : Fin PriceData.ledger8319.ticketCount) :
    Supported (catalogue 8319) (PriceData.ledger8319.ticket i).terms
      (PriceData.ledger8319.ticket i).price (PriceData.ledger8319.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8319_0000 k

private theorem core8321 : (catalogue 8321).count=9 ∧ (catalogue 8321).axis=2 ∧
    Numbers.base8321=Block.rawMatrix (catalogue 8321).count (catalogue 8321) := by decide +kernel

private theorem windows8321_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8321) PriceData.ledger8321 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8321) PriceData.ledger8321 9 2 Numbers.base8321
    (core8321).1 (core8321).2.1 (core8321).2.2 96 0 9 IntegerChecks.batch8321_0000 k

theorem numeric8321 (i : Fin PriceData.ledger8321.ticketCount) :
    Supported (catalogue 8321) (PriceData.ledger8321.ticket i).terms
      (PriceData.ledger8321.ticket i).price (PriceData.ledger8321.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8321_0000 k

private theorem core8322 : (catalogue 8322).count=9 ∧ (catalogue 8322).axis=2 ∧
    Numbers.base8322=Block.rawMatrix (catalogue 8322).count (catalogue 8322) := by decide +kernel

private theorem windows8322_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8322) PriceData.ledger8322 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8322) PriceData.ledger8322 9 2 Numbers.base8322
    (core8322).1 (core8322).2.1 (core8322).2.2 96 0 9 IntegerChecks.batch8322_0000 k

theorem numeric8322 (i : Fin PriceData.ledger8322.ticketCount) :
    Supported (catalogue 8322) (PriceData.ledger8322.ticket i).terms
      (PriceData.ledger8322.ticket i).price (PriceData.ledger8322.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8322_0000 k

private theorem core8324 : (catalogue 8324).count=9 ∧ (catalogue 8324).axis=2 ∧
    Numbers.base8324=Block.rawMatrix (catalogue 8324).count (catalogue 8324) := by decide +kernel

private theorem windows8324_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8324) PriceData.ledger8324 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8324) PriceData.ledger8324 9 2 Numbers.base8324
    (core8324).1 (core8324).2.1 (core8324).2.2 96 0 9 IntegerChecks.batch8324_0000 k

theorem numeric8324 (i : Fin PriceData.ledger8324.ticketCount) :
    Supported (catalogue 8324) (PriceData.ledger8324.ticket i).terms
      (PriceData.ledger8324.ticket i).price (PriceData.ledger8324.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8324_0000 k

private theorem core8326 : (catalogue 8326).count=9 ∧ (catalogue 8326).axis=2 ∧
    Numbers.base8326=Block.rawMatrix (catalogue 8326).count (catalogue 8326) := by decide +kernel

private theorem windows8326_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8326) PriceData.ledger8326 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8326) PriceData.ledger8326 9 2 Numbers.base8326
    (core8326).1 (core8326).2.1 (core8326).2.2 96 0 8 IntegerChecks.batch8326_0000 k

theorem numeric8326 (i : Fin PriceData.ledger8326.ticketCount) :
    Supported (catalogue 8326) (PriceData.ledger8326.ticket i).terms
      (PriceData.ledger8326.ticket i).price (PriceData.ledger8326.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8326_0000 k

private theorem core8327 : (catalogue 8327).count=9 ∧ (catalogue 8327).axis=2 ∧
    Numbers.base8327=Block.rawMatrix (catalogue 8327).count (catalogue 8327) := by decide +kernel

private theorem windows8327_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8327) PriceData.ledger8327 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8327) PriceData.ledger8327 9 2 Numbers.base8327
    (core8327).1 (core8327).2.1 (core8327).2.2 96 0 9 IntegerChecks.batch8327_0000 k

theorem numeric8327 (i : Fin PriceData.ledger8327.ticketCount) :
    Supported (catalogue 8327) (PriceData.ledger8327.ticket i).terms
      (PriceData.ledger8327.ticket i).price (PriceData.ledger8327.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8327_0000 k

private theorem core8328 : (catalogue 8328).count=9 ∧ (catalogue 8328).axis=2 ∧
    Numbers.base8328=Block.rawMatrix (catalogue 8328).count (catalogue 8328) := by decide +kernel

private theorem windows8328_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 8328) PriceData.ledger8328 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8328) PriceData.ledger8328 9 2 Numbers.base8328
    (core8328).1 (core8328).2.1 (core8328).2.2 96 0 13 IntegerChecks.batch8328_0000 k

theorem numeric8328 (i : Fin PriceData.ledger8328.ticketCount) :
    Supported (catalogue 8328) (PriceData.ledger8328.ticket i).terms
      (PriceData.ledger8328.ticket i).price (PriceData.ledger8328.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8328_0000 k

private theorem core8334 : (catalogue 8334).count=9 ∧ (catalogue 8334).axis=2 ∧
    Numbers.base8334=Block.rawMatrix (catalogue 8334).count (catalogue 8334) := by decide +kernel

private theorem windows8334_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8334) PriceData.ledger8334 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8334) PriceData.ledger8334 9 2 Numbers.base8334
    (core8334).1 (core8334).2.1 (core8334).2.2 96 0 11 IntegerChecks.batch8334_0000 k

theorem numeric8334 (i : Fin PriceData.ledger8334.ticketCount) :
    Supported (catalogue 8334) (PriceData.ledger8334.ticket i).terms
      (PriceData.ledger8334.ticket i).price (PriceData.ledger8334.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8334_0000 k

private theorem core8336 : (catalogue 8336).count=9 ∧ (catalogue 8336).axis=2 ∧
    Numbers.base8336=Block.rawMatrix (catalogue 8336).count (catalogue 8336) := by decide +kernel

private theorem windows8336_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8336) PriceData.ledger8336 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8336) PriceData.ledger8336 9 2 Numbers.base8336
    (core8336).1 (core8336).2.1 (core8336).2.2 96 0 9 IntegerChecks.batch8336_0000 k

theorem numeric8336 (i : Fin PriceData.ledger8336.ticketCount) :
    Supported (catalogue 8336) (PriceData.ledger8336.ticket i).terms
      (PriceData.ledger8336.ticket i).price (PriceData.ledger8336.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8336_0000 k

private theorem core8337 : (catalogue 8337).count=9 ∧ (catalogue 8337).axis=2 ∧
    Numbers.base8337=Block.rawMatrix (catalogue 8337).count (catalogue 8337) := by decide +kernel

private theorem windows8337_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8337) PriceData.ledger8337 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8337) PriceData.ledger8337 9 2 Numbers.base8337
    (core8337).1 (core8337).2.1 (core8337).2.2 96 0 8 IntegerChecks.batch8337_0000 k

theorem numeric8337 (i : Fin PriceData.ledger8337.ticketCount) :
    Supported (catalogue 8337) (PriceData.ledger8337.ticket i).terms
      (PriceData.ledger8337.ticket i).price (PriceData.ledger8337.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8337_0000 k

private theorem core8339 : (catalogue 8339).count=9 ∧ (catalogue 8339).axis=2 ∧
    Numbers.base8339=Block.rawMatrix (catalogue 8339).count (catalogue 8339) := by decide +kernel

private theorem windows8339_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8339) PriceData.ledger8339 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8339) PriceData.ledger8339 9 2 Numbers.base8339
    (core8339).1 (core8339).2.1 (core8339).2.2 96 0 9 IntegerChecks.batch8339_0000 k

theorem numeric8339 (i : Fin PriceData.ledger8339.ticketCount) :
    Supported (catalogue 8339) (PriceData.ledger8339.ticket i).terms
      (PriceData.ledger8339.ticket i).price (PriceData.ledger8339.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8339_0000 k

private theorem core8340 : (catalogue 8340).count=9 ∧ (catalogue 8340).axis=2 ∧
    Numbers.base8340=Block.rawMatrix (catalogue 8340).count (catalogue 8340) := by decide +kernel

private theorem windows8340_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8340) PriceData.ledger8340 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8340) PriceData.ledger8340 9 2 Numbers.base8340
    (core8340).1 (core8340).2.1 (core8340).2.2 96 0 8 IntegerChecks.batch8340_0000 k

theorem numeric8340 (i : Fin PriceData.ledger8340.ticketCount) :
    Supported (catalogue 8340) (PriceData.ledger8340.ticket i).terms
      (PriceData.ledger8340.ticket i).price (PriceData.ledger8340.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8340_0000 k

private theorem core8344 : (catalogue 8344).count=9 ∧ (catalogue 8344).axis=2 ∧
    Numbers.base8344=Block.rawMatrix (catalogue 8344).count (catalogue 8344) := by decide +kernel

private theorem windows8344_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8344) PriceData.ledger8344 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8344) PriceData.ledger8344 9 2 Numbers.base8344
    (core8344).1 (core8344).2.1 (core8344).2.2 96 0 9 IntegerChecks.batch8344_0000 k

theorem numeric8344 (i : Fin PriceData.ledger8344.ticketCount) :
    Supported (catalogue 8344) (PriceData.ledger8344.ticket i).terms
      (PriceData.ledger8344.ticket i).price (PriceData.ledger8344.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8344_0000 k

private theorem core8346 : (catalogue 8346).count=9 ∧ (catalogue 8346).axis=2 ∧
    Numbers.base8346=Block.rawMatrix (catalogue 8346).count (catalogue 8346) := by decide +kernel

private theorem windows8346_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 8346) PriceData.ledger8346 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8346) PriceData.ledger8346 9 2 Numbers.base8346
    (core8346).1 (core8346).2.1 (core8346).2.2 96 0 12 IntegerChecks.batch8346_0000 k

theorem numeric8346 (i : Fin PriceData.ledger8346.ticketCount) :
    Supported (catalogue 8346) (PriceData.ledger8346.ticket i).terms
      (PriceData.ledger8346.ticket i).price (PriceData.ledger8346.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8346_0000 k

private theorem core8349 : (catalogue 8349).count=9 ∧ (catalogue 8349).axis=2 ∧
    Numbers.base8349=Block.rawMatrix (catalogue 8349).count (catalogue 8349) := by decide +kernel

private theorem windows8349_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8349) PriceData.ledger8349 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8349) PriceData.ledger8349 9 2 Numbers.base8349
    (core8349).1 (core8349).2.1 (core8349).2.2 96 0 8 IntegerChecks.batch8349_0000 k

theorem numeric8349 (i : Fin PriceData.ledger8349.ticketCount) :
    Supported (catalogue 8349) (PriceData.ledger8349.ticket i).terms
      (PriceData.ledger8349.ticket i).price (PriceData.ledger8349.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8349_0000 k

end Levine.BookPair.PriceArithmetic
