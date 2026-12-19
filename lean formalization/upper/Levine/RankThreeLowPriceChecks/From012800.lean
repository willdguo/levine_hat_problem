import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile12800 : Holds test 12800 12804 :=
  @tile test 12800 4 (by kernel_check_true)

private theorem tile12804 : Holds test 12804 12808 :=
  @tile test 12804 4 (by kernel_check_true)

private theorem tile12808 : Holds test 12808 12812 :=
  @tile test 12808 4 (by kernel_check_true)

private theorem tile12812 : Holds test 12812 12816 :=
  @tile test 12812 4 (by kernel_check_true)

private theorem tile12816 : Holds test 12816 12820 :=
  @tile test 12816 4 (by kernel_check_true)

private theorem tile12820 : Holds test 12820 12824 :=
  @tile test 12820 4 (by kernel_check_true)

private theorem tile12824 : Holds test 12824 12828 :=
  @tile test 12824 4 (by kernel_check_true)

private theorem tile12828 : Holds test 12828 12832 :=
  @tile test 12828 4 (by kernel_check_true)

private theorem tile12832 : Holds test 12832 12836 :=
  @tile test 12832 4 (by kernel_check_true)

private theorem tile12836 : Holds test 12836 12840 :=
  @tile test 12836 4 (by kernel_check_true)

private theorem tile12840 : Holds test 12840 12844 :=
  @tile test 12840 4 (by kernel_check_true)

private theorem tile12844 : Holds test 12844 12848 :=
  @tile test 12844 4 (by kernel_check_true)

private theorem tile12848 : Holds test 12848 12852 :=
  @tile test 12848 4 (by kernel_check_true)

private theorem tile12852 : Holds test 12852 12856 :=
  @tile test 12852 4 (by kernel_check_true)

private theorem tile12856 : Holds test 12856 12860 :=
  @tile test 12856 4 (by kernel_check_true)

private theorem tile12860 : Holds test 12860 12864 :=
  @tile test 12860 4 (by kernel_check_true)

private theorem tile12864 : Holds test 12864 12868 :=
  @tile test 12864 4 (by kernel_check_true)

private theorem tile12868 : Holds test 12868 12872 :=
  @tile test 12868 4 (by kernel_check_true)

private theorem tile12872 : Holds test 12872 12876 :=
  @tile test 12872 4 (by kernel_check_true)

private theorem tile12876 : Holds test 12876 12880 :=
  @tile test 12876 4 (by kernel_check_true)

private theorem tile12880 : Holds test 12880 12884 :=
  @tile test 12880 4 (by kernel_check_true)

private theorem tile12884 : Holds test 12884 12888 :=
  @tile test 12884 4 (by kernel_check_true)

private theorem tile12888 : Holds test 12888 12892 :=
  @tile test 12888 4 (by kernel_check_true)

private theorem tile12892 : Holds test 12892 12896 :=
  @tile test 12892 4 (by kernel_check_true)

private theorem tile12896 : Holds test 12896 12900 :=
  @tile test 12896 4 (by kernel_check_true)

private theorem tile12900 : Holds test 12900 12904 :=
  @tile test 12900 4 (by kernel_check_true)

private theorem tile12904 : Holds test 12904 12908 :=
  @tile test 12904 4 (by kernel_check_true)

private theorem tile12908 : Holds test 12908 12912 :=
  @tile test 12908 4 (by kernel_check_true)

private theorem tile12912 : Holds test 12912 12916 :=
  @tile test 12912 4 (by kernel_check_true)

private theorem tile12916 : Holds test 12916 12920 :=
  @tile test 12916 4 (by kernel_check_true)

private theorem tile12920 : Holds test 12920 12924 :=
  @tile test 12920 4 (by kernel_check_true)

private theorem tile12924 : Holds test 12924 12928 :=
  @tile test 12924 4 (by kernel_check_true)

private theorem tile12928 : Holds test 12928 12932 :=
  @tile test 12928 4 (by kernel_check_true)

private theorem tile12932 : Holds test 12932 12936 :=
  @tile test 12932 4 (by kernel_check_true)

private theorem tile12936 : Holds test 12936 12940 :=
  @tile test 12936 4 (by kernel_check_true)

private theorem tile12940 : Holds test 12940 12944 :=
  @tile test 12940 4 (by kernel_check_true)

private theorem tile12944 : Holds test 12944 12948 :=
  @tile test 12944 4 (by kernel_check_true)

private theorem tile12948 : Holds test 12948 12952 :=
  @tile test 12948 4 (by kernel_check_true)

private theorem tile12952 : Holds test 12952 12956 :=
  @tile test 12952 4 (by kernel_check_true)

private theorem tile12956 : Holds test 12956 12960 :=
  @tile test 12956 4 (by kernel_check_true)

private theorem tile12960 : Holds test 12960 12964 :=
  @tile test 12960 4 (by kernel_check_true)

private theorem tile12964 : Holds test 12964 12968 :=
  @tile test 12964 4 (by kernel_check_true)

private theorem tile12968 : Holds test 12968 12972 :=
  @tile test 12968 4 (by kernel_check_true)

private theorem tile12972 : Holds test 12972 12976 :=
  @tile test 12972 4 (by kernel_check_true)

private theorem tile12976 : Holds test 12976 12980 :=
  @tile test 12976 4 (by kernel_check_true)

private theorem tile12980 : Holds test 12980 12984 :=
  @tile test 12980 4 (by kernel_check_true)

private theorem tile12984 : Holds test 12984 12988 :=
  @tile test 12984 4 (by kernel_check_true)

private theorem tile12988 : Holds test 12988 12992 :=
  @tile test 12988 4 (by kernel_check_true)

private theorem tile12992 : Holds test 12992 12996 :=
  @tile test 12992 4 (by kernel_check_true)

private theorem tile12996 : Holds test 12996 13000 :=
  @tile test 12996 4 (by kernel_check_true)

private theorem tile13000 : Holds test 13000 13004 :=
  @tile test 13000 4 (by kernel_check_true)

private theorem tile13004 : Holds test 13004 13008 :=
  @tile test 13004 4 (by kernel_check_true)

private theorem tile13008 : Holds test 13008 13012 :=
  @tile test 13008 4 (by kernel_check_true)

private theorem tile13012 : Holds test 13012 13016 :=
  @tile test 13012 4 (by kernel_check_true)

private theorem tile13016 : Holds test 13016 13020 :=
  @tile test 13016 4 (by kernel_check_true)

private theorem tile13020 : Holds test 13020 13024 :=
  @tile test 13020 4 (by kernel_check_true)

private theorem tile13024 : Holds test 13024 13028 :=
  @tile test 13024 4 (by kernel_check_true)

private theorem tile13028 : Holds test 13028 13032 :=
  @tile test 13028 4 (by kernel_check_true)

private theorem tile13032 : Holds test 13032 13036 :=
  @tile test 13032 4 (by kernel_check_true)

private theorem tile13036 : Holds test 13036 13040 :=
  @tile test 13036 4 (by kernel_check_true)

private theorem tile13040 : Holds test 13040 13044 :=
  @tile test 13040 4 (by kernel_check_true)

private theorem tile13044 : Holds test 13044 13048 :=
  @tile test 13044 4 (by kernel_check_true)

private theorem tile13048 : Holds test 13048 13052 :=
  @tile test 13048 4 (by kernel_check_true)

private theorem tile13052 : Holds test 13052 13056 :=
  @tile test 13052 4 (by kernel_check_true)

theorem rows12800 : Holds test 12800 13056 :=
  (join (join (join (join (join (join tile12800 tile12804) (join tile12808 tile12812)) (join (join tile12816 tile12820) (join tile12824 tile12828))) (join (join (join tile12832 tile12836) (join tile12840 tile12844)) (join (join tile12848 tile12852) (join tile12856 tile12860)))) (join (join (join (join tile12864 tile12868) (join tile12872 tile12876)) (join (join tile12880 tile12884) (join tile12888 tile12892))) (join (join (join tile12896 tile12900) (join tile12904 tile12908)) (join (join tile12912 tile12916) (join tile12920 tile12924))))) (join (join (join (join (join tile12928 tile12932) (join tile12936 tile12940)) (join (join tile12944 tile12948) (join tile12952 tile12956))) (join (join (join tile12960 tile12964) (join tile12968 tile12972)) (join (join tile12976 tile12980) (join tile12984 tile12988)))) (join (join (join (join tile12992 tile12996) (join tile13000 tile13004)) (join (join tile13008 tile13012) (join tile13016 tile13020))) (join (join (join tile13024 tile13028) (join tile13032 tile13036)) (join (join tile13040 tile13044) (join tile13048 tile13052))))))

end Levine.RankThreeLowModel
