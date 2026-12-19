import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile18432 : Holds test 18432 18436 :=
  @tile test 18432 4 (by kernel_check_true)

private theorem tile18436 : Holds test 18436 18440 :=
  @tile test 18436 4 (by kernel_check_true)

private theorem tile18440 : Holds test 18440 18444 :=
  @tile test 18440 4 (by kernel_check_true)

private theorem tile18444 : Holds test 18444 18448 :=
  @tile test 18444 4 (by kernel_check_true)

private theorem tile18448 : Holds test 18448 18452 :=
  @tile test 18448 4 (by kernel_check_true)

private theorem tile18452 : Holds test 18452 18456 :=
  @tile test 18452 4 (by kernel_check_true)

private theorem tile18456 : Holds test 18456 18460 :=
  @tile test 18456 4 (by kernel_check_true)

private theorem tile18460 : Holds test 18460 18464 :=
  @tile test 18460 4 (by kernel_check_true)

private theorem tile18464 : Holds test 18464 18468 :=
  @tile test 18464 4 (by kernel_check_true)

private theorem tile18468 : Holds test 18468 18472 :=
  @tile test 18468 4 (by kernel_check_true)

private theorem tile18472 : Holds test 18472 18476 :=
  @tile test 18472 4 (by kernel_check_true)

private theorem tile18476 : Holds test 18476 18480 :=
  @tile test 18476 4 (by kernel_check_true)

private theorem tile18480 : Holds test 18480 18484 :=
  @tile test 18480 4 (by kernel_check_true)

private theorem tile18484 : Holds test 18484 18488 :=
  @tile test 18484 4 (by kernel_check_true)

private theorem tile18488 : Holds test 18488 18492 :=
  @tile test 18488 4 (by kernel_check_true)

private theorem tile18492 : Holds test 18492 18496 :=
  @tile test 18492 4 (by kernel_check_true)

private theorem tile18496 : Holds test 18496 18500 :=
  @tile test 18496 4 (by kernel_check_true)

private theorem tile18500 : Holds test 18500 18504 :=
  @tile test 18500 4 (by kernel_check_true)

private theorem tile18504 : Holds test 18504 18508 :=
  @tile test 18504 4 (by kernel_check_true)

private theorem tile18508 : Holds test 18508 18512 :=
  @tile test 18508 4 (by kernel_check_true)

private theorem tile18512 : Holds test 18512 18516 :=
  @tile test 18512 4 (by kernel_check_true)

private theorem tile18516 : Holds test 18516 18520 :=
  @tile test 18516 4 (by kernel_check_true)

private theorem tile18520 : Holds test 18520 18524 :=
  @tile test 18520 4 (by kernel_check_true)

private theorem tile18524 : Holds test 18524 18528 :=
  @tile test 18524 4 (by kernel_check_true)

private theorem tile18528 : Holds test 18528 18532 :=
  @tile test 18528 4 (by kernel_check_true)

private theorem tile18532 : Holds test 18532 18536 :=
  @tile test 18532 4 (by kernel_check_true)

private theorem tile18536 : Holds test 18536 18540 :=
  @tile test 18536 4 (by kernel_check_true)

private theorem tile18540 : Holds test 18540 18544 :=
  @tile test 18540 4 (by kernel_check_true)

private theorem tile18544 : Holds test 18544 18548 :=
  @tile test 18544 4 (by kernel_check_true)

private theorem tile18548 : Holds test 18548 18552 :=
  @tile test 18548 4 (by kernel_check_true)

private theorem tile18552 : Holds test 18552 18556 :=
  @tile test 18552 4 (by kernel_check_true)

private theorem tile18556 : Holds test 18556 18560 :=
  @tile test 18556 4 (by kernel_check_true)

private theorem tile18560 : Holds test 18560 18564 :=
  @tile test 18560 4 (by kernel_check_true)

private theorem tile18564 : Holds test 18564 18568 :=
  @tile test 18564 4 (by kernel_check_true)

private theorem tile18568 : Holds test 18568 18572 :=
  @tile test 18568 4 (by kernel_check_true)

private theorem tile18572 : Holds test 18572 18576 :=
  @tile test 18572 4 (by kernel_check_true)

private theorem tile18576 : Holds test 18576 18580 :=
  @tile test 18576 4 (by kernel_check_true)

private theorem tile18580 : Holds test 18580 18584 :=
  @tile test 18580 4 (by kernel_check_true)

private theorem tile18584 : Holds test 18584 18588 :=
  @tile test 18584 4 (by kernel_check_true)

private theorem tile18588 : Holds test 18588 18592 :=
  @tile test 18588 4 (by kernel_check_true)

private theorem tile18592 : Holds test 18592 18596 :=
  @tile test 18592 4 (by kernel_check_true)

private theorem tile18596 : Holds test 18596 18600 :=
  @tile test 18596 4 (by kernel_check_true)

private theorem tile18600 : Holds test 18600 18604 :=
  @tile test 18600 4 (by kernel_check_true)

private theorem tile18604 : Holds test 18604 18608 :=
  @tile test 18604 4 (by kernel_check_true)

private theorem tile18608 : Holds test 18608 18612 :=
  @tile test 18608 4 (by kernel_check_true)

private theorem tile18612 : Holds test 18612 18616 :=
  @tile test 18612 4 (by kernel_check_true)

private theorem tile18616 : Holds test 18616 18620 :=
  @tile test 18616 4 (by kernel_check_true)

private theorem tile18620 : Holds test 18620 18624 :=
  @tile test 18620 4 (by kernel_check_true)

private theorem tile18624 : Holds test 18624 18628 :=
  @tile test 18624 4 (by kernel_check_true)

private theorem tile18628 : Holds test 18628 18632 :=
  @tile test 18628 4 (by kernel_check_true)

private theorem tile18632 : Holds test 18632 18636 :=
  @tile test 18632 4 (by kernel_check_true)

private theorem tile18636 : Holds test 18636 18640 :=
  @tile test 18636 4 (by kernel_check_true)

private theorem tile18640 : Holds test 18640 18644 :=
  @tile test 18640 4 (by kernel_check_true)

private theorem tile18644 : Holds test 18644 18648 :=
  @tile test 18644 4 (by kernel_check_true)

private theorem tile18648 : Holds test 18648 18652 :=
  @tile test 18648 4 (by kernel_check_true)

private theorem tile18652 : Holds test 18652 18656 :=
  @tile test 18652 4 (by kernel_check_true)

private theorem tile18656 : Holds test 18656 18660 :=
  @tile test 18656 4 (by kernel_check_true)

private theorem tile18660 : Holds test 18660 18664 :=
  @tile test 18660 4 (by kernel_check_true)

private theorem tile18664 : Holds test 18664 18668 :=
  @tile test 18664 4 (by kernel_check_true)

private theorem tile18668 : Holds test 18668 18672 :=
  @tile test 18668 4 (by kernel_check_true)

private theorem tile18672 : Holds test 18672 18676 :=
  @tile test 18672 4 (by kernel_check_true)

private theorem tile18676 : Holds test 18676 18680 :=
  @tile test 18676 4 (by kernel_check_true)

private theorem tile18680 : Holds test 18680 18684 :=
  @tile test 18680 4 (by kernel_check_true)

private theorem tile18684 : Holds test 18684 18688 :=
  @tile test 18684 4 (by kernel_check_true)

theorem rows18432 : Holds test 18432 18688 :=
  (join (join (join (join (join (join tile18432 tile18436) (join tile18440 tile18444)) (join (join tile18448 tile18452) (join tile18456 tile18460))) (join (join (join tile18464 tile18468) (join tile18472 tile18476)) (join (join tile18480 tile18484) (join tile18488 tile18492)))) (join (join (join (join tile18496 tile18500) (join tile18504 tile18508)) (join (join tile18512 tile18516) (join tile18520 tile18524))) (join (join (join tile18528 tile18532) (join tile18536 tile18540)) (join (join tile18544 tile18548) (join tile18552 tile18556))))) (join (join (join (join (join tile18560 tile18564) (join tile18568 tile18572)) (join (join tile18576 tile18580) (join tile18584 tile18588))) (join (join (join tile18592 tile18596) (join tile18600 tile18604)) (join (join tile18608 tile18612) (join tile18616 tile18620)))) (join (join (join (join tile18624 tile18628) (join tile18632 tile18636)) (join (join tile18640 tile18644) (join tile18648 tile18652))) (join (join (join tile18656 tile18660) (join tile18664 tile18668)) (join (join tile18672 tile18676) (join tile18680 tile18684))))))

end Levine.RankThreeLowModel
