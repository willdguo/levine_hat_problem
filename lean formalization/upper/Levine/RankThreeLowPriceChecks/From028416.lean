import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile28416 : Holds test 28416 28420 :=
  @tile test 28416 4 (by kernel_check_true)

private theorem tile28420 : Holds test 28420 28424 :=
  @tile test 28420 4 (by kernel_check_true)

private theorem tile28424 : Holds test 28424 28428 :=
  @tile test 28424 4 (by kernel_check_true)

private theorem tile28428 : Holds test 28428 28432 :=
  @tile test 28428 4 (by kernel_check_true)

private theorem tile28432 : Holds test 28432 28436 :=
  @tile test 28432 4 (by kernel_check_true)

private theorem tile28436 : Holds test 28436 28440 :=
  @tile test 28436 4 (by kernel_check_true)

private theorem tile28440 : Holds test 28440 28444 :=
  @tile test 28440 4 (by kernel_check_true)

private theorem tile28444 : Holds test 28444 28448 :=
  @tile test 28444 4 (by kernel_check_true)

private theorem tile28448 : Holds test 28448 28452 :=
  @tile test 28448 4 (by kernel_check_true)

private theorem tile28452 : Holds test 28452 28456 :=
  @tile test 28452 4 (by kernel_check_true)

private theorem tile28456 : Holds test 28456 28460 :=
  @tile test 28456 4 (by kernel_check_true)

private theorem tile28460 : Holds test 28460 28464 :=
  @tile test 28460 4 (by kernel_check_true)

private theorem tile28464 : Holds test 28464 28468 :=
  @tile test 28464 4 (by kernel_check_true)

private theorem tile28468 : Holds test 28468 28472 :=
  @tile test 28468 4 (by kernel_check_true)

private theorem tile28472 : Holds test 28472 28476 :=
  @tile test 28472 4 (by kernel_check_true)

private theorem tile28476 : Holds test 28476 28480 :=
  @tile test 28476 4 (by kernel_check_true)

private theorem tile28480 : Holds test 28480 28484 :=
  @tile test 28480 4 (by kernel_check_true)

private theorem tile28484 : Holds test 28484 28488 :=
  @tile test 28484 4 (by kernel_check_true)

private theorem tile28488 : Holds test 28488 28492 :=
  @tile test 28488 4 (by kernel_check_true)

private theorem tile28492 : Holds test 28492 28496 :=
  @tile test 28492 4 (by kernel_check_true)

private theorem tile28496 : Holds test 28496 28500 :=
  @tile test 28496 4 (by kernel_check_true)

private theorem tile28500 : Holds test 28500 28504 :=
  @tile test 28500 4 (by kernel_check_true)

private theorem tile28504 : Holds test 28504 28508 :=
  @tile test 28504 4 (by kernel_check_true)

private theorem tile28508 : Holds test 28508 28512 :=
  @tile test 28508 4 (by kernel_check_true)

private theorem tile28512 : Holds test 28512 28516 :=
  @tile test 28512 4 (by kernel_check_true)

private theorem tile28516 : Holds test 28516 28520 :=
  @tile test 28516 4 (by kernel_check_true)

private theorem tile28520 : Holds test 28520 28524 :=
  @tile test 28520 4 (by kernel_check_true)

private theorem tile28524 : Holds test 28524 28528 :=
  @tile test 28524 4 (by kernel_check_true)

private theorem tile28528 : Holds test 28528 28532 :=
  @tile test 28528 4 (by kernel_check_true)

private theorem tile28532 : Holds test 28532 28536 :=
  @tile test 28532 4 (by kernel_check_true)

private theorem tile28536 : Holds test 28536 28540 :=
  @tile test 28536 4 (by kernel_check_true)

private theorem tile28540 : Holds test 28540 28544 :=
  @tile test 28540 4 (by kernel_check_true)

private theorem tile28544 : Holds test 28544 28548 :=
  @tile test 28544 4 (by kernel_check_true)

private theorem tile28548 : Holds test 28548 28552 :=
  @tile test 28548 4 (by kernel_check_true)

private theorem tile28552 : Holds test 28552 28556 :=
  @tile test 28552 4 (by kernel_check_true)

private theorem tile28556 : Holds test 28556 28560 :=
  @tile test 28556 4 (by kernel_check_true)

private theorem tile28560 : Holds test 28560 28564 :=
  @tile test 28560 4 (by kernel_check_true)

private theorem tile28564 : Holds test 28564 28568 :=
  @tile test 28564 4 (by kernel_check_true)

private theorem tile28568 : Holds test 28568 28572 :=
  @tile test 28568 4 (by kernel_check_true)

private theorem tile28572 : Holds test 28572 28576 :=
  @tile test 28572 4 (by kernel_check_true)

private theorem tile28576 : Holds test 28576 28580 :=
  @tile test 28576 4 (by kernel_check_true)

private theorem tile28580 : Holds test 28580 28584 :=
  @tile test 28580 4 (by kernel_check_true)

private theorem tile28584 : Holds test 28584 28588 :=
  @tile test 28584 4 (by kernel_check_true)

private theorem tile28588 : Holds test 28588 28592 :=
  @tile test 28588 4 (by kernel_check_true)

private theorem tile28592 : Holds test 28592 28596 :=
  @tile test 28592 4 (by kernel_check_true)

private theorem tile28596 : Holds test 28596 28600 :=
  @tile test 28596 4 (by kernel_check_true)

private theorem tile28600 : Holds test 28600 28604 :=
  @tile test 28600 4 (by kernel_check_true)

private theorem tile28604 : Holds test 28604 28608 :=
  @tile test 28604 4 (by kernel_check_true)

private theorem tile28608 : Holds test 28608 28612 :=
  @tile test 28608 4 (by kernel_check_true)

private theorem tile28612 : Holds test 28612 28616 :=
  @tile test 28612 4 (by kernel_check_true)

private theorem tile28616 : Holds test 28616 28620 :=
  @tile test 28616 4 (by kernel_check_true)

private theorem tile28620 : Holds test 28620 28624 :=
  @tile test 28620 4 (by kernel_check_true)

private theorem tile28624 : Holds test 28624 28628 :=
  @tile test 28624 4 (by kernel_check_true)

private theorem tile28628 : Holds test 28628 28632 :=
  @tile test 28628 4 (by kernel_check_true)

private theorem tile28632 : Holds test 28632 28636 :=
  @tile test 28632 4 (by kernel_check_true)

private theorem tile28636 : Holds test 28636 28640 :=
  @tile test 28636 4 (by kernel_check_true)

private theorem tile28640 : Holds test 28640 28644 :=
  @tile test 28640 4 (by kernel_check_true)

private theorem tile28644 : Holds test 28644 28648 :=
  @tile test 28644 4 (by kernel_check_true)

private theorem tile28648 : Holds test 28648 28652 :=
  @tile test 28648 4 (by kernel_check_true)

private theorem tile28652 : Holds test 28652 28656 :=
  @tile test 28652 4 (by kernel_check_true)

private theorem tile28656 : Holds test 28656 28660 :=
  @tile test 28656 4 (by kernel_check_true)

private theorem tile28660 : Holds test 28660 28664 :=
  @tile test 28660 4 (by kernel_check_true)

private theorem tile28664 : Holds test 28664 28668 :=
  @tile test 28664 4 (by kernel_check_true)

private theorem tile28668 : Holds test 28668 28672 :=
  @tile test 28668 4 (by kernel_check_true)

theorem rows28416 : Holds test 28416 28672 :=
  (join (join (join (join (join (join tile28416 tile28420) (join tile28424 tile28428)) (join (join tile28432 tile28436) (join tile28440 tile28444))) (join (join (join tile28448 tile28452) (join tile28456 tile28460)) (join (join tile28464 tile28468) (join tile28472 tile28476)))) (join (join (join (join tile28480 tile28484) (join tile28488 tile28492)) (join (join tile28496 tile28500) (join tile28504 tile28508))) (join (join (join tile28512 tile28516) (join tile28520 tile28524)) (join (join tile28528 tile28532) (join tile28536 tile28540))))) (join (join (join (join (join tile28544 tile28548) (join tile28552 tile28556)) (join (join tile28560 tile28564) (join tile28568 tile28572))) (join (join (join tile28576 tile28580) (join tile28584 tile28588)) (join (join tile28592 tile28596) (join tile28600 tile28604)))) (join (join (join (join tile28608 tile28612) (join tile28616 tile28620)) (join (join tile28624 tile28628) (join tile28632 tile28636))) (join (join (join tile28640 tile28644) (join tile28648 tile28652)) (join (join tile28656 tile28660) (join tile28664 tile28668))))))

end Levine.RankThreeLowModel
