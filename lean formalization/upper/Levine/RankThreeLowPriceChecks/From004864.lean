import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile4864 : Holds test 4864 4868 :=
  @tile test 4864 4 (by kernel_check_true)

private theorem tile4868 : Holds test 4868 4872 :=
  @tile test 4868 4 (by kernel_check_true)

private theorem tile4872 : Holds test 4872 4876 :=
  @tile test 4872 4 (by kernel_check_true)

private theorem tile4876 : Holds test 4876 4880 :=
  @tile test 4876 4 (by kernel_check_true)

private theorem tile4880 : Holds test 4880 4884 :=
  @tile test 4880 4 (by kernel_check_true)

private theorem tile4884 : Holds test 4884 4888 :=
  @tile test 4884 4 (by kernel_check_true)

private theorem tile4888 : Holds test 4888 4892 :=
  @tile test 4888 4 (by kernel_check_true)

private theorem tile4892 : Holds test 4892 4896 :=
  @tile test 4892 4 (by kernel_check_true)

private theorem tile4896 : Holds test 4896 4900 :=
  @tile test 4896 4 (by kernel_check_true)

private theorem tile4900 : Holds test 4900 4904 :=
  @tile test 4900 4 (by kernel_check_true)

private theorem tile4904 : Holds test 4904 4908 :=
  @tile test 4904 4 (by kernel_check_true)

private theorem tile4908 : Holds test 4908 4912 :=
  @tile test 4908 4 (by kernel_check_true)

private theorem tile4912 : Holds test 4912 4916 :=
  @tile test 4912 4 (by kernel_check_true)

private theorem tile4916 : Holds test 4916 4920 :=
  @tile test 4916 4 (by kernel_check_true)

private theorem tile4920 : Holds test 4920 4924 :=
  @tile test 4920 4 (by kernel_check_true)

private theorem tile4924 : Holds test 4924 4928 :=
  @tile test 4924 4 (by kernel_check_true)

private theorem tile4928 : Holds test 4928 4932 :=
  @tile test 4928 4 (by kernel_check_true)

private theorem tile4932 : Holds test 4932 4936 :=
  @tile test 4932 4 (by kernel_check_true)

private theorem tile4936 : Holds test 4936 4940 :=
  @tile test 4936 4 (by kernel_check_true)

private theorem tile4940 : Holds test 4940 4944 :=
  @tile test 4940 4 (by kernel_check_true)

private theorem tile4944 : Holds test 4944 4948 :=
  @tile test 4944 4 (by kernel_check_true)

private theorem tile4948 : Holds test 4948 4952 :=
  @tile test 4948 4 (by kernel_check_true)

private theorem tile4952 : Holds test 4952 4956 :=
  @tile test 4952 4 (by kernel_check_true)

private theorem tile4956 : Holds test 4956 4960 :=
  @tile test 4956 4 (by kernel_check_true)

private theorem tile4960 : Holds test 4960 4964 :=
  @tile test 4960 4 (by kernel_check_true)

private theorem tile4964 : Holds test 4964 4968 :=
  @tile test 4964 4 (by kernel_check_true)

private theorem tile4968 : Holds test 4968 4972 :=
  @tile test 4968 4 (by kernel_check_true)

private theorem tile4972 : Holds test 4972 4976 :=
  @tile test 4972 4 (by kernel_check_true)

private theorem tile4976 : Holds test 4976 4980 :=
  @tile test 4976 4 (by kernel_check_true)

private theorem tile4980 : Holds test 4980 4984 :=
  @tile test 4980 4 (by kernel_check_true)

private theorem tile4984 : Holds test 4984 4988 :=
  @tile test 4984 4 (by kernel_check_true)

private theorem tile4988 : Holds test 4988 4992 :=
  @tile test 4988 4 (by kernel_check_true)

private theorem tile4992 : Holds test 4992 4996 :=
  @tile test 4992 4 (by kernel_check_true)

private theorem tile4996 : Holds test 4996 5000 :=
  @tile test 4996 4 (by kernel_check_true)

private theorem tile5000 : Holds test 5000 5004 :=
  @tile test 5000 4 (by kernel_check_true)

private theorem tile5004 : Holds test 5004 5008 :=
  @tile test 5004 4 (by kernel_check_true)

private theorem tile5008 : Holds test 5008 5012 :=
  @tile test 5008 4 (by kernel_check_true)

private theorem tile5012 : Holds test 5012 5016 :=
  @tile test 5012 4 (by kernel_check_true)

private theorem tile5016 : Holds test 5016 5020 :=
  @tile test 5016 4 (by kernel_check_true)

private theorem tile5020 : Holds test 5020 5024 :=
  @tile test 5020 4 (by kernel_check_true)

private theorem tile5024 : Holds test 5024 5028 :=
  @tile test 5024 4 (by kernel_check_true)

private theorem tile5028 : Holds test 5028 5032 :=
  @tile test 5028 4 (by kernel_check_true)

private theorem tile5032 : Holds test 5032 5036 :=
  @tile test 5032 4 (by kernel_check_true)

private theorem tile5036 : Holds test 5036 5040 :=
  @tile test 5036 4 (by kernel_check_true)

private theorem tile5040 : Holds test 5040 5044 :=
  @tile test 5040 4 (by kernel_check_true)

private theorem tile5044 : Holds test 5044 5048 :=
  @tile test 5044 4 (by kernel_check_true)

private theorem tile5048 : Holds test 5048 5052 :=
  @tile test 5048 4 (by kernel_check_true)

private theorem tile5052 : Holds test 5052 5056 :=
  @tile test 5052 4 (by kernel_check_true)

private theorem tile5056 : Holds test 5056 5060 :=
  @tile test 5056 4 (by kernel_check_true)

private theorem tile5060 : Holds test 5060 5064 :=
  @tile test 5060 4 (by kernel_check_true)

private theorem tile5064 : Holds test 5064 5068 :=
  @tile test 5064 4 (by kernel_check_true)

private theorem tile5068 : Holds test 5068 5072 :=
  @tile test 5068 4 (by kernel_check_true)

private theorem tile5072 : Holds test 5072 5076 :=
  @tile test 5072 4 (by kernel_check_true)

private theorem tile5076 : Holds test 5076 5080 :=
  @tile test 5076 4 (by kernel_check_true)

private theorem tile5080 : Holds test 5080 5084 :=
  @tile test 5080 4 (by kernel_check_true)

private theorem tile5084 : Holds test 5084 5088 :=
  @tile test 5084 4 (by kernel_check_true)

private theorem tile5088 : Holds test 5088 5092 :=
  @tile test 5088 4 (by kernel_check_true)

private theorem tile5092 : Holds test 5092 5096 :=
  @tile test 5092 4 (by kernel_check_true)

private theorem tile5096 : Holds test 5096 5100 :=
  @tile test 5096 4 (by kernel_check_true)

private theorem tile5100 : Holds test 5100 5104 :=
  @tile test 5100 4 (by kernel_check_true)

private theorem tile5104 : Holds test 5104 5108 :=
  @tile test 5104 4 (by kernel_check_true)

private theorem tile5108 : Holds test 5108 5112 :=
  @tile test 5108 4 (by kernel_check_true)

private theorem tile5112 : Holds test 5112 5116 :=
  @tile test 5112 4 (by kernel_check_true)

private theorem tile5116 : Holds test 5116 5120 :=
  @tile test 5116 4 (by kernel_check_true)

theorem rows4864 : Holds test 4864 5120 :=
  (join (join (join (join (join (join tile4864 tile4868) (join tile4872 tile4876)) (join (join tile4880 tile4884) (join tile4888 tile4892))) (join (join (join tile4896 tile4900) (join tile4904 tile4908)) (join (join tile4912 tile4916) (join tile4920 tile4924)))) (join (join (join (join tile4928 tile4932) (join tile4936 tile4940)) (join (join tile4944 tile4948) (join tile4952 tile4956))) (join (join (join tile4960 tile4964) (join tile4968 tile4972)) (join (join tile4976 tile4980) (join tile4984 tile4988))))) (join (join (join (join (join tile4992 tile4996) (join tile5000 tile5004)) (join (join tile5008 tile5012) (join tile5016 tile5020))) (join (join (join tile5024 tile5028) (join tile5032 tile5036)) (join (join tile5040 tile5044) (join tile5048 tile5052)))) (join (join (join (join tile5056 tile5060) (join tile5064 tile5068)) (join (join tile5072 tile5076) (join tile5080 tile5084))) (join (join (join tile5088 tile5092) (join tile5096 tile5100)) (join (join tile5104 tile5108) (join tile5112 tile5116))))))

end Levine.RankThreeLowModel
