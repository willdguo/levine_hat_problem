import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile28928 : Holds test 28928 28932 :=
  @tile test 28928 4 (by kernel_check_true)

private theorem tile28932 : Holds test 28932 28936 :=
  @tile test 28932 4 (by kernel_check_true)

private theorem tile28936 : Holds test 28936 28940 :=
  @tile test 28936 4 (by kernel_check_true)

private theorem tile28940 : Holds test 28940 28944 :=
  @tile test 28940 4 (by kernel_check_true)

private theorem tile28944 : Holds test 28944 28948 :=
  @tile test 28944 4 (by kernel_check_true)

private theorem tile28948 : Holds test 28948 28952 :=
  @tile test 28948 4 (by kernel_check_true)

private theorem tile28952 : Holds test 28952 28956 :=
  @tile test 28952 4 (by kernel_check_true)

private theorem tile28956 : Holds test 28956 28960 :=
  @tile test 28956 4 (by kernel_check_true)

private theorem tile28960 : Holds test 28960 28964 :=
  @tile test 28960 4 (by kernel_check_true)

private theorem tile28964 : Holds test 28964 28968 :=
  @tile test 28964 4 (by kernel_check_true)

private theorem tile28968 : Holds test 28968 28972 :=
  @tile test 28968 4 (by kernel_check_true)

private theorem tile28972 : Holds test 28972 28976 :=
  @tile test 28972 4 (by kernel_check_true)

private theorem tile28976 : Holds test 28976 28980 :=
  @tile test 28976 4 (by kernel_check_true)

private theorem tile28980 : Holds test 28980 28984 :=
  @tile test 28980 4 (by kernel_check_true)

private theorem tile28984 : Holds test 28984 28988 :=
  @tile test 28984 4 (by kernel_check_true)

private theorem tile28988 : Holds test 28988 28992 :=
  @tile test 28988 4 (by kernel_check_true)

private theorem tile28992 : Holds test 28992 28996 :=
  @tile test 28992 4 (by kernel_check_true)

private theorem tile28996 : Holds test 28996 29000 :=
  @tile test 28996 4 (by kernel_check_true)

private theorem tile29000 : Holds test 29000 29004 :=
  @tile test 29000 4 (by kernel_check_true)

private theorem tile29004 : Holds test 29004 29008 :=
  @tile test 29004 4 (by kernel_check_true)

private theorem tile29008 : Holds test 29008 29012 :=
  @tile test 29008 4 (by kernel_check_true)

private theorem tile29012 : Holds test 29012 29016 :=
  @tile test 29012 4 (by kernel_check_true)

private theorem tile29016 : Holds test 29016 29020 :=
  @tile test 29016 4 (by kernel_check_true)

private theorem tile29020 : Holds test 29020 29024 :=
  @tile test 29020 4 (by kernel_check_true)

private theorem tile29024 : Holds test 29024 29028 :=
  @tile test 29024 4 (by kernel_check_true)

private theorem tile29028 : Holds test 29028 29032 :=
  @tile test 29028 4 (by kernel_check_true)

private theorem tile29032 : Holds test 29032 29036 :=
  @tile test 29032 4 (by kernel_check_true)

private theorem tile29036 : Holds test 29036 29040 :=
  @tile test 29036 4 (by kernel_check_true)

private theorem tile29040 : Holds test 29040 29044 :=
  @tile test 29040 4 (by kernel_check_true)

private theorem tile29044 : Holds test 29044 29048 :=
  @tile test 29044 4 (by kernel_check_true)

private theorem tile29048 : Holds test 29048 29052 :=
  @tile test 29048 4 (by kernel_check_true)

private theorem tile29052 : Holds test 29052 29056 :=
  @tile test 29052 4 (by kernel_check_true)

private theorem tile29056 : Holds test 29056 29060 :=
  @tile test 29056 4 (by kernel_check_true)

private theorem tile29060 : Holds test 29060 29064 :=
  @tile test 29060 4 (by kernel_check_true)

private theorem tile29064 : Holds test 29064 29068 :=
  @tile test 29064 4 (by kernel_check_true)

private theorem tile29068 : Holds test 29068 29072 :=
  @tile test 29068 4 (by kernel_check_true)

private theorem tile29072 : Holds test 29072 29076 :=
  @tile test 29072 4 (by kernel_check_true)

private theorem tile29076 : Holds test 29076 29080 :=
  @tile test 29076 4 (by kernel_check_true)

private theorem tile29080 : Holds test 29080 29084 :=
  @tile test 29080 4 (by kernel_check_true)

private theorem tile29084 : Holds test 29084 29088 :=
  @tile test 29084 4 (by kernel_check_true)

private theorem tile29088 : Holds test 29088 29092 :=
  @tile test 29088 4 (by kernel_check_true)

private theorem tile29092 : Holds test 29092 29096 :=
  @tile test 29092 4 (by kernel_check_true)

private theorem tile29096 : Holds test 29096 29100 :=
  @tile test 29096 4 (by kernel_check_true)

private theorem tile29100 : Holds test 29100 29104 :=
  @tile test 29100 4 (by kernel_check_true)

private theorem tile29104 : Holds test 29104 29108 :=
  @tile test 29104 4 (by kernel_check_true)

private theorem tile29108 : Holds test 29108 29112 :=
  @tile test 29108 4 (by kernel_check_true)

private theorem tile29112 : Holds test 29112 29116 :=
  @tile test 29112 4 (by kernel_check_true)

private theorem tile29116 : Holds test 29116 29120 :=
  @tile test 29116 4 (by kernel_check_true)

private theorem tile29120 : Holds test 29120 29124 :=
  @tile test 29120 4 (by kernel_check_true)

private theorem tile29124 : Holds test 29124 29128 :=
  @tile test 29124 4 (by kernel_check_true)

private theorem tile29128 : Holds test 29128 29132 :=
  @tile test 29128 4 (by kernel_check_true)

private theorem tile29132 : Holds test 29132 29136 :=
  @tile test 29132 4 (by kernel_check_true)

private theorem tile29136 : Holds test 29136 29140 :=
  @tile test 29136 4 (by kernel_check_true)

private theorem tile29140 : Holds test 29140 29144 :=
  @tile test 29140 4 (by kernel_check_true)

private theorem tile29144 : Holds test 29144 29148 :=
  @tile test 29144 4 (by kernel_check_true)

private theorem tile29148 : Holds test 29148 29152 :=
  @tile test 29148 4 (by kernel_check_true)

private theorem tile29152 : Holds test 29152 29156 :=
  @tile test 29152 4 (by kernel_check_true)

private theorem tile29156 : Holds test 29156 29160 :=
  @tile test 29156 4 (by kernel_check_true)

private theorem tile29160 : Holds test 29160 29164 :=
  @tile test 29160 4 (by kernel_check_true)

private theorem tile29164 : Holds test 29164 29168 :=
  @tile test 29164 4 (by kernel_check_true)

private theorem tile29168 : Holds test 29168 29172 :=
  @tile test 29168 4 (by kernel_check_true)

private theorem tile29172 : Holds test 29172 29176 :=
  @tile test 29172 4 (by kernel_check_true)

private theorem tile29176 : Holds test 29176 29180 :=
  @tile test 29176 4 (by kernel_check_true)

private theorem tile29180 : Holds test 29180 29184 :=
  @tile test 29180 4 (by kernel_check_true)

theorem rows28928 : Holds test 28928 29184 :=
  (join (join (join (join (join (join tile28928 tile28932) (join tile28936 tile28940)) (join (join tile28944 tile28948) (join tile28952 tile28956))) (join (join (join tile28960 tile28964) (join tile28968 tile28972)) (join (join tile28976 tile28980) (join tile28984 tile28988)))) (join (join (join (join tile28992 tile28996) (join tile29000 tile29004)) (join (join tile29008 tile29012) (join tile29016 tile29020))) (join (join (join tile29024 tile29028) (join tile29032 tile29036)) (join (join tile29040 tile29044) (join tile29048 tile29052))))) (join (join (join (join (join tile29056 tile29060) (join tile29064 tile29068)) (join (join tile29072 tile29076) (join tile29080 tile29084))) (join (join (join tile29088 tile29092) (join tile29096 tile29100)) (join (join tile29104 tile29108) (join tile29112 tile29116)))) (join (join (join (join tile29120 tile29124) (join tile29128 tile29132)) (join (join tile29136 tile29140) (join tile29144 tile29148))) (join (join (join tile29152 tile29156) (join tile29160 tile29164)) (join (join tile29168 tile29172) (join tile29176 tile29180))))))

end Levine.RankThreeLowModel
