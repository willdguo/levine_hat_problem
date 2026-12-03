import Levine.BookPairInteger.Part082B00
import Levine.BookPairInteger.Part082B01
import Levine.BookPairInteger.Part082B02
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core8264 : (catalogue 8264).count=11 ∧ (catalogue 8264).axis=2 ∧
    Numbers.base8264=Block.rawMatrix (catalogue 8264).count (catalogue 8264) := by decide +kernel

private theorem windows8264_0000 (k : Fin 26) :
    Arithmetic.window (catalogue 8264) PriceData.ledger8264 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8264) PriceData.ledger8264 11 2 Numbers.base8264
    (core8264).1 (core8264).2.1 (core8264).2.2 96 0 26 IntegerChecks.batch8264_0000 k

theorem numeric8264 (i : Fin PriceData.ledger8264.ticketCount) :
    Supported (catalogue 8264) (PriceData.ledger8264.ticket i).terms
      (PriceData.ledger8264.ticket i).price (PriceData.ledger8264.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 26 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8264_0000 k

private theorem core8265 : (catalogue 8265).count=10 ∧ (catalogue 8265).axis=2 ∧
    Numbers.base8265=Block.rawMatrix (catalogue 8265).count (catalogue 8265) := by decide +kernel

private theorem windows8265_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8265) PriceData.ledger8265 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8265) PriceData.ledger8265 10 2 Numbers.base8265
    (core8265).1 (core8265).2.1 (core8265).2.2 96 0 11 IntegerChecks.batch8265_0000 k

theorem numeric8265 (i : Fin PriceData.ledger8265.ticketCount) :
    Supported (catalogue 8265) (PriceData.ledger8265.ticket i).terms
      (PriceData.ledger8265.ticket i).price (PriceData.ledger8265.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8265_0000 k

private theorem core8266 : (catalogue 8266).count=10 ∧ (catalogue 8266).axis=2 ∧
    Numbers.base8266=Block.rawMatrix (catalogue 8266).count (catalogue 8266) := by decide +kernel

private theorem windows8266_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8266) PriceData.ledger8266 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8266) PriceData.ledger8266 10 2 Numbers.base8266
    (core8266).1 (core8266).2.1 (core8266).2.2 96 0 11 IntegerChecks.batch8266_0000 k

theorem numeric8266 (i : Fin PriceData.ledger8266.ticketCount) :
    Supported (catalogue 8266) (PriceData.ledger8266.ticket i).terms
      (PriceData.ledger8266.ticket i).price (PriceData.ledger8266.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8266_0000 k

private theorem core8268 : (catalogue 8268).count=10 ∧ (catalogue 8268).axis=2 ∧
    Numbers.base8268=Block.rawMatrix (catalogue 8268).count (catalogue 8268) := by decide +kernel

private theorem windows8268_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 8268) PriceData.ledger8268 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8268) PriceData.ledger8268 10 2 Numbers.base8268
    (core8268).1 (core8268).2.1 (core8268).2.2 96 0 12 IntegerChecks.batch8268_0000 k

theorem numeric8268 (i : Fin PriceData.ledger8268.ticketCount) :
    Supported (catalogue 8268) (PriceData.ledger8268.ticket i).terms
      (PriceData.ledger8268.ticket i).price (PriceData.ledger8268.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8268_0000 k

private theorem core8269 : (catalogue 8269).count=10 ∧ (catalogue 8269).axis=2 ∧
    Numbers.base8269=Block.rawMatrix (catalogue 8269).count (catalogue 8269) := by decide +kernel

private theorem windows8269_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8269) PriceData.ledger8269 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8269) PriceData.ledger8269 10 2 Numbers.base8269
    (core8269).1 (core8269).2.1 (core8269).2.2 96 0 11 IntegerChecks.batch8269_0000 k

theorem numeric8269 (i : Fin PriceData.ledger8269.ticketCount) :
    Supported (catalogue 8269) (PriceData.ledger8269.ticket i).terms
      (PriceData.ledger8269.ticket i).price (PriceData.ledger8269.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8269_0000 k

private theorem core8271 : (catalogue 8271).count=10 ∧ (catalogue 8271).axis=2 ∧
    Numbers.base8271=Block.rawMatrix (catalogue 8271).count (catalogue 8271) := by decide +kernel

private theorem windows8271_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 8271) PriceData.ledger8271 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8271) PriceData.ledger8271 10 2 Numbers.base8271
    (core8271).1 (core8271).2.1 (core8271).2.2 96 0 12 IntegerChecks.batch8271_0000 k

theorem numeric8271 (i : Fin PriceData.ledger8271.ticketCount) :
    Supported (catalogue 8271) (PriceData.ledger8271.ticket i).terms
      (PriceData.ledger8271.ticket i).price (PriceData.ledger8271.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8271_0000 k

private theorem core8272 : (catalogue 8272).count=10 ∧ (catalogue 8272).axis=2 ∧
    Numbers.base8272=Block.rawMatrix (catalogue 8272).count (catalogue 8272) := by decide +kernel

private theorem windows8272_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 8272) PriceData.ledger8272 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8272) PriceData.ledger8272 10 2 Numbers.base8272
    (core8272).1 (core8272).2.1 (core8272).2.2 96 0 11 IntegerChecks.batch8272_0000 k

theorem numeric8272 (i : Fin PriceData.ledger8272.ticketCount) :
    Supported (catalogue 8272) (PriceData.ledger8272.ticket i).terms
      (PriceData.ledger8272.ticket i).price (PriceData.ledger8272.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8272_0000 k

private theorem core8273 : (catalogue 8273).count=10 ∧ (catalogue 8273).axis=2 ∧
    Numbers.base8273=Block.rawMatrix (catalogue 8273).count (catalogue 8273) := by decide +kernel

private theorem windows8273_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 8273) PriceData.ledger8273 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8273) PriceData.ledger8273 10 2 Numbers.base8273
    (core8273).1 (core8273).2.1 (core8273).2.2 96 0 13 IntegerChecks.batch8273_0000 k

theorem numeric8273 (i : Fin PriceData.ledger8273.ticketCount) :
    Supported (catalogue 8273) (PriceData.ledger8273.ticket i).terms
      (PriceData.ledger8273.ticket i).price (PriceData.ledger8273.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8273_0000 k

private theorem core8274 : (catalogue 8274).count=9 ∧ (catalogue 8274).axis=2 ∧
    Numbers.base8274=Block.rawMatrix (catalogue 8274).count (catalogue 8274) := by decide +kernel

private theorem windows8274_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 8274) PriceData.ledger8274 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8274) PriceData.ledger8274 9 2 Numbers.base8274
    (core8274).1 (core8274).2.1 (core8274).2.2 96 0 16 IntegerChecks.batch8274_0000 k

theorem numeric8274 (i : Fin PriceData.ledger8274.ticketCount) :
    Supported (catalogue 8274) (PriceData.ledger8274.ticket i).terms
      (PriceData.ledger8274.ticket i).price (PriceData.ledger8274.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8274_0000 k

private theorem core8277 : (catalogue 8277).count=10 ∧ (catalogue 8277).axis=2 ∧
    Numbers.base8277=Block.rawMatrix (catalogue 8277).count (catalogue 8277) := by decide +kernel

private theorem windows8277_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 8277) PriceData.ledger8277 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8277) PriceData.ledger8277 10 2 Numbers.base8277
    (core8277).1 (core8277).2.1 (core8277).2.2 96 0 10 IntegerChecks.batch8277_0000 k

theorem numeric8277 (i : Fin PriceData.ledger8277.ticketCount) :
    Supported (catalogue 8277) (PriceData.ledger8277.ticket i).terms
      (PriceData.ledger8277.ticket i).price (PriceData.ledger8277.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8277_0000 k

private theorem core8280 : (catalogue 8280).count=9 ∧ (catalogue 8280).axis=2 ∧
    Numbers.base8280=Block.rawMatrix (catalogue 8280).count (catalogue 8280) := by decide +kernel

private theorem windows8280_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 8280) PriceData.ledger8280 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8280) PriceData.ledger8280 9 2 Numbers.base8280
    (core8280).1 (core8280).2.1 (core8280).2.2 96 0 14 IntegerChecks.batch8280_0000 k

theorem numeric8280 (i : Fin PriceData.ledger8280.ticketCount) :
    Supported (catalogue 8280) (PriceData.ledger8280.ticket i).terms
      (PriceData.ledger8280.ticket i).price (PriceData.ledger8280.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8280_0000 k

private theorem core8281 : (catalogue 8281).count=9 ∧ (catalogue 8281).axis=2 ∧
    Numbers.base8281=Block.rawMatrix (catalogue 8281).count (catalogue 8281) := by decide +kernel

private theorem windows8281_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8281) PriceData.ledger8281 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8281) PriceData.ledger8281 9 2 Numbers.base8281
    (core8281).1 (core8281).2.1 (core8281).2.2 96 0 9 IntegerChecks.batch8281_0000 k

theorem numeric8281 (i : Fin PriceData.ledger8281.ticketCount) :
    Supported (catalogue 8281) (PriceData.ledger8281.ticket i).terms
      (PriceData.ledger8281.ticket i).price (PriceData.ledger8281.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8281_0000 k

private theorem core8283 : (catalogue 8283).count=9 ∧ (catalogue 8283).axis=2 ∧
    Numbers.base8283=Block.rawMatrix (catalogue 8283).count (catalogue 8283) := by decide +kernel

private theorem windows8283_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8283) PriceData.ledger8283 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8283) PriceData.ledger8283 9 2 Numbers.base8283
    (core8283).1 (core8283).2.1 (core8283).2.2 96 0 8 IntegerChecks.batch8283_0000 k

theorem numeric8283 (i : Fin PriceData.ledger8283.ticketCount) :
    Supported (catalogue 8283) (PriceData.ledger8283.ticket i).terms
      (PriceData.ledger8283.ticket i).price (PriceData.ledger8283.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8283_0000 k

private theorem core8284 : (catalogue 8284).count=9 ∧ (catalogue 8284).axis=2 ∧
    Numbers.base8284=Block.rawMatrix (catalogue 8284).count (catalogue 8284) := by decide +kernel

private theorem windows8284_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8284) PriceData.ledger8284 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8284) PriceData.ledger8284 9 2 Numbers.base8284
    (core8284).1 (core8284).2.1 (core8284).2.2 96 0 9 IntegerChecks.batch8284_0000 k

theorem numeric8284 (i : Fin PriceData.ledger8284.ticketCount) :
    Supported (catalogue 8284) (PriceData.ledger8284.ticket i).terms
      (PriceData.ledger8284.ticket i).price (PriceData.ledger8284.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8284_0000 k

private theorem core8285 : (catalogue 8285).count=9 ∧ (catalogue 8285).axis=2 ∧
    Numbers.base8285=Block.rawMatrix (catalogue 8285).count (catalogue 8285) := by decide +kernel

private theorem windows8285_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8285) PriceData.ledger8285 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8285) PriceData.ledger8285 9 2 Numbers.base8285
    (core8285).1 (core8285).2.1 (core8285).2.2 96 0 8 IntegerChecks.batch8285_0000 k

theorem numeric8285 (i : Fin PriceData.ledger8285.ticketCount) :
    Supported (catalogue 8285) (PriceData.ledger8285.ticket i).terms
      (PriceData.ledger8285.ticket i).price (PriceData.ledger8285.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8285_0000 k

private theorem core8287 : (catalogue 8287).count=9 ∧ (catalogue 8287).axis=2 ∧
    Numbers.base8287=Block.rawMatrix (catalogue 8287).count (catalogue 8287) := by decide +kernel

private theorem windows8287_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8287) PriceData.ledger8287 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8287) PriceData.ledger8287 9 2 Numbers.base8287
    (core8287).1 (core8287).2.1 (core8287).2.2 96 0 8 IntegerChecks.batch8287_0000 k

theorem numeric8287 (i : Fin PriceData.ledger8287.ticketCount) :
    Supported (catalogue 8287) (PriceData.ledger8287.ticket i).terms
      (PriceData.ledger8287.ticket i).price (PriceData.ledger8287.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8287_0000 k

end Levine.BookPair.PriceArithmetic
