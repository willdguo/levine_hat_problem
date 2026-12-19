import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile11008 : Holds test 11008 11012 :=
  @tile test 11008 4 (by kernel_check_true)

private theorem tile11012 : Holds test 11012 11016 :=
  @tile test 11012 4 (by kernel_check_true)

private theorem tile11016 : Holds test 11016 11020 :=
  @tile test 11016 4 (by kernel_check_true)

private theorem tile11020 : Holds test 11020 11024 :=
  @tile test 11020 4 (by kernel_check_true)

private theorem tile11024 : Holds test 11024 11028 :=
  @tile test 11024 4 (by kernel_check_true)

private theorem tile11028 : Holds test 11028 11032 :=
  @tile test 11028 4 (by kernel_check_true)

private theorem tile11032 : Holds test 11032 11036 :=
  @tile test 11032 4 (by kernel_check_true)

private theorem tile11036 : Holds test 11036 11040 :=
  @tile test 11036 4 (by kernel_check_true)

private theorem tile11040 : Holds test 11040 11044 :=
  @tile test 11040 4 (by kernel_check_true)

private theorem tile11044 : Holds test 11044 11048 :=
  @tile test 11044 4 (by kernel_check_true)

private theorem tile11048 : Holds test 11048 11052 :=
  @tile test 11048 4 (by kernel_check_true)

private theorem tile11052 : Holds test 11052 11056 :=
  @tile test 11052 4 (by kernel_check_true)

private theorem tile11056 : Holds test 11056 11060 :=
  @tile test 11056 4 (by kernel_check_true)

private theorem tile11060 : Holds test 11060 11064 :=
  @tile test 11060 4 (by kernel_check_true)

private theorem tile11064 : Holds test 11064 11068 :=
  @tile test 11064 4 (by kernel_check_true)

private theorem tile11068 : Holds test 11068 11072 :=
  @tile test 11068 4 (by kernel_check_true)

private theorem tile11072 : Holds test 11072 11076 :=
  @tile test 11072 4 (by kernel_check_true)

private theorem tile11076 : Holds test 11076 11080 :=
  @tile test 11076 4 (by kernel_check_true)

private theorem tile11080 : Holds test 11080 11084 :=
  @tile test 11080 4 (by kernel_check_true)

private theorem tile11084 : Holds test 11084 11088 :=
  @tile test 11084 4 (by kernel_check_true)

private theorem tile11088 : Holds test 11088 11092 :=
  @tile test 11088 4 (by kernel_check_true)

private theorem tile11092 : Holds test 11092 11096 :=
  @tile test 11092 4 (by kernel_check_true)

private theorem tile11096 : Holds test 11096 11100 :=
  @tile test 11096 4 (by kernel_check_true)

private theorem tile11100 : Holds test 11100 11104 :=
  @tile test 11100 4 (by kernel_check_true)

private theorem tile11104 : Holds test 11104 11108 :=
  @tile test 11104 4 (by kernel_check_true)

private theorem tile11108 : Holds test 11108 11112 :=
  @tile test 11108 4 (by kernel_check_true)

private theorem tile11112 : Holds test 11112 11116 :=
  @tile test 11112 4 (by kernel_check_true)

private theorem tile11116 : Holds test 11116 11120 :=
  @tile test 11116 4 (by kernel_check_true)

private theorem tile11120 : Holds test 11120 11124 :=
  @tile test 11120 4 (by kernel_check_true)

private theorem tile11124 : Holds test 11124 11128 :=
  @tile test 11124 4 (by kernel_check_true)

private theorem tile11128 : Holds test 11128 11132 :=
  @tile test 11128 4 (by kernel_check_true)

private theorem tile11132 : Holds test 11132 11136 :=
  @tile test 11132 4 (by kernel_check_true)

private theorem tile11136 : Holds test 11136 11140 :=
  @tile test 11136 4 (by kernel_check_true)

private theorem tile11140 : Holds test 11140 11144 :=
  @tile test 11140 4 (by kernel_check_true)

private theorem tile11144 : Holds test 11144 11148 :=
  @tile test 11144 4 (by kernel_check_true)

private theorem tile11148 : Holds test 11148 11152 :=
  @tile test 11148 4 (by kernel_check_true)

private theorem tile11152 : Holds test 11152 11156 :=
  @tile test 11152 4 (by kernel_check_true)

private theorem tile11156 : Holds test 11156 11160 :=
  @tile test 11156 4 (by kernel_check_true)

private theorem tile11160 : Holds test 11160 11164 :=
  @tile test 11160 4 (by kernel_check_true)

private theorem tile11164 : Holds test 11164 11168 :=
  @tile test 11164 4 (by kernel_check_true)

private theorem tile11168 : Holds test 11168 11172 :=
  @tile test 11168 4 (by kernel_check_true)

private theorem tile11172 : Holds test 11172 11176 :=
  @tile test 11172 4 (by kernel_check_true)

private theorem tile11176 : Holds test 11176 11180 :=
  @tile test 11176 4 (by kernel_check_true)

private theorem tile11180 : Holds test 11180 11184 :=
  @tile test 11180 4 (by kernel_check_true)

private theorem tile11184 : Holds test 11184 11188 :=
  @tile test 11184 4 (by kernel_check_true)

private theorem tile11188 : Holds test 11188 11192 :=
  @tile test 11188 4 (by kernel_check_true)

private theorem tile11192 : Holds test 11192 11196 :=
  @tile test 11192 4 (by kernel_check_true)

private theorem tile11196 : Holds test 11196 11200 :=
  @tile test 11196 4 (by kernel_check_true)

private theorem tile11200 : Holds test 11200 11204 :=
  @tile test 11200 4 (by kernel_check_true)

private theorem tile11204 : Holds test 11204 11208 :=
  @tile test 11204 4 (by kernel_check_true)

private theorem tile11208 : Holds test 11208 11212 :=
  @tile test 11208 4 (by kernel_check_true)

private theorem tile11212 : Holds test 11212 11216 :=
  @tile test 11212 4 (by kernel_check_true)

private theorem tile11216 : Holds test 11216 11220 :=
  @tile test 11216 4 (by kernel_check_true)

private theorem tile11220 : Holds test 11220 11224 :=
  @tile test 11220 4 (by kernel_check_true)

private theorem tile11224 : Holds test 11224 11228 :=
  @tile test 11224 4 (by kernel_check_true)

private theorem tile11228 : Holds test 11228 11232 :=
  @tile test 11228 4 (by kernel_check_true)

private theorem tile11232 : Holds test 11232 11236 :=
  @tile test 11232 4 (by kernel_check_true)

private theorem tile11236 : Holds test 11236 11240 :=
  @tile test 11236 4 (by kernel_check_true)

private theorem tile11240 : Holds test 11240 11244 :=
  @tile test 11240 4 (by kernel_check_true)

private theorem tile11244 : Holds test 11244 11248 :=
  @tile test 11244 4 (by kernel_check_true)

private theorem tile11248 : Holds test 11248 11252 :=
  @tile test 11248 4 (by kernel_check_true)

private theorem tile11252 : Holds test 11252 11256 :=
  @tile test 11252 4 (by kernel_check_true)

private theorem tile11256 : Holds test 11256 11260 :=
  @tile test 11256 4 (by kernel_check_true)

private theorem tile11260 : Holds test 11260 11264 :=
  @tile test 11260 4 (by kernel_check_true)

theorem rows11008 : Holds test 11008 11264 :=
  (join (join (join (join (join (join tile11008 tile11012) (join tile11016 tile11020)) (join (join tile11024 tile11028) (join tile11032 tile11036))) (join (join (join tile11040 tile11044) (join tile11048 tile11052)) (join (join tile11056 tile11060) (join tile11064 tile11068)))) (join (join (join (join tile11072 tile11076) (join tile11080 tile11084)) (join (join tile11088 tile11092) (join tile11096 tile11100))) (join (join (join tile11104 tile11108) (join tile11112 tile11116)) (join (join tile11120 tile11124) (join tile11128 tile11132))))) (join (join (join (join (join tile11136 tile11140) (join tile11144 tile11148)) (join (join tile11152 tile11156) (join tile11160 tile11164))) (join (join (join tile11168 tile11172) (join tile11176 tile11180)) (join (join tile11184 tile11188) (join tile11192 tile11196)))) (join (join (join (join tile11200 tile11204) (join tile11208 tile11212)) (join (join tile11216 tile11220) (join tile11224 tile11228))) (join (join (join tile11232 tile11236) (join tile11240 tile11244)) (join (join tile11248 tile11252) (join tile11256 tile11260))))))

end Levine.RankThreeLowModel
