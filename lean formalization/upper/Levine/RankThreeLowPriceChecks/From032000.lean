import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile32000 : Holds test 32000 32004 :=
  @tile test 32000 4 (by kernel_check_true)

private theorem tile32004 : Holds test 32004 32008 :=
  @tile test 32004 4 (by kernel_check_true)

private theorem tile32008 : Holds test 32008 32012 :=
  @tile test 32008 4 (by kernel_check_true)

private theorem tile32012 : Holds test 32012 32016 :=
  @tile test 32012 4 (by kernel_check_true)

private theorem tile32016 : Holds test 32016 32020 :=
  @tile test 32016 4 (by kernel_check_true)

private theorem tile32020 : Holds test 32020 32024 :=
  @tile test 32020 4 (by kernel_check_true)

private theorem tile32024 : Holds test 32024 32028 :=
  @tile test 32024 4 (by kernel_check_true)

private theorem tile32028 : Holds test 32028 32032 :=
  @tile test 32028 4 (by kernel_check_true)

private theorem tile32032 : Holds test 32032 32036 :=
  @tile test 32032 4 (by kernel_check_true)

private theorem tile32036 : Holds test 32036 32040 :=
  @tile test 32036 4 (by kernel_check_true)

private theorem tile32040 : Holds test 32040 32044 :=
  @tile test 32040 4 (by kernel_check_true)

private theorem tile32044 : Holds test 32044 32048 :=
  @tile test 32044 4 (by kernel_check_true)

private theorem tile32048 : Holds test 32048 32052 :=
  @tile test 32048 4 (by kernel_check_true)

private theorem tile32052 : Holds test 32052 32056 :=
  @tile test 32052 4 (by kernel_check_true)

private theorem tile32056 : Holds test 32056 32060 :=
  @tile test 32056 4 (by kernel_check_true)

private theorem tile32060 : Holds test 32060 32064 :=
  @tile test 32060 4 (by kernel_check_true)

private theorem tile32064 : Holds test 32064 32068 :=
  @tile test 32064 4 (by kernel_check_true)

private theorem tile32068 : Holds test 32068 32072 :=
  @tile test 32068 4 (by kernel_check_true)

private theorem tile32072 : Holds test 32072 32076 :=
  @tile test 32072 4 (by kernel_check_true)

private theorem tile32076 : Holds test 32076 32080 :=
  @tile test 32076 4 (by kernel_check_true)

private theorem tile32080 : Holds test 32080 32084 :=
  @tile test 32080 4 (by kernel_check_true)

private theorem tile32084 : Holds test 32084 32088 :=
  @tile test 32084 4 (by kernel_check_true)

private theorem tile32088 : Holds test 32088 32092 :=
  @tile test 32088 4 (by kernel_check_true)

private theorem tile32092 : Holds test 32092 32096 :=
  @tile test 32092 4 (by kernel_check_true)

private theorem tile32096 : Holds test 32096 32100 :=
  @tile test 32096 4 (by kernel_check_true)

private theorem tile32100 : Holds test 32100 32104 :=
  @tile test 32100 4 (by kernel_check_true)

private theorem tile32104 : Holds test 32104 32108 :=
  @tile test 32104 4 (by kernel_check_true)

private theorem tile32108 : Holds test 32108 32112 :=
  @tile test 32108 4 (by kernel_check_true)

private theorem tile32112 : Holds test 32112 32116 :=
  @tile test 32112 4 (by kernel_check_true)

private theorem tile32116 : Holds test 32116 32120 :=
  @tile test 32116 4 (by kernel_check_true)

private theorem tile32120 : Holds test 32120 32124 :=
  @tile test 32120 4 (by kernel_check_true)

private theorem tile32124 : Holds test 32124 32128 :=
  @tile test 32124 4 (by kernel_check_true)

private theorem tile32128 : Holds test 32128 32132 :=
  @tile test 32128 4 (by kernel_check_true)

private theorem tile32132 : Holds test 32132 32136 :=
  @tile test 32132 4 (by kernel_check_true)

private theorem tile32136 : Holds test 32136 32140 :=
  @tile test 32136 4 (by kernel_check_true)

private theorem tile32140 : Holds test 32140 32144 :=
  @tile test 32140 4 (by kernel_check_true)

private theorem tile32144 : Holds test 32144 32148 :=
  @tile test 32144 4 (by kernel_check_true)

private theorem tile32148 : Holds test 32148 32152 :=
  @tile test 32148 4 (by kernel_check_true)

private theorem tile32152 : Holds test 32152 32156 :=
  @tile test 32152 4 (by kernel_check_true)

private theorem tile32156 : Holds test 32156 32160 :=
  @tile test 32156 4 (by kernel_check_true)

private theorem tile32160 : Holds test 32160 32164 :=
  @tile test 32160 4 (by kernel_check_true)

private theorem tile32164 : Holds test 32164 32168 :=
  @tile test 32164 4 (by kernel_check_true)

private theorem tile32168 : Holds test 32168 32172 :=
  @tile test 32168 4 (by kernel_check_true)

private theorem tile32172 : Holds test 32172 32176 :=
  @tile test 32172 4 (by kernel_check_true)

private theorem tile32176 : Holds test 32176 32180 :=
  @tile test 32176 4 (by kernel_check_true)

private theorem tile32180 : Holds test 32180 32184 :=
  @tile test 32180 4 (by kernel_check_true)

private theorem tile32184 : Holds test 32184 32188 :=
  @tile test 32184 4 (by kernel_check_true)

private theorem tile32188 : Holds test 32188 32192 :=
  @tile test 32188 4 (by kernel_check_true)

private theorem tile32192 : Holds test 32192 32196 :=
  @tile test 32192 4 (by kernel_check_true)

private theorem tile32196 : Holds test 32196 32200 :=
  @tile test 32196 4 (by kernel_check_true)

private theorem tile32200 : Holds test 32200 32204 :=
  @tile test 32200 4 (by kernel_check_true)

private theorem tile32204 : Holds test 32204 32208 :=
  @tile test 32204 4 (by kernel_check_true)

private theorem tile32208 : Holds test 32208 32212 :=
  @tile test 32208 4 (by kernel_check_true)

private theorem tile32212 : Holds test 32212 32216 :=
  @tile test 32212 4 (by kernel_check_true)

private theorem tile32216 : Holds test 32216 32220 :=
  @tile test 32216 4 (by kernel_check_true)

private theorem tile32220 : Holds test 32220 32224 :=
  @tile test 32220 4 (by kernel_check_true)

private theorem tile32224 : Holds test 32224 32228 :=
  @tile test 32224 4 (by kernel_check_true)

private theorem tile32228 : Holds test 32228 32232 :=
  @tile test 32228 4 (by kernel_check_true)

private theorem tile32232 : Holds test 32232 32236 :=
  @tile test 32232 4 (by kernel_check_true)

private theorem tile32236 : Holds test 32236 32240 :=
  @tile test 32236 4 (by kernel_check_true)

private theorem tile32240 : Holds test 32240 32244 :=
  @tile test 32240 4 (by kernel_check_true)

private theorem tile32244 : Holds test 32244 32248 :=
  @tile test 32244 4 (by kernel_check_true)

private theorem tile32248 : Holds test 32248 32252 :=
  @tile test 32248 4 (by kernel_check_true)

private theorem tile32252 : Holds test 32252 32256 :=
  @tile test 32252 4 (by kernel_check_true)

theorem rows32000 : Holds test 32000 32256 :=
  (join (join (join (join (join (join tile32000 tile32004) (join tile32008 tile32012)) (join (join tile32016 tile32020) (join tile32024 tile32028))) (join (join (join tile32032 tile32036) (join tile32040 tile32044)) (join (join tile32048 tile32052) (join tile32056 tile32060)))) (join (join (join (join tile32064 tile32068) (join tile32072 tile32076)) (join (join tile32080 tile32084) (join tile32088 tile32092))) (join (join (join tile32096 tile32100) (join tile32104 tile32108)) (join (join tile32112 tile32116) (join tile32120 tile32124))))) (join (join (join (join (join tile32128 tile32132) (join tile32136 tile32140)) (join (join tile32144 tile32148) (join tile32152 tile32156))) (join (join (join tile32160 tile32164) (join tile32168 tile32172)) (join (join tile32176 tile32180) (join tile32184 tile32188)))) (join (join (join (join tile32192 tile32196) (join tile32200 tile32204)) (join (join tile32208 tile32212) (join tile32216 tile32220))) (join (join (join tile32224 tile32228) (join tile32232 tile32236)) (join (join tile32240 tile32244) (join tile32248 tile32252))))))

end Levine.RankThreeLowModel
