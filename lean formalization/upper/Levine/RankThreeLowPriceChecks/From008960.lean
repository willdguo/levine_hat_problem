import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile8960 : Holds test 8960 8964 :=
  @tile test 8960 4 (by kernel_check_true)

private theorem tile8964 : Holds test 8964 8968 :=
  @tile test 8964 4 (by kernel_check_true)

private theorem tile8968 : Holds test 8968 8972 :=
  @tile test 8968 4 (by kernel_check_true)

private theorem tile8972 : Holds test 8972 8976 :=
  @tile test 8972 4 (by kernel_check_true)

private theorem tile8976 : Holds test 8976 8980 :=
  @tile test 8976 4 (by kernel_check_true)

private theorem tile8980 : Holds test 8980 8984 :=
  @tile test 8980 4 (by kernel_check_true)

private theorem tile8984 : Holds test 8984 8988 :=
  @tile test 8984 4 (by kernel_check_true)

private theorem tile8988 : Holds test 8988 8992 :=
  @tile test 8988 4 (by kernel_check_true)

private theorem tile8992 : Holds test 8992 8996 :=
  @tile test 8992 4 (by kernel_check_true)

private theorem tile8996 : Holds test 8996 9000 :=
  @tile test 8996 4 (by kernel_check_true)

private theorem tile9000 : Holds test 9000 9004 :=
  @tile test 9000 4 (by kernel_check_true)

private theorem tile9004 : Holds test 9004 9008 :=
  @tile test 9004 4 (by kernel_check_true)

private theorem tile9008 : Holds test 9008 9012 :=
  @tile test 9008 4 (by kernel_check_true)

private theorem tile9012 : Holds test 9012 9016 :=
  @tile test 9012 4 (by kernel_check_true)

private theorem tile9016 : Holds test 9016 9020 :=
  @tile test 9016 4 (by kernel_check_true)

private theorem tile9020 : Holds test 9020 9024 :=
  @tile test 9020 4 (by kernel_check_true)

private theorem tile9024 : Holds test 9024 9028 :=
  @tile test 9024 4 (by kernel_check_true)

private theorem tile9028 : Holds test 9028 9032 :=
  @tile test 9028 4 (by kernel_check_true)

private theorem tile9032 : Holds test 9032 9036 :=
  @tile test 9032 4 (by kernel_check_true)

private theorem tile9036 : Holds test 9036 9040 :=
  @tile test 9036 4 (by kernel_check_true)

private theorem tile9040 : Holds test 9040 9044 :=
  @tile test 9040 4 (by kernel_check_true)

private theorem tile9044 : Holds test 9044 9048 :=
  @tile test 9044 4 (by kernel_check_true)

private theorem tile9048 : Holds test 9048 9052 :=
  @tile test 9048 4 (by kernel_check_true)

private theorem tile9052 : Holds test 9052 9056 :=
  @tile test 9052 4 (by kernel_check_true)

private theorem tile9056 : Holds test 9056 9060 :=
  @tile test 9056 4 (by kernel_check_true)

private theorem tile9060 : Holds test 9060 9064 :=
  @tile test 9060 4 (by kernel_check_true)

private theorem tile9064 : Holds test 9064 9068 :=
  @tile test 9064 4 (by kernel_check_true)

private theorem tile9068 : Holds test 9068 9072 :=
  @tile test 9068 4 (by kernel_check_true)

private theorem tile9072 : Holds test 9072 9076 :=
  @tile test 9072 4 (by kernel_check_true)

private theorem tile9076 : Holds test 9076 9080 :=
  @tile test 9076 4 (by kernel_check_true)

private theorem tile9080 : Holds test 9080 9084 :=
  @tile test 9080 4 (by kernel_check_true)

private theorem tile9084 : Holds test 9084 9088 :=
  @tile test 9084 4 (by kernel_check_true)

private theorem tile9088 : Holds test 9088 9092 :=
  @tile test 9088 4 (by kernel_check_true)

private theorem tile9092 : Holds test 9092 9096 :=
  @tile test 9092 4 (by kernel_check_true)

private theorem tile9096 : Holds test 9096 9100 :=
  @tile test 9096 4 (by kernel_check_true)

private theorem tile9100 : Holds test 9100 9104 :=
  @tile test 9100 4 (by kernel_check_true)

private theorem tile9104 : Holds test 9104 9108 :=
  @tile test 9104 4 (by kernel_check_true)

private theorem tile9108 : Holds test 9108 9112 :=
  @tile test 9108 4 (by kernel_check_true)

private theorem tile9112 : Holds test 9112 9116 :=
  @tile test 9112 4 (by kernel_check_true)

private theorem tile9116 : Holds test 9116 9120 :=
  @tile test 9116 4 (by kernel_check_true)

private theorem tile9120 : Holds test 9120 9124 :=
  @tile test 9120 4 (by kernel_check_true)

private theorem tile9124 : Holds test 9124 9128 :=
  @tile test 9124 4 (by kernel_check_true)

private theorem tile9128 : Holds test 9128 9132 :=
  @tile test 9128 4 (by kernel_check_true)

private theorem tile9132 : Holds test 9132 9136 :=
  @tile test 9132 4 (by kernel_check_true)

private theorem tile9136 : Holds test 9136 9140 :=
  @tile test 9136 4 (by kernel_check_true)

private theorem tile9140 : Holds test 9140 9144 :=
  @tile test 9140 4 (by kernel_check_true)

private theorem tile9144 : Holds test 9144 9148 :=
  @tile test 9144 4 (by kernel_check_true)

private theorem tile9148 : Holds test 9148 9152 :=
  @tile test 9148 4 (by kernel_check_true)

private theorem tile9152 : Holds test 9152 9156 :=
  @tile test 9152 4 (by kernel_check_true)

private theorem tile9156 : Holds test 9156 9160 :=
  @tile test 9156 4 (by kernel_check_true)

private theorem tile9160 : Holds test 9160 9164 :=
  @tile test 9160 4 (by kernel_check_true)

private theorem tile9164 : Holds test 9164 9168 :=
  @tile test 9164 4 (by kernel_check_true)

private theorem tile9168 : Holds test 9168 9172 :=
  @tile test 9168 4 (by kernel_check_true)

private theorem tile9172 : Holds test 9172 9176 :=
  @tile test 9172 4 (by kernel_check_true)

private theorem tile9176 : Holds test 9176 9180 :=
  @tile test 9176 4 (by kernel_check_true)

private theorem tile9180 : Holds test 9180 9184 :=
  @tile test 9180 4 (by kernel_check_true)

private theorem tile9184 : Holds test 9184 9188 :=
  @tile test 9184 4 (by kernel_check_true)

private theorem tile9188 : Holds test 9188 9192 :=
  @tile test 9188 4 (by kernel_check_true)

private theorem tile9192 : Holds test 9192 9196 :=
  @tile test 9192 4 (by kernel_check_true)

private theorem tile9196 : Holds test 9196 9200 :=
  @tile test 9196 4 (by kernel_check_true)

private theorem tile9200 : Holds test 9200 9204 :=
  @tile test 9200 4 (by kernel_check_true)

private theorem tile9204 : Holds test 9204 9208 :=
  @tile test 9204 4 (by kernel_check_true)

private theorem tile9208 : Holds test 9208 9212 :=
  @tile test 9208 4 (by kernel_check_true)

private theorem tile9212 : Holds test 9212 9216 :=
  @tile test 9212 4 (by kernel_check_true)

theorem rows8960 : Holds test 8960 9216 :=
  (join (join (join (join (join (join tile8960 tile8964) (join tile8968 tile8972)) (join (join tile8976 tile8980) (join tile8984 tile8988))) (join (join (join tile8992 tile8996) (join tile9000 tile9004)) (join (join tile9008 tile9012) (join tile9016 tile9020)))) (join (join (join (join tile9024 tile9028) (join tile9032 tile9036)) (join (join tile9040 tile9044) (join tile9048 tile9052))) (join (join (join tile9056 tile9060) (join tile9064 tile9068)) (join (join tile9072 tile9076) (join tile9080 tile9084))))) (join (join (join (join (join tile9088 tile9092) (join tile9096 tile9100)) (join (join tile9104 tile9108) (join tile9112 tile9116))) (join (join (join tile9120 tile9124) (join tile9128 tile9132)) (join (join tile9136 tile9140) (join tile9144 tile9148)))) (join (join (join (join tile9152 tile9156) (join tile9160 tile9164)) (join (join tile9168 tile9172) (join tile9176 tile9180))) (join (join (join tile9184 tile9188) (join tile9192 tile9196)) (join (join tile9200 tile9204) (join tile9208 tile9212))))))

end Levine.RankThreeLowModel
