import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile15872 : Holds test 15872 15876 :=
  @tile test 15872 4 (by kernel_check_true)

private theorem tile15876 : Holds test 15876 15880 :=
  @tile test 15876 4 (by kernel_check_true)

private theorem tile15880 : Holds test 15880 15884 :=
  @tile test 15880 4 (by kernel_check_true)

private theorem tile15884 : Holds test 15884 15888 :=
  @tile test 15884 4 (by kernel_check_true)

private theorem tile15888 : Holds test 15888 15892 :=
  @tile test 15888 4 (by kernel_check_true)

private theorem tile15892 : Holds test 15892 15896 :=
  @tile test 15892 4 (by kernel_check_true)

private theorem tile15896 : Holds test 15896 15900 :=
  @tile test 15896 4 (by kernel_check_true)

private theorem tile15900 : Holds test 15900 15904 :=
  @tile test 15900 4 (by kernel_check_true)

private theorem tile15904 : Holds test 15904 15908 :=
  @tile test 15904 4 (by kernel_check_true)

private theorem tile15908 : Holds test 15908 15912 :=
  @tile test 15908 4 (by kernel_check_true)

private theorem tile15912 : Holds test 15912 15916 :=
  @tile test 15912 4 (by kernel_check_true)

private theorem tile15916 : Holds test 15916 15920 :=
  @tile test 15916 4 (by kernel_check_true)

private theorem tile15920 : Holds test 15920 15924 :=
  @tile test 15920 4 (by kernel_check_true)

private theorem tile15924 : Holds test 15924 15928 :=
  @tile test 15924 4 (by kernel_check_true)

private theorem tile15928 : Holds test 15928 15932 :=
  @tile test 15928 4 (by kernel_check_true)

private theorem tile15932 : Holds test 15932 15936 :=
  @tile test 15932 4 (by kernel_check_true)

private theorem tile15936 : Holds test 15936 15940 :=
  @tile test 15936 4 (by kernel_check_true)

private theorem tile15940 : Holds test 15940 15944 :=
  @tile test 15940 4 (by kernel_check_true)

private theorem tile15944 : Holds test 15944 15948 :=
  @tile test 15944 4 (by kernel_check_true)

private theorem tile15948 : Holds test 15948 15952 :=
  @tile test 15948 4 (by kernel_check_true)

private theorem tile15952 : Holds test 15952 15956 :=
  @tile test 15952 4 (by kernel_check_true)

private theorem tile15956 : Holds test 15956 15960 :=
  @tile test 15956 4 (by kernel_check_true)

private theorem tile15960 : Holds test 15960 15964 :=
  @tile test 15960 4 (by kernel_check_true)

private theorem tile15964 : Holds test 15964 15968 :=
  @tile test 15964 4 (by kernel_check_true)

private theorem tile15968 : Holds test 15968 15972 :=
  @tile test 15968 4 (by kernel_check_true)

private theorem tile15972 : Holds test 15972 15976 :=
  @tile test 15972 4 (by kernel_check_true)

private theorem tile15976 : Holds test 15976 15980 :=
  @tile test 15976 4 (by kernel_check_true)

private theorem tile15980 : Holds test 15980 15984 :=
  @tile test 15980 4 (by kernel_check_true)

private theorem tile15984 : Holds test 15984 15988 :=
  @tile test 15984 4 (by kernel_check_true)

private theorem tile15988 : Holds test 15988 15992 :=
  @tile test 15988 4 (by kernel_check_true)

private theorem tile15992 : Holds test 15992 15996 :=
  @tile test 15992 4 (by kernel_check_true)

private theorem tile15996 : Holds test 15996 16000 :=
  @tile test 15996 4 (by kernel_check_true)

private theorem tile16000 : Holds test 16000 16004 :=
  @tile test 16000 4 (by kernel_check_true)

private theorem tile16004 : Holds test 16004 16008 :=
  @tile test 16004 4 (by kernel_check_true)

private theorem tile16008 : Holds test 16008 16012 :=
  @tile test 16008 4 (by kernel_check_true)

private theorem tile16012 : Holds test 16012 16016 :=
  @tile test 16012 4 (by kernel_check_true)

private theorem tile16016 : Holds test 16016 16020 :=
  @tile test 16016 4 (by kernel_check_true)

private theorem tile16020 : Holds test 16020 16024 :=
  @tile test 16020 4 (by kernel_check_true)

private theorem tile16024 : Holds test 16024 16028 :=
  @tile test 16024 4 (by kernel_check_true)

private theorem tile16028 : Holds test 16028 16032 :=
  @tile test 16028 4 (by kernel_check_true)

private theorem tile16032 : Holds test 16032 16036 :=
  @tile test 16032 4 (by kernel_check_true)

private theorem tile16036 : Holds test 16036 16040 :=
  @tile test 16036 4 (by kernel_check_true)

private theorem tile16040 : Holds test 16040 16044 :=
  @tile test 16040 4 (by kernel_check_true)

private theorem tile16044 : Holds test 16044 16048 :=
  @tile test 16044 4 (by kernel_check_true)

private theorem tile16048 : Holds test 16048 16052 :=
  @tile test 16048 4 (by kernel_check_true)

private theorem tile16052 : Holds test 16052 16056 :=
  @tile test 16052 4 (by kernel_check_true)

private theorem tile16056 : Holds test 16056 16060 :=
  @tile test 16056 4 (by kernel_check_true)

private theorem tile16060 : Holds test 16060 16064 :=
  @tile test 16060 4 (by kernel_check_true)

private theorem tile16064 : Holds test 16064 16068 :=
  @tile test 16064 4 (by kernel_check_true)

private theorem tile16068 : Holds test 16068 16072 :=
  @tile test 16068 4 (by kernel_check_true)

private theorem tile16072 : Holds test 16072 16076 :=
  @tile test 16072 4 (by kernel_check_true)

private theorem tile16076 : Holds test 16076 16080 :=
  @tile test 16076 4 (by kernel_check_true)

private theorem tile16080 : Holds test 16080 16084 :=
  @tile test 16080 4 (by kernel_check_true)

private theorem tile16084 : Holds test 16084 16088 :=
  @tile test 16084 4 (by kernel_check_true)

private theorem tile16088 : Holds test 16088 16092 :=
  @tile test 16088 4 (by kernel_check_true)

private theorem tile16092 : Holds test 16092 16096 :=
  @tile test 16092 4 (by kernel_check_true)

private theorem tile16096 : Holds test 16096 16100 :=
  @tile test 16096 4 (by kernel_check_true)

private theorem tile16100 : Holds test 16100 16104 :=
  @tile test 16100 4 (by kernel_check_true)

private theorem tile16104 : Holds test 16104 16108 :=
  @tile test 16104 4 (by kernel_check_true)

private theorem tile16108 : Holds test 16108 16112 :=
  @tile test 16108 4 (by kernel_check_true)

private theorem tile16112 : Holds test 16112 16116 :=
  @tile test 16112 4 (by kernel_check_true)

private theorem tile16116 : Holds test 16116 16120 :=
  @tile test 16116 4 (by kernel_check_true)

private theorem tile16120 : Holds test 16120 16124 :=
  @tile test 16120 4 (by kernel_check_true)

private theorem tile16124 : Holds test 16124 16128 :=
  @tile test 16124 4 (by kernel_check_true)

theorem rows15872 : Holds test 15872 16128 :=
  (join (join (join (join (join (join tile15872 tile15876) (join tile15880 tile15884)) (join (join tile15888 tile15892) (join tile15896 tile15900))) (join (join (join tile15904 tile15908) (join tile15912 tile15916)) (join (join tile15920 tile15924) (join tile15928 tile15932)))) (join (join (join (join tile15936 tile15940) (join tile15944 tile15948)) (join (join tile15952 tile15956) (join tile15960 tile15964))) (join (join (join tile15968 tile15972) (join tile15976 tile15980)) (join (join tile15984 tile15988) (join tile15992 tile15996))))) (join (join (join (join (join tile16000 tile16004) (join tile16008 tile16012)) (join (join tile16016 tile16020) (join tile16024 tile16028))) (join (join (join tile16032 tile16036) (join tile16040 tile16044)) (join (join tile16048 tile16052) (join tile16056 tile16060)))) (join (join (join (join tile16064 tile16068) (join tile16072 tile16076)) (join (join tile16080 tile16084) (join tile16088 tile16092))) (join (join (join tile16096 tile16100) (join tile16104 tile16108)) (join (join tile16112 tile16116) (join tile16120 tile16124))))))

end Levine.RankThreeLowModel
