import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile18944 : Holds test 18944 18948 :=
  @tile test 18944 4 (by kernel_check_true)

private theorem tile18948 : Holds test 18948 18952 :=
  @tile test 18948 4 (by kernel_check_true)

private theorem tile18952 : Holds test 18952 18956 :=
  @tile test 18952 4 (by kernel_check_true)

private theorem tile18956 : Holds test 18956 18960 :=
  @tile test 18956 4 (by kernel_check_true)

private theorem tile18960 : Holds test 18960 18964 :=
  @tile test 18960 4 (by kernel_check_true)

private theorem tile18964 : Holds test 18964 18968 :=
  @tile test 18964 4 (by kernel_check_true)

private theorem tile18968 : Holds test 18968 18972 :=
  @tile test 18968 4 (by kernel_check_true)

private theorem tile18972 : Holds test 18972 18976 :=
  @tile test 18972 4 (by kernel_check_true)

private theorem tile18976 : Holds test 18976 18980 :=
  @tile test 18976 4 (by kernel_check_true)

private theorem tile18980 : Holds test 18980 18984 :=
  @tile test 18980 4 (by kernel_check_true)

private theorem tile18984 : Holds test 18984 18988 :=
  @tile test 18984 4 (by kernel_check_true)

private theorem tile18988 : Holds test 18988 18992 :=
  @tile test 18988 4 (by kernel_check_true)

private theorem tile18992 : Holds test 18992 18996 :=
  @tile test 18992 4 (by kernel_check_true)

private theorem tile18996 : Holds test 18996 19000 :=
  @tile test 18996 4 (by kernel_check_true)

private theorem tile19000 : Holds test 19000 19004 :=
  @tile test 19000 4 (by kernel_check_true)

private theorem tile19004 : Holds test 19004 19008 :=
  @tile test 19004 4 (by kernel_check_true)

private theorem tile19008 : Holds test 19008 19012 :=
  @tile test 19008 4 (by kernel_check_true)

private theorem tile19012 : Holds test 19012 19016 :=
  @tile test 19012 4 (by kernel_check_true)

private theorem tile19016 : Holds test 19016 19020 :=
  @tile test 19016 4 (by kernel_check_true)

private theorem tile19020 : Holds test 19020 19024 :=
  @tile test 19020 4 (by kernel_check_true)

private theorem tile19024 : Holds test 19024 19028 :=
  @tile test 19024 4 (by kernel_check_true)

private theorem tile19028 : Holds test 19028 19032 :=
  @tile test 19028 4 (by kernel_check_true)

private theorem tile19032 : Holds test 19032 19036 :=
  @tile test 19032 4 (by kernel_check_true)

private theorem tile19036 : Holds test 19036 19040 :=
  @tile test 19036 4 (by kernel_check_true)

private theorem tile19040 : Holds test 19040 19044 :=
  @tile test 19040 4 (by kernel_check_true)

private theorem tile19044 : Holds test 19044 19048 :=
  @tile test 19044 4 (by kernel_check_true)

private theorem tile19048 : Holds test 19048 19052 :=
  @tile test 19048 4 (by kernel_check_true)

private theorem tile19052 : Holds test 19052 19056 :=
  @tile test 19052 4 (by kernel_check_true)

private theorem tile19056 : Holds test 19056 19060 :=
  @tile test 19056 4 (by kernel_check_true)

private theorem tile19060 : Holds test 19060 19064 :=
  @tile test 19060 4 (by kernel_check_true)

private theorem tile19064 : Holds test 19064 19068 :=
  @tile test 19064 4 (by kernel_check_true)

private theorem tile19068 : Holds test 19068 19072 :=
  @tile test 19068 4 (by kernel_check_true)

private theorem tile19072 : Holds test 19072 19076 :=
  @tile test 19072 4 (by kernel_check_true)

private theorem tile19076 : Holds test 19076 19080 :=
  @tile test 19076 4 (by kernel_check_true)

private theorem tile19080 : Holds test 19080 19084 :=
  @tile test 19080 4 (by kernel_check_true)

private theorem tile19084 : Holds test 19084 19088 :=
  @tile test 19084 4 (by kernel_check_true)

private theorem tile19088 : Holds test 19088 19092 :=
  @tile test 19088 4 (by kernel_check_true)

private theorem tile19092 : Holds test 19092 19096 :=
  @tile test 19092 4 (by kernel_check_true)

private theorem tile19096 : Holds test 19096 19100 :=
  @tile test 19096 4 (by kernel_check_true)

private theorem tile19100 : Holds test 19100 19104 :=
  @tile test 19100 4 (by kernel_check_true)

private theorem tile19104 : Holds test 19104 19108 :=
  @tile test 19104 4 (by kernel_check_true)

private theorem tile19108 : Holds test 19108 19112 :=
  @tile test 19108 4 (by kernel_check_true)

private theorem tile19112 : Holds test 19112 19116 :=
  @tile test 19112 4 (by kernel_check_true)

private theorem tile19116 : Holds test 19116 19120 :=
  @tile test 19116 4 (by kernel_check_true)

private theorem tile19120 : Holds test 19120 19124 :=
  @tile test 19120 4 (by kernel_check_true)

private theorem tile19124 : Holds test 19124 19128 :=
  @tile test 19124 4 (by kernel_check_true)

private theorem tile19128 : Holds test 19128 19132 :=
  @tile test 19128 4 (by kernel_check_true)

private theorem tile19132 : Holds test 19132 19136 :=
  @tile test 19132 4 (by kernel_check_true)

private theorem tile19136 : Holds test 19136 19140 :=
  @tile test 19136 4 (by kernel_check_true)

private theorem tile19140 : Holds test 19140 19144 :=
  @tile test 19140 4 (by kernel_check_true)

private theorem tile19144 : Holds test 19144 19148 :=
  @tile test 19144 4 (by kernel_check_true)

private theorem tile19148 : Holds test 19148 19152 :=
  @tile test 19148 4 (by kernel_check_true)

private theorem tile19152 : Holds test 19152 19156 :=
  @tile test 19152 4 (by kernel_check_true)

private theorem tile19156 : Holds test 19156 19160 :=
  @tile test 19156 4 (by kernel_check_true)

private theorem tile19160 : Holds test 19160 19164 :=
  @tile test 19160 4 (by kernel_check_true)

private theorem tile19164 : Holds test 19164 19168 :=
  @tile test 19164 4 (by kernel_check_true)

private theorem tile19168 : Holds test 19168 19172 :=
  @tile test 19168 4 (by kernel_check_true)

private theorem tile19172 : Holds test 19172 19176 :=
  @tile test 19172 4 (by kernel_check_true)

private theorem tile19176 : Holds test 19176 19180 :=
  @tile test 19176 4 (by kernel_check_true)

private theorem tile19180 : Holds test 19180 19184 :=
  @tile test 19180 4 (by kernel_check_true)

private theorem tile19184 : Holds test 19184 19188 :=
  @tile test 19184 4 (by kernel_check_true)

private theorem tile19188 : Holds test 19188 19192 :=
  @tile test 19188 4 (by kernel_check_true)

private theorem tile19192 : Holds test 19192 19196 :=
  @tile test 19192 4 (by kernel_check_true)

private theorem tile19196 : Holds test 19196 19200 :=
  @tile test 19196 4 (by kernel_check_true)

theorem rows18944 : Holds test 18944 19200 :=
  (join (join (join (join (join (join tile18944 tile18948) (join tile18952 tile18956)) (join (join tile18960 tile18964) (join tile18968 tile18972))) (join (join (join tile18976 tile18980) (join tile18984 tile18988)) (join (join tile18992 tile18996) (join tile19000 tile19004)))) (join (join (join (join tile19008 tile19012) (join tile19016 tile19020)) (join (join tile19024 tile19028) (join tile19032 tile19036))) (join (join (join tile19040 tile19044) (join tile19048 tile19052)) (join (join tile19056 tile19060) (join tile19064 tile19068))))) (join (join (join (join (join tile19072 tile19076) (join tile19080 tile19084)) (join (join tile19088 tile19092) (join tile19096 tile19100))) (join (join (join tile19104 tile19108) (join tile19112 tile19116)) (join (join tile19120 tile19124) (join tile19128 tile19132)))) (join (join (join (join tile19136 tile19140) (join tile19144 tile19148)) (join (join tile19152 tile19156) (join tile19160 tile19164))) (join (join (join tile19168 tile19172) (join tile19176 tile19180)) (join (join tile19184 tile19188) (join tile19192 tile19196))))))

end Levine.RankThreeLowModel
