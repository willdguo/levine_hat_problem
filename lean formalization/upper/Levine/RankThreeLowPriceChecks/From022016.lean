import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile22016 : Holds test 22016 22020 :=
  @tile test 22016 4 (by kernel_check_true)

private theorem tile22020 : Holds test 22020 22024 :=
  @tile test 22020 4 (by kernel_check_true)

private theorem tile22024 : Holds test 22024 22028 :=
  @tile test 22024 4 (by kernel_check_true)

private theorem tile22028 : Holds test 22028 22032 :=
  @tile test 22028 4 (by kernel_check_true)

private theorem tile22032 : Holds test 22032 22036 :=
  @tile test 22032 4 (by kernel_check_true)

private theorem tile22036 : Holds test 22036 22040 :=
  @tile test 22036 4 (by kernel_check_true)

private theorem tile22040 : Holds test 22040 22044 :=
  @tile test 22040 4 (by kernel_check_true)

private theorem tile22044 : Holds test 22044 22048 :=
  @tile test 22044 4 (by kernel_check_true)

private theorem tile22048 : Holds test 22048 22052 :=
  @tile test 22048 4 (by kernel_check_true)

private theorem tile22052 : Holds test 22052 22056 :=
  @tile test 22052 4 (by kernel_check_true)

private theorem tile22056 : Holds test 22056 22060 :=
  @tile test 22056 4 (by kernel_check_true)

private theorem tile22060 : Holds test 22060 22064 :=
  @tile test 22060 4 (by kernel_check_true)

private theorem tile22064 : Holds test 22064 22068 :=
  @tile test 22064 4 (by kernel_check_true)

private theorem tile22068 : Holds test 22068 22072 :=
  @tile test 22068 4 (by kernel_check_true)

private theorem tile22072 : Holds test 22072 22076 :=
  @tile test 22072 4 (by kernel_check_true)

private theorem tile22076 : Holds test 22076 22080 :=
  @tile test 22076 4 (by kernel_check_true)

private theorem tile22080 : Holds test 22080 22084 :=
  @tile test 22080 4 (by kernel_check_true)

private theorem tile22084 : Holds test 22084 22088 :=
  @tile test 22084 4 (by kernel_check_true)

private theorem tile22088 : Holds test 22088 22092 :=
  @tile test 22088 4 (by kernel_check_true)

private theorem tile22092 : Holds test 22092 22096 :=
  @tile test 22092 4 (by kernel_check_true)

private theorem tile22096 : Holds test 22096 22100 :=
  @tile test 22096 4 (by kernel_check_true)

private theorem tile22100 : Holds test 22100 22104 :=
  @tile test 22100 4 (by kernel_check_true)

private theorem tile22104 : Holds test 22104 22108 :=
  @tile test 22104 4 (by kernel_check_true)

private theorem tile22108 : Holds test 22108 22112 :=
  @tile test 22108 4 (by kernel_check_true)

private theorem tile22112 : Holds test 22112 22116 :=
  @tile test 22112 4 (by kernel_check_true)

private theorem tile22116 : Holds test 22116 22120 :=
  @tile test 22116 4 (by kernel_check_true)

private theorem tile22120 : Holds test 22120 22124 :=
  @tile test 22120 4 (by kernel_check_true)

private theorem tile22124 : Holds test 22124 22128 :=
  @tile test 22124 4 (by kernel_check_true)

private theorem tile22128 : Holds test 22128 22132 :=
  @tile test 22128 4 (by kernel_check_true)

private theorem tile22132 : Holds test 22132 22136 :=
  @tile test 22132 4 (by kernel_check_true)

private theorem tile22136 : Holds test 22136 22140 :=
  @tile test 22136 4 (by kernel_check_true)

private theorem tile22140 : Holds test 22140 22144 :=
  @tile test 22140 4 (by kernel_check_true)

private theorem tile22144 : Holds test 22144 22148 :=
  @tile test 22144 4 (by kernel_check_true)

private theorem tile22148 : Holds test 22148 22152 :=
  @tile test 22148 4 (by kernel_check_true)

private theorem tile22152 : Holds test 22152 22156 :=
  @tile test 22152 4 (by kernel_check_true)

private theorem tile22156 : Holds test 22156 22160 :=
  @tile test 22156 4 (by kernel_check_true)

private theorem tile22160 : Holds test 22160 22164 :=
  @tile test 22160 4 (by kernel_check_true)

private theorem tile22164 : Holds test 22164 22168 :=
  @tile test 22164 4 (by kernel_check_true)

private theorem tile22168 : Holds test 22168 22172 :=
  @tile test 22168 4 (by kernel_check_true)

private theorem tile22172 : Holds test 22172 22176 :=
  @tile test 22172 4 (by kernel_check_true)

private theorem tile22176 : Holds test 22176 22180 :=
  @tile test 22176 4 (by kernel_check_true)

private theorem tile22180 : Holds test 22180 22184 :=
  @tile test 22180 4 (by kernel_check_true)

private theorem tile22184 : Holds test 22184 22188 :=
  @tile test 22184 4 (by kernel_check_true)

private theorem tile22188 : Holds test 22188 22192 :=
  @tile test 22188 4 (by kernel_check_true)

private theorem tile22192 : Holds test 22192 22196 :=
  @tile test 22192 4 (by kernel_check_true)

private theorem tile22196 : Holds test 22196 22200 :=
  @tile test 22196 4 (by kernel_check_true)

private theorem tile22200 : Holds test 22200 22204 :=
  @tile test 22200 4 (by kernel_check_true)

private theorem tile22204 : Holds test 22204 22208 :=
  @tile test 22204 4 (by kernel_check_true)

private theorem tile22208 : Holds test 22208 22212 :=
  @tile test 22208 4 (by kernel_check_true)

private theorem tile22212 : Holds test 22212 22216 :=
  @tile test 22212 4 (by kernel_check_true)

private theorem tile22216 : Holds test 22216 22220 :=
  @tile test 22216 4 (by kernel_check_true)

private theorem tile22220 : Holds test 22220 22224 :=
  @tile test 22220 4 (by kernel_check_true)

private theorem tile22224 : Holds test 22224 22228 :=
  @tile test 22224 4 (by kernel_check_true)

private theorem tile22228 : Holds test 22228 22232 :=
  @tile test 22228 4 (by kernel_check_true)

private theorem tile22232 : Holds test 22232 22236 :=
  @tile test 22232 4 (by kernel_check_true)

private theorem tile22236 : Holds test 22236 22240 :=
  @tile test 22236 4 (by kernel_check_true)

private theorem tile22240 : Holds test 22240 22244 :=
  @tile test 22240 4 (by kernel_check_true)

private theorem tile22244 : Holds test 22244 22248 :=
  @tile test 22244 4 (by kernel_check_true)

private theorem tile22248 : Holds test 22248 22252 :=
  @tile test 22248 4 (by kernel_check_true)

private theorem tile22252 : Holds test 22252 22256 :=
  @tile test 22252 4 (by kernel_check_true)

private theorem tile22256 : Holds test 22256 22260 :=
  @tile test 22256 4 (by kernel_check_true)

private theorem tile22260 : Holds test 22260 22264 :=
  @tile test 22260 4 (by kernel_check_true)

private theorem tile22264 : Holds test 22264 22268 :=
  @tile test 22264 4 (by kernel_check_true)

private theorem tile22268 : Holds test 22268 22272 :=
  @tile test 22268 4 (by kernel_check_true)

theorem rows22016 : Holds test 22016 22272 :=
  (join (join (join (join (join (join tile22016 tile22020) (join tile22024 tile22028)) (join (join tile22032 tile22036) (join tile22040 tile22044))) (join (join (join tile22048 tile22052) (join tile22056 tile22060)) (join (join tile22064 tile22068) (join tile22072 tile22076)))) (join (join (join (join tile22080 tile22084) (join tile22088 tile22092)) (join (join tile22096 tile22100) (join tile22104 tile22108))) (join (join (join tile22112 tile22116) (join tile22120 tile22124)) (join (join tile22128 tile22132) (join tile22136 tile22140))))) (join (join (join (join (join tile22144 tile22148) (join tile22152 tile22156)) (join (join tile22160 tile22164) (join tile22168 tile22172))) (join (join (join tile22176 tile22180) (join tile22184 tile22188)) (join (join tile22192 tile22196) (join tile22200 tile22204)))) (join (join (join (join tile22208 tile22212) (join tile22216 tile22220)) (join (join tile22224 tile22228) (join tile22232 tile22236))) (join (join (join tile22240 tile22244) (join tile22248 tile22252)) (join (join tile22256 tile22260) (join tile22264 tile22268))))))

end Levine.RankThreeLowModel
