import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile12032 : Holds test 12032 12036 :=
  @tile test 12032 4 (by kernel_check_true)

private theorem tile12036 : Holds test 12036 12040 :=
  @tile test 12036 4 (by kernel_check_true)

private theorem tile12040 : Holds test 12040 12044 :=
  @tile test 12040 4 (by kernel_check_true)

private theorem tile12044 : Holds test 12044 12048 :=
  @tile test 12044 4 (by kernel_check_true)

private theorem tile12048 : Holds test 12048 12052 :=
  @tile test 12048 4 (by kernel_check_true)

private theorem tile12052 : Holds test 12052 12056 :=
  @tile test 12052 4 (by kernel_check_true)

private theorem tile12056 : Holds test 12056 12060 :=
  @tile test 12056 4 (by kernel_check_true)

private theorem tile12060 : Holds test 12060 12064 :=
  @tile test 12060 4 (by kernel_check_true)

private theorem tile12064 : Holds test 12064 12068 :=
  @tile test 12064 4 (by kernel_check_true)

private theorem tile12068 : Holds test 12068 12072 :=
  @tile test 12068 4 (by kernel_check_true)

private theorem tile12072 : Holds test 12072 12076 :=
  @tile test 12072 4 (by kernel_check_true)

private theorem tile12076 : Holds test 12076 12080 :=
  @tile test 12076 4 (by kernel_check_true)

private theorem tile12080 : Holds test 12080 12084 :=
  @tile test 12080 4 (by kernel_check_true)

private theorem tile12084 : Holds test 12084 12088 :=
  @tile test 12084 4 (by kernel_check_true)

private theorem tile12088 : Holds test 12088 12092 :=
  @tile test 12088 4 (by kernel_check_true)

private theorem tile12092 : Holds test 12092 12096 :=
  @tile test 12092 4 (by kernel_check_true)

private theorem tile12096 : Holds test 12096 12100 :=
  @tile test 12096 4 (by kernel_check_true)

private theorem tile12100 : Holds test 12100 12104 :=
  @tile test 12100 4 (by kernel_check_true)

private theorem tile12104 : Holds test 12104 12108 :=
  @tile test 12104 4 (by kernel_check_true)

private theorem tile12108 : Holds test 12108 12112 :=
  @tile test 12108 4 (by kernel_check_true)

private theorem tile12112 : Holds test 12112 12116 :=
  @tile test 12112 4 (by kernel_check_true)

private theorem tile12116 : Holds test 12116 12120 :=
  @tile test 12116 4 (by kernel_check_true)

private theorem tile12120 : Holds test 12120 12124 :=
  @tile test 12120 4 (by kernel_check_true)

private theorem tile12124 : Holds test 12124 12128 :=
  @tile test 12124 4 (by kernel_check_true)

private theorem tile12128 : Holds test 12128 12132 :=
  @tile test 12128 4 (by kernel_check_true)

private theorem tile12132 : Holds test 12132 12136 :=
  @tile test 12132 4 (by kernel_check_true)

private theorem tile12136 : Holds test 12136 12140 :=
  @tile test 12136 4 (by kernel_check_true)

private theorem tile12140 : Holds test 12140 12144 :=
  @tile test 12140 4 (by kernel_check_true)

private theorem tile12144 : Holds test 12144 12148 :=
  @tile test 12144 4 (by kernel_check_true)

private theorem tile12148 : Holds test 12148 12152 :=
  @tile test 12148 4 (by kernel_check_true)

private theorem tile12152 : Holds test 12152 12156 :=
  @tile test 12152 4 (by kernel_check_true)

private theorem tile12156 : Holds test 12156 12160 :=
  @tile test 12156 4 (by kernel_check_true)

private theorem tile12160 : Holds test 12160 12164 :=
  @tile test 12160 4 (by kernel_check_true)

private theorem tile12164 : Holds test 12164 12168 :=
  @tile test 12164 4 (by kernel_check_true)

private theorem tile12168 : Holds test 12168 12172 :=
  @tile test 12168 4 (by kernel_check_true)

private theorem tile12172 : Holds test 12172 12176 :=
  @tile test 12172 4 (by kernel_check_true)

private theorem tile12176 : Holds test 12176 12180 :=
  @tile test 12176 4 (by kernel_check_true)

private theorem tile12180 : Holds test 12180 12184 :=
  @tile test 12180 4 (by kernel_check_true)

private theorem tile12184 : Holds test 12184 12188 :=
  @tile test 12184 4 (by kernel_check_true)

private theorem tile12188 : Holds test 12188 12192 :=
  @tile test 12188 4 (by kernel_check_true)

private theorem tile12192 : Holds test 12192 12196 :=
  @tile test 12192 4 (by kernel_check_true)

private theorem tile12196 : Holds test 12196 12200 :=
  @tile test 12196 4 (by kernel_check_true)

private theorem tile12200 : Holds test 12200 12204 :=
  @tile test 12200 4 (by kernel_check_true)

private theorem tile12204 : Holds test 12204 12208 :=
  @tile test 12204 4 (by kernel_check_true)

private theorem tile12208 : Holds test 12208 12212 :=
  @tile test 12208 4 (by kernel_check_true)

private theorem tile12212 : Holds test 12212 12216 :=
  @tile test 12212 4 (by kernel_check_true)

private theorem tile12216 : Holds test 12216 12220 :=
  @tile test 12216 4 (by kernel_check_true)

private theorem tile12220 : Holds test 12220 12224 :=
  @tile test 12220 4 (by kernel_check_true)

private theorem tile12224 : Holds test 12224 12228 :=
  @tile test 12224 4 (by kernel_check_true)

private theorem tile12228 : Holds test 12228 12232 :=
  @tile test 12228 4 (by kernel_check_true)

private theorem tile12232 : Holds test 12232 12236 :=
  @tile test 12232 4 (by kernel_check_true)

private theorem tile12236 : Holds test 12236 12240 :=
  @tile test 12236 4 (by kernel_check_true)

private theorem tile12240 : Holds test 12240 12244 :=
  @tile test 12240 4 (by kernel_check_true)

private theorem tile12244 : Holds test 12244 12248 :=
  @tile test 12244 4 (by kernel_check_true)

private theorem tile12248 : Holds test 12248 12252 :=
  @tile test 12248 4 (by kernel_check_true)

private theorem tile12252 : Holds test 12252 12256 :=
  @tile test 12252 4 (by kernel_check_true)

private theorem tile12256 : Holds test 12256 12260 :=
  @tile test 12256 4 (by kernel_check_true)

private theorem tile12260 : Holds test 12260 12264 :=
  @tile test 12260 4 (by kernel_check_true)

private theorem tile12264 : Holds test 12264 12268 :=
  @tile test 12264 4 (by kernel_check_true)

private theorem tile12268 : Holds test 12268 12272 :=
  @tile test 12268 4 (by kernel_check_true)

private theorem tile12272 : Holds test 12272 12276 :=
  @tile test 12272 4 (by kernel_check_true)

private theorem tile12276 : Holds test 12276 12280 :=
  @tile test 12276 4 (by kernel_check_true)

private theorem tile12280 : Holds test 12280 12284 :=
  @tile test 12280 4 (by kernel_check_true)

private theorem tile12284 : Holds test 12284 12288 :=
  @tile test 12284 4 (by kernel_check_true)

theorem rows12032 : Holds test 12032 12288 :=
  (join (join (join (join (join (join tile12032 tile12036) (join tile12040 tile12044)) (join (join tile12048 tile12052) (join tile12056 tile12060))) (join (join (join tile12064 tile12068) (join tile12072 tile12076)) (join (join tile12080 tile12084) (join tile12088 tile12092)))) (join (join (join (join tile12096 tile12100) (join tile12104 tile12108)) (join (join tile12112 tile12116) (join tile12120 tile12124))) (join (join (join tile12128 tile12132) (join tile12136 tile12140)) (join (join tile12144 tile12148) (join tile12152 tile12156))))) (join (join (join (join (join tile12160 tile12164) (join tile12168 tile12172)) (join (join tile12176 tile12180) (join tile12184 tile12188))) (join (join (join tile12192 tile12196) (join tile12200 tile12204)) (join (join tile12208 tile12212) (join tile12216 tile12220)))) (join (join (join (join tile12224 tile12228) (join tile12232 tile12236)) (join (join tile12240 tile12244) (join tile12248 tile12252))) (join (join (join tile12256 tile12260) (join tile12264 tile12268)) (join (join tile12272 tile12276) (join tile12280 tile12284))))))

end Levine.RankThreeLowModel
