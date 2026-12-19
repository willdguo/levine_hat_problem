import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile9216 : Holds test 9216 9220 :=
  @tile test 9216 4 (by kernel_check_true)

private theorem tile9220 : Holds test 9220 9224 :=
  @tile test 9220 4 (by kernel_check_true)

private theorem tile9224 : Holds test 9224 9228 :=
  @tile test 9224 4 (by kernel_check_true)

private theorem tile9228 : Holds test 9228 9232 :=
  @tile test 9228 4 (by kernel_check_true)

private theorem tile9232 : Holds test 9232 9236 :=
  @tile test 9232 4 (by kernel_check_true)

private theorem tile9236 : Holds test 9236 9240 :=
  @tile test 9236 4 (by kernel_check_true)

private theorem tile9240 : Holds test 9240 9244 :=
  @tile test 9240 4 (by kernel_check_true)

private theorem tile9244 : Holds test 9244 9248 :=
  @tile test 9244 4 (by kernel_check_true)

private theorem tile9248 : Holds test 9248 9252 :=
  @tile test 9248 4 (by kernel_check_true)

private theorem tile9252 : Holds test 9252 9256 :=
  @tile test 9252 4 (by kernel_check_true)

private theorem tile9256 : Holds test 9256 9260 :=
  @tile test 9256 4 (by kernel_check_true)

private theorem tile9260 : Holds test 9260 9264 :=
  @tile test 9260 4 (by kernel_check_true)

private theorem tile9264 : Holds test 9264 9268 :=
  @tile test 9264 4 (by kernel_check_true)

private theorem tile9268 : Holds test 9268 9272 :=
  @tile test 9268 4 (by kernel_check_true)

private theorem tile9272 : Holds test 9272 9276 :=
  @tile test 9272 4 (by kernel_check_true)

private theorem tile9276 : Holds test 9276 9280 :=
  @tile test 9276 4 (by kernel_check_true)

private theorem tile9280 : Holds test 9280 9284 :=
  @tile test 9280 4 (by kernel_check_true)

private theorem tile9284 : Holds test 9284 9288 :=
  @tile test 9284 4 (by kernel_check_true)

private theorem tile9288 : Holds test 9288 9292 :=
  @tile test 9288 4 (by kernel_check_true)

private theorem tile9292 : Holds test 9292 9296 :=
  @tile test 9292 4 (by kernel_check_true)

private theorem tile9296 : Holds test 9296 9300 :=
  @tile test 9296 4 (by kernel_check_true)

private theorem tile9300 : Holds test 9300 9304 :=
  @tile test 9300 4 (by kernel_check_true)

private theorem tile9304 : Holds test 9304 9308 :=
  @tile test 9304 4 (by kernel_check_true)

private theorem tile9308 : Holds test 9308 9312 :=
  @tile test 9308 4 (by kernel_check_true)

private theorem tile9312 : Holds test 9312 9316 :=
  @tile test 9312 4 (by kernel_check_true)

private theorem tile9316 : Holds test 9316 9320 :=
  @tile test 9316 4 (by kernel_check_true)

private theorem tile9320 : Holds test 9320 9324 :=
  @tile test 9320 4 (by kernel_check_true)

private theorem tile9324 : Holds test 9324 9328 :=
  @tile test 9324 4 (by kernel_check_true)

private theorem tile9328 : Holds test 9328 9332 :=
  @tile test 9328 4 (by kernel_check_true)

private theorem tile9332 : Holds test 9332 9336 :=
  @tile test 9332 4 (by kernel_check_true)

private theorem tile9336 : Holds test 9336 9340 :=
  @tile test 9336 4 (by kernel_check_true)

private theorem tile9340 : Holds test 9340 9344 :=
  @tile test 9340 4 (by kernel_check_true)

private theorem tile9344 : Holds test 9344 9345 :=
  @tile test 9344 1 (by kernel_check_true)

private theorem tile9345 : Holds test 9345 9346 :=
  @tile test 9345 1 (by kernel_check_true)

private theorem tile9346 : Holds test 9346 9347 :=
  @tile test 9346 1 (by kernel_check_true)

private theorem tile9347 : Holds test 9347 9348 :=
  @tile test 9347 1 (by kernel_check_true)

private theorem tile9348 : Holds test 9348 9352 :=
  @tile test 9348 4 (by kernel_check_true)

private theorem tile9352 : Holds test 9352 9356 :=
  @tile test 9352 4 (by kernel_check_true)

private theorem tile9356 : Holds test 9356 9360 :=
  @tile test 9356 4 (by kernel_check_true)

private theorem tile9360 : Holds test 9360 9364 :=
  @tile test 9360 4 (by kernel_check_true)

private theorem tile9364 : Holds test 9364 9368 :=
  @tile test 9364 4 (by kernel_check_true)

private theorem tile9368 : Holds test 9368 9372 :=
  @tile test 9368 4 (by kernel_check_true)

private theorem tile9372 : Holds test 9372 9376 :=
  @tile test 9372 4 (by kernel_check_true)

private theorem tile9376 : Holds test 9376 9380 :=
  @tile test 9376 4 (by kernel_check_true)

private theorem tile9380 : Holds test 9380 9384 :=
  @tile test 9380 4 (by kernel_check_true)

private theorem tile9384 : Holds test 9384 9388 :=
  @tile test 9384 4 (by kernel_check_true)

private theorem tile9388 : Holds test 9388 9392 :=
  @tile test 9388 4 (by kernel_check_true)

private theorem tile9392 : Holds test 9392 9396 :=
  @tile test 9392 4 (by kernel_check_true)

private theorem tile9396 : Holds test 9396 9400 :=
  @tile test 9396 4 (by kernel_check_true)

private theorem tile9400 : Holds test 9400 9404 :=
  @tile test 9400 4 (by kernel_check_true)

private theorem tile9404 : Holds test 9404 9408 :=
  @tile test 9404 4 (by kernel_check_true)

private theorem tile9408 : Holds test 9408 9412 :=
  @tile test 9408 4 (by kernel_check_true)

private theorem tile9412 : Holds test 9412 9416 :=
  @tile test 9412 4 (by kernel_check_true)

private theorem tile9416 : Holds test 9416 9420 :=
  @tile test 9416 4 (by kernel_check_true)

private theorem tile9420 : Holds test 9420 9424 :=
  @tile test 9420 4 (by kernel_check_true)

private theorem tile9424 : Holds test 9424 9428 :=
  @tile test 9424 4 (by kernel_check_true)

private theorem tile9428 : Holds test 9428 9432 :=
  @tile test 9428 4 (by kernel_check_true)

private theorem tile9432 : Holds test 9432 9436 :=
  @tile test 9432 4 (by kernel_check_true)

private theorem tile9436 : Holds test 9436 9440 :=
  @tile test 9436 4 (by kernel_check_true)

private theorem tile9440 : Holds test 9440 9444 :=
  @tile test 9440 4 (by kernel_check_true)

private theorem tile9444 : Holds test 9444 9448 :=
  @tile test 9444 4 (by kernel_check_true)

private theorem tile9448 : Holds test 9448 9452 :=
  @tile test 9448 4 (by kernel_check_true)

private theorem tile9452 : Holds test 9452 9456 :=
  @tile test 9452 4 (by kernel_check_true)

private theorem tile9456 : Holds test 9456 9460 :=
  @tile test 9456 4 (by kernel_check_true)

private theorem tile9460 : Holds test 9460 9464 :=
  @tile test 9460 4 (by kernel_check_true)

private theorem tile9464 : Holds test 9464 9468 :=
  @tile test 9464 4 (by kernel_check_true)

private theorem tile9468 : Holds test 9468 9472 :=
  @tile test 9468 4 (by kernel_check_true)

theorem rows9216 : Holds test 9216 9472 :=
  (join (join (join (join (join (join tile9216 tile9220) (join tile9224 tile9228)) (join (join tile9232 tile9236) (join tile9240 tile9244))) (join (join (join tile9248 tile9252) (join tile9256 tile9260)) (join (join tile9264 tile9268) (join tile9272 tile9276)))) (join (join (join (join tile9280 tile9284) (join tile9288 tile9292)) (join (join tile9296 tile9300) (join tile9304 tile9308))) (join (join (join tile9312 tile9316) (join tile9320 tile9324)) (join (join tile9328 tile9332) (join tile9336 (join tile9340 tile9344)))))) (join (join (join (join (join tile9345 tile9346) (join tile9347 tile9348)) (join (join tile9352 tile9356) (join tile9360 tile9364))) (join (join (join tile9368 tile9372) (join tile9376 tile9380)) (join (join tile9384 tile9388) (join tile9392 (join tile9396 tile9400))))) (join (join (join (join tile9404 tile9408) (join tile9412 tile9416)) (join (join tile9420 tile9424) (join tile9428 tile9432))) (join (join (join tile9436 tile9440) (join tile9444 tile9448)) (join (join tile9452 tile9456) (join tile9460 (join tile9464 tile9468)))))))

end Levine.RankThreeLowModel
