import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile768 : Holds test 768 772 :=
  @tile test 768 4 (by kernel_check_true)

private theorem tile772 : Holds test 772 776 :=
  @tile test 772 4 (by kernel_check_true)

private theorem tile776 : Holds test 776 780 :=
  @tile test 776 4 (by kernel_check_true)

private theorem tile780 : Holds test 780 784 :=
  @tile test 780 4 (by kernel_check_true)

private theorem tile784 : Holds test 784 788 :=
  @tile test 784 4 (by kernel_check_true)

private theorem tile788 : Holds test 788 792 :=
  @tile test 788 4 (by kernel_check_true)

private theorem tile792 : Holds test 792 796 :=
  @tile test 792 4 (by kernel_check_true)

private theorem tile796 : Holds test 796 800 :=
  @tile test 796 4 (by kernel_check_true)

private theorem tile800 : Holds test 800 804 :=
  @tile test 800 4 (by kernel_check_true)

private theorem tile804 : Holds test 804 808 :=
  @tile test 804 4 (by kernel_check_true)

private theorem tile808 : Holds test 808 812 :=
  @tile test 808 4 (by kernel_check_true)

private theorem tile812 : Holds test 812 816 :=
  @tile test 812 4 (by kernel_check_true)

private theorem tile816 : Holds test 816 817 :=
  @tile test 816 1 (by kernel_check_true)

private theorem tile817 : Holds test 817 818 :=
  @tile test 817 1 (by kernel_check_true)

private theorem tile818 : Holds test 818 819 :=
  @tile test 818 1 (by kernel_check_true)

private theorem tile819 : Holds test 819 820 :=
  @tile test 819 1 (by kernel_check_true)

private theorem tile820 : Holds test 820 821 :=
  @tile test 820 1 (by kernel_check_true)

private theorem tile821 : Holds test 821 822 :=
  @tile test 821 1 (by kernel_check_true)

private theorem tile822 : Holds test 822 823 :=
  @tile test 822 1 (by kernel_check_true)

private theorem tile823 : Holds test 823 824 :=
  @tile test 823 1 (by kernel_check_true)

private theorem tile824 : Holds test 824 825 :=
  @tile test 824 1 (by kernel_check_true)

private theorem tile825 : Holds test 825 826 :=
  @tile test 825 1 (by kernel_check_true)

private theorem tile826 : Holds test 826 827 :=
  @tile test 826 1 (by kernel_check_true)

private theorem tile827 : Holds test 827 828 :=
  @tile test 827 1 (by kernel_check_true)

private theorem tile828 : Holds test 828 832 :=
  @tile test 828 4 (by kernel_check_true)

private theorem tile832 : Holds test 832 836 :=
  @tile test 832 4 (by kernel_check_true)

private theorem tile836 : Holds test 836 840 :=
  @tile test 836 4 (by kernel_check_true)

private theorem tile840 : Holds test 840 844 :=
  @tile test 840 4 (by kernel_check_true)

private theorem tile844 : Holds test 844 848 :=
  @tile test 844 4 (by kernel_check_true)

private theorem tile848 : Holds test 848 852 :=
  @tile test 848 4 (by kernel_check_true)

private theorem tile852 : Holds test 852 856 :=
  @tile test 852 4 (by kernel_check_true)

private theorem tile856 : Holds test 856 857 :=
  @tile test 856 1 (by kernel_check_true)

private theorem tile857 : Holds test 857 858 :=
  @tile test 857 1 (by kernel_check_true)

private theorem tile858 : Holds test 858 859 :=
  @tile test 858 1 (by kernel_check_true)

private theorem tile859 : Holds test 859 860 :=
  @tile test 859 1 (by kernel_check_true)

private theorem tile860 : Holds test 860 864 :=
  @tile test 860 4 (by kernel_check_true)

private theorem tile864 : Holds test 864 868 :=
  @tile test 864 4 (by kernel_check_true)

private theorem tile868 : Holds test 868 872 :=
  @tile test 868 4 (by kernel_check_true)

private theorem tile872 : Holds test 872 876 :=
  @tile test 872 4 (by kernel_check_true)

private theorem tile876 : Holds test 876 877 :=
  @tile test 876 1 (by kernel_check_true)

private theorem tile877 : Holds test 877 878 :=
  @tile test 877 1 (by kernel_check_true)

private theorem tile878 : Holds test 878 879 :=
  @tile test 878 1 (by kernel_check_true)

private theorem tile879 : Holds test 879 880 :=
  @tile test 879 1 (by kernel_check_true)

private theorem tile880 : Holds test 880 884 :=
  @tile test 880 4 (by kernel_check_true)

private theorem tile884 : Holds test 884 888 :=
  @tile test 884 4 (by kernel_check_true)

private theorem tile888 : Holds test 888 892 :=
  @tile test 888 4 (by kernel_check_true)

private theorem tile892 : Holds test 892 896 :=
  @tile test 892 4 (by kernel_check_true)

private theorem tile896 : Holds test 896 900 :=
  @tile test 896 4 (by kernel_check_true)

private theorem tile900 : Holds test 900 904 :=
  @tile test 900 4 (by kernel_check_true)

private theorem tile904 : Holds test 904 908 :=
  @tile test 904 4 (by kernel_check_true)

private theorem tile908 : Holds test 908 912 :=
  @tile test 908 4 (by kernel_check_true)

private theorem tile912 : Holds test 912 916 :=
  @tile test 912 4 (by kernel_check_true)

private theorem tile916 : Holds test 916 920 :=
  @tile test 916 4 (by kernel_check_true)

private theorem tile920 : Holds test 920 924 :=
  @tile test 920 4 (by kernel_check_true)

private theorem tile924 : Holds test 924 928 :=
  @tile test 924 4 (by kernel_check_true)

private theorem tile928 : Holds test 928 932 :=
  @tile test 928 4 (by kernel_check_true)

private theorem tile932 : Holds test 932 936 :=
  @tile test 932 4 (by kernel_check_true)

private theorem tile936 : Holds test 936 940 :=
  @tile test 936 4 (by kernel_check_true)

private theorem tile940 : Holds test 940 944 :=
  @tile test 940 4 (by kernel_check_true)

private theorem tile944 : Holds test 944 948 :=
  @tile test 944 4 (by kernel_check_true)

private theorem tile948 : Holds test 948 952 :=
  @tile test 948 4 (by kernel_check_true)

private theorem tile952 : Holds test 952 956 :=
  @tile test 952 4 (by kernel_check_true)

private theorem tile956 : Holds test 956 960 :=
  @tile test 956 4 (by kernel_check_true)

private theorem tile960 : Holds test 960 964 :=
  @tile test 960 4 (by kernel_check_true)

private theorem tile964 : Holds test 964 968 :=
  @tile test 964 4 (by kernel_check_true)

private theorem tile968 : Holds test 968 972 :=
  @tile test 968 4 (by kernel_check_true)

private theorem tile972 : Holds test 972 976 :=
  @tile test 972 4 (by kernel_check_true)

private theorem tile976 : Holds test 976 980 :=
  @tile test 976 4 (by kernel_check_true)

private theorem tile980 : Holds test 980 984 :=
  @tile test 980 4 (by kernel_check_true)

private theorem tile984 : Holds test 984 988 :=
  @tile test 984 4 (by kernel_check_true)

private theorem tile988 : Holds test 988 992 :=
  @tile test 988 4 (by kernel_check_true)

private theorem tile992 : Holds test 992 996 :=
  @tile test 992 4 (by kernel_check_true)

private theorem tile996 : Holds test 996 1000 :=
  @tile test 996 4 (by kernel_check_true)

private theorem tile1000 : Holds test 1000 1004 :=
  @tile test 1000 4 (by kernel_check_true)

private theorem tile1004 : Holds test 1004 1008 :=
  @tile test 1004 4 (by kernel_check_true)

private theorem tile1008 : Holds test 1008 1012 :=
  @tile test 1008 4 (by kernel_check_true)

private theorem tile1012 : Holds test 1012 1016 :=
  @tile test 1012 4 (by kernel_check_true)

private theorem tile1016 : Holds test 1016 1020 :=
  @tile test 1016 4 (by kernel_check_true)

private theorem tile1020 : Holds test 1020 1024 :=
  @tile test 1020 4 (by kernel_check_true)

theorem rows768 : Holds test 768 1024 :=
  (join (join (join (join (join (join tile768 tile772) (join tile776 tile780)) (join (join tile784 tile788) (join tile792 (join tile796 tile800)))) (join (join (join tile804 tile808) (join tile812 (join tile816 tile817))) (join (join tile818 tile819) (join tile820 (join tile821 tile822))))) (join (join (join (join tile823 tile824) (join tile825 (join tile826 tile827))) (join (join tile828 tile832) (join tile836 (join tile840 tile844)))) (join (join (join tile848 tile852) (join tile856 (join tile857 tile858))) (join (join tile859 tile860) (join tile864 (join tile868 tile872)))))) (join (join (join (join (join tile876 tile877) (join tile878 (join tile879 tile880))) (join (join tile884 tile888) (join tile892 (join tile896 tile900)))) (join (join (join tile904 tile908) (join tile912 (join tile916 tile920))) (join (join tile924 tile928) (join tile932 (join tile936 tile940))))) (join (join (join (join tile944 tile948) (join tile952 (join tile956 tile960))) (join (join tile964 tile968) (join tile972 (join tile976 tile980)))) (join (join (join tile984 tile988) (join tile992 (join tile996 tile1000))) (join (join tile1004 tile1008) (join tile1012 (join tile1016 tile1020)))))))

end Levine.RankThreeLowModel
