import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile16896 : Holds test 16896 16900 :=
  @tile test 16896 4 (by kernel_check_true)

private theorem tile16900 : Holds test 16900 16904 :=
  @tile test 16900 4 (by kernel_check_true)

private theorem tile16904 : Holds test 16904 16908 :=
  @tile test 16904 4 (by kernel_check_true)

private theorem tile16908 : Holds test 16908 16912 :=
  @tile test 16908 4 (by kernel_check_true)

private theorem tile16912 : Holds test 16912 16916 :=
  @tile test 16912 4 (by kernel_check_true)

private theorem tile16916 : Holds test 16916 16920 :=
  @tile test 16916 4 (by kernel_check_true)

private theorem tile16920 : Holds test 16920 16924 :=
  @tile test 16920 4 (by kernel_check_true)

private theorem tile16924 : Holds test 16924 16928 :=
  @tile test 16924 4 (by kernel_check_true)

private theorem tile16928 : Holds test 16928 16932 :=
  @tile test 16928 4 (by kernel_check_true)

private theorem tile16932 : Holds test 16932 16936 :=
  @tile test 16932 4 (by kernel_check_true)

private theorem tile16936 : Holds test 16936 16940 :=
  @tile test 16936 4 (by kernel_check_true)

private theorem tile16940 : Holds test 16940 16944 :=
  @tile test 16940 4 (by kernel_check_true)

private theorem tile16944 : Holds test 16944 16948 :=
  @tile test 16944 4 (by kernel_check_true)

private theorem tile16948 : Holds test 16948 16952 :=
  @tile test 16948 4 (by kernel_check_true)

private theorem tile16952 : Holds test 16952 16956 :=
  @tile test 16952 4 (by kernel_check_true)

private theorem tile16956 : Holds test 16956 16960 :=
  @tile test 16956 4 (by kernel_check_true)

private theorem tile16960 : Holds test 16960 16964 :=
  @tile test 16960 4 (by kernel_check_true)

private theorem tile16964 : Holds test 16964 16968 :=
  @tile test 16964 4 (by kernel_check_true)

private theorem tile16968 : Holds test 16968 16972 :=
  @tile test 16968 4 (by kernel_check_true)

private theorem tile16972 : Holds test 16972 16976 :=
  @tile test 16972 4 (by kernel_check_true)

private theorem tile16976 : Holds test 16976 16980 :=
  @tile test 16976 4 (by kernel_check_true)

private theorem tile16980 : Holds test 16980 16984 :=
  @tile test 16980 4 (by kernel_check_true)

private theorem tile16984 : Holds test 16984 16988 :=
  @tile test 16984 4 (by kernel_check_true)

private theorem tile16988 : Holds test 16988 16992 :=
  @tile test 16988 4 (by kernel_check_true)

private theorem tile16992 : Holds test 16992 16996 :=
  @tile test 16992 4 (by kernel_check_true)

private theorem tile16996 : Holds test 16996 17000 :=
  @tile test 16996 4 (by kernel_check_true)

private theorem tile17000 : Holds test 17000 17004 :=
  @tile test 17000 4 (by kernel_check_true)

private theorem tile17004 : Holds test 17004 17008 :=
  @tile test 17004 4 (by kernel_check_true)

private theorem tile17008 : Holds test 17008 17012 :=
  @tile test 17008 4 (by kernel_check_true)

private theorem tile17012 : Holds test 17012 17013 :=
  @tile test 17012 1 (by kernel_check_true)

private theorem tile17013 : Holds test 17013 17014 :=
  @tile test 17013 1 (by kernel_check_true)

private theorem tile17014 : Holds test 17014 17015 :=
  @tile test 17014 1 (by kernel_check_true)

private theorem tile17015 : Holds test 17015 17016 :=
  @tile test 17015 1 (by kernel_check_true)

private theorem tile17016 : Holds test 17016 17020 :=
  @tile test 17016 4 (by kernel_check_true)

private theorem tile17020 : Holds test 17020 17024 :=
  @tile test 17020 4 (by kernel_check_true)

private theorem tile17024 : Holds test 17024 17028 :=
  @tile test 17024 4 (by kernel_check_true)

private theorem tile17028 : Holds test 17028 17032 :=
  @tile test 17028 4 (by kernel_check_true)

private theorem tile17032 : Holds test 17032 17036 :=
  @tile test 17032 4 (by kernel_check_true)

private theorem tile17036 : Holds test 17036 17040 :=
  @tile test 17036 4 (by kernel_check_true)

private theorem tile17040 : Holds test 17040 17044 :=
  @tile test 17040 4 (by kernel_check_true)

private theorem tile17044 : Holds test 17044 17048 :=
  @tile test 17044 4 (by kernel_check_true)

private theorem tile17048 : Holds test 17048 17052 :=
  @tile test 17048 4 (by kernel_check_true)

private theorem tile17052 : Holds test 17052 17056 :=
  @tile test 17052 4 (by kernel_check_true)

private theorem tile17056 : Holds test 17056 17060 :=
  @tile test 17056 4 (by kernel_check_true)

private theorem tile17060 : Holds test 17060 17064 :=
  @tile test 17060 4 (by kernel_check_true)

private theorem tile17064 : Holds test 17064 17068 :=
  @tile test 17064 4 (by kernel_check_true)

private theorem tile17068 : Holds test 17068 17072 :=
  @tile test 17068 4 (by kernel_check_true)

private theorem tile17072 : Holds test 17072 17076 :=
  @tile test 17072 4 (by kernel_check_true)

private theorem tile17076 : Holds test 17076 17080 :=
  @tile test 17076 4 (by kernel_check_true)

private theorem tile17080 : Holds test 17080 17084 :=
  @tile test 17080 4 (by kernel_check_true)

private theorem tile17084 : Holds test 17084 17088 :=
  @tile test 17084 4 (by kernel_check_true)

private theorem tile17088 : Holds test 17088 17092 :=
  @tile test 17088 4 (by kernel_check_true)

private theorem tile17092 : Holds test 17092 17096 :=
  @tile test 17092 4 (by kernel_check_true)

private theorem tile17096 : Holds test 17096 17100 :=
  @tile test 17096 4 (by kernel_check_true)

private theorem tile17100 : Holds test 17100 17104 :=
  @tile test 17100 4 (by kernel_check_true)

private theorem tile17104 : Holds test 17104 17108 :=
  @tile test 17104 4 (by kernel_check_true)

private theorem tile17108 : Holds test 17108 17112 :=
  @tile test 17108 4 (by kernel_check_true)

private theorem tile17112 : Holds test 17112 17116 :=
  @tile test 17112 4 (by kernel_check_true)

private theorem tile17116 : Holds test 17116 17120 :=
  @tile test 17116 4 (by kernel_check_true)

private theorem tile17120 : Holds test 17120 17124 :=
  @tile test 17120 4 (by kernel_check_true)

private theorem tile17124 : Holds test 17124 17128 :=
  @tile test 17124 4 (by kernel_check_true)

private theorem tile17128 : Holds test 17128 17132 :=
  @tile test 17128 4 (by kernel_check_true)

private theorem tile17132 : Holds test 17132 17136 :=
  @tile test 17132 4 (by kernel_check_true)

private theorem tile17136 : Holds test 17136 17140 :=
  @tile test 17136 4 (by kernel_check_true)

private theorem tile17140 : Holds test 17140 17144 :=
  @tile test 17140 4 (by kernel_check_true)

private theorem tile17144 : Holds test 17144 17148 :=
  @tile test 17144 4 (by kernel_check_true)

private theorem tile17148 : Holds test 17148 17152 :=
  @tile test 17148 4 (by kernel_check_true)

theorem rows16896 : Holds test 16896 17152 :=
  (join (join (join (join (join (join tile16896 tile16900) (join tile16904 tile16908)) (join (join tile16912 tile16916) (join tile16920 tile16924))) (join (join (join tile16928 tile16932) (join tile16936 tile16940)) (join (join tile16944 tile16948) (join tile16952 tile16956)))) (join (join (join (join tile16960 tile16964) (join tile16968 tile16972)) (join (join tile16976 tile16980) (join tile16984 tile16988))) (join (join (join tile16992 tile16996) (join tile17000 tile17004)) (join (join tile17008 tile17012) (join tile17013 (join tile17014 tile17015)))))) (join (join (join (join (join tile17016 tile17020) (join tile17024 tile17028)) (join (join tile17032 tile17036) (join tile17040 tile17044))) (join (join (join tile17048 tile17052) (join tile17056 tile17060)) (join (join tile17064 tile17068) (join tile17072 (join tile17076 tile17080))))) (join (join (join (join tile17084 tile17088) (join tile17092 tile17096)) (join (join tile17100 tile17104) (join tile17108 tile17112))) (join (join (join tile17116 tile17120) (join tile17124 tile17128)) (join (join tile17132 tile17136) (join tile17140 (join tile17144 tile17148)))))))

end Levine.RankThreeLowModel
