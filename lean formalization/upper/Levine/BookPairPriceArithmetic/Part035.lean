import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part035B00
import Levine.BookPairInteger.Part035B01
import Levine.BookPairInteger.Part035B02
import Levine.BookPairInteger.Part035B03
import Levine.BookPairMachineSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0321 : (catalogue 321).count=10 ∧ (catalogue 321).axis=0 ∧
    Numbers.base0321=Block.rawMatrix (catalogue 321).count (catalogue 321) := by decide +kernel

private theorem windows0321_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 321) PriceData.ledger0321 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 321) PriceData.ledger0321 10 0 Numbers.base0321
    (core0321).1 (core0321).2.1 (core0321).2.2 96 0 10 IntegerChecks.batch0321_0000 k

theorem numeric0321 (i : Fin PriceData.ledger0321.ticketCount) :
    Supported (catalogue 321) (PriceData.ledger0321.ticket i).terms
      (PriceData.ledger0321.ticket i).price (PriceData.ledger0321.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0321_0000 k

private theorem core0323 : (catalogue 323).count=10 ∧ (catalogue 323).axis=0 ∧
    Numbers.base0323=Block.rawMatrix (catalogue 323).count (catalogue 323) := by decide +kernel

private theorem windows0323_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 323) PriceData.ledger0323 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 323) PriceData.ledger0323 10 0 Numbers.base0323
    (core0323).1 (core0323).2.1 (core0323).2.2 96 0 10 IntegerChecks.batch0323_0000 k

theorem numeric0323 (i : Fin PriceData.ledger0323.ticketCount) :
    Supported (catalogue 323) (PriceData.ledger0323.ticket i).terms
      (PriceData.ledger0323.ticket i).price (PriceData.ledger0323.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0323_0000 k

private theorem core0324 : (catalogue 324).count=10 ∧ (catalogue 324).axis=0 ∧
    Numbers.base0324=Block.rawMatrix (catalogue 324).count (catalogue 324) := by decide +kernel

private theorem windows0324_0000 (k : Fin 28) :
    Arithmetic.window (catalogue 324) PriceData.ledger0324 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 324) PriceData.ledger0324 10 0 Numbers.base0324
    (core0324).1 (core0324).2.1 (core0324).2.2 96 0 28 IntegerChecks.batch0324_0000 k

theorem numeric0324 (i : Fin PriceData.ledger0324.ticketCount) :
    Supported (catalogue 324) (PriceData.ledger0324.ticket i).terms
      (PriceData.ledger0324.ticket i).price (PriceData.ledger0324.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 28 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0324_0000 k

private theorem core0325 : (catalogue 325).count=10 ∧ (catalogue 325).axis=0 ∧
    Numbers.base0325=Block.rawMatrix (catalogue 325).count (catalogue 325) := by decide +kernel

private theorem windows0325_0000 (k : Fin 32) :
    Arithmetic.window (catalogue 325) PriceData.ledger0325 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 325) PriceData.ledger0325 10 0 Numbers.base0325
    (core0325).1 (core0325).2.1 (core0325).2.2 96 0 32 IntegerChecks.batch0325_0000 k

theorem numeric0325 (i : Fin PriceData.ledger0325.ticketCount) :
    Supported (catalogue 325) (PriceData.ledger0325.ticket i).terms
      (PriceData.ledger0325.ticket i).price (PriceData.ledger0325.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 32 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0325_0000 k

private theorem core0326 : (catalogue 326).count=11 ∧ (catalogue 326).axis=0 ∧
    Numbers.base0326=Block.rawMatrix (catalogue 326).count (catalogue 326) := by decide +kernel

private theorem windows0326_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 326) PriceData.ledger0326 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 326) PriceData.ledger0326 11 0 Numbers.base0326
    (core0326).1 (core0326).2.1 (core0326).2.2 96 0 12 IntegerChecks.batch0326_0000 k

theorem numeric0326 (i : Fin PriceData.ledger0326.ticketCount) :
    Supported (catalogue 326) (PriceData.ledger0326.ticket i).terms
      (PriceData.ledger0326.ticket i).price (PriceData.ledger0326.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0326_0000 k

private theorem core0327 : (catalogue 327).count=11 ∧ (catalogue 327).axis=0 ∧
    Numbers.base0327=Block.rawMatrix (catalogue 327).count (catalogue 327) := by decide +kernel

private theorem windows0327_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 327) PriceData.ledger0327 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 327) PriceData.ledger0327 11 0 Numbers.base0327
    (core0327).1 (core0327).2.1 (core0327).2.2 96 0 12 IntegerChecks.batch0327_0000 k

theorem numeric0327 (i : Fin PriceData.ledger0327.ticketCount) :
    Supported (catalogue 327) (PriceData.ledger0327.ticket i).terms
      (PriceData.ledger0327.ticket i).price (PriceData.ledger0327.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0327_0000 k

private theorem core0329 : (catalogue 329).count=11 ∧ (catalogue 329).axis=0 ∧
    Numbers.base0329=Block.rawMatrix (catalogue 329).count (catalogue 329) := by decide +kernel

private theorem windows0329_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 329) PriceData.ledger0329 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 329) PriceData.ledger0329 11 0 Numbers.base0329
    (core0329).1 (core0329).2.1 (core0329).2.2 96 0 12 IntegerChecks.batch0329_0000 k

theorem numeric0329 (i : Fin PriceData.ledger0329.ticketCount) :
    Supported (catalogue 329) (PriceData.ledger0329.ticket i).terms
      (PriceData.ledger0329.ticket i).price (PriceData.ledger0329.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0329_0000 k

private theorem core0333 : (catalogue 333).count=10 ∧ (catalogue 333).axis=0 ∧
    Numbers.base0333=Block.rawMatrix (catalogue 333).count (catalogue 333) := by decide +kernel

private theorem windows0333_0000 (k : Fin 21) :
    Arithmetic.window (catalogue 333) PriceData.ledger0333 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 333) PriceData.ledger0333 10 0 Numbers.base0333
    (core0333).1 (core0333).2.1 (core0333).2.2 96 0 21 IntegerChecks.batch0333_0000 k

theorem numeric0333 (i : Fin PriceData.ledger0333.ticketCount) :
    Supported (catalogue 333) (PriceData.ledger0333.ticket i).terms
      (PriceData.ledger0333.ticket i).price (PriceData.ledger0333.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 21 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0333_0000 k

private theorem core0334 : (catalogue 334).count=11 ∧ (catalogue 334).axis=0 ∧
    Numbers.base0334=Block.rawMatrix (catalogue 334).count (catalogue 334) := by decide +kernel

private theorem windows0334_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 334) PriceData.ledger0334 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 334) PriceData.ledger0334 11 0 Numbers.base0334
    (core0334).1 (core0334).2.1 (core0334).2.2 96 0 12 IntegerChecks.batch0334_0000 k

theorem numeric0334 (i : Fin PriceData.ledger0334.ticketCount) :
    Supported (catalogue 334) (PriceData.ledger0334.ticket i).terms
      (PriceData.ledger0334.ticket i).price (PriceData.ledger0334.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0334_0000 k

private theorem core0336 : (catalogue 336).count=10 ∧ (catalogue 336).axis=0 ∧
    Numbers.base0336=Block.rawMatrix (catalogue 336).count (catalogue 336) := by decide +kernel

private theorem windows0336_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 336) PriceData.ledger0336 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 336) PriceData.ledger0336 10 0 Numbers.base0336
    (core0336).1 (core0336).2.1 (core0336).2.2 96 0 10 IntegerChecks.batch0336_0000 k

theorem numeric0336 (i : Fin PriceData.ledger0336.ticketCount) :
    Supported (catalogue 336) (PriceData.ledger0336.ticket i).terms
      (PriceData.ledger0336.ticket i).price (PriceData.ledger0336.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0336_0000 k

private theorem core0343 : (catalogue 343).count=10 ∧ (catalogue 343).axis=0 ∧
    Numbers.base0343=Block.rawMatrix (catalogue 343).count (catalogue 343) := by decide +kernel

private theorem windows0343_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 343) PriceData.ledger0343 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 343) PriceData.ledger0343 10 0 Numbers.base0343
    (core0343).1 (core0343).2.1 (core0343).2.2 96 0 10 IntegerChecks.batch0343_0000 k

theorem numeric0343 (i : Fin PriceData.ledger0343.ticketCount) :
    Supported (catalogue 343) (PriceData.ledger0343.ticket i).terms
      (PriceData.ledger0343.ticket i).price (PriceData.ledger0343.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0343_0000 k

private theorem core0345 : (catalogue 345).count=10 ∧ (catalogue 345).axis=0 ∧
    Numbers.base0345=Block.rawMatrix (catalogue 345).count (catalogue 345) := by decide +kernel

private theorem windows0345_0000 (k : Fin 18) :
    Arithmetic.window (catalogue 345) PriceData.ledger0345 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 345) PriceData.ledger0345 10 0 Numbers.base0345
    (core0345).1 (core0345).2.1 (core0345).2.2 96 0 18 IntegerChecks.batch0345_0000 k

theorem numeric0345 (i : Fin PriceData.ledger0345.ticketCount) :
    Supported (catalogue 345) (PriceData.ledger0345.ticket i).terms
      (PriceData.ledger0345.ticket i).price (PriceData.ledger0345.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 18 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0345_0000 k

private theorem core0352 : (catalogue 352).count=10 ∧ (catalogue 352).axis=0 ∧
    Numbers.base0352=Block.rawMatrix (catalogue 352).count (catalogue 352) := by decide +kernel

private theorem windows0352_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 352) PriceData.ledger0352 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 352) PriceData.ledger0352 10 0 Numbers.base0352
    (core0352).1 (core0352).2.1 (core0352).2.2 96 0 10 IntegerChecks.batch0352_0000 k

theorem numeric0352 (i : Fin PriceData.ledger0352.ticketCount) :
    Supported (catalogue 352) (PriceData.ledger0352.ticket i).terms
      (PriceData.ledger0352.ticket i).price (PriceData.ledger0352.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0352_0000 k

private theorem core0353 : (catalogue 353).count=10 ∧ (catalogue 353).axis=0 ∧
    Numbers.base0353=Block.rawMatrix (catalogue 353).count (catalogue 353) := by decide +kernel

private theorem windows0353_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 353) PriceData.ledger0353 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 353) PriceData.ledger0353 10 0 Numbers.base0353
    (core0353).1 (core0353).2.1 (core0353).2.2 96 0 16 IntegerChecks.batch0353_0000 k

theorem numeric0353 (i : Fin PriceData.ledger0353.ticketCount) :
    Supported (catalogue 353) (PriceData.ledger0353.ticket i).terms
      (PriceData.ledger0353.ticket i).price (PriceData.ledger0353.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0353_0000 k

private theorem core0355 : (catalogue 355).count=11 ∧ (catalogue 355).axis=0 ∧
    Numbers.base0355=Block.rawMatrix (catalogue 355).count (catalogue 355) := by decide +kernel

private theorem windows0355_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 355) PriceData.ledger0355 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 355) PriceData.ledger0355 11 0 Numbers.base0355
    (core0355).1 (core0355).2.1 (core0355).2.2 96 0 12 IntegerChecks.batch0355_0000 k

theorem numeric0355 (i : Fin PriceData.ledger0355.ticketCount) :
    Supported (catalogue 355) (PriceData.ledger0355.ticket i).terms
      (PriceData.ledger0355.ticket i).price (PriceData.ledger0355.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0355_0000 k

private theorem core0356 : (catalogue 356).count=11 ∧ (catalogue 356).axis=0 ∧
    Numbers.base0356=Block.rawMatrix (catalogue 356).count (catalogue 356) := by decide +kernel

private theorem windows0356_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 356) PriceData.ledger0356 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 356) PriceData.ledger0356 11 0 Numbers.base0356
    (core0356).1 (core0356).2.1 (core0356).2.2 96 0 12 IntegerChecks.batch0356_0000 k

theorem numeric0356 (i : Fin PriceData.ledger0356.ticketCount) :
    Supported (catalogue 356) (PriceData.ledger0356.ticket i).terms
      (PriceData.ledger0356.ticket i).price (PriceData.ledger0356.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0356_0000 k

end Levine.BookPair.PriceArithmetic
