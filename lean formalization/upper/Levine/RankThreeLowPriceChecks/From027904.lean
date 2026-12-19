import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile27904 : Holds test 27904 27908 :=
  @tile test 27904 4 (by kernel_check_true)

private theorem tile27908 : Holds test 27908 27912 :=
  @tile test 27908 4 (by kernel_check_true)

private theorem tile27912 : Holds test 27912 27916 :=
  @tile test 27912 4 (by kernel_check_true)

private theorem tile27916 : Holds test 27916 27920 :=
  @tile test 27916 4 (by kernel_check_true)

private theorem tile27920 : Holds test 27920 27924 :=
  @tile test 27920 4 (by kernel_check_true)

private theorem tile27924 : Holds test 27924 27928 :=
  @tile test 27924 4 (by kernel_check_true)

private theorem tile27928 : Holds test 27928 27932 :=
  @tile test 27928 4 (by kernel_check_true)

private theorem tile27932 : Holds test 27932 27936 :=
  @tile test 27932 4 (by kernel_check_true)

private theorem tile27936 : Holds test 27936 27940 :=
  @tile test 27936 4 (by kernel_check_true)

private theorem tile27940 : Holds test 27940 27944 :=
  @tile test 27940 4 (by kernel_check_true)

private theorem tile27944 : Holds test 27944 27948 :=
  @tile test 27944 4 (by kernel_check_true)

private theorem tile27948 : Holds test 27948 27952 :=
  @tile test 27948 4 (by kernel_check_true)

private theorem tile27952 : Holds test 27952 27956 :=
  @tile test 27952 4 (by kernel_check_true)

private theorem tile27956 : Holds test 27956 27960 :=
  @tile test 27956 4 (by kernel_check_true)

private theorem tile27960 : Holds test 27960 27964 :=
  @tile test 27960 4 (by kernel_check_true)

private theorem tile27964 : Holds test 27964 27968 :=
  @tile test 27964 4 (by kernel_check_true)

private theorem tile27968 : Holds test 27968 27972 :=
  @tile test 27968 4 (by kernel_check_true)

private theorem tile27972 : Holds test 27972 27976 :=
  @tile test 27972 4 (by kernel_check_true)

private theorem tile27976 : Holds test 27976 27980 :=
  @tile test 27976 4 (by kernel_check_true)

private theorem tile27980 : Holds test 27980 27984 :=
  @tile test 27980 4 (by kernel_check_true)

private theorem tile27984 : Holds test 27984 27988 :=
  @tile test 27984 4 (by kernel_check_true)

private theorem tile27988 : Holds test 27988 27992 :=
  @tile test 27988 4 (by kernel_check_true)

private theorem tile27992 : Holds test 27992 27996 :=
  @tile test 27992 4 (by kernel_check_true)

private theorem tile27996 : Holds test 27996 28000 :=
  @tile test 27996 4 (by kernel_check_true)

private theorem tile28000 : Holds test 28000 28004 :=
  @tile test 28000 4 (by kernel_check_true)

private theorem tile28004 : Holds test 28004 28008 :=
  @tile test 28004 4 (by kernel_check_true)

private theorem tile28008 : Holds test 28008 28012 :=
  @tile test 28008 4 (by kernel_check_true)

private theorem tile28012 : Holds test 28012 28016 :=
  @tile test 28012 4 (by kernel_check_true)

private theorem tile28016 : Holds test 28016 28020 :=
  @tile test 28016 4 (by kernel_check_true)

private theorem tile28020 : Holds test 28020 28024 :=
  @tile test 28020 4 (by kernel_check_true)

private theorem tile28024 : Holds test 28024 28028 :=
  @tile test 28024 4 (by kernel_check_true)

private theorem tile28028 : Holds test 28028 28032 :=
  @tile test 28028 4 (by kernel_check_true)

private theorem tile28032 : Holds test 28032 28036 :=
  @tile test 28032 4 (by kernel_check_true)

private theorem tile28036 : Holds test 28036 28040 :=
  @tile test 28036 4 (by kernel_check_true)

private theorem tile28040 : Holds test 28040 28044 :=
  @tile test 28040 4 (by kernel_check_true)

private theorem tile28044 : Holds test 28044 28048 :=
  @tile test 28044 4 (by kernel_check_true)

private theorem tile28048 : Holds test 28048 28052 :=
  @tile test 28048 4 (by kernel_check_true)

private theorem tile28052 : Holds test 28052 28056 :=
  @tile test 28052 4 (by kernel_check_true)

private theorem tile28056 : Holds test 28056 28060 :=
  @tile test 28056 4 (by kernel_check_true)

private theorem tile28060 : Holds test 28060 28064 :=
  @tile test 28060 4 (by kernel_check_true)

private theorem tile28064 : Holds test 28064 28068 :=
  @tile test 28064 4 (by kernel_check_true)

private theorem tile28068 : Holds test 28068 28072 :=
  @tile test 28068 4 (by kernel_check_true)

private theorem tile28072 : Holds test 28072 28076 :=
  @tile test 28072 4 (by kernel_check_true)

private theorem tile28076 : Holds test 28076 28080 :=
  @tile test 28076 4 (by kernel_check_true)

private theorem tile28080 : Holds test 28080 28084 :=
  @tile test 28080 4 (by kernel_check_true)

private theorem tile28084 : Holds test 28084 28088 :=
  @tile test 28084 4 (by kernel_check_true)

private theorem tile28088 : Holds test 28088 28092 :=
  @tile test 28088 4 (by kernel_check_true)

private theorem tile28092 : Holds test 28092 28096 :=
  @tile test 28092 4 (by kernel_check_true)

private theorem tile28096 : Holds test 28096 28100 :=
  @tile test 28096 4 (by kernel_check_true)

private theorem tile28100 : Holds test 28100 28104 :=
  @tile test 28100 4 (by kernel_check_true)

private theorem tile28104 : Holds test 28104 28108 :=
  @tile test 28104 4 (by kernel_check_true)

private theorem tile28108 : Holds test 28108 28112 :=
  @tile test 28108 4 (by kernel_check_true)

private theorem tile28112 : Holds test 28112 28116 :=
  @tile test 28112 4 (by kernel_check_true)

private theorem tile28116 : Holds test 28116 28120 :=
  @tile test 28116 4 (by kernel_check_true)

private theorem tile28120 : Holds test 28120 28124 :=
  @tile test 28120 4 (by kernel_check_true)

private theorem tile28124 : Holds test 28124 28128 :=
  @tile test 28124 4 (by kernel_check_true)

private theorem tile28128 : Holds test 28128 28132 :=
  @tile test 28128 4 (by kernel_check_true)

private theorem tile28132 : Holds test 28132 28136 :=
  @tile test 28132 4 (by kernel_check_true)

private theorem tile28136 : Holds test 28136 28140 :=
  @tile test 28136 4 (by kernel_check_true)

private theorem tile28140 : Holds test 28140 28144 :=
  @tile test 28140 4 (by kernel_check_true)

private theorem tile28144 : Holds test 28144 28148 :=
  @tile test 28144 4 (by kernel_check_true)

private theorem tile28148 : Holds test 28148 28152 :=
  @tile test 28148 4 (by kernel_check_true)

private theorem tile28152 : Holds test 28152 28156 :=
  @tile test 28152 4 (by kernel_check_true)

private theorem tile28156 : Holds test 28156 28160 :=
  @tile test 28156 4 (by kernel_check_true)

theorem rows27904 : Holds test 27904 28160 :=
  (join (join (join (join (join (join tile27904 tile27908) (join tile27912 tile27916)) (join (join tile27920 tile27924) (join tile27928 tile27932))) (join (join (join tile27936 tile27940) (join tile27944 tile27948)) (join (join tile27952 tile27956) (join tile27960 tile27964)))) (join (join (join (join tile27968 tile27972) (join tile27976 tile27980)) (join (join tile27984 tile27988) (join tile27992 tile27996))) (join (join (join tile28000 tile28004) (join tile28008 tile28012)) (join (join tile28016 tile28020) (join tile28024 tile28028))))) (join (join (join (join (join tile28032 tile28036) (join tile28040 tile28044)) (join (join tile28048 tile28052) (join tile28056 tile28060))) (join (join (join tile28064 tile28068) (join tile28072 tile28076)) (join (join tile28080 tile28084) (join tile28088 tile28092)))) (join (join (join (join tile28096 tile28100) (join tile28104 tile28108)) (join (join tile28112 tile28116) (join tile28120 tile28124))) (join (join (join tile28128 tile28132) (join tile28136 tile28140)) (join (join tile28144 tile28148) (join tile28152 tile28156))))))

end Levine.RankThreeLowModel
