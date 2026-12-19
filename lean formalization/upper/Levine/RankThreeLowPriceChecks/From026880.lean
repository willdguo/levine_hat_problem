import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile26880 : Holds test 26880 26884 :=
  @tile test 26880 4 (by kernel_check_true)

private theorem tile26884 : Holds test 26884 26888 :=
  @tile test 26884 4 (by kernel_check_true)

private theorem tile26888 : Holds test 26888 26892 :=
  @tile test 26888 4 (by kernel_check_true)

private theorem tile26892 : Holds test 26892 26896 :=
  @tile test 26892 4 (by kernel_check_true)

private theorem tile26896 : Holds test 26896 26900 :=
  @tile test 26896 4 (by kernel_check_true)

private theorem tile26900 : Holds test 26900 26904 :=
  @tile test 26900 4 (by kernel_check_true)

private theorem tile26904 : Holds test 26904 26908 :=
  @tile test 26904 4 (by kernel_check_true)

private theorem tile26908 : Holds test 26908 26912 :=
  @tile test 26908 4 (by kernel_check_true)

private theorem tile26912 : Holds test 26912 26916 :=
  @tile test 26912 4 (by kernel_check_true)

private theorem tile26916 : Holds test 26916 26920 :=
  @tile test 26916 4 (by kernel_check_true)

private theorem tile26920 : Holds test 26920 26924 :=
  @tile test 26920 4 (by kernel_check_true)

private theorem tile26924 : Holds test 26924 26928 :=
  @tile test 26924 4 (by kernel_check_true)

private theorem tile26928 : Holds test 26928 26932 :=
  @tile test 26928 4 (by kernel_check_true)

private theorem tile26932 : Holds test 26932 26936 :=
  @tile test 26932 4 (by kernel_check_true)

private theorem tile26936 : Holds test 26936 26940 :=
  @tile test 26936 4 (by kernel_check_true)

private theorem tile26940 : Holds test 26940 26944 :=
  @tile test 26940 4 (by kernel_check_true)

private theorem tile26944 : Holds test 26944 26948 :=
  @tile test 26944 4 (by kernel_check_true)

private theorem tile26948 : Holds test 26948 26952 :=
  @tile test 26948 4 (by kernel_check_true)

private theorem tile26952 : Holds test 26952 26956 :=
  @tile test 26952 4 (by kernel_check_true)

private theorem tile26956 : Holds test 26956 26960 :=
  @tile test 26956 4 (by kernel_check_true)

private theorem tile26960 : Holds test 26960 26964 :=
  @tile test 26960 4 (by kernel_check_true)

private theorem tile26964 : Holds test 26964 26968 :=
  @tile test 26964 4 (by kernel_check_true)

private theorem tile26968 : Holds test 26968 26972 :=
  @tile test 26968 4 (by kernel_check_true)

private theorem tile26972 : Holds test 26972 26976 :=
  @tile test 26972 4 (by kernel_check_true)

private theorem tile26976 : Holds test 26976 26980 :=
  @tile test 26976 4 (by kernel_check_true)

private theorem tile26980 : Holds test 26980 26984 :=
  @tile test 26980 4 (by kernel_check_true)

private theorem tile26984 : Holds test 26984 26988 :=
  @tile test 26984 4 (by kernel_check_true)

private theorem tile26988 : Holds test 26988 26992 :=
  @tile test 26988 4 (by kernel_check_true)

private theorem tile26992 : Holds test 26992 26996 :=
  @tile test 26992 4 (by kernel_check_true)

private theorem tile26996 : Holds test 26996 27000 :=
  @tile test 26996 4 (by kernel_check_true)

private theorem tile27000 : Holds test 27000 27004 :=
  @tile test 27000 4 (by kernel_check_true)

private theorem tile27004 : Holds test 27004 27008 :=
  @tile test 27004 4 (by kernel_check_true)

private theorem tile27008 : Holds test 27008 27012 :=
  @tile test 27008 4 (by kernel_check_true)

private theorem tile27012 : Holds test 27012 27016 :=
  @tile test 27012 4 (by kernel_check_true)

private theorem tile27016 : Holds test 27016 27020 :=
  @tile test 27016 4 (by kernel_check_true)

private theorem tile27020 : Holds test 27020 27024 :=
  @tile test 27020 4 (by kernel_check_true)

private theorem tile27024 : Holds test 27024 27028 :=
  @tile test 27024 4 (by kernel_check_true)

private theorem tile27028 : Holds test 27028 27032 :=
  @tile test 27028 4 (by kernel_check_true)

private theorem tile27032 : Holds test 27032 27036 :=
  @tile test 27032 4 (by kernel_check_true)

private theorem tile27036 : Holds test 27036 27040 :=
  @tile test 27036 4 (by kernel_check_true)

private theorem tile27040 : Holds test 27040 27044 :=
  @tile test 27040 4 (by kernel_check_true)

private theorem tile27044 : Holds test 27044 27048 :=
  @tile test 27044 4 (by kernel_check_true)

private theorem tile27048 : Holds test 27048 27052 :=
  @tile test 27048 4 (by kernel_check_true)

private theorem tile27052 : Holds test 27052 27056 :=
  @tile test 27052 4 (by kernel_check_true)

private theorem tile27056 : Holds test 27056 27060 :=
  @tile test 27056 4 (by kernel_check_true)

private theorem tile27060 : Holds test 27060 27064 :=
  @tile test 27060 4 (by kernel_check_true)

private theorem tile27064 : Holds test 27064 27068 :=
  @tile test 27064 4 (by kernel_check_true)

private theorem tile27068 : Holds test 27068 27072 :=
  @tile test 27068 4 (by kernel_check_true)

private theorem tile27072 : Holds test 27072 27076 :=
  @tile test 27072 4 (by kernel_check_true)

private theorem tile27076 : Holds test 27076 27080 :=
  @tile test 27076 4 (by kernel_check_true)

private theorem tile27080 : Holds test 27080 27084 :=
  @tile test 27080 4 (by kernel_check_true)

private theorem tile27084 : Holds test 27084 27088 :=
  @tile test 27084 4 (by kernel_check_true)

private theorem tile27088 : Holds test 27088 27092 :=
  @tile test 27088 4 (by kernel_check_true)

private theorem tile27092 : Holds test 27092 27096 :=
  @tile test 27092 4 (by kernel_check_true)

private theorem tile27096 : Holds test 27096 27100 :=
  @tile test 27096 4 (by kernel_check_true)

private theorem tile27100 : Holds test 27100 27104 :=
  @tile test 27100 4 (by kernel_check_true)

private theorem tile27104 : Holds test 27104 27108 :=
  @tile test 27104 4 (by kernel_check_true)

private theorem tile27108 : Holds test 27108 27112 :=
  @tile test 27108 4 (by kernel_check_true)

private theorem tile27112 : Holds test 27112 27116 :=
  @tile test 27112 4 (by kernel_check_true)

private theorem tile27116 : Holds test 27116 27120 :=
  @tile test 27116 4 (by kernel_check_true)

private theorem tile27120 : Holds test 27120 27124 :=
  @tile test 27120 4 (by kernel_check_true)

private theorem tile27124 : Holds test 27124 27128 :=
  @tile test 27124 4 (by kernel_check_true)

private theorem tile27128 : Holds test 27128 27132 :=
  @tile test 27128 4 (by kernel_check_true)

private theorem tile27132 : Holds test 27132 27136 :=
  @tile test 27132 4 (by kernel_check_true)

theorem rows26880 : Holds test 26880 27136 :=
  (join (join (join (join (join (join tile26880 tile26884) (join tile26888 tile26892)) (join (join tile26896 tile26900) (join tile26904 tile26908))) (join (join (join tile26912 tile26916) (join tile26920 tile26924)) (join (join tile26928 tile26932) (join tile26936 tile26940)))) (join (join (join (join tile26944 tile26948) (join tile26952 tile26956)) (join (join tile26960 tile26964) (join tile26968 tile26972))) (join (join (join tile26976 tile26980) (join tile26984 tile26988)) (join (join tile26992 tile26996) (join tile27000 tile27004))))) (join (join (join (join (join tile27008 tile27012) (join tile27016 tile27020)) (join (join tile27024 tile27028) (join tile27032 tile27036))) (join (join (join tile27040 tile27044) (join tile27048 tile27052)) (join (join tile27056 tile27060) (join tile27064 tile27068)))) (join (join (join (join tile27072 tile27076) (join tile27080 tile27084)) (join (join tile27088 tile27092) (join tile27096 tile27100))) (join (join (join tile27104 tile27108) (join tile27112 tile27116)) (join (join tile27120 tile27124) (join tile27128 tile27132))))))

end Levine.RankThreeLowModel
