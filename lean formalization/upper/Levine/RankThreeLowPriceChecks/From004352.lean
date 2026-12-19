import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile4352 : Holds test 4352 4356 :=
  @tile test 4352 4 (by kernel_check_true)

private theorem tile4356 : Holds test 4356 4360 :=
  @tile test 4356 4 (by kernel_check_true)

private theorem tile4360 : Holds test 4360 4364 :=
  @tile test 4360 4 (by kernel_check_true)

private theorem tile4364 : Holds test 4364 4368 :=
  @tile test 4364 4 (by kernel_check_true)

private theorem tile4368 : Holds test 4368 4372 :=
  @tile test 4368 4 (by kernel_check_true)

private theorem tile4372 : Holds test 4372 4376 :=
  @tile test 4372 4 (by kernel_check_true)

private theorem tile4376 : Holds test 4376 4380 :=
  @tile test 4376 4 (by kernel_check_true)

private theorem tile4380 : Holds test 4380 4384 :=
  @tile test 4380 4 (by kernel_check_true)

private theorem tile4384 : Holds test 4384 4388 :=
  @tile test 4384 4 (by kernel_check_true)

private theorem tile4388 : Holds test 4388 4392 :=
  @tile test 4388 4 (by kernel_check_true)

private theorem tile4392 : Holds test 4392 4396 :=
  @tile test 4392 4 (by kernel_check_true)

private theorem tile4396 : Holds test 4396 4400 :=
  @tile test 4396 4 (by kernel_check_true)

private theorem tile4400 : Holds test 4400 4404 :=
  @tile test 4400 4 (by kernel_check_true)

private theorem tile4404 : Holds test 4404 4408 :=
  @tile test 4404 4 (by kernel_check_true)

private theorem tile4408 : Holds test 4408 4412 :=
  @tile test 4408 4 (by kernel_check_true)

private theorem tile4412 : Holds test 4412 4416 :=
  @tile test 4412 4 (by kernel_check_true)

private theorem tile4416 : Holds test 4416 4420 :=
  @tile test 4416 4 (by kernel_check_true)

private theorem tile4420 : Holds test 4420 4424 :=
  @tile test 4420 4 (by kernel_check_true)

private theorem tile4424 : Holds test 4424 4428 :=
  @tile test 4424 4 (by kernel_check_true)

private theorem tile4428 : Holds test 4428 4432 :=
  @tile test 4428 4 (by kernel_check_true)

private theorem tile4432 : Holds test 4432 4436 :=
  @tile test 4432 4 (by kernel_check_true)

private theorem tile4436 : Holds test 4436 4440 :=
  @tile test 4436 4 (by kernel_check_true)

private theorem tile4440 : Holds test 4440 4444 :=
  @tile test 4440 4 (by kernel_check_true)

private theorem tile4444 : Holds test 4444 4448 :=
  @tile test 4444 4 (by kernel_check_true)

private theorem tile4448 : Holds test 4448 4452 :=
  @tile test 4448 4 (by kernel_check_true)

private theorem tile4452 : Holds test 4452 4456 :=
  @tile test 4452 4 (by kernel_check_true)

private theorem tile4456 : Holds test 4456 4460 :=
  @tile test 4456 4 (by kernel_check_true)

private theorem tile4460 : Holds test 4460 4464 :=
  @tile test 4460 4 (by kernel_check_true)

private theorem tile4464 : Holds test 4464 4468 :=
  @tile test 4464 4 (by kernel_check_true)

private theorem tile4468 : Holds test 4468 4472 :=
  @tile test 4468 4 (by kernel_check_true)

private theorem tile4472 : Holds test 4472 4476 :=
  @tile test 4472 4 (by kernel_check_true)

private theorem tile4476 : Holds test 4476 4480 :=
  @tile test 4476 4 (by kernel_check_true)

private theorem tile4480 : Holds test 4480 4484 :=
  @tile test 4480 4 (by kernel_check_true)

private theorem tile4484 : Holds test 4484 4488 :=
  @tile test 4484 4 (by kernel_check_true)

private theorem tile4488 : Holds test 4488 4492 :=
  @tile test 4488 4 (by kernel_check_true)

private theorem tile4492 : Holds test 4492 4496 :=
  @tile test 4492 4 (by kernel_check_true)

private theorem tile4496 : Holds test 4496 4500 :=
  @tile test 4496 4 (by kernel_check_true)

private theorem tile4500 : Holds test 4500 4504 :=
  @tile test 4500 4 (by kernel_check_true)

private theorem tile4504 : Holds test 4504 4508 :=
  @tile test 4504 4 (by kernel_check_true)

private theorem tile4508 : Holds test 4508 4512 :=
  @tile test 4508 4 (by kernel_check_true)

private theorem tile4512 : Holds test 4512 4516 :=
  @tile test 4512 4 (by kernel_check_true)

private theorem tile4516 : Holds test 4516 4520 :=
  @tile test 4516 4 (by kernel_check_true)

private theorem tile4520 : Holds test 4520 4524 :=
  @tile test 4520 4 (by kernel_check_true)

private theorem tile4524 : Holds test 4524 4528 :=
  @tile test 4524 4 (by kernel_check_true)

private theorem tile4528 : Holds test 4528 4532 :=
  @tile test 4528 4 (by kernel_check_true)

private theorem tile4532 : Holds test 4532 4536 :=
  @tile test 4532 4 (by kernel_check_true)

private theorem tile4536 : Holds test 4536 4540 :=
  @tile test 4536 4 (by kernel_check_true)

private theorem tile4540 : Holds test 4540 4544 :=
  @tile test 4540 4 (by kernel_check_true)

private theorem tile4544 : Holds test 4544 4548 :=
  @tile test 4544 4 (by kernel_check_true)

private theorem tile4548 : Holds test 4548 4549 :=
  @tile test 4548 1 (by kernel_check_true)

private theorem tile4549 : Holds test 4549 4550 :=
  @tile test 4549 1 (by kernel_check_true)

private theorem tile4550 : Holds test 4550 4551 :=
  @tile test 4550 1 (by kernel_check_true)

private theorem tile4551 : Holds test 4551 4552 :=
  @tile test 4551 1 (by kernel_check_true)

private theorem tile4552 : Holds test 4552 4556 :=
  @tile test 4552 4 (by kernel_check_true)

private theorem tile4556 : Holds test 4556 4560 :=
  @tile test 4556 4 (by kernel_check_true)

private theorem tile4560 : Holds test 4560 4564 :=
  @tile test 4560 4 (by kernel_check_true)

private theorem tile4564 : Holds test 4564 4568 :=
  @tile test 4564 4 (by kernel_check_true)

private theorem tile4568 : Holds test 4568 4572 :=
  @tile test 4568 4 (by kernel_check_true)

private theorem tile4572 : Holds test 4572 4576 :=
  @tile test 4572 4 (by kernel_check_true)

private theorem tile4576 : Holds test 4576 4580 :=
  @tile test 4576 4 (by kernel_check_true)

private theorem tile4580 : Holds test 4580 4584 :=
  @tile test 4580 4 (by kernel_check_true)

private theorem tile4584 : Holds test 4584 4588 :=
  @tile test 4584 4 (by kernel_check_true)

private theorem tile4588 : Holds test 4588 4592 :=
  @tile test 4588 4 (by kernel_check_true)

private theorem tile4592 : Holds test 4592 4596 :=
  @tile test 4592 4 (by kernel_check_true)

private theorem tile4596 : Holds test 4596 4600 :=
  @tile test 4596 4 (by kernel_check_true)

private theorem tile4600 : Holds test 4600 4604 :=
  @tile test 4600 4 (by kernel_check_true)

private theorem tile4604 : Holds test 4604 4608 :=
  @tile test 4604 4 (by kernel_check_true)

theorem rows4352 : Holds test 4352 4608 :=
  (join (join (join (join (join (join tile4352 tile4356) (join tile4360 tile4364)) (join (join tile4368 tile4372) (join tile4376 tile4380))) (join (join (join tile4384 tile4388) (join tile4392 tile4396)) (join (join tile4400 tile4404) (join tile4408 tile4412)))) (join (join (join (join tile4416 tile4420) (join tile4424 tile4428)) (join (join tile4432 tile4436) (join tile4440 tile4444))) (join (join (join tile4448 tile4452) (join tile4456 tile4460)) (join (join tile4464 tile4468) (join tile4472 (join tile4476 tile4480)))))) (join (join (join (join (join tile4484 tile4488) (join tile4492 tile4496)) (join (join tile4500 tile4504) (join tile4508 tile4512))) (join (join (join tile4516 tile4520) (join tile4524 tile4528)) (join (join tile4532 tile4536) (join tile4540 (join tile4544 tile4548))))) (join (join (join (join tile4549 tile4550) (join tile4551 tile4552)) (join (join tile4556 tile4560) (join tile4564 tile4568))) (join (join (join tile4572 tile4576) (join tile4580 tile4584)) (join (join tile4588 tile4592) (join tile4596 (join tile4600 tile4604)))))))

end Levine.RankThreeLowModel
