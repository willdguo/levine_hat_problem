import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile22784 : Holds test 22784 22788 :=
  @tile test 22784 4 (by kernel_check_true)

private theorem tile22788 : Holds test 22788 22792 :=
  @tile test 22788 4 (by kernel_check_true)

private theorem tile22792 : Holds test 22792 22796 :=
  @tile test 22792 4 (by kernel_check_true)

private theorem tile22796 : Holds test 22796 22800 :=
  @tile test 22796 4 (by kernel_check_true)

private theorem tile22800 : Holds test 22800 22804 :=
  @tile test 22800 4 (by kernel_check_true)

private theorem tile22804 : Holds test 22804 22808 :=
  @tile test 22804 4 (by kernel_check_true)

private theorem tile22808 : Holds test 22808 22812 :=
  @tile test 22808 4 (by kernel_check_true)

private theorem tile22812 : Holds test 22812 22816 :=
  @tile test 22812 4 (by kernel_check_true)

private theorem tile22816 : Holds test 22816 22820 :=
  @tile test 22816 4 (by kernel_check_true)

private theorem tile22820 : Holds test 22820 22824 :=
  @tile test 22820 4 (by kernel_check_true)

private theorem tile22824 : Holds test 22824 22828 :=
  @tile test 22824 4 (by kernel_check_true)

private theorem tile22828 : Holds test 22828 22832 :=
  @tile test 22828 4 (by kernel_check_true)

private theorem tile22832 : Holds test 22832 22836 :=
  @tile test 22832 4 (by kernel_check_true)

private theorem tile22836 : Holds test 22836 22840 :=
  @tile test 22836 4 (by kernel_check_true)

private theorem tile22840 : Holds test 22840 22844 :=
  @tile test 22840 4 (by kernel_check_true)

private theorem tile22844 : Holds test 22844 22848 :=
  @tile test 22844 4 (by kernel_check_true)

private theorem tile22848 : Holds test 22848 22852 :=
  @tile test 22848 4 (by kernel_check_true)

private theorem tile22852 : Holds test 22852 22856 :=
  @tile test 22852 4 (by kernel_check_true)

private theorem tile22856 : Holds test 22856 22860 :=
  @tile test 22856 4 (by kernel_check_true)

private theorem tile22860 : Holds test 22860 22864 :=
  @tile test 22860 4 (by kernel_check_true)

private theorem tile22864 : Holds test 22864 22868 :=
  @tile test 22864 4 (by kernel_check_true)

private theorem tile22868 : Holds test 22868 22872 :=
  @tile test 22868 4 (by kernel_check_true)

private theorem tile22872 : Holds test 22872 22876 :=
  @tile test 22872 4 (by kernel_check_true)

private theorem tile22876 : Holds test 22876 22880 :=
  @tile test 22876 4 (by kernel_check_true)

private theorem tile22880 : Holds test 22880 22884 :=
  @tile test 22880 4 (by kernel_check_true)

private theorem tile22884 : Holds test 22884 22888 :=
  @tile test 22884 4 (by kernel_check_true)

private theorem tile22888 : Holds test 22888 22892 :=
  @tile test 22888 4 (by kernel_check_true)

private theorem tile22892 : Holds test 22892 22896 :=
  @tile test 22892 4 (by kernel_check_true)

private theorem tile22896 : Holds test 22896 22900 :=
  @tile test 22896 4 (by kernel_check_true)

private theorem tile22900 : Holds test 22900 22904 :=
  @tile test 22900 4 (by kernel_check_true)

private theorem tile22904 : Holds test 22904 22908 :=
  @tile test 22904 4 (by kernel_check_true)

private theorem tile22908 : Holds test 22908 22912 :=
  @tile test 22908 4 (by kernel_check_true)

private theorem tile22912 : Holds test 22912 22916 :=
  @tile test 22912 4 (by kernel_check_true)

private theorem tile22916 : Holds test 22916 22920 :=
  @tile test 22916 4 (by kernel_check_true)

private theorem tile22920 : Holds test 22920 22924 :=
  @tile test 22920 4 (by kernel_check_true)

private theorem tile22924 : Holds test 22924 22928 :=
  @tile test 22924 4 (by kernel_check_true)

private theorem tile22928 : Holds test 22928 22932 :=
  @tile test 22928 4 (by kernel_check_true)

private theorem tile22932 : Holds test 22932 22936 :=
  @tile test 22932 4 (by kernel_check_true)

private theorem tile22936 : Holds test 22936 22940 :=
  @tile test 22936 4 (by kernel_check_true)

private theorem tile22940 : Holds test 22940 22944 :=
  @tile test 22940 4 (by kernel_check_true)

private theorem tile22944 : Holds test 22944 22948 :=
  @tile test 22944 4 (by kernel_check_true)

private theorem tile22948 : Holds test 22948 22952 :=
  @tile test 22948 4 (by kernel_check_true)

private theorem tile22952 : Holds test 22952 22956 :=
  @tile test 22952 4 (by kernel_check_true)

private theorem tile22956 : Holds test 22956 22960 :=
  @tile test 22956 4 (by kernel_check_true)

private theorem tile22960 : Holds test 22960 22964 :=
  @tile test 22960 4 (by kernel_check_true)

private theorem tile22964 : Holds test 22964 22968 :=
  @tile test 22964 4 (by kernel_check_true)

private theorem tile22968 : Holds test 22968 22972 :=
  @tile test 22968 4 (by kernel_check_true)

private theorem tile22972 : Holds test 22972 22976 :=
  @tile test 22972 4 (by kernel_check_true)

private theorem tile22976 : Holds test 22976 22980 :=
  @tile test 22976 4 (by kernel_check_true)

private theorem tile22980 : Holds test 22980 22984 :=
  @tile test 22980 4 (by kernel_check_true)

private theorem tile22984 : Holds test 22984 22988 :=
  @tile test 22984 4 (by kernel_check_true)

private theorem tile22988 : Holds test 22988 22992 :=
  @tile test 22988 4 (by kernel_check_true)

private theorem tile22992 : Holds test 22992 22996 :=
  @tile test 22992 4 (by kernel_check_true)

private theorem tile22996 : Holds test 22996 23000 :=
  @tile test 22996 4 (by kernel_check_true)

private theorem tile23000 : Holds test 23000 23004 :=
  @tile test 23000 4 (by kernel_check_true)

private theorem tile23004 : Holds test 23004 23008 :=
  @tile test 23004 4 (by kernel_check_true)

private theorem tile23008 : Holds test 23008 23012 :=
  @tile test 23008 4 (by kernel_check_true)

private theorem tile23012 : Holds test 23012 23016 :=
  @tile test 23012 4 (by kernel_check_true)

private theorem tile23016 : Holds test 23016 23020 :=
  @tile test 23016 4 (by kernel_check_true)

private theorem tile23020 : Holds test 23020 23024 :=
  @tile test 23020 4 (by kernel_check_true)

private theorem tile23024 : Holds test 23024 23028 :=
  @tile test 23024 4 (by kernel_check_true)

private theorem tile23028 : Holds test 23028 23032 :=
  @tile test 23028 4 (by kernel_check_true)

private theorem tile23032 : Holds test 23032 23036 :=
  @tile test 23032 4 (by kernel_check_true)

private theorem tile23036 : Holds test 23036 23040 :=
  @tile test 23036 4 (by kernel_check_true)

theorem rows22784 : Holds test 22784 23040 :=
  (join (join (join (join (join (join tile22784 tile22788) (join tile22792 tile22796)) (join (join tile22800 tile22804) (join tile22808 tile22812))) (join (join (join tile22816 tile22820) (join tile22824 tile22828)) (join (join tile22832 tile22836) (join tile22840 tile22844)))) (join (join (join (join tile22848 tile22852) (join tile22856 tile22860)) (join (join tile22864 tile22868) (join tile22872 tile22876))) (join (join (join tile22880 tile22884) (join tile22888 tile22892)) (join (join tile22896 tile22900) (join tile22904 tile22908))))) (join (join (join (join (join tile22912 tile22916) (join tile22920 tile22924)) (join (join tile22928 tile22932) (join tile22936 tile22940))) (join (join (join tile22944 tile22948) (join tile22952 tile22956)) (join (join tile22960 tile22964) (join tile22968 tile22972)))) (join (join (join (join tile22976 tile22980) (join tile22984 tile22988)) (join (join tile22992 tile22996) (join tile23000 tile23004))) (join (join (join tile23008 tile23012) (join tile23016 tile23020)) (join (join tile23024 tile23028) (join tile23032 tile23036))))))

end Levine.RankThreeLowModel
