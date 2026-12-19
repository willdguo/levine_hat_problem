import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile10752 : Holds test 10752 10756 :=
  @tile test 10752 4 (by kernel_check_true)

private theorem tile10756 : Holds test 10756 10760 :=
  @tile test 10756 4 (by kernel_check_true)

private theorem tile10760 : Holds test 10760 10764 :=
  @tile test 10760 4 (by kernel_check_true)

private theorem tile10764 : Holds test 10764 10768 :=
  @tile test 10764 4 (by kernel_check_true)

private theorem tile10768 : Holds test 10768 10772 :=
  @tile test 10768 4 (by kernel_check_true)

private theorem tile10772 : Holds test 10772 10776 :=
  @tile test 10772 4 (by kernel_check_true)

private theorem tile10776 : Holds test 10776 10780 :=
  @tile test 10776 4 (by kernel_check_true)

private theorem tile10780 : Holds test 10780 10784 :=
  @tile test 10780 4 (by kernel_check_true)

private theorem tile10784 : Holds test 10784 10788 :=
  @tile test 10784 4 (by kernel_check_true)

private theorem tile10788 : Holds test 10788 10792 :=
  @tile test 10788 4 (by kernel_check_true)

private theorem tile10792 : Holds test 10792 10796 :=
  @tile test 10792 4 (by kernel_check_true)

private theorem tile10796 : Holds test 10796 10800 :=
  @tile test 10796 4 (by kernel_check_true)

private theorem tile10800 : Holds test 10800 10804 :=
  @tile test 10800 4 (by kernel_check_true)

private theorem tile10804 : Holds test 10804 10808 :=
  @tile test 10804 4 (by kernel_check_true)

private theorem tile10808 : Holds test 10808 10812 :=
  @tile test 10808 4 (by kernel_check_true)

private theorem tile10812 : Holds test 10812 10816 :=
  @tile test 10812 4 (by kernel_check_true)

private theorem tile10816 : Holds test 10816 10820 :=
  @tile test 10816 4 (by kernel_check_true)

private theorem tile10820 : Holds test 10820 10824 :=
  @tile test 10820 4 (by kernel_check_true)

private theorem tile10824 : Holds test 10824 10828 :=
  @tile test 10824 4 (by kernel_check_true)

private theorem tile10828 : Holds test 10828 10832 :=
  @tile test 10828 4 (by kernel_check_true)

private theorem tile10832 : Holds test 10832 10836 :=
  @tile test 10832 4 (by kernel_check_true)

private theorem tile10836 : Holds test 10836 10840 :=
  @tile test 10836 4 (by kernel_check_true)

private theorem tile10840 : Holds test 10840 10844 :=
  @tile test 10840 4 (by kernel_check_true)

private theorem tile10844 : Holds test 10844 10848 :=
  @tile test 10844 4 (by kernel_check_true)

private theorem tile10848 : Holds test 10848 10852 :=
  @tile test 10848 4 (by kernel_check_true)

private theorem tile10852 : Holds test 10852 10856 :=
  @tile test 10852 4 (by kernel_check_true)

private theorem tile10856 : Holds test 10856 10860 :=
  @tile test 10856 4 (by kernel_check_true)

private theorem tile10860 : Holds test 10860 10864 :=
  @tile test 10860 4 (by kernel_check_true)

private theorem tile10864 : Holds test 10864 10868 :=
  @tile test 10864 4 (by kernel_check_true)

private theorem tile10868 : Holds test 10868 10872 :=
  @tile test 10868 4 (by kernel_check_true)

private theorem tile10872 : Holds test 10872 10876 :=
  @tile test 10872 4 (by kernel_check_true)

private theorem tile10876 : Holds test 10876 10880 :=
  @tile test 10876 4 (by kernel_check_true)

private theorem tile10880 : Holds test 10880 10884 :=
  @tile test 10880 4 (by kernel_check_true)

private theorem tile10884 : Holds test 10884 10888 :=
  @tile test 10884 4 (by kernel_check_true)

private theorem tile10888 : Holds test 10888 10892 :=
  @tile test 10888 4 (by kernel_check_true)

private theorem tile10892 : Holds test 10892 10896 :=
  @tile test 10892 4 (by kernel_check_true)

private theorem tile10896 : Holds test 10896 10900 :=
  @tile test 10896 4 (by kernel_check_true)

private theorem tile10900 : Holds test 10900 10904 :=
  @tile test 10900 4 (by kernel_check_true)

private theorem tile10904 : Holds test 10904 10908 :=
  @tile test 10904 4 (by kernel_check_true)

private theorem tile10908 : Holds test 10908 10912 :=
  @tile test 10908 4 (by kernel_check_true)

private theorem tile10912 : Holds test 10912 10916 :=
  @tile test 10912 4 (by kernel_check_true)

private theorem tile10916 : Holds test 10916 10920 :=
  @tile test 10916 4 (by kernel_check_true)

private theorem tile10920 : Holds test 10920 10924 :=
  @tile test 10920 4 (by kernel_check_true)

private theorem tile10924 : Holds test 10924 10928 :=
  @tile test 10924 4 (by kernel_check_true)

private theorem tile10928 : Holds test 10928 10932 :=
  @tile test 10928 4 (by kernel_check_true)

private theorem tile10932 : Holds test 10932 10936 :=
  @tile test 10932 4 (by kernel_check_true)

private theorem tile10936 : Holds test 10936 10937 :=
  @tile test 10936 1 (by kernel_check_true)

private theorem tile10937 : Holds test 10937 10938 :=
  @tile test 10937 1 (by kernel_check_true)

private theorem tile10938 : Holds test 10938 10939 :=
  @tile test 10938 1 (by kernel_check_true)

private theorem tile10939 : Holds test 10939 10940 :=
  @tile test 10939 1 (by kernel_check_true)

private theorem tile10940 : Holds test 10940 10944 :=
  @tile test 10940 4 (by kernel_check_true)

private theorem tile10944 : Holds test 10944 10948 :=
  @tile test 10944 4 (by kernel_check_true)

private theorem tile10948 : Holds test 10948 10952 :=
  @tile test 10948 4 (by kernel_check_true)

private theorem tile10952 : Holds test 10952 10956 :=
  @tile test 10952 4 (by kernel_check_true)

private theorem tile10956 : Holds test 10956 10960 :=
  @tile test 10956 4 (by kernel_check_true)

private theorem tile10960 : Holds test 10960 10964 :=
  @tile test 10960 4 (by kernel_check_true)

private theorem tile10964 : Holds test 10964 10968 :=
  @tile test 10964 4 (by kernel_check_true)

private theorem tile10968 : Holds test 10968 10972 :=
  @tile test 10968 4 (by kernel_check_true)

private theorem tile10972 : Holds test 10972 10976 :=
  @tile test 10972 4 (by kernel_check_true)

private theorem tile10976 : Holds test 10976 10980 :=
  @tile test 10976 4 (by kernel_check_true)

private theorem tile10980 : Holds test 10980 10984 :=
  @tile test 10980 4 (by kernel_check_true)

private theorem tile10984 : Holds test 10984 10988 :=
  @tile test 10984 4 (by kernel_check_true)

private theorem tile10988 : Holds test 10988 10992 :=
  @tile test 10988 4 (by kernel_check_true)

private theorem tile10992 : Holds test 10992 10996 :=
  @tile test 10992 4 (by kernel_check_true)

private theorem tile10996 : Holds test 10996 11000 :=
  @tile test 10996 4 (by kernel_check_true)

private theorem tile11000 : Holds test 11000 11004 :=
  @tile test 11000 4 (by kernel_check_true)

private theorem tile11004 : Holds test 11004 11008 :=
  @tile test 11004 4 (by kernel_check_true)

theorem rows10752 : Holds test 10752 11008 :=
  (join (join (join (join (join (join tile10752 tile10756) (join tile10760 tile10764)) (join (join tile10768 tile10772) (join tile10776 tile10780))) (join (join (join tile10784 tile10788) (join tile10792 tile10796)) (join (join tile10800 tile10804) (join tile10808 tile10812)))) (join (join (join (join tile10816 tile10820) (join tile10824 tile10828)) (join (join tile10832 tile10836) (join tile10840 tile10844))) (join (join (join tile10848 tile10852) (join tile10856 tile10860)) (join (join tile10864 tile10868) (join tile10872 (join tile10876 tile10880)))))) (join (join (join (join (join tile10884 tile10888) (join tile10892 tile10896)) (join (join tile10900 tile10904) (join tile10908 tile10912))) (join (join (join tile10916 tile10920) (join tile10924 tile10928)) (join (join tile10932 tile10936) (join tile10937 (join tile10938 tile10939))))) (join (join (join (join tile10940 tile10944) (join tile10948 tile10952)) (join (join tile10956 tile10960) (join tile10964 tile10968))) (join (join (join tile10972 tile10976) (join tile10980 tile10984)) (join (join tile10988 tile10992) (join tile10996 (join tile11000 tile11004)))))))

end Levine.RankThreeLowModel
