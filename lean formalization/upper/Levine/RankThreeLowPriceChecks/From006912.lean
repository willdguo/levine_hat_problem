import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile6912 : Holds test 6912 6916 :=
  @tile test 6912 4 (by kernel_check_true)

private theorem tile6916 : Holds test 6916 6920 :=
  @tile test 6916 4 (by kernel_check_true)

private theorem tile6920 : Holds test 6920 6924 :=
  @tile test 6920 4 (by kernel_check_true)

private theorem tile6924 : Holds test 6924 6928 :=
  @tile test 6924 4 (by kernel_check_true)

private theorem tile6928 : Holds test 6928 6932 :=
  @tile test 6928 4 (by kernel_check_true)

private theorem tile6932 : Holds test 6932 6936 :=
  @tile test 6932 4 (by kernel_check_true)

private theorem tile6936 : Holds test 6936 6940 :=
  @tile test 6936 4 (by kernel_check_true)

private theorem tile6940 : Holds test 6940 6944 :=
  @tile test 6940 4 (by kernel_check_true)

private theorem tile6944 : Holds test 6944 6948 :=
  @tile test 6944 4 (by kernel_check_true)

private theorem tile6948 : Holds test 6948 6952 :=
  @tile test 6948 4 (by kernel_check_true)

private theorem tile6952 : Holds test 6952 6956 :=
  @tile test 6952 4 (by kernel_check_true)

private theorem tile6956 : Holds test 6956 6960 :=
  @tile test 6956 4 (by kernel_check_true)

private theorem tile6960 : Holds test 6960 6964 :=
  @tile test 6960 4 (by kernel_check_true)

private theorem tile6964 : Holds test 6964 6968 :=
  @tile test 6964 4 (by kernel_check_true)

private theorem tile6968 : Holds test 6968 6972 :=
  @tile test 6968 4 (by kernel_check_true)

private theorem tile6972 : Holds test 6972 6976 :=
  @tile test 6972 4 (by kernel_check_true)

private theorem tile6976 : Holds test 6976 6980 :=
  @tile test 6976 4 (by kernel_check_true)

private theorem tile6980 : Holds test 6980 6984 :=
  @tile test 6980 4 (by kernel_check_true)

private theorem tile6984 : Holds test 6984 6988 :=
  @tile test 6984 4 (by kernel_check_true)

private theorem tile6988 : Holds test 6988 6992 :=
  @tile test 6988 4 (by kernel_check_true)

private theorem tile6992 : Holds test 6992 6996 :=
  @tile test 6992 4 (by kernel_check_true)

private theorem tile6996 : Holds test 6996 7000 :=
  @tile test 6996 4 (by kernel_check_true)

private theorem tile7000 : Holds test 7000 7004 :=
  @tile test 7000 4 (by kernel_check_true)

private theorem tile7004 : Holds test 7004 7008 :=
  @tile test 7004 4 (by kernel_check_true)

private theorem tile7008 : Holds test 7008 7012 :=
  @tile test 7008 4 (by kernel_check_true)

private theorem tile7012 : Holds test 7012 7016 :=
  @tile test 7012 4 (by kernel_check_true)

private theorem tile7016 : Holds test 7016 7020 :=
  @tile test 7016 4 (by kernel_check_true)

private theorem tile7020 : Holds test 7020 7024 :=
  @tile test 7020 4 (by kernel_check_true)

private theorem tile7024 : Holds test 7024 7028 :=
  @tile test 7024 4 (by kernel_check_true)

private theorem tile7028 : Holds test 7028 7032 :=
  @tile test 7028 4 (by kernel_check_true)

private theorem tile7032 : Holds test 7032 7036 :=
  @tile test 7032 4 (by kernel_check_true)

private theorem tile7036 : Holds test 7036 7040 :=
  @tile test 7036 4 (by kernel_check_true)

private theorem tile7040 : Holds test 7040 7044 :=
  @tile test 7040 4 (by kernel_check_true)

private theorem tile7044 : Holds test 7044 7048 :=
  @tile test 7044 4 (by kernel_check_true)

private theorem tile7048 : Holds test 7048 7052 :=
  @tile test 7048 4 (by kernel_check_true)

private theorem tile7052 : Holds test 7052 7056 :=
  @tile test 7052 4 (by kernel_check_true)

private theorem tile7056 : Holds test 7056 7060 :=
  @tile test 7056 4 (by kernel_check_true)

private theorem tile7060 : Holds test 7060 7064 :=
  @tile test 7060 4 (by kernel_check_true)

private theorem tile7064 : Holds test 7064 7068 :=
  @tile test 7064 4 (by kernel_check_true)

private theorem tile7068 : Holds test 7068 7072 :=
  @tile test 7068 4 (by kernel_check_true)

private theorem tile7072 : Holds test 7072 7076 :=
  @tile test 7072 4 (by kernel_check_true)

private theorem tile7076 : Holds test 7076 7080 :=
  @tile test 7076 4 (by kernel_check_true)

private theorem tile7080 : Holds test 7080 7084 :=
  @tile test 7080 4 (by kernel_check_true)

private theorem tile7084 : Holds test 7084 7088 :=
  @tile test 7084 4 (by kernel_check_true)

private theorem tile7088 : Holds test 7088 7092 :=
  @tile test 7088 4 (by kernel_check_true)

private theorem tile7092 : Holds test 7092 7096 :=
  @tile test 7092 4 (by kernel_check_true)

private theorem tile7096 : Holds test 7096 7100 :=
  @tile test 7096 4 (by kernel_check_true)

private theorem tile7100 : Holds test 7100 7104 :=
  @tile test 7100 4 (by kernel_check_true)

private theorem tile7104 : Holds test 7104 7108 :=
  @tile test 7104 4 (by kernel_check_true)

private theorem tile7108 : Holds test 7108 7112 :=
  @tile test 7108 4 (by kernel_check_true)

private theorem tile7112 : Holds test 7112 7116 :=
  @tile test 7112 4 (by kernel_check_true)

private theorem tile7116 : Holds test 7116 7120 :=
  @tile test 7116 4 (by kernel_check_true)

private theorem tile7120 : Holds test 7120 7124 :=
  @tile test 7120 4 (by kernel_check_true)

private theorem tile7124 : Holds test 7124 7128 :=
  @tile test 7124 4 (by kernel_check_true)

private theorem tile7128 : Holds test 7128 7132 :=
  @tile test 7128 4 (by kernel_check_true)

private theorem tile7132 : Holds test 7132 7136 :=
  @tile test 7132 4 (by kernel_check_true)

private theorem tile7136 : Holds test 7136 7140 :=
  @tile test 7136 4 (by kernel_check_true)

private theorem tile7140 : Holds test 7140 7144 :=
  @tile test 7140 4 (by kernel_check_true)

private theorem tile7144 : Holds test 7144 7148 :=
  @tile test 7144 4 (by kernel_check_true)

private theorem tile7148 : Holds test 7148 7152 :=
  @tile test 7148 4 (by kernel_check_true)

private theorem tile7152 : Holds test 7152 7156 :=
  @tile test 7152 4 (by kernel_check_true)

private theorem tile7156 : Holds test 7156 7160 :=
  @tile test 7156 4 (by kernel_check_true)

private theorem tile7160 : Holds test 7160 7164 :=
  @tile test 7160 4 (by kernel_check_true)

private theorem tile7164 : Holds test 7164 7168 :=
  @tile test 7164 4 (by kernel_check_true)

theorem rows6912 : Holds test 6912 7168 :=
  (join (join (join (join (join (join tile6912 tile6916) (join tile6920 tile6924)) (join (join tile6928 tile6932) (join tile6936 tile6940))) (join (join (join tile6944 tile6948) (join tile6952 tile6956)) (join (join tile6960 tile6964) (join tile6968 tile6972)))) (join (join (join (join tile6976 tile6980) (join tile6984 tile6988)) (join (join tile6992 tile6996) (join tile7000 tile7004))) (join (join (join tile7008 tile7012) (join tile7016 tile7020)) (join (join tile7024 tile7028) (join tile7032 tile7036))))) (join (join (join (join (join tile7040 tile7044) (join tile7048 tile7052)) (join (join tile7056 tile7060) (join tile7064 tile7068))) (join (join (join tile7072 tile7076) (join tile7080 tile7084)) (join (join tile7088 tile7092) (join tile7096 tile7100)))) (join (join (join (join tile7104 tile7108) (join tile7112 tile7116)) (join (join tile7120 tile7124) (join tile7128 tile7132))) (join (join (join tile7136 tile7140) (join tile7144 tile7148)) (join (join tile7152 tile7156) (join tile7160 tile7164))))))

end Levine.RankThreeLowModel
