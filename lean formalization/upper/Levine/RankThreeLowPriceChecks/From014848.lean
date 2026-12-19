import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile14848 : Holds test 14848 14852 :=
  @tile test 14848 4 (by kernel_check_true)

private theorem tile14852 : Holds test 14852 14856 :=
  @tile test 14852 4 (by kernel_check_true)

private theorem tile14856 : Holds test 14856 14860 :=
  @tile test 14856 4 (by kernel_check_true)

private theorem tile14860 : Holds test 14860 14864 :=
  @tile test 14860 4 (by kernel_check_true)

private theorem tile14864 : Holds test 14864 14868 :=
  @tile test 14864 4 (by kernel_check_true)

private theorem tile14868 : Holds test 14868 14872 :=
  @tile test 14868 4 (by kernel_check_true)

private theorem tile14872 : Holds test 14872 14876 :=
  @tile test 14872 4 (by kernel_check_true)

private theorem tile14876 : Holds test 14876 14880 :=
  @tile test 14876 4 (by kernel_check_true)

private theorem tile14880 : Holds test 14880 14884 :=
  @tile test 14880 4 (by kernel_check_true)

private theorem tile14884 : Holds test 14884 14888 :=
  @tile test 14884 4 (by kernel_check_true)

private theorem tile14888 : Holds test 14888 14892 :=
  @tile test 14888 4 (by kernel_check_true)

private theorem tile14892 : Holds test 14892 14896 :=
  @tile test 14892 4 (by kernel_check_true)

private theorem tile14896 : Holds test 14896 14900 :=
  @tile test 14896 4 (by kernel_check_true)

private theorem tile14900 : Holds test 14900 14904 :=
  @tile test 14900 4 (by kernel_check_true)

private theorem tile14904 : Holds test 14904 14908 :=
  @tile test 14904 4 (by kernel_check_true)

private theorem tile14908 : Holds test 14908 14912 :=
  @tile test 14908 4 (by kernel_check_true)

private theorem tile14912 : Holds test 14912 14916 :=
  @tile test 14912 4 (by kernel_check_true)

private theorem tile14916 : Holds test 14916 14920 :=
  @tile test 14916 4 (by kernel_check_true)

private theorem tile14920 : Holds test 14920 14924 :=
  @tile test 14920 4 (by kernel_check_true)

private theorem tile14924 : Holds test 14924 14928 :=
  @tile test 14924 4 (by kernel_check_true)

private theorem tile14928 : Holds test 14928 14932 :=
  @tile test 14928 4 (by kernel_check_true)

private theorem tile14932 : Holds test 14932 14936 :=
  @tile test 14932 4 (by kernel_check_true)

private theorem tile14936 : Holds test 14936 14940 :=
  @tile test 14936 4 (by kernel_check_true)

private theorem tile14940 : Holds test 14940 14944 :=
  @tile test 14940 4 (by kernel_check_true)

private theorem tile14944 : Holds test 14944 14948 :=
  @tile test 14944 4 (by kernel_check_true)

private theorem tile14948 : Holds test 14948 14952 :=
  @tile test 14948 4 (by kernel_check_true)

private theorem tile14952 : Holds test 14952 14956 :=
  @tile test 14952 4 (by kernel_check_true)

private theorem tile14956 : Holds test 14956 14960 :=
  @tile test 14956 4 (by kernel_check_true)

private theorem tile14960 : Holds test 14960 14964 :=
  @tile test 14960 4 (by kernel_check_true)

private theorem tile14964 : Holds test 14964 14968 :=
  @tile test 14964 4 (by kernel_check_true)

private theorem tile14968 : Holds test 14968 14972 :=
  @tile test 14968 4 (by kernel_check_true)

private theorem tile14972 : Holds test 14972 14976 :=
  @tile test 14972 4 (by kernel_check_true)

private theorem tile14976 : Holds test 14976 14980 :=
  @tile test 14976 4 (by kernel_check_true)

private theorem tile14980 : Holds test 14980 14984 :=
  @tile test 14980 4 (by kernel_check_true)

private theorem tile14984 : Holds test 14984 14988 :=
  @tile test 14984 4 (by kernel_check_true)

private theorem tile14988 : Holds test 14988 14992 :=
  @tile test 14988 4 (by kernel_check_true)

private theorem tile14992 : Holds test 14992 14996 :=
  @tile test 14992 4 (by kernel_check_true)

private theorem tile14996 : Holds test 14996 15000 :=
  @tile test 14996 4 (by kernel_check_true)

private theorem tile15000 : Holds test 15000 15004 :=
  @tile test 15000 4 (by kernel_check_true)

private theorem tile15004 : Holds test 15004 15008 :=
  @tile test 15004 4 (by kernel_check_true)

private theorem tile15008 : Holds test 15008 15012 :=
  @tile test 15008 4 (by kernel_check_true)

private theorem tile15012 : Holds test 15012 15016 :=
  @tile test 15012 4 (by kernel_check_true)

private theorem tile15016 : Holds test 15016 15020 :=
  @tile test 15016 4 (by kernel_check_true)

private theorem tile15020 : Holds test 15020 15024 :=
  @tile test 15020 4 (by kernel_check_true)

private theorem tile15024 : Holds test 15024 15028 :=
  @tile test 15024 4 (by kernel_check_true)

private theorem tile15028 : Holds test 15028 15032 :=
  @tile test 15028 4 (by kernel_check_true)

private theorem tile15032 : Holds test 15032 15036 :=
  @tile test 15032 4 (by kernel_check_true)

private theorem tile15036 : Holds test 15036 15040 :=
  @tile test 15036 4 (by kernel_check_true)

private theorem tile15040 : Holds test 15040 15044 :=
  @tile test 15040 4 (by kernel_check_true)

private theorem tile15044 : Holds test 15044 15048 :=
  @tile test 15044 4 (by kernel_check_true)

private theorem tile15048 : Holds test 15048 15052 :=
  @tile test 15048 4 (by kernel_check_true)

private theorem tile15052 : Holds test 15052 15056 :=
  @tile test 15052 4 (by kernel_check_true)

private theorem tile15056 : Holds test 15056 15060 :=
  @tile test 15056 4 (by kernel_check_true)

private theorem tile15060 : Holds test 15060 15064 :=
  @tile test 15060 4 (by kernel_check_true)

private theorem tile15064 : Holds test 15064 15068 :=
  @tile test 15064 4 (by kernel_check_true)

private theorem tile15068 : Holds test 15068 15072 :=
  @tile test 15068 4 (by kernel_check_true)

private theorem tile15072 : Holds test 15072 15076 :=
  @tile test 15072 4 (by kernel_check_true)

private theorem tile15076 : Holds test 15076 15080 :=
  @tile test 15076 4 (by kernel_check_true)

private theorem tile15080 : Holds test 15080 15084 :=
  @tile test 15080 4 (by kernel_check_true)

private theorem tile15084 : Holds test 15084 15088 :=
  @tile test 15084 4 (by kernel_check_true)

private theorem tile15088 : Holds test 15088 15092 :=
  @tile test 15088 4 (by kernel_check_true)

private theorem tile15092 : Holds test 15092 15096 :=
  @tile test 15092 4 (by kernel_check_true)

private theorem tile15096 : Holds test 15096 15100 :=
  @tile test 15096 4 (by kernel_check_true)

private theorem tile15100 : Holds test 15100 15104 :=
  @tile test 15100 4 (by kernel_check_true)

theorem rows14848 : Holds test 14848 15104 :=
  (join (join (join (join (join (join tile14848 tile14852) (join tile14856 tile14860)) (join (join tile14864 tile14868) (join tile14872 tile14876))) (join (join (join tile14880 tile14884) (join tile14888 tile14892)) (join (join tile14896 tile14900) (join tile14904 tile14908)))) (join (join (join (join tile14912 tile14916) (join tile14920 tile14924)) (join (join tile14928 tile14932) (join tile14936 tile14940))) (join (join (join tile14944 tile14948) (join tile14952 tile14956)) (join (join tile14960 tile14964) (join tile14968 tile14972))))) (join (join (join (join (join tile14976 tile14980) (join tile14984 tile14988)) (join (join tile14992 tile14996) (join tile15000 tile15004))) (join (join (join tile15008 tile15012) (join tile15016 tile15020)) (join (join tile15024 tile15028) (join tile15032 tile15036)))) (join (join (join (join tile15040 tile15044) (join tile15048 tile15052)) (join (join tile15056 tile15060) (join tile15064 tile15068))) (join (join (join tile15072 tile15076) (join tile15080 tile15084)) (join (join tile15088 tile15092) (join tile15096 tile15100))))))

end Levine.RankThreeLowModel
