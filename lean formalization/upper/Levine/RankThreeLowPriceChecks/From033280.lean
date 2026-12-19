import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile33280 : Holds test 33280 33284 :=
  @tile test 33280 4 (by kernel_check_true)

private theorem tile33284 : Holds test 33284 33288 :=
  @tile test 33284 4 (by kernel_check_true)

private theorem tile33288 : Holds test 33288 33292 :=
  @tile test 33288 4 (by kernel_check_true)

private theorem tile33292 : Holds test 33292 33296 :=
  @tile test 33292 4 (by kernel_check_true)

private theorem tile33296 : Holds test 33296 33300 :=
  @tile test 33296 4 (by kernel_check_true)

private theorem tile33300 : Holds test 33300 33304 :=
  @tile test 33300 4 (by kernel_check_true)

private theorem tile33304 : Holds test 33304 33308 :=
  @tile test 33304 4 (by kernel_check_true)

private theorem tile33308 : Holds test 33308 33312 :=
  @tile test 33308 4 (by kernel_check_true)

private theorem tile33312 : Holds test 33312 33316 :=
  @tile test 33312 4 (by kernel_check_true)

private theorem tile33316 : Holds test 33316 33320 :=
  @tile test 33316 4 (by kernel_check_true)

private theorem tile33320 : Holds test 33320 33324 :=
  @tile test 33320 4 (by kernel_check_true)

private theorem tile33324 : Holds test 33324 33328 :=
  @tile test 33324 4 (by kernel_check_true)

private theorem tile33328 : Holds test 33328 33332 :=
  @tile test 33328 4 (by kernel_check_true)

private theorem tile33332 : Holds test 33332 33336 :=
  @tile test 33332 4 (by kernel_check_true)

private theorem tile33336 : Holds test 33336 33340 :=
  @tile test 33336 4 (by kernel_check_true)

private theorem tile33340 : Holds test 33340 33344 :=
  @tile test 33340 4 (by kernel_check_true)

private theorem tile33344 : Holds test 33344 33348 :=
  @tile test 33344 4 (by kernel_check_true)

private theorem tile33348 : Holds test 33348 33352 :=
  @tile test 33348 4 (by kernel_check_true)

private theorem tile33352 : Holds test 33352 33356 :=
  @tile test 33352 4 (by kernel_check_true)

private theorem tile33356 : Holds test 33356 33360 :=
  @tile test 33356 4 (by kernel_check_true)

private theorem tile33360 : Holds test 33360 33364 :=
  @tile test 33360 4 (by kernel_check_true)

private theorem tile33364 : Holds test 33364 33368 :=
  @tile test 33364 4 (by kernel_check_true)

private theorem tile33368 : Holds test 33368 33372 :=
  @tile test 33368 4 (by kernel_check_true)

private theorem tile33372 : Holds test 33372 33376 :=
  @tile test 33372 4 (by kernel_check_true)

private theorem tile33376 : Holds test 33376 33380 :=
  @tile test 33376 4 (by kernel_check_true)

private theorem tile33380 : Holds test 33380 33384 :=
  @tile test 33380 4 (by kernel_check_true)

private theorem tile33384 : Holds test 33384 33388 :=
  @tile test 33384 4 (by kernel_check_true)

private theorem tile33388 : Holds test 33388 33392 :=
  @tile test 33388 4 (by kernel_check_true)

private theorem tile33392 : Holds test 33392 33396 :=
  @tile test 33392 4 (by kernel_check_true)

private theorem tile33396 : Holds test 33396 33400 :=
  @tile test 33396 4 (by kernel_check_true)

private theorem tile33400 : Holds test 33400 33404 :=
  @tile test 33400 4 (by kernel_check_true)

private theorem tile33404 : Holds test 33404 33408 :=
  @tile test 33404 4 (by kernel_check_true)

private theorem tile33408 : Holds test 33408 33412 :=
  @tile test 33408 4 (by kernel_check_true)

private theorem tile33412 : Holds test 33412 33416 :=
  @tile test 33412 4 (by kernel_check_true)

private theorem tile33416 : Holds test 33416 33420 :=
  @tile test 33416 4 (by kernel_check_true)

private theorem tile33420 : Holds test 33420 33424 :=
  @tile test 33420 4 (by kernel_check_true)

private theorem tile33424 : Holds test 33424 33428 :=
  @tile test 33424 4 (by kernel_check_true)

private theorem tile33428 : Holds test 33428 33432 :=
  @tile test 33428 4 (by kernel_check_true)

private theorem tile33432 : Holds test 33432 33436 :=
  @tile test 33432 4 (by kernel_check_true)

private theorem tile33436 : Holds test 33436 33440 :=
  @tile test 33436 4 (by kernel_check_true)

private theorem tile33440 : Holds test 33440 33444 :=
  @tile test 33440 4 (by kernel_check_true)

private theorem tile33444 : Holds test 33444 33448 :=
  @tile test 33444 4 (by kernel_check_true)

private theorem tile33448 : Holds test 33448 33452 :=
  @tile test 33448 4 (by kernel_check_true)

private theorem tile33452 : Holds test 33452 33456 :=
  @tile test 33452 4 (by kernel_check_true)

private theorem tile33456 : Holds test 33456 33460 :=
  @tile test 33456 4 (by kernel_check_true)

private theorem tile33460 : Holds test 33460 33464 :=
  @tile test 33460 4 (by kernel_check_true)

private theorem tile33464 : Holds test 33464 33468 :=
  @tile test 33464 4 (by kernel_check_true)

private theorem tile33468 : Holds test 33468 33472 :=
  @tile test 33468 4 (by kernel_check_true)

private theorem tile33472 : Holds test 33472 33476 :=
  @tile test 33472 4 (by kernel_check_true)

private theorem tile33476 : Holds test 33476 33480 :=
  @tile test 33476 4 (by kernel_check_true)

private theorem tile33480 : Holds test 33480 33484 :=
  @tile test 33480 4 (by kernel_check_true)

private theorem tile33484 : Holds test 33484 33488 :=
  @tile test 33484 4 (by kernel_check_true)

private theorem tile33488 : Holds test 33488 33492 :=
  @tile test 33488 4 (by kernel_check_true)

private theorem tile33492 : Holds test 33492 33496 :=
  @tile test 33492 4 (by kernel_check_true)

private theorem tile33496 : Holds test 33496 33500 :=
  @tile test 33496 4 (by kernel_check_true)

private theorem tile33500 : Holds test 33500 33504 :=
  @tile test 33500 4 (by kernel_check_true)

private theorem tile33504 : Holds test 33504 33508 :=
  @tile test 33504 4 (by kernel_check_true)

private theorem tile33508 : Holds test 33508 33512 :=
  @tile test 33508 4 (by kernel_check_true)

private theorem tile33512 : Holds test 33512 33516 :=
  @tile test 33512 4 (by kernel_check_true)

private theorem tile33516 : Holds test 33516 33520 :=
  @tile test 33516 4 (by kernel_check_true)

private theorem tile33520 : Holds test 33520 33524 :=
  @tile test 33520 4 (by kernel_check_true)

private theorem tile33524 : Holds test 33524 33528 :=
  @tile test 33524 4 (by kernel_check_true)

private theorem tile33528 : Holds test 33528 33532 :=
  @tile test 33528 4 (by kernel_check_true)

private theorem tile33532 : Holds test 33532 33536 :=
  @tile test 33532 4 (by kernel_check_true)

theorem rows33280 : Holds test 33280 33536 :=
  (join (join (join (join (join (join tile33280 tile33284) (join tile33288 tile33292)) (join (join tile33296 tile33300) (join tile33304 tile33308))) (join (join (join tile33312 tile33316) (join tile33320 tile33324)) (join (join tile33328 tile33332) (join tile33336 tile33340)))) (join (join (join (join tile33344 tile33348) (join tile33352 tile33356)) (join (join tile33360 tile33364) (join tile33368 tile33372))) (join (join (join tile33376 tile33380) (join tile33384 tile33388)) (join (join tile33392 tile33396) (join tile33400 tile33404))))) (join (join (join (join (join tile33408 tile33412) (join tile33416 tile33420)) (join (join tile33424 tile33428) (join tile33432 tile33436))) (join (join (join tile33440 tile33444) (join tile33448 tile33452)) (join (join tile33456 tile33460) (join tile33464 tile33468)))) (join (join (join (join tile33472 tile33476) (join tile33480 tile33484)) (join (join tile33488 tile33492) (join tile33496 tile33500))) (join (join (join tile33504 tile33508) (join tile33512 tile33516)) (join (join tile33520 tile33524) (join tile33528 tile33532))))))

end Levine.RankThreeLowModel
