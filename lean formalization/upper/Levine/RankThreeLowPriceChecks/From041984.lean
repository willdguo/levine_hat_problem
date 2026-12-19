import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile41984 : Holds test 41984 41988 :=
  @tile test 41984 4 (by kernel_check_true)

private theorem tile41988 : Holds test 41988 41992 :=
  @tile test 41988 4 (by kernel_check_true)

private theorem tile41992 : Holds test 41992 41996 :=
  @tile test 41992 4 (by kernel_check_true)

private theorem tile41996 : Holds test 41996 42000 :=
  @tile test 41996 4 (by kernel_check_true)

private theorem tile42000 : Holds test 42000 42004 :=
  @tile test 42000 4 (by kernel_check_true)

private theorem tile42004 : Holds test 42004 42008 :=
  @tile test 42004 4 (by kernel_check_true)

private theorem tile42008 : Holds test 42008 42012 :=
  @tile test 42008 4 (by kernel_check_true)

private theorem tile42012 : Holds test 42012 42016 :=
  @tile test 42012 4 (by kernel_check_true)

private theorem tile42016 : Holds test 42016 42020 :=
  @tile test 42016 4 (by kernel_check_true)

private theorem tile42020 : Holds test 42020 42024 :=
  @tile test 42020 4 (by kernel_check_true)

private theorem tile42024 : Holds test 42024 42028 :=
  @tile test 42024 4 (by kernel_check_true)

private theorem tile42028 : Holds test 42028 42032 :=
  @tile test 42028 4 (by kernel_check_true)

private theorem tile42032 : Holds test 42032 42036 :=
  @tile test 42032 4 (by kernel_check_true)

private theorem tile42036 : Holds test 42036 42040 :=
  @tile test 42036 4 (by kernel_check_true)

private theorem tile42040 : Holds test 42040 42044 :=
  @tile test 42040 4 (by kernel_check_true)

private theorem tile42044 : Holds test 42044 42048 :=
  @tile test 42044 4 (by kernel_check_true)

private theorem tile42048 : Holds test 42048 42052 :=
  @tile test 42048 4 (by kernel_check_true)

private theorem tile42052 : Holds test 42052 42056 :=
  @tile test 42052 4 (by kernel_check_true)

private theorem tile42056 : Holds test 42056 42060 :=
  @tile test 42056 4 (by kernel_check_true)

private theorem tile42060 : Holds test 42060 42064 :=
  @tile test 42060 4 (by kernel_check_true)

private theorem tile42064 : Holds test 42064 42068 :=
  @tile test 42064 4 (by kernel_check_true)

private theorem tile42068 : Holds test 42068 42072 :=
  @tile test 42068 4 (by kernel_check_true)

private theorem tile42072 : Holds test 42072 42076 :=
  @tile test 42072 4 (by kernel_check_true)

private theorem tile42076 : Holds test 42076 42080 :=
  @tile test 42076 4 (by kernel_check_true)

private theorem tile42080 : Holds test 42080 42084 :=
  @tile test 42080 4 (by kernel_check_true)

private theorem tile42084 : Holds test 42084 42088 :=
  @tile test 42084 4 (by kernel_check_true)

private theorem tile42088 : Holds test 42088 42092 :=
  @tile test 42088 4 (by kernel_check_true)

private theorem tile42092 : Holds test 42092 42096 :=
  @tile test 42092 4 (by kernel_check_true)

private theorem tile42096 : Holds test 42096 42100 :=
  @tile test 42096 4 (by kernel_check_true)

private theorem tile42100 : Holds test 42100 42104 :=
  @tile test 42100 4 (by kernel_check_true)

private theorem tile42104 : Holds test 42104 42108 :=
  @tile test 42104 4 (by kernel_check_true)

private theorem tile42108 : Holds test 42108 42112 :=
  @tile test 42108 4 (by kernel_check_true)

private theorem tile42112 : Holds test 42112 42116 :=
  @tile test 42112 4 (by kernel_check_true)

private theorem tile42116 : Holds test 42116 42120 :=
  @tile test 42116 4 (by kernel_check_true)

private theorem tile42120 : Holds test 42120 42124 :=
  @tile test 42120 4 (by kernel_check_true)

private theorem tile42124 : Holds test 42124 42128 :=
  @tile test 42124 4 (by kernel_check_true)

private theorem tile42128 : Holds test 42128 42132 :=
  @tile test 42128 4 (by kernel_check_true)

private theorem tile42132 : Holds test 42132 42136 :=
  @tile test 42132 4 (by kernel_check_true)

private theorem tile42136 : Holds test 42136 42140 :=
  @tile test 42136 4 (by kernel_check_true)

private theorem tile42140 : Holds test 42140 42144 :=
  @tile test 42140 4 (by kernel_check_true)

private theorem tile42144 : Holds test 42144 42148 :=
  @tile test 42144 4 (by kernel_check_true)

private theorem tile42148 : Holds test 42148 42152 :=
  @tile test 42148 4 (by kernel_check_true)

private theorem tile42152 : Holds test 42152 42156 :=
  @tile test 42152 4 (by kernel_check_true)

private theorem tile42156 : Holds test 42156 42160 :=
  @tile test 42156 4 (by kernel_check_true)

private theorem tile42160 : Holds test 42160 42164 :=
  @tile test 42160 4 (by kernel_check_true)

private theorem tile42164 : Holds test 42164 42168 :=
  @tile test 42164 4 (by kernel_check_true)

private theorem tile42168 : Holds test 42168 42172 :=
  @tile test 42168 4 (by kernel_check_true)

private theorem tile42172 : Holds test 42172 42176 :=
  @tile test 42172 4 (by kernel_check_true)

private theorem tile42176 : Holds test 42176 42180 :=
  @tile test 42176 4 (by kernel_check_true)

private theorem tile42180 : Holds test 42180 42184 :=
  @tile test 42180 4 (by kernel_check_true)

private theorem tile42184 : Holds test 42184 42188 :=
  @tile test 42184 4 (by kernel_check_true)

private theorem tile42188 : Holds test 42188 42192 :=
  @tile test 42188 4 (by kernel_check_true)

private theorem tile42192 : Holds test 42192 42196 :=
  @tile test 42192 4 (by kernel_check_true)

private theorem tile42196 : Holds test 42196 42200 :=
  @tile test 42196 4 (by kernel_check_true)

private theorem tile42200 : Holds test 42200 42204 :=
  @tile test 42200 4 (by kernel_check_true)

private theorem tile42204 : Holds test 42204 42208 :=
  @tile test 42204 4 (by kernel_check_true)

private theorem tile42208 : Holds test 42208 42212 :=
  @tile test 42208 4 (by kernel_check_true)

private theorem tile42212 : Holds test 42212 42216 :=
  @tile test 42212 4 (by kernel_check_true)

private theorem tile42216 : Holds test 42216 42220 :=
  @tile test 42216 4 (by kernel_check_true)

private theorem tile42220 : Holds test 42220 42224 :=
  @tile test 42220 4 (by kernel_check_true)

private theorem tile42224 : Holds test 42224 42228 :=
  @tile test 42224 4 (by kernel_check_true)

private theorem tile42228 : Holds test 42228 42232 :=
  @tile test 42228 4 (by kernel_check_true)

private theorem tile42232 : Holds test 42232 42236 :=
  @tile test 42232 4 (by kernel_check_true)

private theorem tile42236 : Holds test 42236 42240 :=
  @tile test 42236 4 (by kernel_check_true)

theorem rows41984 : Holds test 41984 42240 :=
  (join (join (join (join (join (join tile41984 tile41988) (join tile41992 tile41996)) (join (join tile42000 tile42004) (join tile42008 tile42012))) (join (join (join tile42016 tile42020) (join tile42024 tile42028)) (join (join tile42032 tile42036) (join tile42040 tile42044)))) (join (join (join (join tile42048 tile42052) (join tile42056 tile42060)) (join (join tile42064 tile42068) (join tile42072 tile42076))) (join (join (join tile42080 tile42084) (join tile42088 tile42092)) (join (join tile42096 tile42100) (join tile42104 tile42108))))) (join (join (join (join (join tile42112 tile42116) (join tile42120 tile42124)) (join (join tile42128 tile42132) (join tile42136 tile42140))) (join (join (join tile42144 tile42148) (join tile42152 tile42156)) (join (join tile42160 tile42164) (join tile42168 tile42172)))) (join (join (join (join tile42176 tile42180) (join tile42184 tile42188)) (join (join tile42192 tile42196) (join tile42200 tile42204))) (join (join (join tile42208 tile42212) (join tile42216 tile42220)) (join (join tile42224 tile42228) (join tile42232 tile42236))))))

end Levine.RankThreeLowModel
