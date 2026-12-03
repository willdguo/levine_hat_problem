import Levine.BookPairInteger.Part083B00
import Levine.BookPairInteger.Part083B01
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core8290 : (catalogue 8290).count=9 ∧ (catalogue 8290).axis=2 ∧
    Numbers.base8290=Block.rawMatrix (catalogue 8290).count (catalogue 8290) := by decide +kernel

private theorem windows8290_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8290) PriceData.ledger8290 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8290) PriceData.ledger8290 9 2 Numbers.base8290
    (core8290).1 (core8290).2.1 (core8290).2.2 96 0 9 IntegerChecks.batch8290_0000 k

theorem numeric8290 (i : Fin PriceData.ledger8290.ticketCount) :
    Supported (catalogue 8290) (PriceData.ledger8290.ticket i).terms
      (PriceData.ledger8290.ticket i).price (PriceData.ledger8290.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8290_0000 k

private theorem core8291 : (catalogue 8291).count=9 ∧ (catalogue 8291).axis=2 ∧
    Numbers.base8291=Block.rawMatrix (catalogue 8291).count (catalogue 8291) := by decide +kernel

private theorem windows8291_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8291) PriceData.ledger8291 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8291) PriceData.ledger8291 9 2 Numbers.base8291
    (core8291).1 (core8291).2.1 (core8291).2.2 96 0 9 IntegerChecks.batch8291_0000 k

theorem numeric8291 (i : Fin PriceData.ledger8291.ticketCount) :
    Supported (catalogue 8291) (PriceData.ledger8291.ticket i).terms
      (PriceData.ledger8291.ticket i).price (PriceData.ledger8291.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8291_0000 k

private theorem core8292 : (catalogue 8292).count=9 ∧ (catalogue 8292).axis=2 ∧
    Numbers.base8292=Block.rawMatrix (catalogue 8292).count (catalogue 8292) := by decide +kernel

private theorem windows8292_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8292) PriceData.ledger8292 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8292) PriceData.ledger8292 9 2 Numbers.base8292
    (core8292).1 (core8292).2.1 (core8292).2.2 96 0 9 IntegerChecks.batch8292_0000 k

theorem numeric8292 (i : Fin PriceData.ledger8292.ticketCount) :
    Supported (catalogue 8292) (PriceData.ledger8292.ticket i).terms
      (PriceData.ledger8292.ticket i).price (PriceData.ledger8292.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8292_0000 k

private theorem core8293 : (catalogue 8293).count=9 ∧ (catalogue 8293).axis=2 ∧
    Numbers.base8293=Block.rawMatrix (catalogue 8293).count (catalogue 8293) := by decide +kernel

private theorem windows8293_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8293) PriceData.ledger8293 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8293) PriceData.ledger8293 9 2 Numbers.base8293
    (core8293).1 (core8293).2.1 (core8293).2.2 96 0 9 IntegerChecks.batch8293_0000 k

theorem numeric8293 (i : Fin PriceData.ledger8293.ticketCount) :
    Supported (catalogue 8293) (PriceData.ledger8293.ticket i).terms
      (PriceData.ledger8293.ticket i).price (PriceData.ledger8293.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8293_0000 k

private theorem core8296 : (catalogue 8296).count=9 ∧ (catalogue 8296).axis=2 ∧
    Numbers.base8296=Block.rawMatrix (catalogue 8296).count (catalogue 8296) := by decide +kernel

private theorem windows8296_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8296) PriceData.ledger8296 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8296) PriceData.ledger8296 9 2 Numbers.base8296
    (core8296).1 (core8296).2.1 (core8296).2.2 96 0 8 IntegerChecks.batch8296_0000 k

theorem numeric8296 (i : Fin PriceData.ledger8296.ticketCount) :
    Supported (catalogue 8296) (PriceData.ledger8296.ticket i).terms
      (PriceData.ledger8296.ticket i).price (PriceData.ledger8296.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8296_0000 k

private theorem core8297 : (catalogue 8297).count=9 ∧ (catalogue 8297).axis=2 ∧
    Numbers.base8297=Block.rawMatrix (catalogue 8297).count (catalogue 8297) := by decide +kernel

private theorem windows8297_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8297) PriceData.ledger8297 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8297) PriceData.ledger8297 9 2 Numbers.base8297
    (core8297).1 (core8297).2.1 (core8297).2.2 96 0 9 IntegerChecks.batch8297_0000 k

theorem numeric8297 (i : Fin PriceData.ledger8297.ticketCount) :
    Supported (catalogue 8297) (PriceData.ledger8297.ticket i).terms
      (PriceData.ledger8297.ticket i).price (PriceData.ledger8297.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8297_0000 k

private theorem core8298 : (catalogue 8298).count=9 ∧ (catalogue 8298).axis=2 ∧
    Numbers.base8298=Block.rawMatrix (catalogue 8298).count (catalogue 8298) := by decide +kernel

private theorem windows8298_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8298) PriceData.ledger8298 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8298) PriceData.ledger8298 9 2 Numbers.base8298
    (core8298).1 (core8298).2.1 (core8298).2.2 96 0 8 IntegerChecks.batch8298_0000 k

theorem numeric8298 (i : Fin PriceData.ledger8298.ticketCount) :
    Supported (catalogue 8298) (PriceData.ledger8298.ticket i).terms
      (PriceData.ledger8298.ticket i).price (PriceData.ledger8298.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8298_0000 k

private theorem core8300 : (catalogue 8300).count=9 ∧ (catalogue 8300).axis=2 ∧
    Numbers.base8300=Block.rawMatrix (catalogue 8300).count (catalogue 8300) := by decide +kernel

private theorem windows8300_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8300) PriceData.ledger8300 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8300) PriceData.ledger8300 9 2 Numbers.base8300
    (core8300).1 (core8300).2.1 (core8300).2.2 96 0 8 IntegerChecks.batch8300_0000 k

theorem numeric8300 (i : Fin PriceData.ledger8300.ticketCount) :
    Supported (catalogue 8300) (PriceData.ledger8300.ticket i).terms
      (PriceData.ledger8300.ticket i).price (PriceData.ledger8300.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8300_0000 k

private theorem core8304 : (catalogue 8304).count=9 ∧ (catalogue 8304).axis=2 ∧
    Numbers.base8304=Block.rawMatrix (catalogue 8304).count (catalogue 8304) := by decide +kernel

private theorem windows8304_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8304) PriceData.ledger8304 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8304) PriceData.ledger8304 9 2 Numbers.base8304
    (core8304).1 (core8304).2.1 (core8304).2.2 96 0 9 IntegerChecks.batch8304_0000 k

theorem numeric8304 (i : Fin PriceData.ledger8304.ticketCount) :
    Supported (catalogue 8304) (PriceData.ledger8304.ticket i).terms
      (PriceData.ledger8304.ticket i).price (PriceData.ledger8304.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8304_0000 k

private theorem core8305 : (catalogue 8305).count=9 ∧ (catalogue 8305).axis=2 ∧
    Numbers.base8305=Block.rawMatrix (catalogue 8305).count (catalogue 8305) := by decide +kernel

private theorem windows8305_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 8305) PriceData.ledger8305 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8305) PriceData.ledger8305 9 2 Numbers.base8305
    (core8305).1 (core8305).2.1 (core8305).2.2 96 0 13 IntegerChecks.batch8305_0000 k

theorem numeric8305 (i : Fin PriceData.ledger8305.ticketCount) :
    Supported (catalogue 8305) (PriceData.ledger8305.ticket i).terms
      (PriceData.ledger8305.ticket i).price (PriceData.ledger8305.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8305_0000 k

private theorem core8306 : (catalogue 8306).count=9 ∧ (catalogue 8306).axis=2 ∧
    Numbers.base8306=Block.rawMatrix (catalogue 8306).count (catalogue 8306) := by decide +kernel

private theorem windows8306_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 8306) PriceData.ledger8306 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8306) PriceData.ledger8306 9 2 Numbers.base8306
    (core8306).1 (core8306).2.1 (core8306).2.2 96 0 8 IntegerChecks.batch8306_0000 k

theorem numeric8306 (i : Fin PriceData.ledger8306.ticketCount) :
    Supported (catalogue 8306) (PriceData.ledger8306.ticket i).terms
      (PriceData.ledger8306.ticket i).price (PriceData.ledger8306.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8306_0000 k

private theorem core8308 : (catalogue 8308).count=9 ∧ (catalogue 8308).axis=2 ∧
    Numbers.base8308=Block.rawMatrix (catalogue 8308).count (catalogue 8308) := by decide +kernel

private theorem windows8308_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8308) PriceData.ledger8308 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8308) PriceData.ledger8308 9 2 Numbers.base8308
    (core8308).1 (core8308).2.1 (core8308).2.2 96 0 9 IntegerChecks.batch8308_0000 k

theorem numeric8308 (i : Fin PriceData.ledger8308.ticketCount) :
    Supported (catalogue 8308) (PriceData.ledger8308.ticket i).terms
      (PriceData.ledger8308.ticket i).price (PriceData.ledger8308.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8308_0000 k

private theorem core8309 : (catalogue 8309).count=9 ∧ (catalogue 8309).axis=2 ∧
    Numbers.base8309=Block.rawMatrix (catalogue 8309).count (catalogue 8309) := by decide +kernel

private theorem windows8309_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8309) PriceData.ledger8309 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8309) PriceData.ledger8309 9 2 Numbers.base8309
    (core8309).1 (core8309).2.1 (core8309).2.2 96 0 9 IntegerChecks.batch8309_0000 k

theorem numeric8309 (i : Fin PriceData.ledger8309.ticketCount) :
    Supported (catalogue 8309) (PriceData.ledger8309.ticket i).terms
      (PriceData.ledger8309.ticket i).price (PriceData.ledger8309.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8309_0000 k

private theorem core8311 : (catalogue 8311).count=9 ∧ (catalogue 8311).axis=2 ∧
    Numbers.base8311=Block.rawMatrix (catalogue 8311).count (catalogue 8311) := by decide +kernel

private theorem windows8311_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8311) PriceData.ledger8311 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8311) PriceData.ledger8311 9 2 Numbers.base8311
    (core8311).1 (core8311).2.1 (core8311).2.2 96 0 9 IntegerChecks.batch8311_0000 k

theorem numeric8311 (i : Fin PriceData.ledger8311.ticketCount) :
    Supported (catalogue 8311) (PriceData.ledger8311.ticket i).terms
      (PriceData.ledger8311.ticket i).price (PriceData.ledger8311.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8311_0000 k

private theorem core8315 : (catalogue 8315).count=9 ∧ (catalogue 8315).axis=2 ∧
    Numbers.base8315=Block.rawMatrix (catalogue 8315).count (catalogue 8315) := by decide +kernel

private theorem windows8315_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8315) PriceData.ledger8315 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8315) PriceData.ledger8315 9 2 Numbers.base8315
    (core8315).1 (core8315).2.1 (core8315).2.2 96 0 9 IntegerChecks.batch8315_0000 k

theorem numeric8315 (i : Fin PriceData.ledger8315.ticketCount) :
    Supported (catalogue 8315) (PriceData.ledger8315.ticket i).terms
      (PriceData.ledger8315.ticket i).price (PriceData.ledger8315.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8315_0000 k

private theorem core8318 : (catalogue 8318).count=9 ∧ (catalogue 8318).axis=2 ∧
    Numbers.base8318=Block.rawMatrix (catalogue 8318).count (catalogue 8318) := by decide +kernel

private theorem windows8318_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 8318) PriceData.ledger8318 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 8318) PriceData.ledger8318 9 2 Numbers.base8318
    (core8318).1 (core8318).2.1 (core8318).2.2 96 0 9 IntegerChecks.batch8318_0000 k

theorem numeric8318 (i : Fin PriceData.ledger8318.ticketCount) :
    Supported (catalogue 8318) (PriceData.ledger8318.ticket i).terms
      (PriceData.ledger8318.ticket i).price (PriceData.ledger8318.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows8318_0000 k

end Levine.BookPair.PriceArithmetic
