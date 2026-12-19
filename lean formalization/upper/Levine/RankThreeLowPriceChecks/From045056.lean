import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile45056 : Holds test 45056 45060 :=
  @tile test 45056 4 (by kernel_check_true)

private theorem tile45060 : Holds test 45060 45064 :=
  @tile test 45060 4 (by kernel_check_true)

private theorem tile45064 : Holds test 45064 45068 :=
  @tile test 45064 4 (by kernel_check_true)

private theorem tile45068 : Holds test 45068 45072 :=
  @tile test 45068 4 (by kernel_check_true)

private theorem tile45072 : Holds test 45072 45076 :=
  @tile test 45072 4 (by kernel_check_true)

private theorem tile45076 : Holds test 45076 45080 :=
  @tile test 45076 4 (by kernel_check_true)

private theorem tile45080 : Holds test 45080 45084 :=
  @tile test 45080 4 (by kernel_check_true)

private theorem tile45084 : Holds test 45084 45088 :=
  @tile test 45084 4 (by kernel_check_true)

private theorem tile45088 : Holds test 45088 45092 :=
  @tile test 45088 4 (by kernel_check_true)

private theorem tile45092 : Holds test 45092 45096 :=
  @tile test 45092 4 (by kernel_check_true)

private theorem tile45096 : Holds test 45096 45100 :=
  @tile test 45096 4 (by kernel_check_true)

private theorem tile45100 : Holds test 45100 45104 :=
  @tile test 45100 4 (by kernel_check_true)

private theorem tile45104 : Holds test 45104 45108 :=
  @tile test 45104 4 (by kernel_check_true)

private theorem tile45108 : Holds test 45108 45112 :=
  @tile test 45108 4 (by kernel_check_true)

private theorem tile45112 : Holds test 45112 45116 :=
  @tile test 45112 4 (by kernel_check_true)

private theorem tile45116 : Holds test 45116 45120 :=
  @tile test 45116 4 (by kernel_check_true)

private theorem tile45120 : Holds test 45120 45124 :=
  @tile test 45120 4 (by kernel_check_true)

private theorem tile45124 : Holds test 45124 45128 :=
  @tile test 45124 4 (by kernel_check_true)

private theorem tile45128 : Holds test 45128 45132 :=
  @tile test 45128 4 (by kernel_check_true)

private theorem tile45132 : Holds test 45132 45136 :=
  @tile test 45132 4 (by kernel_check_true)

private theorem tile45136 : Holds test 45136 45140 :=
  @tile test 45136 4 (by kernel_check_true)

private theorem tile45140 : Holds test 45140 45144 :=
  @tile test 45140 4 (by kernel_check_true)

private theorem tile45144 : Holds test 45144 45148 :=
  @tile test 45144 4 (by kernel_check_true)

private theorem tile45148 : Holds test 45148 45152 :=
  @tile test 45148 4 (by kernel_check_true)

private theorem tile45152 : Holds test 45152 45156 :=
  @tile test 45152 4 (by kernel_check_true)

private theorem tile45156 : Holds test 45156 45160 :=
  @tile test 45156 4 (by kernel_check_true)

private theorem tile45160 : Holds test 45160 45164 :=
  @tile test 45160 4 (by kernel_check_true)

private theorem tile45164 : Holds test 45164 45168 :=
  @tile test 45164 4 (by kernel_check_true)

private theorem tile45168 : Holds test 45168 45172 :=
  @tile test 45168 4 (by kernel_check_true)

private theorem tile45172 : Holds test 45172 45176 :=
  @tile test 45172 4 (by kernel_check_true)

private theorem tile45176 : Holds test 45176 45180 :=
  @tile test 45176 4 (by kernel_check_true)

private theorem tile45180 : Holds test 45180 45184 :=
  @tile test 45180 4 (by kernel_check_true)

private theorem tile45184 : Holds test 45184 45188 :=
  @tile test 45184 4 (by kernel_check_true)

private theorem tile45188 : Holds test 45188 45192 :=
  @tile test 45188 4 (by kernel_check_true)

private theorem tile45192 : Holds test 45192 45196 :=
  @tile test 45192 4 (by kernel_check_true)

private theorem tile45196 : Holds test 45196 45200 :=
  @tile test 45196 4 (by kernel_check_true)

private theorem tile45200 : Holds test 45200 45204 :=
  @tile test 45200 4 (by kernel_check_true)

private theorem tile45204 : Holds test 45204 45208 :=
  @tile test 45204 4 (by kernel_check_true)

private theorem tile45208 : Holds test 45208 45212 :=
  @tile test 45208 4 (by kernel_check_true)

private theorem tile45212 : Holds test 45212 45216 :=
  @tile test 45212 4 (by kernel_check_true)

private theorem tile45216 : Holds test 45216 45220 :=
  @tile test 45216 4 (by kernel_check_true)

private theorem tile45220 : Holds test 45220 45224 :=
  @tile test 45220 4 (by kernel_check_true)

private theorem tile45224 : Holds test 45224 45228 :=
  @tile test 45224 4 (by kernel_check_true)

private theorem tile45228 : Holds test 45228 45232 :=
  @tile test 45228 4 (by kernel_check_true)

private theorem tile45232 : Holds test 45232 45236 :=
  @tile test 45232 4 (by kernel_check_true)

private theorem tile45236 : Holds test 45236 45240 :=
  @tile test 45236 4 (by kernel_check_true)

private theorem tile45240 : Holds test 45240 45244 :=
  @tile test 45240 4 (by kernel_check_true)

private theorem tile45244 : Holds test 45244 45248 :=
  @tile test 45244 4 (by kernel_check_true)

private theorem tile45248 : Holds test 45248 45252 :=
  @tile test 45248 4 (by kernel_check_true)

private theorem tile45252 : Holds test 45252 45256 :=
  @tile test 45252 4 (by kernel_check_true)

private theorem tile45256 : Holds test 45256 45260 :=
  @tile test 45256 4 (by kernel_check_true)

private theorem tile45260 : Holds test 45260 45264 :=
  @tile test 45260 4 (by kernel_check_true)

private theorem tile45264 : Holds test 45264 45268 :=
  @tile test 45264 4 (by kernel_check_true)

private theorem tile45268 : Holds test 45268 45272 :=
  @tile test 45268 4 (by kernel_check_true)

private theorem tile45272 : Holds test 45272 45276 :=
  @tile test 45272 4 (by kernel_check_true)

private theorem tile45276 : Holds test 45276 45280 :=
  @tile test 45276 4 (by kernel_check_true)

private theorem tile45280 : Holds test 45280 45284 :=
  @tile test 45280 4 (by kernel_check_true)

private theorem tile45284 : Holds test 45284 45288 :=
  @tile test 45284 4 (by kernel_check_true)

private theorem tile45288 : Holds test 45288 45292 :=
  @tile test 45288 4 (by kernel_check_true)

private theorem tile45292 : Holds test 45292 45296 :=
  @tile test 45292 4 (by kernel_check_true)

private theorem tile45296 : Holds test 45296 45300 :=
  @tile test 45296 4 (by kernel_check_true)

private theorem tile45300 : Holds test 45300 45304 :=
  @tile test 45300 4 (by kernel_check_true)

private theorem tile45304 : Holds test 45304 45308 :=
  @tile test 45304 4 (by kernel_check_true)

private theorem tile45308 : Holds test 45308 45312 :=
  @tile test 45308 4 (by kernel_check_true)

theorem rows45056 : Holds test 45056 45312 :=
  (join (join (join (join (join (join tile45056 tile45060) (join tile45064 tile45068)) (join (join tile45072 tile45076) (join tile45080 tile45084))) (join (join (join tile45088 tile45092) (join tile45096 tile45100)) (join (join tile45104 tile45108) (join tile45112 tile45116)))) (join (join (join (join tile45120 tile45124) (join tile45128 tile45132)) (join (join tile45136 tile45140) (join tile45144 tile45148))) (join (join (join tile45152 tile45156) (join tile45160 tile45164)) (join (join tile45168 tile45172) (join tile45176 tile45180))))) (join (join (join (join (join tile45184 tile45188) (join tile45192 tile45196)) (join (join tile45200 tile45204) (join tile45208 tile45212))) (join (join (join tile45216 tile45220) (join tile45224 tile45228)) (join (join tile45232 tile45236) (join tile45240 tile45244)))) (join (join (join (join tile45248 tile45252) (join tile45256 tile45260)) (join (join tile45264 tile45268) (join tile45272 tile45276))) (join (join (join tile45280 tile45284) (join tile45288 tile45292)) (join (join tile45296 tile45300) (join tile45304 tile45308))))))

end Levine.RankThreeLowModel
