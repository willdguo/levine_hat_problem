import Levine.RankThreeLowModel
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile8448 : Holds test 8448 8452 :=
  @tile test 8448 4 (by kernel_check_true)

private theorem tile8452 : Holds test 8452 8456 :=
  @tile test 8452 4 (by kernel_check_true)

private theorem tile8456 : Holds test 8456 8460 :=
  @tile test 8456 4 (by kernel_check_true)

private theorem tile8460 : Holds test 8460 8464 :=
  @tile test 8460 4 (by kernel_check_true)

private theorem tile8464 : Holds test 8464 8468 :=
  @tile test 8464 4 (by kernel_check_true)

private theorem tile8468 : Holds test 8468 8472 :=
  @tile test 8468 4 (by kernel_check_true)

private theorem tile8472 : Holds test 8472 8476 :=
  @tile test 8472 4 (by kernel_check_true)

private theorem tile8476 : Holds test 8476 8480 :=
  @tile test 8476 4 (by kernel_check_true)

private theorem tile8480 : Holds test 8480 8484 :=
  @tile test 8480 4 (by kernel_check_true)

private theorem tile8484 : Holds test 8484 8488 :=
  @tile test 8484 4 (by kernel_check_true)

private theorem tile8488 : Holds test 8488 8492 :=
  @tile test 8488 4 (by kernel_check_true)

private theorem tile8492 : Holds test 8492 8496 :=
  @tile test 8492 4 (by kernel_check_true)

private theorem tile8496 : Holds test 8496 8500 :=
  @tile test 8496 4 (by kernel_check_true)

private theorem tile8500 : Holds test 8500 8504 :=
  @tile test 8500 4 (by kernel_check_true)

private theorem tile8504 : Holds test 8504 8508 :=
  @tile test 8504 4 (by kernel_check_true)

private theorem tile8508 : Holds test 8508 8512 :=
  @tile test 8508 4 (by kernel_check_true)

private theorem tile8512 : Holds test 8512 8516 :=
  @tile test 8512 4 (by kernel_check_true)

private theorem tile8516 : Holds test 8516 8520 :=
  @tile test 8516 4 (by kernel_check_true)

private theorem tile8520 : Holds test 8520 8524 :=
  @tile test 8520 4 (by kernel_check_true)

private theorem tile8524 : Holds test 8524 8528 :=
  @tile test 8524 4 (by kernel_check_true)

private theorem tile8528 : Holds test 8528 8532 :=
  @tile test 8528 4 (by kernel_check_true)

private theorem tile8532 : Holds test 8532 8536 :=
  @tile test 8532 4 (by kernel_check_true)

private theorem tile8536 : Holds test 8536 8540 :=
  @tile test 8536 4 (by kernel_check_true)

private theorem tile8540 : Holds test 8540 8544 :=
  @tile test 8540 4 (by kernel_check_true)

private theorem tile8544 : Holds test 8544 8548 :=
  @tile test 8544 4 (by kernel_check_true)

private theorem tile8548 : Holds test 8548 8552 :=
  @tile test 8548 4 (by kernel_check_true)

private theorem tile8552 : Holds test 8552 8556 :=
  @tile test 8552 4 (by kernel_check_true)

private theorem tile8556 : Holds test 8556 8560 :=
  @tile test 8556 4 (by kernel_check_true)

private theorem tile8560 : Holds test 8560 8564 :=
  @tile test 8560 4 (by kernel_check_true)

private theorem tile8564 : Holds test 8564 8568 :=
  @tile test 8564 4 (by kernel_check_true)

private theorem tile8568 : Holds test 8568 8572 :=
  @tile test 8568 4 (by kernel_check_true)

private theorem tile8572 : Holds test 8572 8576 :=
  @tile test 8572 4 (by kernel_check_true)

private theorem tile8576 : Holds test 8576 8580 :=
  @tile test 8576 4 (by kernel_check_true)

private theorem tile8580 : Holds test 8580 8584 :=
  @tile test 8580 4 (by kernel_check_true)

private theorem tile8584 : Holds test 8584 8588 :=
  @tile test 8584 4 (by kernel_check_true)

private theorem tile8588 : Holds test 8588 8592 :=
  @tile test 8588 4 (by kernel_check_true)

private theorem tile8592 : Holds test 8592 8596 :=
  @tile test 8592 4 (by kernel_check_true)

private theorem tile8596 : Holds test 8596 8600 :=
  @tile test 8596 4 (by kernel_check_true)

private theorem tile8600 : Holds test 8600 8604 :=
  @tile test 8600 4 (by kernel_check_true)

private theorem tile8604 : Holds test 8604 8608 :=
  @tile test 8604 4 (by kernel_check_true)

private theorem tile8608 : Holds test 8608 8612 :=
  @tile test 8608 4 (by kernel_check_true)

private theorem tile8612 : Holds test 8612 8616 :=
  @tile test 8612 4 (by kernel_check_true)

private theorem tile8616 : Holds test 8616 8620 :=
  @tile test 8616 4 (by kernel_check_true)

private theorem tile8620 : Holds test 8620 8624 :=
  @tile test 8620 4 (by kernel_check_true)

private theorem tile8624 : Holds test 8624 8628 :=
  @tile test 8624 4 (by kernel_check_true)

private theorem tile8628 : Holds test 8628 8632 :=
  @tile test 8628 4 (by kernel_check_true)

private theorem tile8632 : Holds test 8632 8636 :=
  @tile test 8632 4 (by kernel_check_true)

private theorem tile8636 : Holds test 8636 8640 :=
  @tile test 8636 4 (by kernel_check_true)

private theorem tile8640 : Holds test 8640 8644 :=
  @tile test 8640 4 (by kernel_check_true)

private theorem tile8644 : Holds test 8644 8648 :=
  @tile test 8644 4 (by kernel_check_true)

private theorem tile8648 : Holds test 8648 8652 :=
  @tile test 8648 4 (by kernel_check_true)

private theorem tile8652 : Holds test 8652 8656 :=
  @tile test 8652 4 (by kernel_check_true)

private theorem tile8656 : Holds test 8656 8660 :=
  @tile test 8656 4 (by kernel_check_true)

private theorem tile8660 : Holds test 8660 8664 :=
  @tile test 8660 4 (by kernel_check_true)

private theorem tile8664 : Holds test 8664 8668 :=
  @tile test 8664 4 (by kernel_check_true)

private theorem tile8668 : Holds test 8668 8672 :=
  @tile test 8668 4 (by kernel_check_true)

private theorem tile8672 : Holds test 8672 8676 :=
  @tile test 8672 4 (by kernel_check_true)

private theorem tile8676 : Holds test 8676 8680 :=
  @tile test 8676 4 (by kernel_check_true)

private theorem tile8680 : Holds test 8680 8684 :=
  @tile test 8680 4 (by kernel_check_true)

private theorem tile8684 : Holds test 8684 8688 :=
  @tile test 8684 4 (by kernel_check_true)

private theorem tile8688 : Holds test 8688 8692 :=
  @tile test 8688 4 (by kernel_check_true)

private theorem tile8692 : Holds test 8692 8696 :=
  @tile test 8692 4 (by kernel_check_true)

private theorem tile8696 : Holds test 8696 8700 :=
  @tile test 8696 4 (by kernel_check_true)

private theorem tile8700 : Holds test 8700 8704 :=
  @tile test 8700 4 (by kernel_check_true)

theorem rows8448 : Holds test 8448 8704 :=
  (join (join (join (join (join (join tile8448 tile8452) (join tile8456 tile8460)) (join (join tile8464 tile8468) (join tile8472 tile8476))) (join (join (join tile8480 tile8484) (join tile8488 tile8492)) (join (join tile8496 tile8500) (join tile8504 tile8508)))) (join (join (join (join tile8512 tile8516) (join tile8520 tile8524)) (join (join tile8528 tile8532) (join tile8536 tile8540))) (join (join (join tile8544 tile8548) (join tile8552 tile8556)) (join (join tile8560 tile8564) (join tile8568 tile8572))))) (join (join (join (join (join tile8576 tile8580) (join tile8584 tile8588)) (join (join tile8592 tile8596) (join tile8600 tile8604))) (join (join (join tile8608 tile8612) (join tile8616 tile8620)) (join (join tile8624 tile8628) (join tile8632 tile8636)))) (join (join (join (join tile8640 tile8644) (join tile8648 tile8652)) (join (join tile8656 tile8660) (join tile8664 tile8668))) (join (join (join tile8672 tile8676) (join tile8680 tile8684)) (join (join tile8688 tile8692) (join tile8696 tile8700))))))

end Levine.RankThreeLowModel
