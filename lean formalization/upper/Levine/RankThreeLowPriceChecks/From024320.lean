import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile24320 : Holds test 24320 24324 :=
  @tile test 24320 4 (by kernel_check_true)

private theorem tile24324 : Holds test 24324 24328 :=
  @tile test 24324 4 (by kernel_check_true)

private theorem tile24328 : Holds test 24328 24332 :=
  @tile test 24328 4 (by kernel_check_true)

private theorem tile24332 : Holds test 24332 24336 :=
  @tile test 24332 4 (by kernel_check_true)

private theorem tile24336 : Holds test 24336 24340 :=
  @tile test 24336 4 (by kernel_check_true)

private theorem tile24340 : Holds test 24340 24344 :=
  @tile test 24340 4 (by kernel_check_true)

private theorem tile24344 : Holds test 24344 24348 :=
  @tile test 24344 4 (by kernel_check_true)

private theorem tile24348 : Holds test 24348 24352 :=
  @tile test 24348 4 (by kernel_check_true)

private theorem tile24352 : Holds test 24352 24356 :=
  @tile test 24352 4 (by kernel_check_true)

private theorem tile24356 : Holds test 24356 24360 :=
  @tile test 24356 4 (by kernel_check_true)

private theorem tile24360 : Holds test 24360 24364 :=
  @tile test 24360 4 (by kernel_check_true)

private theorem tile24364 : Holds test 24364 24368 :=
  @tile test 24364 4 (by kernel_check_true)

private theorem tile24368 : Holds test 24368 24372 :=
  @tile test 24368 4 (by kernel_check_true)

private theorem tile24372 : Holds test 24372 24376 :=
  @tile test 24372 4 (by kernel_check_true)

private theorem tile24376 : Holds test 24376 24380 :=
  @tile test 24376 4 (by kernel_check_true)

private theorem tile24380 : Holds test 24380 24384 :=
  @tile test 24380 4 (by kernel_check_true)

private theorem tile24384 : Holds test 24384 24388 :=
  @tile test 24384 4 (by kernel_check_true)

private theorem tile24388 : Holds test 24388 24392 :=
  @tile test 24388 4 (by kernel_check_true)

private theorem tile24392 : Holds test 24392 24396 :=
  @tile test 24392 4 (by kernel_check_true)

private theorem tile24396 : Holds test 24396 24400 :=
  @tile test 24396 4 (by kernel_check_true)

private theorem tile24400 : Holds test 24400 24404 :=
  @tile test 24400 4 (by kernel_check_true)

private theorem tile24404 : Holds test 24404 24408 :=
  @tile test 24404 4 (by kernel_check_true)

private theorem tile24408 : Holds test 24408 24412 :=
  @tile test 24408 4 (by kernel_check_true)

private theorem tile24412 : Holds test 24412 24416 :=
  @tile test 24412 4 (by kernel_check_true)

private theorem tile24416 : Holds test 24416 24420 :=
  @tile test 24416 4 (by kernel_check_true)

private theorem tile24420 : Holds test 24420 24424 :=
  @tile test 24420 4 (by kernel_check_true)

private theorem tile24424 : Holds test 24424 24428 :=
  @tile test 24424 4 (by kernel_check_true)

private theorem tile24428 : Holds test 24428 24432 :=
  @tile test 24428 4 (by kernel_check_true)

private theorem tile24432 : Holds test 24432 24436 :=
  @tile test 24432 4 (by kernel_check_true)

private theorem tile24436 : Holds test 24436 24440 :=
  @tile test 24436 4 (by kernel_check_true)

private theorem tile24440 : Holds test 24440 24444 :=
  @tile test 24440 4 (by kernel_check_true)

private theorem tile24444 : Holds test 24444 24448 :=
  @tile test 24444 4 (by kernel_check_true)

private theorem tile24448 : Holds test 24448 24452 :=
  @tile test 24448 4 (by kernel_check_true)

private theorem tile24452 : Holds test 24452 24456 :=
  @tile test 24452 4 (by kernel_check_true)

private theorem tile24456 : Holds test 24456 24460 :=
  @tile test 24456 4 (by kernel_check_true)

private theorem tile24460 : Holds test 24460 24464 :=
  @tile test 24460 4 (by kernel_check_true)

private theorem tile24464 : Holds test 24464 24468 :=
  @tile test 24464 4 (by kernel_check_true)

private theorem tile24468 : Holds test 24468 24472 :=
  @tile test 24468 4 (by kernel_check_true)

private theorem tile24472 : Holds test 24472 24476 :=
  @tile test 24472 4 (by kernel_check_true)

private theorem tile24476 : Holds test 24476 24480 :=
  @tile test 24476 4 (by kernel_check_true)

private theorem tile24480 : Holds test 24480 24484 :=
  @tile test 24480 4 (by kernel_check_true)

private theorem tile24484 : Holds test 24484 24488 :=
  @tile test 24484 4 (by kernel_check_true)

private theorem tile24488 : Holds test 24488 24492 :=
  @tile test 24488 4 (by kernel_check_true)

private theorem tile24492 : Holds test 24492 24496 :=
  @tile test 24492 4 (by kernel_check_true)

private theorem tile24496 : Holds test 24496 24500 :=
  @tile test 24496 4 (by kernel_check_true)

private theorem tile24500 : Holds test 24500 24504 :=
  @tile test 24500 4 (by kernel_check_true)

private theorem tile24504 : Holds test 24504 24508 :=
  @tile test 24504 4 (by kernel_check_true)

private theorem tile24508 : Holds test 24508 24512 :=
  @tile test 24508 4 (by kernel_check_true)

private theorem tile24512 : Holds test 24512 24516 :=
  @tile test 24512 4 (by kernel_check_true)

private theorem tile24516 : Holds test 24516 24520 :=
  @tile test 24516 4 (by kernel_check_true)

private theorem tile24520 : Holds test 24520 24524 :=
  @tile test 24520 4 (by kernel_check_true)

private theorem tile24524 : Holds test 24524 24528 :=
  @tile test 24524 4 (by kernel_check_true)

private theorem tile24528 : Holds test 24528 24532 :=
  @tile test 24528 4 (by kernel_check_true)

private theorem tile24532 : Holds test 24532 24536 :=
  @tile test 24532 4 (by kernel_check_true)

private theorem tile24536 : Holds test 24536 24540 :=
  @tile test 24536 4 (by kernel_check_true)

private theorem tile24540 : Holds test 24540 24544 :=
  @tile test 24540 4 (by kernel_check_true)

private theorem tile24544 : Holds test 24544 24548 :=
  @tile test 24544 4 (by kernel_check_true)

private theorem tile24548 : Holds test 24548 24552 :=
  @tile test 24548 4 (by kernel_check_true)

private theorem tile24552 : Holds test 24552 24556 :=
  @tile test 24552 4 (by kernel_check_true)

private theorem tile24556 : Holds test 24556 24560 :=
  @tile test 24556 4 (by kernel_check_true)

private theorem tile24560 : Holds test 24560 24564 :=
  @tile test 24560 4 (by kernel_check_true)

private theorem tile24564 : Holds test 24564 24568 :=
  @tile test 24564 4 (by kernel_check_true)

private theorem tile24568 : Holds test 24568 24572 :=
  @tile test 24568 4 (by kernel_check_true)

private theorem tile24572 : Holds test 24572 24576 :=
  @tile test 24572 4 (by kernel_check_true)

theorem rows24320 : Holds test 24320 24576 :=
  (join (join (join (join (join (join tile24320 tile24324) (join tile24328 tile24332)) (join (join tile24336 tile24340) (join tile24344 tile24348))) (join (join (join tile24352 tile24356) (join tile24360 tile24364)) (join (join tile24368 tile24372) (join tile24376 tile24380)))) (join (join (join (join tile24384 tile24388) (join tile24392 tile24396)) (join (join tile24400 tile24404) (join tile24408 tile24412))) (join (join (join tile24416 tile24420) (join tile24424 tile24428)) (join (join tile24432 tile24436) (join tile24440 tile24444))))) (join (join (join (join (join tile24448 tile24452) (join tile24456 tile24460)) (join (join tile24464 tile24468) (join tile24472 tile24476))) (join (join (join tile24480 tile24484) (join tile24488 tile24492)) (join (join tile24496 tile24500) (join tile24504 tile24508)))) (join (join (join (join tile24512 tile24516) (join tile24520 tile24524)) (join (join tile24528 tile24532) (join tile24536 tile24540))) (join (join (join tile24544 tile24548) (join tile24552 tile24556)) (join (join tile24560 tile24564) (join tile24568 tile24572))))))

end Levine.RankThreeLowModel
