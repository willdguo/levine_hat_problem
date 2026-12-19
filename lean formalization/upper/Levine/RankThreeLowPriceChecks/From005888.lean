import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile5888 : Holds test 5888 5892 :=
  @tile test 5888 4 (by kernel_check_true)

private theorem tile5892 : Holds test 5892 5896 :=
  @tile test 5892 4 (by kernel_check_true)

private theorem tile5896 : Holds test 5896 5900 :=
  @tile test 5896 4 (by kernel_check_true)

private theorem tile5900 : Holds test 5900 5904 :=
  @tile test 5900 4 (by kernel_check_true)

private theorem tile5904 : Holds test 5904 5908 :=
  @tile test 5904 4 (by kernel_check_true)

private theorem tile5908 : Holds test 5908 5912 :=
  @tile test 5908 4 (by kernel_check_true)

private theorem tile5912 : Holds test 5912 5916 :=
  @tile test 5912 4 (by kernel_check_true)

private theorem tile5916 : Holds test 5916 5920 :=
  @tile test 5916 4 (by kernel_check_true)

private theorem tile5920 : Holds test 5920 5924 :=
  @tile test 5920 4 (by kernel_check_true)

private theorem tile5924 : Holds test 5924 5928 :=
  @tile test 5924 4 (by kernel_check_true)

private theorem tile5928 : Holds test 5928 5932 :=
  @tile test 5928 4 (by kernel_check_true)

private theorem tile5932 : Holds test 5932 5936 :=
  @tile test 5932 4 (by kernel_check_true)

private theorem tile5936 : Holds test 5936 5940 :=
  @tile test 5936 4 (by kernel_check_true)

private theorem tile5940 : Holds test 5940 5944 :=
  @tile test 5940 4 (by kernel_check_true)

private theorem tile5944 : Holds test 5944 5948 :=
  @tile test 5944 4 (by kernel_check_true)

private theorem tile5948 : Holds test 5948 5952 :=
  @tile test 5948 4 (by kernel_check_true)

private theorem tile5952 : Holds test 5952 5956 :=
  @tile test 5952 4 (by kernel_check_true)

private theorem tile5956 : Holds test 5956 5960 :=
  @tile test 5956 4 (by kernel_check_true)

private theorem tile5960 : Holds test 5960 5964 :=
  @tile test 5960 4 (by kernel_check_true)

private theorem tile5964 : Holds test 5964 5968 :=
  @tile test 5964 4 (by kernel_check_true)

private theorem tile5968 : Holds test 5968 5972 :=
  @tile test 5968 4 (by kernel_check_true)

private theorem tile5972 : Holds test 5972 5976 :=
  @tile test 5972 4 (by kernel_check_true)

private theorem tile5976 : Holds test 5976 5980 :=
  @tile test 5976 4 (by kernel_check_true)

private theorem tile5980 : Holds test 5980 5984 :=
  @tile test 5980 4 (by kernel_check_true)

private theorem tile5984 : Holds test 5984 5988 :=
  @tile test 5984 4 (by kernel_check_true)

private theorem tile5988 : Holds test 5988 5992 :=
  @tile test 5988 4 (by kernel_check_true)

private theorem tile5992 : Holds test 5992 5996 :=
  @tile test 5992 4 (by kernel_check_true)

private theorem tile5996 : Holds test 5996 6000 :=
  @tile test 5996 4 (by kernel_check_true)

private theorem tile6000 : Holds test 6000 6004 :=
  @tile test 6000 4 (by kernel_check_true)

private theorem tile6004 : Holds test 6004 6008 :=
  @tile test 6004 4 (by kernel_check_true)

private theorem tile6008 : Holds test 6008 6012 :=
  @tile test 6008 4 (by kernel_check_true)

private theorem tile6012 : Holds test 6012 6016 :=
  @tile test 6012 4 (by kernel_check_true)

private theorem tile6016 : Holds test 6016 6020 :=
  @tile test 6016 4 (by kernel_check_true)

private theorem tile6020 : Holds test 6020 6024 :=
  @tile test 6020 4 (by kernel_check_true)

private theorem tile6024 : Holds test 6024 6028 :=
  @tile test 6024 4 (by kernel_check_true)

private theorem tile6028 : Holds test 6028 6032 :=
  @tile test 6028 4 (by kernel_check_true)

private theorem tile6032 : Holds test 6032 6036 :=
  @tile test 6032 4 (by kernel_check_true)

private theorem tile6036 : Holds test 6036 6040 :=
  @tile test 6036 4 (by kernel_check_true)

private theorem tile6040 : Holds test 6040 6044 :=
  @tile test 6040 4 (by kernel_check_true)

private theorem tile6044 : Holds test 6044 6048 :=
  @tile test 6044 4 (by kernel_check_true)

private theorem tile6048 : Holds test 6048 6052 :=
  @tile test 6048 4 (by kernel_check_true)

private theorem tile6052 : Holds test 6052 6056 :=
  @tile test 6052 4 (by kernel_check_true)

private theorem tile6056 : Holds test 6056 6060 :=
  @tile test 6056 4 (by kernel_check_true)

private theorem tile6060 : Holds test 6060 6064 :=
  @tile test 6060 4 (by kernel_check_true)

private theorem tile6064 : Holds test 6064 6068 :=
  @tile test 6064 4 (by kernel_check_true)

private theorem tile6068 : Holds test 6068 6072 :=
  @tile test 6068 4 (by kernel_check_true)

private theorem tile6072 : Holds test 6072 6076 :=
  @tile test 6072 4 (by kernel_check_true)

private theorem tile6076 : Holds test 6076 6080 :=
  @tile test 6076 4 (by kernel_check_true)

private theorem tile6080 : Holds test 6080 6084 :=
  @tile test 6080 4 (by kernel_check_true)

private theorem tile6084 : Holds test 6084 6088 :=
  @tile test 6084 4 (by kernel_check_true)

private theorem tile6088 : Holds test 6088 6092 :=
  @tile test 6088 4 (by kernel_check_true)

private theorem tile6092 : Holds test 6092 6096 :=
  @tile test 6092 4 (by kernel_check_true)

private theorem tile6096 : Holds test 6096 6100 :=
  @tile test 6096 4 (by kernel_check_true)

private theorem tile6100 : Holds test 6100 6104 :=
  @tile test 6100 4 (by kernel_check_true)

private theorem tile6104 : Holds test 6104 6108 :=
  @tile test 6104 4 (by kernel_check_true)

private theorem tile6108 : Holds test 6108 6112 :=
  @tile test 6108 4 (by kernel_check_true)

private theorem tile6112 : Holds test 6112 6116 :=
  @tile test 6112 4 (by kernel_check_true)

private theorem tile6116 : Holds test 6116 6120 :=
  @tile test 6116 4 (by kernel_check_true)

private theorem tile6120 : Holds test 6120 6124 :=
  @tile test 6120 4 (by kernel_check_true)

private theorem tile6124 : Holds test 6124 6128 :=
  @tile test 6124 4 (by kernel_check_true)

private theorem tile6128 : Holds test 6128 6132 :=
  @tile test 6128 4 (by kernel_check_true)

private theorem tile6132 : Holds test 6132 6136 :=
  @tile test 6132 4 (by kernel_check_true)

private theorem tile6136 : Holds test 6136 6140 :=
  @tile test 6136 4 (by kernel_check_true)

private theorem tile6140 : Holds test 6140 6144 :=
  @tile test 6140 4 (by kernel_check_true)

theorem rows5888 : Holds test 5888 6144 :=
  (join (join (join (join (join (join tile5888 tile5892) (join tile5896 tile5900)) (join (join tile5904 tile5908) (join tile5912 tile5916))) (join (join (join tile5920 tile5924) (join tile5928 tile5932)) (join (join tile5936 tile5940) (join tile5944 tile5948)))) (join (join (join (join tile5952 tile5956) (join tile5960 tile5964)) (join (join tile5968 tile5972) (join tile5976 tile5980))) (join (join (join tile5984 tile5988) (join tile5992 tile5996)) (join (join tile6000 tile6004) (join tile6008 tile6012))))) (join (join (join (join (join tile6016 tile6020) (join tile6024 tile6028)) (join (join tile6032 tile6036) (join tile6040 tile6044))) (join (join (join tile6048 tile6052) (join tile6056 tile6060)) (join (join tile6064 tile6068) (join tile6072 tile6076)))) (join (join (join (join tile6080 tile6084) (join tile6088 tile6092)) (join (join tile6096 tile6100) (join tile6104 tile6108))) (join (join (join tile6112 tile6116) (join tile6120 tile6124)) (join (join tile6128 tile6132) (join tile6136 tile6140))))))

end Levine.RankThreeLowModel
