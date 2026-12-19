import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile5376 : Holds test 5376 5380 :=
  @tile test 5376 4 (by kernel_check_true)

private theorem tile5380 : Holds test 5380 5384 :=
  @tile test 5380 4 (by kernel_check_true)

private theorem tile5384 : Holds test 5384 5388 :=
  @tile test 5384 4 (by kernel_check_true)

private theorem tile5388 : Holds test 5388 5392 :=
  @tile test 5388 4 (by kernel_check_true)

private theorem tile5392 : Holds test 5392 5396 :=
  @tile test 5392 4 (by kernel_check_true)

private theorem tile5396 : Holds test 5396 5400 :=
  @tile test 5396 4 (by kernel_check_true)

private theorem tile5400 : Holds test 5400 5404 :=
  @tile test 5400 4 (by kernel_check_true)

private theorem tile5404 : Holds test 5404 5408 :=
  @tile test 5404 4 (by kernel_check_true)

private theorem tile5408 : Holds test 5408 5412 :=
  @tile test 5408 4 (by kernel_check_true)

private theorem tile5412 : Holds test 5412 5416 :=
  @tile test 5412 4 (by kernel_check_true)

private theorem tile5416 : Holds test 5416 5420 :=
  @tile test 5416 4 (by kernel_check_true)

private theorem tile5420 : Holds test 5420 5424 :=
  @tile test 5420 4 (by kernel_check_true)

private theorem tile5424 : Holds test 5424 5428 :=
  @tile test 5424 4 (by kernel_check_true)

private theorem tile5428 : Holds test 5428 5432 :=
  @tile test 5428 4 (by kernel_check_true)

private theorem tile5432 : Holds test 5432 5436 :=
  @tile test 5432 4 (by kernel_check_true)

private theorem tile5436 : Holds test 5436 5440 :=
  @tile test 5436 4 (by kernel_check_true)

private theorem tile5440 : Holds test 5440 5444 :=
  @tile test 5440 4 (by kernel_check_true)

private theorem tile5444 : Holds test 5444 5448 :=
  @tile test 5444 4 (by kernel_check_true)

private theorem tile5448 : Holds test 5448 5452 :=
  @tile test 5448 4 (by kernel_check_true)

private theorem tile5452 : Holds test 5452 5456 :=
  @tile test 5452 4 (by kernel_check_true)

private theorem tile5456 : Holds test 5456 5460 :=
  @tile test 5456 4 (by kernel_check_true)

private theorem tile5460 : Holds test 5460 5464 :=
  @tile test 5460 4 (by kernel_check_true)

private theorem tile5464 : Holds test 5464 5468 :=
  @tile test 5464 4 (by kernel_check_true)

private theorem tile5468 : Holds test 5468 5472 :=
  @tile test 5468 4 (by kernel_check_true)

private theorem tile5472 : Holds test 5472 5476 :=
  @tile test 5472 4 (by kernel_check_true)

private theorem tile5476 : Holds test 5476 5480 :=
  @tile test 5476 4 (by kernel_check_true)

private theorem tile5480 : Holds test 5480 5484 :=
  @tile test 5480 4 (by kernel_check_true)

private theorem tile5484 : Holds test 5484 5488 :=
  @tile test 5484 4 (by kernel_check_true)

private theorem tile5488 : Holds test 5488 5492 :=
  @tile test 5488 4 (by kernel_check_true)

private theorem tile5492 : Holds test 5492 5496 :=
  @tile test 5492 4 (by kernel_check_true)

private theorem tile5496 : Holds test 5496 5500 :=
  @tile test 5496 4 (by kernel_check_true)

private theorem tile5500 : Holds test 5500 5504 :=
  @tile test 5500 4 (by kernel_check_true)

private theorem tile5504 : Holds test 5504 5508 :=
  @tile test 5504 4 (by kernel_check_true)

private theorem tile5508 : Holds test 5508 5512 :=
  @tile test 5508 4 (by kernel_check_true)

private theorem tile5512 : Holds test 5512 5516 :=
  @tile test 5512 4 (by kernel_check_true)

private theorem tile5516 : Holds test 5516 5520 :=
  @tile test 5516 4 (by kernel_check_true)

private theorem tile5520 : Holds test 5520 5524 :=
  @tile test 5520 4 (by kernel_check_true)

private theorem tile5524 : Holds test 5524 5528 :=
  @tile test 5524 4 (by kernel_check_true)

private theorem tile5528 : Holds test 5528 5532 :=
  @tile test 5528 4 (by kernel_check_true)

private theorem tile5532 : Holds test 5532 5536 :=
  @tile test 5532 4 (by kernel_check_true)

private theorem tile5536 : Holds test 5536 5540 :=
  @tile test 5536 4 (by kernel_check_true)

private theorem tile5540 : Holds test 5540 5544 :=
  @tile test 5540 4 (by kernel_check_true)

private theorem tile5544 : Holds test 5544 5548 :=
  @tile test 5544 4 (by kernel_check_true)

private theorem tile5548 : Holds test 5548 5552 :=
  @tile test 5548 4 (by kernel_check_true)

private theorem tile5552 : Holds test 5552 5556 :=
  @tile test 5552 4 (by kernel_check_true)

private theorem tile5556 : Holds test 5556 5560 :=
  @tile test 5556 4 (by kernel_check_true)

private theorem tile5560 : Holds test 5560 5564 :=
  @tile test 5560 4 (by kernel_check_true)

private theorem tile5564 : Holds test 5564 5568 :=
  @tile test 5564 4 (by kernel_check_true)

private theorem tile5568 : Holds test 5568 5572 :=
  @tile test 5568 4 (by kernel_check_true)

private theorem tile5572 : Holds test 5572 5576 :=
  @tile test 5572 4 (by kernel_check_true)

private theorem tile5576 : Holds test 5576 5580 :=
  @tile test 5576 4 (by kernel_check_true)

private theorem tile5580 : Holds test 5580 5584 :=
  @tile test 5580 4 (by kernel_check_true)

private theorem tile5584 : Holds test 5584 5588 :=
  @tile test 5584 4 (by kernel_check_true)

private theorem tile5588 : Holds test 5588 5592 :=
  @tile test 5588 4 (by kernel_check_true)

private theorem tile5592 : Holds test 5592 5596 :=
  @tile test 5592 4 (by kernel_check_true)

private theorem tile5596 : Holds test 5596 5600 :=
  @tile test 5596 4 (by kernel_check_true)

private theorem tile5600 : Holds test 5600 5604 :=
  @tile test 5600 4 (by kernel_check_true)

private theorem tile5604 : Holds test 5604 5608 :=
  @tile test 5604 4 (by kernel_check_true)

private theorem tile5608 : Holds test 5608 5612 :=
  @tile test 5608 4 (by kernel_check_true)

private theorem tile5612 : Holds test 5612 5616 :=
  @tile test 5612 4 (by kernel_check_true)

private theorem tile5616 : Holds test 5616 5620 :=
  @tile test 5616 4 (by kernel_check_true)

private theorem tile5620 : Holds test 5620 5624 :=
  @tile test 5620 4 (by kernel_check_true)

private theorem tile5624 : Holds test 5624 5628 :=
  @tile test 5624 4 (by kernel_check_true)

private theorem tile5628 : Holds test 5628 5632 :=
  @tile test 5628 4 (by kernel_check_true)

theorem rows5376 : Holds test 5376 5632 :=
  (join (join (join (join (join (join tile5376 tile5380) (join tile5384 tile5388)) (join (join tile5392 tile5396) (join tile5400 tile5404))) (join (join (join tile5408 tile5412) (join tile5416 tile5420)) (join (join tile5424 tile5428) (join tile5432 tile5436)))) (join (join (join (join tile5440 tile5444) (join tile5448 tile5452)) (join (join tile5456 tile5460) (join tile5464 tile5468))) (join (join (join tile5472 tile5476) (join tile5480 tile5484)) (join (join tile5488 tile5492) (join tile5496 tile5500))))) (join (join (join (join (join tile5504 tile5508) (join tile5512 tile5516)) (join (join tile5520 tile5524) (join tile5528 tile5532))) (join (join (join tile5536 tile5540) (join tile5544 tile5548)) (join (join tile5552 tile5556) (join tile5560 tile5564)))) (join (join (join (join tile5568 tile5572) (join tile5576 tile5580)) (join (join tile5584 tile5588) (join tile5592 tile5596))) (join (join (join tile5600 tile5604) (join tile5608 tile5612)) (join (join tile5616 tile5620) (join tile5624 tile5628))))))

end Levine.RankThreeLowModel
