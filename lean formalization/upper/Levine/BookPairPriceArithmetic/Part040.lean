import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part036B00
import Levine.BookPairInteger.Part036B01
import Levine.BookPairInteger.Part036B02
import Levine.BookPairInteger.Part036B03
import Levine.BookPairInteger.Part037B00
import Levine.BookPairInteger.Part037B01
import Levine.BookPairInteger.Part037B02
import Levine.BookPairInteger.Part037B03
import Levine.BookPairInteger.Part038B00
import Levine.BookPairInteger.Part038B01
import Levine.BookPairInteger.Part038B02
import Levine.BookPairInteger.Part038B03
import Levine.BookPairInteger.Part039B00
import Levine.BookPairInteger.Part039B01
import Levine.BookPairInteger.Part039B02
import Levine.BookPairInteger.Part039B03
import Levine.BookPairInteger.Part039B04
import Levine.BookPairInteger.Part040B00
import Levine.BookPairInteger.Part040B01
import Levine.BookPairInteger.Part040B02
import Levine.BookPairInteger.Part040B03
import Levine.BookPairMachineSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0360 : (catalogue 360).count=11 ∧ (catalogue 360).axis=0 ∧
    Numbers.base0360=Block.rawMatrix (catalogue 360).count (catalogue 360) := by decide +kernel

private theorem windows0360_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 360) PriceData.ledger0360 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 360) PriceData.ledger0360 11 0 Numbers.base0360
    (core0360).1 (core0360).2.1 (core0360).2.2 96 0 12 IntegerChecks.batch0360_0000 k

theorem numeric0360 (i : Fin PriceData.ledger0360.ticketCount) :
    Supported (catalogue 360) (PriceData.ledger0360.ticket i).terms
      (PriceData.ledger0360.ticket i).price (PriceData.ledger0360.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0360_0000 k

private theorem core0380 : (catalogue 380).count=9 ∧ (catalogue 380).axis=0 ∧
    Numbers.base0380=Block.rawMatrix (catalogue 380).count (catalogue 380) := by decide +kernel

private theorem windows0380_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 380) PriceData.ledger0380 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 380) PriceData.ledger0380 9 0 Numbers.base0380
    (core0380).1 (core0380).2.1 (core0380).2.2 96 0 15 IntegerChecks.batch0380_0000 k

theorem numeric0380 (i : Fin PriceData.ledger0380.ticketCount) :
    Supported (catalogue 380) (PriceData.ledger0380.ticket i).terms
      (PriceData.ledger0380.ticket i).price (PriceData.ledger0380.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0380_0000 k

private theorem core0382 : (catalogue 382).count=9 ∧ (catalogue 382).axis=0 ∧
    Numbers.base0382=Block.rawMatrix (catalogue 382).count (catalogue 382) := by decide +kernel

private theorem windows0382_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 382) PriceData.ledger0382 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 382) PriceData.ledger0382 9 0 Numbers.base0382
    (core0382).1 (core0382).2.1 (core0382).2.2 96 0 9 IntegerChecks.batch0382_0000 k

theorem numeric0382 (i : Fin PriceData.ledger0382.ticketCount) :
    Supported (catalogue 382) (PriceData.ledger0382.ticket i).terms
      (PriceData.ledger0382.ticket i).price (PriceData.ledger0382.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0382_0000 k

private theorem core0386 : (catalogue 386).count=9 ∧ (catalogue 386).axis=0 ∧
    Numbers.base0386=Block.rawMatrix (catalogue 386).count (catalogue 386) := by decide +kernel

private theorem windows0386_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 386) PriceData.ledger0386 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 386) PriceData.ledger0386 9 0 Numbers.base0386
    (core0386).1 (core0386).2.1 (core0386).2.2 96 0 11 IntegerChecks.batch0386_0000 k

theorem numeric0386 (i : Fin PriceData.ledger0386.ticketCount) :
    Supported (catalogue 386) (PriceData.ledger0386.ticket i).terms
      (PriceData.ledger0386.ticket i).price (PriceData.ledger0386.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0386_0000 k

private theorem core0389 : (catalogue 389).count=9 ∧ (catalogue 389).axis=0 ∧
    Numbers.base0389=Block.rawMatrix (catalogue 389).count (catalogue 389) := by decide +kernel

private theorem windows0389_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 389) PriceData.ledger0389 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 389) PriceData.ledger0389 9 0 Numbers.base0389
    (core0389).1 (core0389).2.1 (core0389).2.2 96 0 11 IntegerChecks.batch0389_0000 k

theorem numeric0389 (i : Fin PriceData.ledger0389.ticketCount) :
    Supported (catalogue 389) (PriceData.ledger0389.ticket i).terms
      (PriceData.ledger0389.ticket i).price (PriceData.ledger0389.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0389_0000 k

private theorem core0398 : (catalogue 398).count=9 ∧ (catalogue 398).axis=0 ∧
    Numbers.base0398=Block.rawMatrix (catalogue 398).count (catalogue 398) := by decide +kernel

private theorem windows0398_0000 (k : Fin 56) :
    Arithmetic.window (catalogue 398) PriceData.ledger0398 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 398) PriceData.ledger0398 9 0 Numbers.base0398
    (core0398).1 (core0398).2.1 (core0398).2.2 96 0 56 IntegerChecks.batch0398_0000 k

theorem numeric0398 (i : Fin PriceData.ledger0398.ticketCount) :
    Supported (catalogue 398) (PriceData.ledger0398.ticket i).terms
      (PriceData.ledger0398.ticket i).price (PriceData.ledger0398.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 56 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0398_0000 k

private theorem core0399 : (catalogue 399).count=10 ∧ (catalogue 399).axis=0 ∧
    Numbers.base0399=Block.rawMatrix (catalogue 399).count (catalogue 399) := by decide +kernel

private theorem windows0399_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 399) PriceData.ledger0399 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 399) PriceData.ledger0399 10 0 Numbers.base0399
    (core0399).1 (core0399).2.1 (core0399).2.2 96 0 14 IntegerChecks.batch0399_0000 k

theorem numeric0399 (i : Fin PriceData.ledger0399.ticketCount) :
    Supported (catalogue 399) (PriceData.ledger0399.ticket i).terms
      (PriceData.ledger0399.ticket i).price (PriceData.ledger0399.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0399_0000 k

private theorem core0413 : (catalogue 413).count=10 ∧ (catalogue 413).axis=0 ∧
    Numbers.base0413=Block.rawMatrix (catalogue 413).count (catalogue 413) := by decide +kernel

private theorem windows0413_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 413) PriceData.ledger0413 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 413) PriceData.ledger0413 10 0 Numbers.base0413
    (core0413).1 (core0413).2.1 (core0413).2.2 96 0 16 IntegerChecks.batch0413_0000 k

theorem numeric0413 (i : Fin PriceData.ledger0413.ticketCount) :
    Supported (catalogue 413) (PriceData.ledger0413.ticket i).terms
      (PriceData.ledger0413.ticket i).price (PriceData.ledger0413.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0413_0000 k

private theorem core0426 : (catalogue 426).count=9 ∧ (catalogue 426).axis=0 ∧
    Numbers.base0426=Block.rawMatrix (catalogue 426).count (catalogue 426) := by decide +kernel

private theorem windows0426_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 426) PriceData.ledger0426 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 426) PriceData.ledger0426 9 0 Numbers.base0426
    (core0426).1 (core0426).2.1 (core0426).2.2 96 0 9 IntegerChecks.batch0426_0000 k

theorem numeric0426 (i : Fin PriceData.ledger0426.ticketCount) :
    Supported (catalogue 426) (PriceData.ledger0426.ticket i).terms
      (PriceData.ledger0426.ticket i).price (PriceData.ledger0426.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0426_0000 k

private theorem core0435 : (catalogue 435).count=9 ∧ (catalogue 435).axis=0 ∧
    Numbers.base0435=Block.rawMatrix (catalogue 435).count (catalogue 435) := by decide +kernel

private theorem windows0435_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 435) PriceData.ledger0435 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 435) PriceData.ledger0435 9 0 Numbers.base0435
    (core0435).1 (core0435).2.1 (core0435).2.2 96 0 11 IntegerChecks.batch0435_0000 k

theorem numeric0435 (i : Fin PriceData.ledger0435.ticketCount) :
    Supported (catalogue 435) (PriceData.ledger0435.ticket i).terms
      (PriceData.ledger0435.ticket i).price (PriceData.ledger0435.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0435_0000 k

private theorem core0457 : (catalogue 457).count=9 ∧ (catalogue 457).axis=0 ∧
    Numbers.base0457=Block.rawMatrix (catalogue 457).count (catalogue 457) := by decide +kernel

private theorem windows0457_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 457) PriceData.ledger0457 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 457) PriceData.ledger0457 9 0 Numbers.base0457
    (core0457).1 (core0457).2.1 (core0457).2.2 96 0 10 IntegerChecks.batch0457_0000 k

theorem numeric0457 (i : Fin PriceData.ledger0457.ticketCount) :
    Supported (catalogue 457) (PriceData.ledger0457.ticket i).terms
      (PriceData.ledger0457.ticket i).price (PriceData.ledger0457.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0457_0000 k

private theorem core0494 : (catalogue 494).count=9 ∧ (catalogue 494).axis=0 ∧
    Numbers.base0494=Block.rawMatrix (catalogue 494).count (catalogue 494) := by decide +kernel

private theorem windows0494_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 494) PriceData.ledger0494 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 494) PriceData.ledger0494 9 0 Numbers.base0494
    (core0494).1 (core0494).2.1 (core0494).2.2 96 0 9 IntegerChecks.batch0494_0000 k

theorem numeric0494 (i : Fin PriceData.ledger0494.ticketCount) :
    Supported (catalogue 494) (PriceData.ledger0494.ticket i).terms
      (PriceData.ledger0494.ticket i).price (PriceData.ledger0494.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0494_0000 k

private theorem core0496 : (catalogue 496).count=9 ∧ (catalogue 496).axis=0 ∧
    Numbers.base0496=Block.rawMatrix (catalogue 496).count (catalogue 496) := by decide +kernel

private theorem windows0496_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 496) PriceData.ledger0496 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 496) PriceData.ledger0496 9 0 Numbers.base0496
    (core0496).1 (core0496).2.1 (core0496).2.2 96 0 12 IntegerChecks.batch0496_0000 k

theorem numeric0496 (i : Fin PriceData.ledger0496.ticketCount) :
    Supported (catalogue 496) (PriceData.ledger0496.ticket i).terms
      (PriceData.ledger0496.ticket i).price (PriceData.ledger0496.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0496_0000 k

private theorem core0506 : (catalogue 506).count=9 ∧ (catalogue 506).axis=0 ∧
    Numbers.base0506=Block.rawMatrix (catalogue 506).count (catalogue 506) := by decide +kernel

private theorem windows0506_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 506) PriceData.ledger0506 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 506) PriceData.ledger0506 9 0 Numbers.base0506
    (core0506).1 (core0506).2.1 (core0506).2.2 96 0 11 IntegerChecks.batch0506_0000 k

theorem numeric0506 (i : Fin PriceData.ledger0506.ticketCount) :
    Supported (catalogue 506) (PriceData.ledger0506.ticket i).terms
      (PriceData.ledger0506.ticket i).price (PriceData.ledger0506.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0506_0000 k

private theorem core0521 : (catalogue 521).count=9 ∧ (catalogue 521).axis=0 ∧
    Numbers.base0521=Block.rawMatrix (catalogue 521).count (catalogue 521) := by decide +kernel

private theorem windows0521_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 521) PriceData.ledger0521 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 521) PriceData.ledger0521 9 0 Numbers.base0521
    (core0521).1 (core0521).2.1 (core0521).2.2 96 0 9 IntegerChecks.batch0521_0000 k

theorem numeric0521 (i : Fin PriceData.ledger0521.ticketCount) :
    Supported (catalogue 521) (PriceData.ledger0521.ticket i).terms
      (PriceData.ledger0521.ticket i).price (PriceData.ledger0521.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0521_0000 k

private theorem core0529 : (catalogue 529).count=9 ∧ (catalogue 529).axis=0 ∧
    Numbers.base0529=Block.rawMatrix (catalogue 529).count (catalogue 529) := by decide +kernel

private theorem windows0529_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 529) PriceData.ledger0529 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 529) PriceData.ledger0529 9 0 Numbers.base0529
    (core0529).1 (core0529).2.1 (core0529).2.2 96 0 13 IntegerChecks.batch0529_0000 k

theorem numeric0529 (i : Fin PriceData.ledger0529.ticketCount) :
    Supported (catalogue 529) (PriceData.ledger0529.ticket i).terms
      (PriceData.ledger0529.ticket i).price (PriceData.ledger0529.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0529_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0538 : (catalogue 538).count=9 ∧ (catalogue 538).axis=0 ∧
    Numbers.base0538=Block.rawMatrix (catalogue 538).count (catalogue 538) := by decide +kernel

private theorem windows0538_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 538) PriceData.ledger0538 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 538) PriceData.ledger0538 9 0 Numbers.base0538
    (core0538).1 (core0538).2.1 (core0538).2.2 96 0 11 IntegerChecks.batch0538_0000 k

theorem numeric0538 (i : Fin PriceData.ledger0538.ticketCount) :
    Supported (catalogue 538) (PriceData.ledger0538.ticket i).terms
      (PriceData.ledger0538.ticket i).price (PriceData.ledger0538.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0538_0000 k

private theorem core0540 : (catalogue 540).count=9 ∧ (catalogue 540).axis=0 ∧
    Numbers.base0540=Block.rawMatrix (catalogue 540).count (catalogue 540) := by decide +kernel

private theorem windows0540_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 540) PriceData.ledger0540 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 540) PriceData.ledger0540 9 0 Numbers.base0540
    (core0540).1 (core0540).2.1 (core0540).2.2 96 0 13 IntegerChecks.batch0540_0000 k

theorem numeric0540 (i : Fin PriceData.ledger0540.ticketCount) :
    Supported (catalogue 540) (PriceData.ledger0540.ticket i).terms
      (PriceData.ledger0540.ticket i).price (PriceData.ledger0540.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0540_0000 k

private theorem core0558 : (catalogue 558).count=9 ∧ (catalogue 558).axis=0 ∧
    Numbers.base0558=Block.rawMatrix (catalogue 558).count (catalogue 558) := by decide +kernel

private theorem windows0558_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 558) PriceData.ledger0558 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 558) PriceData.ledger0558 9 0 Numbers.base0558
    (core0558).1 (core0558).2.1 (core0558).2.2 96 0 9 IntegerChecks.batch0558_0000 k

theorem numeric0558 (i : Fin PriceData.ledger0558.ticketCount) :
    Supported (catalogue 558) (PriceData.ledger0558.ticket i).terms
      (PriceData.ledger0558.ticket i).price (PriceData.ledger0558.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0558_0000 k

private theorem core0567 : (catalogue 567).count=9 ∧ (catalogue 567).axis=0 ∧
    Numbers.base0567=Block.rawMatrix (catalogue 567).count (catalogue 567) := by decide +kernel

private theorem windows0567_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 567) PriceData.ledger0567 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 567) PriceData.ledger0567 9 0 Numbers.base0567
    (core0567).1 (core0567).2.1 (core0567).2.2 96 0 11 IntegerChecks.batch0567_0000 k

theorem numeric0567 (i : Fin PriceData.ledger0567.ticketCount) :
    Supported (catalogue 567) (PriceData.ledger0567.ticket i).terms
      (PriceData.ledger0567.ticket i).price (PriceData.ledger0567.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0567_0000 k

private theorem core0608 : (catalogue 608).count=9 ∧ (catalogue 608).axis=0 ∧
    Numbers.base0608=Block.rawMatrix (catalogue 608).count (catalogue 608) := by decide +kernel

private theorem windows0608_0000 (k : Fin 17) :
    Arithmetic.window (catalogue 608) PriceData.ledger0608 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 608) PriceData.ledger0608 9 0 Numbers.base0608
    (core0608).1 (core0608).2.1 (core0608).2.2 96 0 17 IntegerChecks.batch0608_0000 k

theorem numeric0608 (i : Fin PriceData.ledger0608.ticketCount) :
    Supported (catalogue 608) (PriceData.ledger0608.ticket i).terms
      (PriceData.ledger0608.ticket i).price (PriceData.ledger0608.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 17 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0608_0000 k

private theorem core0610 : (catalogue 610).count=9 ∧ (catalogue 610).axis=0 ∧
    Numbers.base0610=Block.rawMatrix (catalogue 610).count (catalogue 610) := by decide +kernel

private theorem windows0610_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 610) PriceData.ledger0610 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 610) PriceData.ledger0610 9 0 Numbers.base0610
    (core0610).1 (core0610).2.1 (core0610).2.2 96 0 9 IntegerChecks.batch0610_0000 k

theorem numeric0610 (i : Fin PriceData.ledger0610.ticketCount) :
    Supported (catalogue 610) (PriceData.ledger0610.ticket i).terms
      (PriceData.ledger0610.ticket i).price (PriceData.ledger0610.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0610_0000 k

private theorem core0621 : (catalogue 621).count=9 ∧ (catalogue 621).axis=0 ∧
    Numbers.base0621=Block.rawMatrix (catalogue 621).count (catalogue 621) := by decide +kernel

private theorem windows0621_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 621) PriceData.ledger0621 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 621) PriceData.ledger0621 9 0 Numbers.base0621
    (core0621).1 (core0621).2.1 (core0621).2.2 96 0 10 IntegerChecks.batch0621_0000 k

theorem numeric0621 (i : Fin PriceData.ledger0621.ticketCount) :
    Supported (catalogue 621) (PriceData.ledger0621.ticket i).terms
      (PriceData.ledger0621.ticket i).price (PriceData.ledger0621.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0621_0000 k

private theorem core0626 : (catalogue 626).count=9 ∧ (catalogue 626).axis=0 ∧
    Numbers.base0626=Block.rawMatrix (catalogue 626).count (catalogue 626) := by decide +kernel

private theorem windows0626_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 626) PriceData.ledger0626 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 626) PriceData.ledger0626 9 0 Numbers.base0626
    (core0626).1 (core0626).2.1 (core0626).2.2 96 0 11 IntegerChecks.batch0626_0000 k

theorem numeric0626 (i : Fin PriceData.ledger0626.ticketCount) :
    Supported (catalogue 626) (PriceData.ledger0626.ticket i).terms
      (PriceData.ledger0626.ticket i).price (PriceData.ledger0626.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0626_0000 k

private theorem core0647 : (catalogue 647).count=9 ∧ (catalogue 647).axis=0 ∧
    Numbers.base0647=Block.rawMatrix (catalogue 647).count (catalogue 647) := by decide +kernel

private theorem windows0647_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 647) PriceData.ledger0647 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 647) PriceData.ledger0647 9 0 Numbers.base0647
    (core0647).1 (core0647).2.1 (core0647).2.2 96 0 11 IntegerChecks.batch0647_0000 k

theorem numeric0647 (i : Fin PriceData.ledger0647.ticketCount) :
    Supported (catalogue 647) (PriceData.ledger0647.ticket i).terms
      (PriceData.ledger0647.ticket i).price (PriceData.ledger0647.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0647_0000 k

private theorem core0682 : (catalogue 682).count=9 ∧ (catalogue 682).axis=0 ∧
    Numbers.base0682=Block.rawMatrix (catalogue 682).count (catalogue 682) := by decide +kernel

private theorem windows0682_0000 (k : Fin 54) :
    Arithmetic.window (catalogue 682) PriceData.ledger0682 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 682) PriceData.ledger0682 9 0 Numbers.base0682
    (core0682).1 (core0682).2.1 (core0682).2.2 96 0 54 IntegerChecks.batch0682_0000 k

theorem numeric0682 (i : Fin PriceData.ledger0682.ticketCount) :
    Supported (catalogue 682) (PriceData.ledger0682.ticket i).terms
      (PriceData.ledger0682.ticket i).price (PriceData.ledger0682.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 54 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0682_0000 k

private theorem core0683 : (catalogue 683).count=10 ∧ (catalogue 683).axis=0 ∧
    Numbers.base0683=Block.rawMatrix (catalogue 683).count (catalogue 683) := by decide +kernel

private theorem windows0683_0000 (k : Fin 14) :
    Arithmetic.window (catalogue 683) PriceData.ledger0683 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 683) PriceData.ledger0683 10 0 Numbers.base0683
    (core0683).1 (core0683).2.1 (core0683).2.2 96 0 14 IntegerChecks.batch0683_0000 k

theorem numeric0683 (i : Fin PriceData.ledger0683.ticketCount) :
    Supported (catalogue 683) (PriceData.ledger0683.ticket i).terms
      (PriceData.ledger0683.ticket i).price (PriceData.ledger0683.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 14 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0683_0000 k

private theorem core0687 : (catalogue 687).count=9 ∧ (catalogue 687).axis=0 ∧
    Numbers.base0687=Block.rawMatrix (catalogue 687).count (catalogue 687) := by decide +kernel

private theorem windows0687_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 687) PriceData.ledger0687 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 687) PriceData.ledger0687 9 0 Numbers.base0687
    (core0687).1 (core0687).2.1 (core0687).2.2 96 0 10 IntegerChecks.batch0687_0000 k

theorem numeric0687 (i : Fin PriceData.ledger0687.ticketCount) :
    Supported (catalogue 687) (PriceData.ledger0687.ticket i).terms
      (PriceData.ledger0687.ticket i).price (PriceData.ledger0687.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0687_0000 k

private theorem core0692 : (catalogue 692).count=9 ∧ (catalogue 692).axis=0 ∧
    Numbers.base0692=Block.rawMatrix (catalogue 692).count (catalogue 692) := by decide +kernel

private theorem windows0692_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 692) PriceData.ledger0692 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 692) PriceData.ledger0692 9 0 Numbers.base0692
    (core0692).1 (core0692).2.1 (core0692).2.2 96 0 9 IntegerChecks.batch0692_0000 k

theorem numeric0692 (i : Fin PriceData.ledger0692.ticketCount) :
    Supported (catalogue 692) (PriceData.ledger0692.ticket i).terms
      (PriceData.ledger0692.ticket i).price (PriceData.ledger0692.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0692_0000 k

private theorem core0694 : (catalogue 694).count=9 ∧ (catalogue 694).axis=0 ∧
    Numbers.base0694=Block.rawMatrix (catalogue 694).count (catalogue 694) := by decide +kernel

private theorem windows0694_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 694) PriceData.ledger0694 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 694) PriceData.ledger0694 9 0 Numbers.base0694
    (core0694).1 (core0694).2.1 (core0694).2.2 96 0 10 IntegerChecks.batch0694_0000 k

theorem numeric0694 (i : Fin PriceData.ledger0694.ticketCount) :
    Supported (catalogue 694) (PriceData.ledger0694.ticket i).terms
      (PriceData.ledger0694.ticket i).price (PriceData.ledger0694.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0694_0000 k

private theorem core0699 : (catalogue 699).count=9 ∧ (catalogue 699).axis=0 ∧
    Numbers.base0699=Block.rawMatrix (catalogue 699).count (catalogue 699) := by decide +kernel

private theorem windows0699_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 699) PriceData.ledger0699 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 699) PriceData.ledger0699 9 0 Numbers.base0699
    (core0699).1 (core0699).2.1 (core0699).2.2 96 0 10 IntegerChecks.batch0699_0000 k

theorem numeric0699 (i : Fin PriceData.ledger0699.ticketCount) :
    Supported (catalogue 699) (PriceData.ledger0699.ticket i).terms
      (PriceData.ledger0699.ticket i).price (PriceData.ledger0699.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0699_0000 k

private theorem core0719 : (catalogue 719).count=9 ∧ (catalogue 719).axis=0 ∧
    Numbers.base0719=Block.rawMatrix (catalogue 719).count (catalogue 719) := by decide +kernel

private theorem windows0719_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 719) PriceData.ledger0719 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 719) PriceData.ledger0719 9 0 Numbers.base0719
    (core0719).1 (core0719).2.1 (core0719).2.2 96 0 11 IntegerChecks.batch0719_0000 k

theorem numeric0719 (i : Fin PriceData.ledger0719.ticketCount) :
    Supported (catalogue 719) (PriceData.ledger0719.ticket i).terms
      (PriceData.ledger0719.ticket i).price (PriceData.ledger0719.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0719_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0723 : (catalogue 723).count=9 ∧ (catalogue 723).axis=0 ∧
    Numbers.base0723=Block.rawMatrix (catalogue 723).count (catalogue 723) := by decide +kernel

private theorem windows0723_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 723) PriceData.ledger0723 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 723) PriceData.ledger0723 9 0 Numbers.base0723
    (core0723).1 (core0723).2.1 (core0723).2.2 96 0 11 IntegerChecks.batch0723_0000 k

theorem numeric0723 (i : Fin PriceData.ledger0723.ticketCount) :
    Supported (catalogue 723) (PriceData.ledger0723.ticket i).terms
      (PriceData.ledger0723.ticket i).price (PriceData.ledger0723.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0723_0000 k

private theorem core0725 : (catalogue 725).count=9 ∧ (catalogue 725).axis=0 ∧
    Numbers.base0725=Block.rawMatrix (catalogue 725).count (catalogue 725) := by decide +kernel

private theorem windows0725_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 725) PriceData.ledger0725 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 725) PriceData.ledger0725 9 0 Numbers.base0725
    (core0725).1 (core0725).2.1 (core0725).2.2 96 0 11 IntegerChecks.batch0725_0000 k

theorem numeric0725 (i : Fin PriceData.ledger0725.ticketCount) :
    Supported (catalogue 725) (PriceData.ledger0725.ticket i).terms
      (PriceData.ledger0725.ticket i).price (PriceData.ledger0725.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0725_0000 k

private theorem core0727 : (catalogue 727).count=9 ∧ (catalogue 727).axis=0 ∧
    Numbers.base0727=Block.rawMatrix (catalogue 727).count (catalogue 727) := by decide +kernel

private theorem windows0727_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 727) PriceData.ledger0727 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 727) PriceData.ledger0727 9 0 Numbers.base0727
    (core0727).1 (core0727).2.1 (core0727).2.2 96 0 11 IntegerChecks.batch0727_0000 k

theorem numeric0727 (i : Fin PriceData.ledger0727.ticketCount) :
    Supported (catalogue 727) (PriceData.ledger0727.ticket i).terms
      (PriceData.ledger0727.ticket i).price (PriceData.ledger0727.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0727_0000 k

private theorem core0728 : (catalogue 728).count=9 ∧ (catalogue 728).axis=0 ∧
    Numbers.base0728=Block.rawMatrix (catalogue 728).count (catalogue 728) := by decide +kernel

private theorem windows0728_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 728) PriceData.ledger0728 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 728) PriceData.ledger0728 9 0 Numbers.base0728
    (core0728).1 (core0728).2.1 (core0728).2.2 96 0 12 IntegerChecks.batch0728_0000 k

theorem numeric0728 (i : Fin PriceData.ledger0728.ticketCount) :
    Supported (catalogue 728) (PriceData.ledger0728.ticket i).terms
      (PriceData.ledger0728.ticket i).price (PriceData.ledger0728.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0728_0000 k

private theorem core0753 : (catalogue 753).count=9 ∧ (catalogue 753).axis=0 ∧
    Numbers.base0753=Block.rawMatrix (catalogue 753).count (catalogue 753) := by decide +kernel

private theorem windows0753_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 753) PriceData.ledger0753 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 753) PriceData.ledger0753 9 0 Numbers.base0753
    (core0753).1 (core0753).2.1 (core0753).2.2 96 0 9 IntegerChecks.batch0753_0000 k

theorem numeric0753 (i : Fin PriceData.ledger0753.ticketCount) :
    Supported (catalogue 753) (PriceData.ledger0753.ticket i).terms
      (PriceData.ledger0753.ticket i).price (PriceData.ledger0753.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0753_0000 k

private theorem core0761 : (catalogue 761).count=9 ∧ (catalogue 761).axis=0 ∧
    Numbers.base0761=Block.rawMatrix (catalogue 761).count (catalogue 761) := by decide +kernel

private theorem windows0761_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 761) PriceData.ledger0761 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 761) PriceData.ledger0761 9 0 Numbers.base0761
    (core0761).1 (core0761).2.1 (core0761).2.2 96 0 11 IntegerChecks.batch0761_0000 k

theorem numeric0761 (i : Fin PriceData.ledger0761.ticketCount) :
    Supported (catalogue 761) (PriceData.ledger0761.ticket i).terms
      (PriceData.ledger0761.ticket i).price (PriceData.ledger0761.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0761_0000 k

private theorem core0780 : (catalogue 780).count=10 ∧ (catalogue 780).axis=0 ∧
    Numbers.base0780=Block.rawMatrix (catalogue 780).count (catalogue 780) := by decide +kernel

private theorem windows0780_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 780) PriceData.ledger0780 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 780) PriceData.ledger0780 10 0 Numbers.base0780
    (core0780).1 (core0780).2.1 (core0780).2.2 96 0 16 IntegerChecks.batch0780_0000 k

theorem numeric0780 (i : Fin PriceData.ledger0780.ticketCount) :
    Supported (catalogue 780) (PriceData.ledger0780.ticket i).terms
      (PriceData.ledger0780.ticket i).price (PriceData.ledger0780.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0780_0000 k

private theorem core0833 : (catalogue 833).count=8 ∧ (catalogue 833).axis=0 ∧
    Numbers.base0833=Block.rawMatrix (catalogue 833).count (catalogue 833) := by decide +kernel

private theorem windows0833_0000 (k : Fin 45) :
    Arithmetic.window (catalogue 833) PriceData.ledger0833 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 833) PriceData.ledger0833 8 0 Numbers.base0833
    (core0833).1 (core0833).2.1 (core0833).2.2 96 0 45 IntegerChecks.batch0833_0000 k

theorem numeric0833 (i : Fin PriceData.ledger0833.ticketCount) :
    Supported (catalogue 833) (PriceData.ledger0833.ticket i).terms
      (PriceData.ledger0833.ticket i).price (PriceData.ledger0833.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 45 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0833_0000 k

private theorem core0834 : (catalogue 834).count=9 ∧ (catalogue 834).axis=0 ∧
    Numbers.base0834=Block.rawMatrix (catalogue 834).count (catalogue 834) := by decide +kernel

private theorem windows0834_0000 (k : Fin 24) :
    Arithmetic.window (catalogue 834) PriceData.ledger0834 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 834) PriceData.ledger0834 9 0 Numbers.base0834
    (core0834).1 (core0834).2.1 (core0834).2.2 96 0 24 IntegerChecks.batch0834_0000 k

theorem numeric0834 (i : Fin PriceData.ledger0834.ticketCount) :
    Supported (catalogue 834) (PriceData.ledger0834.ticket i).terms
      (PriceData.ledger0834.ticket i).price (PriceData.ledger0834.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 24 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0834_0000 k

private theorem core0837 : (catalogue 837).count=10 ∧ (catalogue 837).axis=0 ∧
    Numbers.base0837=Block.rawMatrix (catalogue 837).count (catalogue 837) := by decide +kernel

private theorem windows0837_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 837) PriceData.ledger0837 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 837) PriceData.ledger0837 10 0 Numbers.base0837
    (core0837).1 (core0837).2.1 (core0837).2.2 96 0 10 IntegerChecks.batch0837_0000 k

theorem numeric0837 (i : Fin PriceData.ledger0837.ticketCount) :
    Supported (catalogue 837) (PriceData.ledger0837.ticket i).terms
      (PriceData.ledger0837.ticket i).price (PriceData.ledger0837.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0837_0000 k

private theorem core0839 : (catalogue 839).count=9 ∧ (catalogue 839).axis=0 ∧
    Numbers.base0839=Block.rawMatrix (catalogue 839).count (catalogue 839) := by decide +kernel

private theorem windows0839_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 839) PriceData.ledger0839 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 839) PriceData.ledger0839 9 0 Numbers.base0839
    (core0839).1 (core0839).2.1 (core0839).2.2 96 0 8 IntegerChecks.batch0839_0000 k

theorem numeric0839 (i : Fin PriceData.ledger0839.ticketCount) :
    Supported (catalogue 839) (PriceData.ledger0839.ticket i).terms
      (PriceData.ledger0839.ticket i).price (PriceData.ledger0839.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0839_0000 k

private theorem core0848 : (catalogue 848).count=9 ∧ (catalogue 848).axis=0 ∧
    Numbers.base0848=Block.rawMatrix (catalogue 848).count (catalogue 848) := by decide +kernel

private theorem windows0848_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 848) PriceData.ledger0848 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 848) PriceData.ledger0848 9 0 Numbers.base0848
    (core0848).1 (core0848).2.1 (core0848).2.2 96 0 11 IntegerChecks.batch0848_0000 k

theorem numeric0848 (i : Fin PriceData.ledger0848.ticketCount) :
    Supported (catalogue 848) (PriceData.ledger0848.ticket i).terms
      (PriceData.ledger0848.ticket i).price (PriceData.ledger0848.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0848_0000 k

private theorem core0860 : (catalogue 860).count=8 ∧ (catalogue 860).axis=0 ∧
    Numbers.base0860=Block.rawMatrix (catalogue 860).count (catalogue 860) := by decide +kernel

private theorem windows0860_0000 (k : Fin 40) :
    Arithmetic.window (catalogue 860) PriceData.ledger0860 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 860) PriceData.ledger0860 8 0 Numbers.base0860
    (core0860).1 (core0860).2.1 (core0860).2.2 96 0 40 IntegerChecks.batch0860_0000 k

theorem numeric0860 (i : Fin PriceData.ledger0860.ticketCount) :
    Supported (catalogue 860) (PriceData.ledger0860.ticket i).terms
      (PriceData.ledger0860.ticket i).price (PriceData.ledger0860.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 40 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0860_0000 k

private theorem core0861 : (catalogue 861).count=9 ∧ (catalogue 861).axis=0 ∧
    Numbers.base0861=Block.rawMatrix (catalogue 861).count (catalogue 861) := by decide +kernel

private theorem windows0861_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 861) PriceData.ledger0861 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 861) PriceData.ledger0861 9 0 Numbers.base0861
    (core0861).1 (core0861).2.1 (core0861).2.2 96 0 11 IntegerChecks.batch0861_0000 k

theorem numeric0861 (i : Fin PriceData.ledger0861.ticketCount) :
    Supported (catalogue 861) (PriceData.ledger0861.ticket i).terms
      (PriceData.ledger0861.ticket i).price (PriceData.ledger0861.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0861_0000 k

private theorem core0862 : (catalogue 862).count=8 ∧ (catalogue 862).axis=0 ∧
    Numbers.base0862=Block.rawMatrix (catalogue 862).count (catalogue 862) := by decide +kernel

private theorem windows0862_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 862) PriceData.ledger0862 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 862) PriceData.ledger0862 8 0 Numbers.base0862
    (core0862).1 (core0862).2.1 (core0862).2.2 96 0 8 IntegerChecks.batch0862_0000 k

theorem numeric0862 (i : Fin PriceData.ledger0862.ticketCount) :
    Supported (catalogue 862) (PriceData.ledger0862.ticket i).terms
      (PriceData.ledger0862.ticket i).price (PriceData.ledger0862.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0862_0000 k

private theorem core0865 : (catalogue 865).count=9 ∧ (catalogue 865).axis=0 ∧
    Numbers.base0865=Block.rawMatrix (catalogue 865).count (catalogue 865) := by decide +kernel

private theorem windows0865_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 865) PriceData.ledger0865 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 865) PriceData.ledger0865 9 0 Numbers.base0865
    (core0865).1 (core0865).2.1 (core0865).2.2 96 0 10 IntegerChecks.batch0865_0000 k

theorem numeric0865 (i : Fin PriceData.ledger0865.ticketCount) :
    Supported (catalogue 865) (PriceData.ledger0865.ticket i).terms
      (PriceData.ledger0865.ticket i).price (PriceData.ledger0865.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0865_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0872 : (catalogue 872).count=9 ∧ (catalogue 872).axis=0 ∧
    Numbers.base0872=Block.rawMatrix (catalogue 872).count (catalogue 872) := by decide +kernel

private theorem windows0872_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 872) PriceData.ledger0872 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 872) PriceData.ledger0872 9 0 Numbers.base0872
    (core0872).1 (core0872).2.1 (core0872).2.2 96 0 8 IntegerChecks.batch0872_0000 k

theorem numeric0872 (i : Fin PriceData.ledger0872.ticketCount) :
    Supported (catalogue 872) (PriceData.ledger0872.ticket i).terms
      (PriceData.ledger0872.ticket i).price (PriceData.ledger0872.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0872_0000 k

private theorem core0887 : (catalogue 887).count=8 ∧ (catalogue 887).axis=0 ∧
    Numbers.base0887=Block.rawMatrix (catalogue 887).count (catalogue 887) := by decide +kernel

private theorem windows0887_0000 (k : Fin 47) :
    Arithmetic.window (catalogue 887) PriceData.ledger0887 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 887) PriceData.ledger0887 8 0 Numbers.base0887
    (core0887).1 (core0887).2.1 (core0887).2.2 96 0 47 IntegerChecks.batch0887_0000 k

theorem numeric0887 (i : Fin PriceData.ledger0887.ticketCount) :
    Supported (catalogue 887) (PriceData.ledger0887.ticket i).terms
      (PriceData.ledger0887.ticket i).price (PriceData.ledger0887.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 47 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0887_0000 k

private theorem core0888 : (catalogue 888).count=9 ∧ (catalogue 888).axis=0 ∧
    Numbers.base0888=Block.rawMatrix (catalogue 888).count (catalogue 888) := by decide +kernel

private theorem windows0888_0000 (k : Fin 24) :
    Arithmetic.window (catalogue 888) PriceData.ledger0888 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 888) PriceData.ledger0888 9 0 Numbers.base0888
    (core0888).1 (core0888).2.1 (core0888).2.2 96 0 24 IntegerChecks.batch0888_0000 k

theorem numeric0888 (i : Fin PriceData.ledger0888.ticketCount) :
    Supported (catalogue 888) (PriceData.ledger0888.ticket i).terms
      (PriceData.ledger0888.ticket i).price (PriceData.ledger0888.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 24 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0888_0000 k

private theorem core0891 : (catalogue 891).count=10 ∧ (catalogue 891).axis=0 ∧
    Numbers.base0891=Block.rawMatrix (catalogue 891).count (catalogue 891) := by decide +kernel

private theorem windows0891_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 891) PriceData.ledger0891 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 891) PriceData.ledger0891 10 0 Numbers.base0891
    (core0891).1 (core0891).2.1 (core0891).2.2 96 0 10 IntegerChecks.batch0891_0000 k

theorem numeric0891 (i : Fin PriceData.ledger0891.ticketCount) :
    Supported (catalogue 891) (PriceData.ledger0891.ticket i).terms
      (PriceData.ledger0891.ticket i).price (PriceData.ledger0891.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0891_0000 k

private theorem core0899 : (catalogue 899).count=8 ∧ (catalogue 899).axis=0 ∧
    Numbers.base0899=Block.rawMatrix (catalogue 899).count (catalogue 899) := by decide +kernel

private theorem windows0899_0000 (k : Fin 39) :
    Arithmetic.window (catalogue 899) PriceData.ledger0899 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 899) PriceData.ledger0899 8 0 Numbers.base0899
    (core0899).1 (core0899).2.1 (core0899).2.2 96 0 39 IntegerChecks.batch0899_0000 k

theorem numeric0899 (i : Fin PriceData.ledger0899.ticketCount) :
    Supported (catalogue 899) (PriceData.ledger0899.ticket i).terms
      (PriceData.ledger0899.ticket i).price (PriceData.ledger0899.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 39 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0899_0000 k

private theorem core0900 : (catalogue 900).count=9 ∧ (catalogue 900).axis=0 ∧
    Numbers.base0900=Block.rawMatrix (catalogue 900).count (catalogue 900) := by decide +kernel

private theorem windows0900_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 900) PriceData.ledger0900 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 900) PriceData.ledger0900 9 0 Numbers.base0900
    (core0900).1 (core0900).2.1 (core0900).2.2 96 0 11 IntegerChecks.batch0900_0000 k

theorem numeric0900 (i : Fin PriceData.ledger0900.ticketCount) :
    Supported (catalogue 900) (PriceData.ledger0900.ticket i).terms
      (PriceData.ledger0900.ticket i).price (PriceData.ledger0900.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0900_0000 k

private theorem core0906 : (catalogue 906).count=8 ∧ (catalogue 906).axis=0 ∧
    Numbers.base0906=Block.rawMatrix (catalogue 906).count (catalogue 906) := by decide +kernel

private theorem windows0906_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 906) PriceData.ledger0906 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 906) PriceData.ledger0906 8 0 Numbers.base0906
    (core0906).1 (core0906).2.1 (core0906).2.2 96 0 8 IntegerChecks.batch0906_0000 k

theorem numeric0906 (i : Fin PriceData.ledger0906.ticketCount) :
    Supported (catalogue 906) (PriceData.ledger0906.ticket i).terms
      (PriceData.ledger0906.ticket i).price (PriceData.ledger0906.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0906_0000 k

private theorem core0914 : (catalogue 914).count=9 ∧ (catalogue 914).axis=0 ∧
    Numbers.base0914=Block.rawMatrix (catalogue 914).count (catalogue 914) := by decide +kernel

private theorem windows0914_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 914) PriceData.ledger0914 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 914) PriceData.ledger0914 9 0 Numbers.base0914
    (core0914).1 (core0914).2.1 (core0914).2.2 96 0 10 IntegerChecks.batch0914_0000 k

theorem numeric0914 (i : Fin PriceData.ledger0914.ticketCount) :
    Supported (catalogue 914) (PriceData.ledger0914.ticket i).terms
      (PriceData.ledger0914.ticket i).price (PriceData.ledger0914.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0914_0000 k

private theorem core0924 : (catalogue 924).count=9 ∧ (catalogue 924).axis=0 ∧
    Numbers.base0924=Block.rawMatrix (catalogue 924).count (catalogue 924) := by decide +kernel

private theorem windows0924_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 924) PriceData.ledger0924 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 924) PriceData.ledger0924 9 0 Numbers.base0924
    (core0924).1 (core0924).2.1 (core0924).2.2 96 0 10 IntegerChecks.batch0924_0000 k

theorem numeric0924 (i : Fin PriceData.ledger0924.ticketCount) :
    Supported (catalogue 924) (PriceData.ledger0924.ticket i).terms
      (PriceData.ledger0924.ticket i).price (PriceData.ledger0924.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0924_0000 k

private theorem core0927 : (catalogue 927).count=9 ∧ (catalogue 927).axis=0 ∧
    Numbers.base0927=Block.rawMatrix (catalogue 927).count (catalogue 927) := by decide +kernel

private theorem windows0927_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 927) PriceData.ledger0927 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 927) PriceData.ledger0927 9 0 Numbers.base0927
    (core0927).1 (core0927).2.1 (core0927).2.2 96 0 8 IntegerChecks.batch0927_0000 k

theorem numeric0927 (i : Fin PriceData.ledger0927.ticketCount) :
    Supported (catalogue 927) (PriceData.ledger0927.ticket i).terms
      (PriceData.ledger0927.ticket i).price (PriceData.ledger0927.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0927_0000 k

private theorem core0929 : (catalogue 929).count=9 ∧ (catalogue 929).axis=0 ∧
    Numbers.base0929=Block.rawMatrix (catalogue 929).count (catalogue 929) := by decide +kernel

private theorem windows0929_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 929) PriceData.ledger0929 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 929) PriceData.ledger0929 9 0 Numbers.base0929
    (core0929).1 (core0929).2.1 (core0929).2.2 96 0 11 IntegerChecks.batch0929_0000 k

theorem numeric0929 (i : Fin PriceData.ledger0929.ticketCount) :
    Supported (catalogue 929) (PriceData.ledger0929.ticket i).terms
      (PriceData.ledger0929.ticket i).price (PriceData.ledger0929.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0929_0000 k

private theorem core0941 : (catalogue 941).count=8 ∧ (catalogue 941).axis=0 ∧
    Numbers.base0941=Block.rawMatrix (catalogue 941).count (catalogue 941) := by decide +kernel

private theorem windows0941_0000 (k : Fin 31) :
    Arithmetic.window (catalogue 941) PriceData.ledger0941 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 941) PriceData.ledger0941 8 0 Numbers.base0941
    (core0941).1 (core0941).2.1 (core0941).2.2 96 0 31 IntegerChecks.batch0941_0000 k

theorem numeric0941 (i : Fin PriceData.ledger0941.ticketCount) :
    Supported (catalogue 941) (PriceData.ledger0941.ticket i).terms
      (PriceData.ledger0941.ticket i).price (PriceData.ledger0941.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 31 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0941_0000 k

private theorem core0942 : (catalogue 942).count=9 ∧ (catalogue 942).axis=0 ∧
    Numbers.base0942=Block.rawMatrix (catalogue 942).count (catalogue 942) := by decide +kernel

private theorem windows0942_0000 (k : Fin 39) :
    Arithmetic.window (catalogue 942) PriceData.ledger0942 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 942) PriceData.ledger0942 9 0 Numbers.base0942
    (core0942).1 (core0942).2.1 (core0942).2.2 96 0 39 IntegerChecks.batch0942_0000 k

theorem numeric0942 (i : Fin PriceData.ledger0942.ticketCount) :
    Supported (catalogue 942) (PriceData.ledger0942.ticket i).terms
      (PriceData.ledger0942.ticket i).price (PriceData.ledger0942.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 39 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0942_0000 k

private theorem core0944 : (catalogue 944).count=9 ∧ (catalogue 944).axis=0 ∧
    Numbers.base0944=Block.rawMatrix (catalogue 944).count (catalogue 944) := by decide +kernel

private theorem windows0944_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 944) PriceData.ledger0944 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 944) PriceData.ledger0944 9 0 Numbers.base0944
    (core0944).1 (core0944).2.1 (core0944).2.2 96 0 9 IntegerChecks.batch0944_0000 k

theorem numeric0944 (i : Fin PriceData.ledger0944.ticketCount) :
    Supported (catalogue 944) (PriceData.ledger0944.ticket i).terms
      (PriceData.ledger0944.ticket i).price (PriceData.ledger0944.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0944_0000 k

private theorem core0945 : (catalogue 945).count=10 ∧ (catalogue 945).axis=0 ∧
    Numbers.base0945=Block.rawMatrix (catalogue 945).count (catalogue 945) := by decide +kernel

private theorem windows0945_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 945) PriceData.ledger0945 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 945) PriceData.ledger0945 10 0 Numbers.base0945
    (core0945).1 (core0945).2.1 (core0945).2.2 96 0 12 IntegerChecks.batch0945_0000 k

theorem numeric0945 (i : Fin PriceData.ledger0945.ticketCount) :
    Supported (catalogue 945) (PriceData.ledger0945.ticket i).terms
      (PriceData.ledger0945.ticket i).price (PriceData.ledger0945.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0945_0000 k

private theorem core0953 : (catalogue 953).count=10 ∧ (catalogue 953).axis=0 ∧
    Numbers.base0953=Block.rawMatrix (catalogue 953).count (catalogue 953) := by decide +kernel

private theorem windows0953_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 953) PriceData.ledger0953 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 953) PriceData.ledger0953 10 0 Numbers.base0953
    (core0953).1 (core0953).2.1 (core0953).2.2 96 0 12 IntegerChecks.batch0953_0000 k

theorem numeric0953 (i : Fin PriceData.ledger0953.ticketCount) :
    Supported (catalogue 953) (PriceData.ledger0953.ticket i).terms
      (PriceData.ledger0953.ticket i).price (PriceData.ledger0953.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0953_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0956 : (catalogue 956).count=8 ∧ (catalogue 956).axis=0 ∧
    Numbers.base0956=Block.rawMatrix (catalogue 956).count (catalogue 956) := by decide +kernel

private theorem windows0956_0000 (k : Fin 88) :
    Arithmetic.window (catalogue 956) PriceData.ledger0956 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 956) PriceData.ledger0956 8 0 Numbers.base0956
    (core0956).1 (core0956).2.1 (core0956).2.2 96 0 88 IntegerChecks.batch0956_0000 k

theorem numeric0956 (i : Fin PriceData.ledger0956.ticketCount) :
    Supported (catalogue 956) (PriceData.ledger0956.ticket i).terms
      (PriceData.ledger0956.ticket i).price (PriceData.ledger0956.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 88 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0956_0000 k

private theorem core0957 : (catalogue 957).count=9 ∧ (catalogue 957).axis=0 ∧
    Numbers.base0957=Block.rawMatrix (catalogue 957).count (catalogue 957) := by decide +kernel

private theorem windows0957_0000 (k : Fin 20) :
    Arithmetic.window (catalogue 957) PriceData.ledger0957 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 957) PriceData.ledger0957 9 0 Numbers.base0957
    (core0957).1 (core0957).2.1 (core0957).2.2 96 0 20 IntegerChecks.batch0957_0000 k

theorem numeric0957 (i : Fin PriceData.ledger0957.ticketCount) :
    Supported (catalogue 957) (PriceData.ledger0957.ticket i).terms
      (PriceData.ledger0957.ticket i).price (PriceData.ledger0957.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 20 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0957_0000 k

private theorem core0958 : (catalogue 958).count=10 ∧ (catalogue 958).axis=0 ∧
    Numbers.base0958=Block.rawMatrix (catalogue 958).count (catalogue 958) := by decide +kernel

private theorem windows0958_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 958) PriceData.ledger0958 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 958) PriceData.ledger0958 10 0 Numbers.base0958
    (core0958).1 (core0958).2.1 (core0958).2.2 96 0 11 IntegerChecks.batch0958_0000 k

theorem numeric0958 (i : Fin PriceData.ledger0958.ticketCount) :
    Supported (catalogue 958) (PriceData.ledger0958.ticket i).terms
      (PriceData.ledger0958.ticket i).price (PriceData.ledger0958.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0958_0000 k

private theorem core0959 : (catalogue 959).count=8 ∧ (catalogue 959).axis=0 ∧
    Numbers.base0959=Block.rawMatrix (catalogue 959).count (catalogue 959) := by decide +kernel

private theorem windows0959_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 959) PriceData.ledger0959 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 959) PriceData.ledger0959 8 0 Numbers.base0959
    (core0959).1 (core0959).2.1 (core0959).2.2 96 0 13 IntegerChecks.batch0959_0000 k

theorem numeric0959 (i : Fin PriceData.ledger0959.ticketCount) :
    Supported (catalogue 959) (PriceData.ledger0959.ticket i).terms
      (PriceData.ledger0959.ticket i).price (PriceData.ledger0959.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0959_0000 k

private theorem core0960 : (catalogue 960).count=9 ∧ (catalogue 960).axis=0 ∧
    Numbers.base0960=Block.rawMatrix (catalogue 960).count (catalogue 960) := by decide +kernel

private theorem windows0960_0000 (k : Fin 19) :
    Arithmetic.window (catalogue 960) PriceData.ledger0960 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 960) PriceData.ledger0960 9 0 Numbers.base0960
    (core0960).1 (core0960).2.1 (core0960).2.2 96 0 19 IntegerChecks.batch0960_0000 k

theorem numeric0960 (i : Fin PriceData.ledger0960.ticketCount) :
    Supported (catalogue 960) (PriceData.ledger0960.ticket i).terms
      (PriceData.ledger0960.ticket i).price (PriceData.ledger0960.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 19 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0960_0000 k

private theorem core0961 : (catalogue 961).count=9 ∧ (catalogue 961).axis=0 ∧
    Numbers.base0961=Block.rawMatrix (catalogue 961).count (catalogue 961) := by decide +kernel

private theorem windows0961_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 961) PriceData.ledger0961 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 961) PriceData.ledger0961 9 0 Numbers.base0961
    (core0961).1 (core0961).2.1 (core0961).2.2 96 0 9 IntegerChecks.batch0961_0000 k

theorem numeric0961 (i : Fin PriceData.ledger0961.ticketCount) :
    Supported (catalogue 961) (PriceData.ledger0961.ticket i).terms
      (PriceData.ledger0961.ticket i).price (PriceData.ledger0961.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0961_0000 k

private theorem core0965 : (catalogue 965).count=9 ∧ (catalogue 965).axis=0 ∧
    Numbers.base0965=Block.rawMatrix (catalogue 965).count (catalogue 965) := by decide +kernel

private theorem windows0965_0000 (k : Fin 26) :
    Arithmetic.window (catalogue 965) PriceData.ledger0965 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 965) PriceData.ledger0965 9 0 Numbers.base0965
    (core0965).1 (core0965).2.1 (core0965).2.2 96 0 26 IntegerChecks.batch0965_0000 k

theorem numeric0965 (i : Fin PriceData.ledger0965.ticketCount) :
    Supported (catalogue 965) (PriceData.ledger0965.ticket i).terms
      (PriceData.ledger0965.ticket i).price (PriceData.ledger0965.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 26 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0965_0000 k

private theorem core0968 : (catalogue 968).count=8 ∧ (catalogue 968).axis=0 ∧
    Numbers.base0968=Block.rawMatrix (catalogue 968).count (catalogue 968) := by decide +kernel

private theorem windows0968_0000 (k : Fin 92) :
    Arithmetic.window (catalogue 968) PriceData.ledger0968 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 968) PriceData.ledger0968 8 0 Numbers.base0968
    (core0968).1 (core0968).2.1 (core0968).2.2 96 0 92 IntegerChecks.batch0968_0000 k

theorem numeric0968 (i : Fin PriceData.ledger0968.ticketCount) :
    Supported (catalogue 968) (PriceData.ledger0968.ticket i).terms
      (PriceData.ledger0968.ticket i).price (PriceData.ledger0968.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 92 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0968_0000 k

end Levine.BookPair.PriceArithmetic
