import Levine.BookPairInteger.Part054B00
import Levine.BookPairInteger.Part054B01
import Levine.BookPairInteger.Part054B02
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core2234 : (catalogue 2234).count=10 ∧ (catalogue 2234).axis=0 ∧
    Numbers.base2234=Block.rawMatrix (catalogue 2234).count (catalogue 2234) := by decide +kernel

private theorem windows2234_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2234) PriceData.ledger2234 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2234) PriceData.ledger2234 10 0 Numbers.base2234
    (core2234).1 (core2234).2.1 (core2234).2.2 96 0 11 IntegerChecks.batch2234_0000 k

theorem numeric2234 (i : Fin PriceData.ledger2234.ticketCount) :
    Supported (catalogue 2234) (PriceData.ledger2234.ticket i).terms
      (PriceData.ledger2234.ticket i).price (PriceData.ledger2234.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2234_0000 k

private theorem core2235 : (catalogue 2235).count=10 ∧ (catalogue 2235).axis=0 ∧
    Numbers.base2235=Block.rawMatrix (catalogue 2235).count (catalogue 2235) := by decide +kernel

private theorem windows2235_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2235) PriceData.ledger2235 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2235) PriceData.ledger2235 10 0 Numbers.base2235
    (core2235).1 (core2235).2.1 (core2235).2.2 96 0 11 IntegerChecks.batch2235_0000 k

theorem numeric2235 (i : Fin PriceData.ledger2235.ticketCount) :
    Supported (catalogue 2235) (PriceData.ledger2235.ticket i).terms
      (PriceData.ledger2235.ticket i).price (PriceData.ledger2235.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2235_0000 k

private theorem core2307 : (catalogue 2307).count=10 ∧ (catalogue 2307).axis=0 ∧
    Numbers.base2307=Block.rawMatrix (catalogue 2307).count (catalogue 2307) := by decide +kernel

private theorem windows2307_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2307) PriceData.ledger2307 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2307) PriceData.ledger2307 10 0 Numbers.base2307
    (core2307).1 (core2307).2.1 (core2307).2.2 96 0 11 IntegerChecks.batch2307_0000 k

theorem numeric2307 (i : Fin PriceData.ledger2307.ticketCount) :
    Supported (catalogue 2307) (PriceData.ledger2307.ticket i).terms
      (PriceData.ledger2307.ticket i).price (PriceData.ledger2307.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2307_0000 k

private theorem core2308 : (catalogue 2308).count=10 ∧ (catalogue 2308).axis=0 ∧
    Numbers.base2308=Block.rawMatrix (catalogue 2308).count (catalogue 2308) := by decide +kernel

private theorem windows2308_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2308) PriceData.ledger2308 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2308) PriceData.ledger2308 10 0 Numbers.base2308
    (core2308).1 (core2308).2.1 (core2308).2.2 96 0 11 IntegerChecks.batch2308_0000 k

theorem numeric2308 (i : Fin PriceData.ledger2308.ticketCount) :
    Supported (catalogue 2308) (PriceData.ledger2308.ticket i).terms
      (PriceData.ledger2308.ticket i).price (PriceData.ledger2308.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2308_0000 k

private theorem core2348 : (catalogue 2348).count=10 ∧ (catalogue 2348).axis=0 ∧
    Numbers.base2348=Block.rawMatrix (catalogue 2348).count (catalogue 2348) := by decide +kernel

private theorem windows2348_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2348) PriceData.ledger2348 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2348) PriceData.ledger2348 10 0 Numbers.base2348
    (core2348).1 (core2348).2.1 (core2348).2.2 96 0 11 IntegerChecks.batch2348_0000 k

theorem numeric2348 (i : Fin PriceData.ledger2348.ticketCount) :
    Supported (catalogue 2348) (PriceData.ledger2348.ticket i).terms
      (PriceData.ledger2348.ticket i).price (PriceData.ledger2348.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2348_0000 k

private theorem core2349 : (catalogue 2349).count=10 ∧ (catalogue 2349).axis=0 ∧
    Numbers.base2349=Block.rawMatrix (catalogue 2349).count (catalogue 2349) := by decide +kernel

private theorem windows2349_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2349) PriceData.ledger2349 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2349) PriceData.ledger2349 10 0 Numbers.base2349
    (core2349).1 (core2349).2.1 (core2349).2.2 96 0 11 IntegerChecks.batch2349_0000 k

theorem numeric2349 (i : Fin PriceData.ledger2349.ticketCount) :
    Supported (catalogue 2349) (PriceData.ledger2349.ticket i).terms
      (PriceData.ledger2349.ticket i).price (PriceData.ledger2349.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2349_0000 k

private theorem core2361 : (catalogue 2361).count=10 ∧ (catalogue 2361).axis=0 ∧
    Numbers.base2361=Block.rawMatrix (catalogue 2361).count (catalogue 2361) := by decide +kernel

private theorem windows2361_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2361) PriceData.ledger2361 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2361) PriceData.ledger2361 10 0 Numbers.base2361
    (core2361).1 (core2361).2.1 (core2361).2.2 96 0 11 IntegerChecks.batch2361_0000 k

theorem numeric2361 (i : Fin PriceData.ledger2361.ticketCount) :
    Supported (catalogue 2361) (PriceData.ledger2361.ticket i).terms
      (PriceData.ledger2361.ticket i).price (PriceData.ledger2361.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2361_0000 k

private theorem core2362 : (catalogue 2362).count=10 ∧ (catalogue 2362).axis=0 ∧
    Numbers.base2362=Block.rawMatrix (catalogue 2362).count (catalogue 2362) := by decide +kernel

private theorem windows2362_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2362) PriceData.ledger2362 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2362) PriceData.ledger2362 10 0 Numbers.base2362
    (core2362).1 (core2362).2.1 (core2362).2.2 96 0 11 IntegerChecks.batch2362_0000 k

theorem numeric2362 (i : Fin PriceData.ledger2362.ticketCount) :
    Supported (catalogue 2362) (PriceData.ledger2362.ticket i).terms
      (PriceData.ledger2362.ticket i).price (PriceData.ledger2362.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2362_0000 k

private theorem core2363 : (catalogue 2363).count=10 ∧ (catalogue 2363).axis=0 ∧
    Numbers.base2363=Block.rawMatrix (catalogue 2363).count (catalogue 2363) := by decide +kernel

private theorem windows2363_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2363) PriceData.ledger2363 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2363) PriceData.ledger2363 10 0 Numbers.base2363
    (core2363).1 (core2363).2.1 (core2363).2.2 96 0 11 IntegerChecks.batch2363_0000 k

theorem numeric2363 (i : Fin PriceData.ledger2363.ticketCount) :
    Supported (catalogue 2363) (PriceData.ledger2363.ticket i).terms
      (PriceData.ledger2363.ticket i).price (PriceData.ledger2363.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2363_0000 k

private theorem core2364 : (catalogue 2364).count=10 ∧ (catalogue 2364).axis=0 ∧
    Numbers.base2364=Block.rawMatrix (catalogue 2364).count (catalogue 2364) := by decide +kernel

private theorem windows2364_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2364) PriceData.ledger2364 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2364) PriceData.ledger2364 10 0 Numbers.base2364
    (core2364).1 (core2364).2.1 (core2364).2.2 96 0 11 IntegerChecks.batch2364_0000 k

theorem numeric2364 (i : Fin PriceData.ledger2364.ticketCount) :
    Supported (catalogue 2364) (PriceData.ledger2364.ticket i).terms
      (PriceData.ledger2364.ticket i).price (PriceData.ledger2364.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2364_0000 k

private theorem core2367 : (catalogue 2367).count=10 ∧ (catalogue 2367).axis=0 ∧
    Numbers.base2367=Block.rawMatrix (catalogue 2367).count (catalogue 2367) := by decide +kernel

private theorem windows2367_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2367) PriceData.ledger2367 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2367) PriceData.ledger2367 10 0 Numbers.base2367
    (core2367).1 (core2367).2.1 (core2367).2.2 96 0 11 IntegerChecks.batch2367_0000 k

theorem numeric2367 (i : Fin PriceData.ledger2367.ticketCount) :
    Supported (catalogue 2367) (PriceData.ledger2367.ticket i).terms
      (PriceData.ledger2367.ticket i).price (PriceData.ledger2367.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2367_0000 k

private theorem core2368 : (catalogue 2368).count=10 ∧ (catalogue 2368).axis=0 ∧
    Numbers.base2368=Block.rawMatrix (catalogue 2368).count (catalogue 2368) := by decide +kernel

private theorem windows2368_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 2368) PriceData.ledger2368 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2368) PriceData.ledger2368 10 0 Numbers.base2368
    (core2368).1 (core2368).2.1 (core2368).2.2 96 0 13 IntegerChecks.batch2368_0000 k

theorem numeric2368 (i : Fin PriceData.ledger2368.ticketCount) :
    Supported (catalogue 2368) (PriceData.ledger2368.ticket i).terms
      (PriceData.ledger2368.ticket i).price (PriceData.ledger2368.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2368_0000 k

private theorem core2385 : (catalogue 2385).count=10 ∧ (catalogue 2385).axis=0 ∧
    Numbers.base2385=Block.rawMatrix (catalogue 2385).count (catalogue 2385) := by decide +kernel

private theorem windows2385_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 2385) PriceData.ledger2385 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2385) PriceData.ledger2385 10 0 Numbers.base2385
    (core2385).1 (core2385).2.1 (core2385).2.2 96 0 11 IntegerChecks.batch2385_0000 k

theorem numeric2385 (i : Fin PriceData.ledger2385.ticketCount) :
    Supported (catalogue 2385) (PriceData.ledger2385.ticket i).terms
      (PriceData.ledger2385.ticket i).price (PriceData.ledger2385.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2385_0000 k

private theorem core2408 : (catalogue 2408).count=10 ∧ (catalogue 2408).axis=0 ∧
    Numbers.base2408=Block.rawMatrix (catalogue 2408).count (catalogue 2408) := by decide +kernel

private theorem windows2408_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 2408) PriceData.ledger2408 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2408) PriceData.ledger2408 10 0 Numbers.base2408
    (core2408).1 (core2408).2.1 (core2408).2.2 96 0 15 IntegerChecks.batch2408_0000 k

theorem numeric2408 (i : Fin PriceData.ledger2408.ticketCount) :
    Supported (catalogue 2408) (PriceData.ledger2408.ticket i).terms
      (PriceData.ledger2408.ticket i).price (PriceData.ledger2408.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2408_0000 k

private theorem core2434 : (catalogue 2434).count=11 ∧ (catalogue 2434).axis=0 ∧
    Numbers.base2434=Block.rawMatrix (catalogue 2434).count (catalogue 2434) := by decide +kernel

private theorem windows2434_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 2434) PriceData.ledger2434 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2434) PriceData.ledger2434 11 0 Numbers.base2434
    (core2434).1 (core2434).2.1 (core2434).2.2 96 0 12 IntegerChecks.batch2434_0000 k

theorem numeric2434 (i : Fin PriceData.ledger2434.ticketCount) :
    Supported (catalogue 2434) (PriceData.ledger2434.ticket i).terms
      (PriceData.ledger2434.ticket i).price (PriceData.ledger2434.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2434_0000 k

private theorem core2454 : (catalogue 2454).count=10 ∧ (catalogue 2454).axis=0 ∧
    Numbers.base2454=Block.rawMatrix (catalogue 2454).count (catalogue 2454) := by decide +kernel

private theorem windows2454_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 2454) PriceData.ledger2454 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 2454) PriceData.ledger2454 10 0 Numbers.base2454
    (core2454).1 (core2454).2.1 (core2454).2.2 96 0 10 IntegerChecks.batch2454_0000 k

theorem numeric2454 (i : Fin PriceData.ledger2454.ticketCount) :
    Supported (catalogue 2454) (PriceData.ledger2454.ticket i).terms
      (PriceData.ledger2454.ticket i).price (PriceData.ledger2454.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows2454_0000 k

end Levine.BookPair.PriceArithmetic
