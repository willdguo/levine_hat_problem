import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile32768 : Holds test 32768 32772 :=
  @tile test 32768 4 (by kernel_check_true)

private theorem tile32772 : Holds test 32772 32776 :=
  @tile test 32772 4 (by kernel_check_true)

private theorem tile32776 : Holds test 32776 32780 :=
  @tile test 32776 4 (by kernel_check_true)

private theorem tile32780 : Holds test 32780 32784 :=
  @tile test 32780 4 (by kernel_check_true)

private theorem tile32784 : Holds test 32784 32788 :=
  @tile test 32784 4 (by kernel_check_true)

private theorem tile32788 : Holds test 32788 32792 :=
  @tile test 32788 4 (by kernel_check_true)

private theorem tile32792 : Holds test 32792 32796 :=
  @tile test 32792 4 (by kernel_check_true)

private theorem tile32796 : Holds test 32796 32800 :=
  @tile test 32796 4 (by kernel_check_true)

private theorem tile32800 : Holds test 32800 32804 :=
  @tile test 32800 4 (by kernel_check_true)

private theorem tile32804 : Holds test 32804 32808 :=
  @tile test 32804 4 (by kernel_check_true)

private theorem tile32808 : Holds test 32808 32812 :=
  @tile test 32808 4 (by kernel_check_true)

private theorem tile32812 : Holds test 32812 32816 :=
  @tile test 32812 4 (by kernel_check_true)

private theorem tile32816 : Holds test 32816 32820 :=
  @tile test 32816 4 (by kernel_check_true)

private theorem tile32820 : Holds test 32820 32824 :=
  @tile test 32820 4 (by kernel_check_true)

private theorem tile32824 : Holds test 32824 32828 :=
  @tile test 32824 4 (by kernel_check_true)

private theorem tile32828 : Holds test 32828 32832 :=
  @tile test 32828 4 (by kernel_check_true)

private theorem tile32832 : Holds test 32832 32836 :=
  @tile test 32832 4 (by kernel_check_true)

private theorem tile32836 : Holds test 32836 32840 :=
  @tile test 32836 4 (by kernel_check_true)

private theorem tile32840 : Holds test 32840 32844 :=
  @tile test 32840 4 (by kernel_check_true)

private theorem tile32844 : Holds test 32844 32848 :=
  @tile test 32844 4 (by kernel_check_true)

private theorem tile32848 : Holds test 32848 32852 :=
  @tile test 32848 4 (by kernel_check_true)

private theorem tile32852 : Holds test 32852 32856 :=
  @tile test 32852 4 (by kernel_check_true)

private theorem tile32856 : Holds test 32856 32860 :=
  @tile test 32856 4 (by kernel_check_true)

private theorem tile32860 : Holds test 32860 32864 :=
  @tile test 32860 4 (by kernel_check_true)

private theorem tile32864 : Holds test 32864 32868 :=
  @tile test 32864 4 (by kernel_check_true)

private theorem tile32868 : Holds test 32868 32872 :=
  @tile test 32868 4 (by kernel_check_true)

private theorem tile32872 : Holds test 32872 32876 :=
  @tile test 32872 4 (by kernel_check_true)

private theorem tile32876 : Holds test 32876 32880 :=
  @tile test 32876 4 (by kernel_check_true)

private theorem tile32880 : Holds test 32880 32884 :=
  @tile test 32880 4 (by kernel_check_true)

private theorem tile32884 : Holds test 32884 32888 :=
  @tile test 32884 4 (by kernel_check_true)

private theorem tile32888 : Holds test 32888 32892 :=
  @tile test 32888 4 (by kernel_check_true)

private theorem tile32892 : Holds test 32892 32896 :=
  @tile test 32892 4 (by kernel_check_true)

private theorem tile32896 : Holds test 32896 32900 :=
  @tile test 32896 4 (by kernel_check_true)

private theorem tile32900 : Holds test 32900 32904 :=
  @tile test 32900 4 (by kernel_check_true)

private theorem tile32904 : Holds test 32904 32908 :=
  @tile test 32904 4 (by kernel_check_true)

private theorem tile32908 : Holds test 32908 32912 :=
  @tile test 32908 4 (by kernel_check_true)

private theorem tile32912 : Holds test 32912 32916 :=
  @tile test 32912 4 (by kernel_check_true)

private theorem tile32916 : Holds test 32916 32920 :=
  @tile test 32916 4 (by kernel_check_true)

private theorem tile32920 : Holds test 32920 32924 :=
  @tile test 32920 4 (by kernel_check_true)

private theorem tile32924 : Holds test 32924 32928 :=
  @tile test 32924 4 (by kernel_check_true)

private theorem tile32928 : Holds test 32928 32932 :=
  @tile test 32928 4 (by kernel_check_true)

private theorem tile32932 : Holds test 32932 32936 :=
  @tile test 32932 4 (by kernel_check_true)

private theorem tile32936 : Holds test 32936 32940 :=
  @tile test 32936 4 (by kernel_check_true)

private theorem tile32940 : Holds test 32940 32944 :=
  @tile test 32940 4 (by kernel_check_true)

private theorem tile32944 : Holds test 32944 32948 :=
  @tile test 32944 4 (by kernel_check_true)

private theorem tile32948 : Holds test 32948 32952 :=
  @tile test 32948 4 (by kernel_check_true)

private theorem tile32952 : Holds test 32952 32956 :=
  @tile test 32952 4 (by kernel_check_true)

private theorem tile32956 : Holds test 32956 32960 :=
  @tile test 32956 4 (by kernel_check_true)

private theorem tile32960 : Holds test 32960 32964 :=
  @tile test 32960 4 (by kernel_check_true)

private theorem tile32964 : Holds test 32964 32968 :=
  @tile test 32964 4 (by kernel_check_true)

private theorem tile32968 : Holds test 32968 32972 :=
  @tile test 32968 4 (by kernel_check_true)

private theorem tile32972 : Holds test 32972 32976 :=
  @tile test 32972 4 (by kernel_check_true)

private theorem tile32976 : Holds test 32976 32980 :=
  @tile test 32976 4 (by kernel_check_true)

private theorem tile32980 : Holds test 32980 32984 :=
  @tile test 32980 4 (by kernel_check_true)

private theorem tile32984 : Holds test 32984 32988 :=
  @tile test 32984 4 (by kernel_check_true)

private theorem tile32988 : Holds test 32988 32992 :=
  @tile test 32988 4 (by kernel_check_true)

private theorem tile32992 : Holds test 32992 32996 :=
  @tile test 32992 4 (by kernel_check_true)

private theorem tile32996 : Holds test 32996 33000 :=
  @tile test 32996 4 (by kernel_check_true)

private theorem tile33000 : Holds test 33000 33004 :=
  @tile test 33000 4 (by kernel_check_true)

private theorem tile33004 : Holds test 33004 33008 :=
  @tile test 33004 4 (by kernel_check_true)

private theorem tile33008 : Holds test 33008 33012 :=
  @tile test 33008 4 (by kernel_check_true)

private theorem tile33012 : Holds test 33012 33016 :=
  @tile test 33012 4 (by kernel_check_true)

private theorem tile33016 : Holds test 33016 33020 :=
  @tile test 33016 4 (by kernel_check_true)

private theorem tile33020 : Holds test 33020 33024 :=
  @tile test 33020 4 (by kernel_check_true)

theorem rows32768 : Holds test 32768 33024 :=
  (join (join (join (join (join (join tile32768 tile32772) (join tile32776 tile32780)) (join (join tile32784 tile32788) (join tile32792 tile32796))) (join (join (join tile32800 tile32804) (join tile32808 tile32812)) (join (join tile32816 tile32820) (join tile32824 tile32828)))) (join (join (join (join tile32832 tile32836) (join tile32840 tile32844)) (join (join tile32848 tile32852) (join tile32856 tile32860))) (join (join (join tile32864 tile32868) (join tile32872 tile32876)) (join (join tile32880 tile32884) (join tile32888 tile32892))))) (join (join (join (join (join tile32896 tile32900) (join tile32904 tile32908)) (join (join tile32912 tile32916) (join tile32920 tile32924))) (join (join (join tile32928 tile32932) (join tile32936 tile32940)) (join (join tile32944 tile32948) (join tile32952 tile32956)))) (join (join (join (join tile32960 tile32964) (join tile32968 tile32972)) (join (join tile32976 tile32980) (join tile32984 tile32988))) (join (join (join tile32992 tile32996) (join tile33000 tile33004)) (join (join tile33008 tile33012) (join tile33016 tile33020))))))

end Levine.RankThreeLowModel
