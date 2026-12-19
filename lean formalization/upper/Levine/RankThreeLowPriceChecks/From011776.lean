import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile11776 : Holds test 11776 11780 :=
  @tile test 11776 4 (by kernel_check_true)

private theorem tile11780 : Holds test 11780 11784 :=
  @tile test 11780 4 (by kernel_check_true)

private theorem tile11784 : Holds test 11784 11788 :=
  @tile test 11784 4 (by kernel_check_true)

private theorem tile11788 : Holds test 11788 11792 :=
  @tile test 11788 4 (by kernel_check_true)

private theorem tile11792 : Holds test 11792 11796 :=
  @tile test 11792 4 (by kernel_check_true)

private theorem tile11796 : Holds test 11796 11800 :=
  @tile test 11796 4 (by kernel_check_true)

private theorem tile11800 : Holds test 11800 11804 :=
  @tile test 11800 4 (by kernel_check_true)

private theorem tile11804 : Holds test 11804 11808 :=
  @tile test 11804 4 (by kernel_check_true)

private theorem tile11808 : Holds test 11808 11812 :=
  @tile test 11808 4 (by kernel_check_true)

private theorem tile11812 : Holds test 11812 11816 :=
  @tile test 11812 4 (by kernel_check_true)

private theorem tile11816 : Holds test 11816 11820 :=
  @tile test 11816 4 (by kernel_check_true)

private theorem tile11820 : Holds test 11820 11824 :=
  @tile test 11820 4 (by kernel_check_true)

private theorem tile11824 : Holds test 11824 11828 :=
  @tile test 11824 4 (by kernel_check_true)

private theorem tile11828 : Holds test 11828 11832 :=
  @tile test 11828 4 (by kernel_check_true)

private theorem tile11832 : Holds test 11832 11836 :=
  @tile test 11832 4 (by kernel_check_true)

private theorem tile11836 : Holds test 11836 11840 :=
  @tile test 11836 4 (by kernel_check_true)

private theorem tile11840 : Holds test 11840 11844 :=
  @tile test 11840 4 (by kernel_check_true)

private theorem tile11844 : Holds test 11844 11848 :=
  @tile test 11844 4 (by kernel_check_true)

private theorem tile11848 : Holds test 11848 11852 :=
  @tile test 11848 4 (by kernel_check_true)

private theorem tile11852 : Holds test 11852 11856 :=
  @tile test 11852 4 (by kernel_check_true)

private theorem tile11856 : Holds test 11856 11860 :=
  @tile test 11856 4 (by kernel_check_true)

private theorem tile11860 : Holds test 11860 11864 :=
  @tile test 11860 4 (by kernel_check_true)

private theorem tile11864 : Holds test 11864 11868 :=
  @tile test 11864 4 (by kernel_check_true)

private theorem tile11868 : Holds test 11868 11872 :=
  @tile test 11868 4 (by kernel_check_true)

private theorem tile11872 : Holds test 11872 11876 :=
  @tile test 11872 4 (by kernel_check_true)

private theorem tile11876 : Holds test 11876 11880 :=
  @tile test 11876 4 (by kernel_check_true)

private theorem tile11880 : Holds test 11880 11884 :=
  @tile test 11880 4 (by kernel_check_true)

private theorem tile11884 : Holds test 11884 11888 :=
  @tile test 11884 4 (by kernel_check_true)

private theorem tile11888 : Holds test 11888 11892 :=
  @tile test 11888 4 (by kernel_check_true)

private theorem tile11892 : Holds test 11892 11896 :=
  @tile test 11892 4 (by kernel_check_true)

private theorem tile11896 : Holds test 11896 11897 :=
  @tile test 11896 1 (by kernel_check_true)

private theorem tile11897 : Holds test 11897 11898 :=
  @tile test 11897 1 (by kernel_check_true)

private theorem tile11898 : Holds test 11898 11899 :=
  @tile test 11898 1 (by kernel_check_true)

private theorem tile11899 : Holds test 11899 11900 :=
  @tile test 11899 1 (by kernel_check_true)

private theorem tile11900 : Holds test 11900 11904 :=
  @tile test 11900 4 (by kernel_check_true)

private theorem tile11904 : Holds test 11904 11908 :=
  @tile test 11904 4 (by kernel_check_true)

private theorem tile11908 : Holds test 11908 11912 :=
  @tile test 11908 4 (by kernel_check_true)

private theorem tile11912 : Holds test 11912 11916 :=
  @tile test 11912 4 (by kernel_check_true)

private theorem tile11916 : Holds test 11916 11920 :=
  @tile test 11916 4 (by kernel_check_true)

private theorem tile11920 : Holds test 11920 11924 :=
  @tile test 11920 4 (by kernel_check_true)

private theorem tile11924 : Holds test 11924 11928 :=
  @tile test 11924 4 (by kernel_check_true)

private theorem tile11928 : Holds test 11928 11932 :=
  @tile test 11928 4 (by kernel_check_true)

private theorem tile11932 : Holds test 11932 11936 :=
  @tile test 11932 4 (by kernel_check_true)

private theorem tile11936 : Holds test 11936 11940 :=
  @tile test 11936 4 (by kernel_check_true)

private theorem tile11940 : Holds test 11940 11944 :=
  @tile test 11940 4 (by kernel_check_true)

private theorem tile11944 : Holds test 11944 11948 :=
  @tile test 11944 4 (by kernel_check_true)

private theorem tile11948 : Holds test 11948 11952 :=
  @tile test 11948 4 (by kernel_check_true)

private theorem tile11952 : Holds test 11952 11956 :=
  @tile test 11952 4 (by kernel_check_true)

private theorem tile11956 : Holds test 11956 11960 :=
  @tile test 11956 4 (by kernel_check_true)

private theorem tile11960 : Holds test 11960 11964 :=
  @tile test 11960 4 (by kernel_check_true)

private theorem tile11964 : Holds test 11964 11968 :=
  @tile test 11964 4 (by kernel_check_true)

private theorem tile11968 : Holds test 11968 11972 :=
  @tile test 11968 4 (by kernel_check_true)

private theorem tile11972 : Holds test 11972 11976 :=
  @tile test 11972 4 (by kernel_check_true)

private theorem tile11976 : Holds test 11976 11980 :=
  @tile test 11976 4 (by kernel_check_true)

private theorem tile11980 : Holds test 11980 11984 :=
  @tile test 11980 4 (by kernel_check_true)

private theorem tile11984 : Holds test 11984 11988 :=
  @tile test 11984 4 (by kernel_check_true)

private theorem tile11988 : Holds test 11988 11992 :=
  @tile test 11988 4 (by kernel_check_true)

private theorem tile11992 : Holds test 11992 11996 :=
  @tile test 11992 4 (by kernel_check_true)

private theorem tile11996 : Holds test 11996 12000 :=
  @tile test 11996 4 (by kernel_check_true)

private theorem tile12000 : Holds test 12000 12004 :=
  @tile test 12000 4 (by kernel_check_true)

private theorem tile12004 : Holds test 12004 12008 :=
  @tile test 12004 4 (by kernel_check_true)

private theorem tile12008 : Holds test 12008 12012 :=
  @tile test 12008 4 (by kernel_check_true)

private theorem tile12012 : Holds test 12012 12016 :=
  @tile test 12012 4 (by kernel_check_true)

private theorem tile12016 : Holds test 12016 12020 :=
  @tile test 12016 4 (by kernel_check_true)

private theorem tile12020 : Holds test 12020 12024 :=
  @tile test 12020 4 (by kernel_check_true)

private theorem tile12024 : Holds test 12024 12028 :=
  @tile test 12024 4 (by kernel_check_true)

private theorem tile12028 : Holds test 12028 12032 :=
  @tile test 12028 4 (by kernel_check_true)

theorem rows11776 : Holds test 11776 12032 :=
  (join (join (join (join (join (join tile11776 tile11780) (join tile11784 tile11788)) (join (join tile11792 tile11796) (join tile11800 tile11804))) (join (join (join tile11808 tile11812) (join tile11816 tile11820)) (join (join tile11824 tile11828) (join tile11832 tile11836)))) (join (join (join (join tile11840 tile11844) (join tile11848 tile11852)) (join (join tile11856 tile11860) (join tile11864 tile11868))) (join (join (join tile11872 tile11876) (join tile11880 tile11884)) (join (join tile11888 tile11892) (join tile11896 (join tile11897 tile11898)))))) (join (join (join (join (join tile11899 tile11900) (join tile11904 tile11908)) (join (join tile11912 tile11916) (join tile11920 tile11924))) (join (join (join tile11928 tile11932) (join tile11936 tile11940)) (join (join tile11944 tile11948) (join tile11952 (join tile11956 tile11960))))) (join (join (join (join tile11964 tile11968) (join tile11972 tile11976)) (join (join tile11980 tile11984) (join tile11988 tile11992))) (join (join (join tile11996 tile12000) (join tile12004 tile12008)) (join (join tile12012 tile12016) (join tile12020 (join tile12024 tile12028)))))))

end Levine.RankThreeLowModel
