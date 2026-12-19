import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile15360 : Holds test 15360 15364 :=
  @tile test 15360 4 (by kernel_check_true)

private theorem tile15364 : Holds test 15364 15368 :=
  @tile test 15364 4 (by kernel_check_true)

private theorem tile15368 : Holds test 15368 15372 :=
  @tile test 15368 4 (by kernel_check_true)

private theorem tile15372 : Holds test 15372 15376 :=
  @tile test 15372 4 (by kernel_check_true)

private theorem tile15376 : Holds test 15376 15380 :=
  @tile test 15376 4 (by kernel_check_true)

private theorem tile15380 : Holds test 15380 15384 :=
  @tile test 15380 4 (by kernel_check_true)

private theorem tile15384 : Holds test 15384 15388 :=
  @tile test 15384 4 (by kernel_check_true)

private theorem tile15388 : Holds test 15388 15392 :=
  @tile test 15388 4 (by kernel_check_true)

private theorem tile15392 : Holds test 15392 15396 :=
  @tile test 15392 4 (by kernel_check_true)

private theorem tile15396 : Holds test 15396 15400 :=
  @tile test 15396 4 (by kernel_check_true)

private theorem tile15400 : Holds test 15400 15404 :=
  @tile test 15400 4 (by kernel_check_true)

private theorem tile15404 : Holds test 15404 15408 :=
  @tile test 15404 4 (by kernel_check_true)

private theorem tile15408 : Holds test 15408 15412 :=
  @tile test 15408 4 (by kernel_check_true)

private theorem tile15412 : Holds test 15412 15416 :=
  @tile test 15412 4 (by kernel_check_true)

private theorem tile15416 : Holds test 15416 15420 :=
  @tile test 15416 4 (by kernel_check_true)

private theorem tile15420 : Holds test 15420 15424 :=
  @tile test 15420 4 (by kernel_check_true)

private theorem tile15424 : Holds test 15424 15428 :=
  @tile test 15424 4 (by kernel_check_true)

private theorem tile15428 : Holds test 15428 15432 :=
  @tile test 15428 4 (by kernel_check_true)

private theorem tile15432 : Holds test 15432 15436 :=
  @tile test 15432 4 (by kernel_check_true)

private theorem tile15436 : Holds test 15436 15440 :=
  @tile test 15436 4 (by kernel_check_true)

private theorem tile15440 : Holds test 15440 15444 :=
  @tile test 15440 4 (by kernel_check_true)

private theorem tile15444 : Holds test 15444 15448 :=
  @tile test 15444 4 (by kernel_check_true)

private theorem tile15448 : Holds test 15448 15452 :=
  @tile test 15448 4 (by kernel_check_true)

private theorem tile15452 : Holds test 15452 15456 :=
  @tile test 15452 4 (by kernel_check_true)

private theorem tile15456 : Holds test 15456 15460 :=
  @tile test 15456 4 (by kernel_check_true)

private theorem tile15460 : Holds test 15460 15464 :=
  @tile test 15460 4 (by kernel_check_true)

private theorem tile15464 : Holds test 15464 15468 :=
  @tile test 15464 4 (by kernel_check_true)

private theorem tile15468 : Holds test 15468 15472 :=
  @tile test 15468 4 (by kernel_check_true)

private theorem tile15472 : Holds test 15472 15476 :=
  @tile test 15472 4 (by kernel_check_true)

private theorem tile15476 : Holds test 15476 15480 :=
  @tile test 15476 4 (by kernel_check_true)

private theorem tile15480 : Holds test 15480 15484 :=
  @tile test 15480 4 (by kernel_check_true)

private theorem tile15484 : Holds test 15484 15488 :=
  @tile test 15484 4 (by kernel_check_true)

private theorem tile15488 : Holds test 15488 15492 :=
  @tile test 15488 4 (by kernel_check_true)

private theorem tile15492 : Holds test 15492 15496 :=
  @tile test 15492 4 (by kernel_check_true)

private theorem tile15496 : Holds test 15496 15500 :=
  @tile test 15496 4 (by kernel_check_true)

private theorem tile15500 : Holds test 15500 15504 :=
  @tile test 15500 4 (by kernel_check_true)

private theorem tile15504 : Holds test 15504 15508 :=
  @tile test 15504 4 (by kernel_check_true)

private theorem tile15508 : Holds test 15508 15512 :=
  @tile test 15508 4 (by kernel_check_true)

private theorem tile15512 : Holds test 15512 15516 :=
  @tile test 15512 4 (by kernel_check_true)

private theorem tile15516 : Holds test 15516 15520 :=
  @tile test 15516 4 (by kernel_check_true)

private theorem tile15520 : Holds test 15520 15524 :=
  @tile test 15520 4 (by kernel_check_true)

private theorem tile15524 : Holds test 15524 15528 :=
  @tile test 15524 4 (by kernel_check_true)

private theorem tile15528 : Holds test 15528 15532 :=
  @tile test 15528 4 (by kernel_check_true)

private theorem tile15532 : Holds test 15532 15536 :=
  @tile test 15532 4 (by kernel_check_true)

private theorem tile15536 : Holds test 15536 15540 :=
  @tile test 15536 4 (by kernel_check_true)

private theorem tile15540 : Holds test 15540 15544 :=
  @tile test 15540 4 (by kernel_check_true)

private theorem tile15544 : Holds test 15544 15548 :=
  @tile test 15544 4 (by kernel_check_true)

private theorem tile15548 : Holds test 15548 15552 :=
  @tile test 15548 4 (by kernel_check_true)

private theorem tile15552 : Holds test 15552 15556 :=
  @tile test 15552 4 (by kernel_check_true)

private theorem tile15556 : Holds test 15556 15560 :=
  @tile test 15556 4 (by kernel_check_true)

private theorem tile15560 : Holds test 15560 15564 :=
  @tile test 15560 4 (by kernel_check_true)

private theorem tile15564 : Holds test 15564 15568 :=
  @tile test 15564 4 (by kernel_check_true)

private theorem tile15568 : Holds test 15568 15572 :=
  @tile test 15568 4 (by kernel_check_true)

private theorem tile15572 : Holds test 15572 15576 :=
  @tile test 15572 4 (by kernel_check_true)

private theorem tile15576 : Holds test 15576 15580 :=
  @tile test 15576 4 (by kernel_check_true)

private theorem tile15580 : Holds test 15580 15584 :=
  @tile test 15580 4 (by kernel_check_true)

private theorem tile15584 : Holds test 15584 15588 :=
  @tile test 15584 4 (by kernel_check_true)

private theorem tile15588 : Holds test 15588 15592 :=
  @tile test 15588 4 (by kernel_check_true)

private theorem tile15592 : Holds test 15592 15596 :=
  @tile test 15592 4 (by kernel_check_true)

private theorem tile15596 : Holds test 15596 15600 :=
  @tile test 15596 4 (by kernel_check_true)

private theorem tile15600 : Holds test 15600 15604 :=
  @tile test 15600 4 (by kernel_check_true)

private theorem tile15604 : Holds test 15604 15608 :=
  @tile test 15604 4 (by kernel_check_true)

private theorem tile15608 : Holds test 15608 15612 :=
  @tile test 15608 4 (by kernel_check_true)

private theorem tile15612 : Holds test 15612 15616 :=
  @tile test 15612 4 (by kernel_check_true)

theorem rows15360 : Holds test 15360 15616 :=
  (join (join (join (join (join (join tile15360 tile15364) (join tile15368 tile15372)) (join (join tile15376 tile15380) (join tile15384 tile15388))) (join (join (join tile15392 tile15396) (join tile15400 tile15404)) (join (join tile15408 tile15412) (join tile15416 tile15420)))) (join (join (join (join tile15424 tile15428) (join tile15432 tile15436)) (join (join tile15440 tile15444) (join tile15448 tile15452))) (join (join (join tile15456 tile15460) (join tile15464 tile15468)) (join (join tile15472 tile15476) (join tile15480 tile15484))))) (join (join (join (join (join tile15488 tile15492) (join tile15496 tile15500)) (join (join tile15504 tile15508) (join tile15512 tile15516))) (join (join (join tile15520 tile15524) (join tile15528 tile15532)) (join (join tile15536 tile15540) (join tile15544 tile15548)))) (join (join (join (join tile15552 tile15556) (join tile15560 tile15564)) (join (join tile15568 tile15572) (join tile15576 tile15580))) (join (join (join tile15584 tile15588) (join tile15592 tile15596)) (join (join tile15600 tile15604) (join tile15608 tile15612))))))

end Levine.RankThreeLowModel
