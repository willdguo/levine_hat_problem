import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile14336 : Holds test 14336 14340 :=
  @tile test 14336 4 (by kernel_check_true)

private theorem tile14340 : Holds test 14340 14344 :=
  @tile test 14340 4 (by kernel_check_true)

private theorem tile14344 : Holds test 14344 14348 :=
  @tile test 14344 4 (by kernel_check_true)

private theorem tile14348 : Holds test 14348 14352 :=
  @tile test 14348 4 (by kernel_check_true)

private theorem tile14352 : Holds test 14352 14356 :=
  @tile test 14352 4 (by kernel_check_true)

private theorem tile14356 : Holds test 14356 14360 :=
  @tile test 14356 4 (by kernel_check_true)

private theorem tile14360 : Holds test 14360 14364 :=
  @tile test 14360 4 (by kernel_check_true)

private theorem tile14364 : Holds test 14364 14368 :=
  @tile test 14364 4 (by kernel_check_true)

private theorem tile14368 : Holds test 14368 14372 :=
  @tile test 14368 4 (by kernel_check_true)

private theorem tile14372 : Holds test 14372 14376 :=
  @tile test 14372 4 (by kernel_check_true)

private theorem tile14376 : Holds test 14376 14380 :=
  @tile test 14376 4 (by kernel_check_true)

private theorem tile14380 : Holds test 14380 14384 :=
  @tile test 14380 4 (by kernel_check_true)

private theorem tile14384 : Holds test 14384 14388 :=
  @tile test 14384 4 (by kernel_check_true)

private theorem tile14388 : Holds test 14388 14392 :=
  @tile test 14388 4 (by kernel_check_true)

private theorem tile14392 : Holds test 14392 14396 :=
  @tile test 14392 4 (by kernel_check_true)

private theorem tile14396 : Holds test 14396 14400 :=
  @tile test 14396 4 (by kernel_check_true)

private theorem tile14400 : Holds test 14400 14404 :=
  @tile test 14400 4 (by kernel_check_true)

private theorem tile14404 : Holds test 14404 14408 :=
  @tile test 14404 4 (by kernel_check_true)

private theorem tile14408 : Holds test 14408 14412 :=
  @tile test 14408 4 (by kernel_check_true)

private theorem tile14412 : Holds test 14412 14416 :=
  @tile test 14412 4 (by kernel_check_true)

private theorem tile14416 : Holds test 14416 14420 :=
  @tile test 14416 4 (by kernel_check_true)

private theorem tile14420 : Holds test 14420 14424 :=
  @tile test 14420 4 (by kernel_check_true)

private theorem tile14424 : Holds test 14424 14428 :=
  @tile test 14424 4 (by kernel_check_true)

private theorem tile14428 : Holds test 14428 14432 :=
  @tile test 14428 4 (by kernel_check_true)

private theorem tile14432 : Holds test 14432 14436 :=
  @tile test 14432 4 (by kernel_check_true)

private theorem tile14436 : Holds test 14436 14440 :=
  @tile test 14436 4 (by kernel_check_true)

private theorem tile14440 : Holds test 14440 14444 :=
  @tile test 14440 4 (by kernel_check_true)

private theorem tile14444 : Holds test 14444 14448 :=
  @tile test 14444 4 (by kernel_check_true)

private theorem tile14448 : Holds test 14448 14452 :=
  @tile test 14448 4 (by kernel_check_true)

private theorem tile14452 : Holds test 14452 14456 :=
  @tile test 14452 4 (by kernel_check_true)

private theorem tile14456 : Holds test 14456 14460 :=
  @tile test 14456 4 (by kernel_check_true)

private theorem tile14460 : Holds test 14460 14464 :=
  @tile test 14460 4 (by kernel_check_true)

private theorem tile14464 : Holds test 14464 14468 :=
  @tile test 14464 4 (by kernel_check_true)

private theorem tile14468 : Holds test 14468 14472 :=
  @tile test 14468 4 (by kernel_check_true)

private theorem tile14472 : Holds test 14472 14476 :=
  @tile test 14472 4 (by kernel_check_true)

private theorem tile14476 : Holds test 14476 14480 :=
  @tile test 14476 4 (by kernel_check_true)

private theorem tile14480 : Holds test 14480 14484 :=
  @tile test 14480 4 (by kernel_check_true)

private theorem tile14484 : Holds test 14484 14488 :=
  @tile test 14484 4 (by kernel_check_true)

private theorem tile14488 : Holds test 14488 14492 :=
  @tile test 14488 4 (by kernel_check_true)

private theorem tile14492 : Holds test 14492 14496 :=
  @tile test 14492 4 (by kernel_check_true)

private theorem tile14496 : Holds test 14496 14500 :=
  @tile test 14496 4 (by kernel_check_true)

private theorem tile14500 : Holds test 14500 14504 :=
  @tile test 14500 4 (by kernel_check_true)

private theorem tile14504 : Holds test 14504 14508 :=
  @tile test 14504 4 (by kernel_check_true)

private theorem tile14508 : Holds test 14508 14512 :=
  @tile test 14508 4 (by kernel_check_true)

private theorem tile14512 : Holds test 14512 14516 :=
  @tile test 14512 4 (by kernel_check_true)

private theorem tile14516 : Holds test 14516 14520 :=
  @tile test 14516 4 (by kernel_check_true)

private theorem tile14520 : Holds test 14520 14524 :=
  @tile test 14520 4 (by kernel_check_true)

private theorem tile14524 : Holds test 14524 14528 :=
  @tile test 14524 4 (by kernel_check_true)

private theorem tile14528 : Holds test 14528 14532 :=
  @tile test 14528 4 (by kernel_check_true)

private theorem tile14532 : Holds test 14532 14536 :=
  @tile test 14532 4 (by kernel_check_true)

private theorem tile14536 : Holds test 14536 14540 :=
  @tile test 14536 4 (by kernel_check_true)

private theorem tile14540 : Holds test 14540 14544 :=
  @tile test 14540 4 (by kernel_check_true)

private theorem tile14544 : Holds test 14544 14548 :=
  @tile test 14544 4 (by kernel_check_true)

private theorem tile14548 : Holds test 14548 14552 :=
  @tile test 14548 4 (by kernel_check_true)

private theorem tile14552 : Holds test 14552 14556 :=
  @tile test 14552 4 (by kernel_check_true)

private theorem tile14556 : Holds test 14556 14560 :=
  @tile test 14556 4 (by kernel_check_true)

private theorem tile14560 : Holds test 14560 14564 :=
  @tile test 14560 4 (by kernel_check_true)

private theorem tile14564 : Holds test 14564 14568 :=
  @tile test 14564 4 (by kernel_check_true)

private theorem tile14568 : Holds test 14568 14572 :=
  @tile test 14568 4 (by kernel_check_true)

private theorem tile14572 : Holds test 14572 14576 :=
  @tile test 14572 4 (by kernel_check_true)

private theorem tile14576 : Holds test 14576 14580 :=
  @tile test 14576 4 (by kernel_check_true)

private theorem tile14580 : Holds test 14580 14584 :=
  @tile test 14580 4 (by kernel_check_true)

private theorem tile14584 : Holds test 14584 14588 :=
  @tile test 14584 4 (by kernel_check_true)

private theorem tile14588 : Holds test 14588 14592 :=
  @tile test 14588 4 (by kernel_check_true)

theorem rows14336 : Holds test 14336 14592 :=
  (join (join (join (join (join (join tile14336 tile14340) (join tile14344 tile14348)) (join (join tile14352 tile14356) (join tile14360 tile14364))) (join (join (join tile14368 tile14372) (join tile14376 tile14380)) (join (join tile14384 tile14388) (join tile14392 tile14396)))) (join (join (join (join tile14400 tile14404) (join tile14408 tile14412)) (join (join tile14416 tile14420) (join tile14424 tile14428))) (join (join (join tile14432 tile14436) (join tile14440 tile14444)) (join (join tile14448 tile14452) (join tile14456 tile14460))))) (join (join (join (join (join tile14464 tile14468) (join tile14472 tile14476)) (join (join tile14480 tile14484) (join tile14488 tile14492))) (join (join (join tile14496 tile14500) (join tile14504 tile14508)) (join (join tile14512 tile14516) (join tile14520 tile14524)))) (join (join (join (join tile14528 tile14532) (join tile14536 tile14540)) (join (join tile14544 tile14548) (join tile14552 tile14556))) (join (join (join tile14560 tile14564) (join tile14568 tile14572)) (join (join tile14576 tile14580) (join tile14584 tile14588))))))

end Levine.RankThreeLowModel
