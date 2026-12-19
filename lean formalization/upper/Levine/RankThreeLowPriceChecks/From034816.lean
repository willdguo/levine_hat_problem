import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile34816 : Holds test 34816 34820 :=
  @tile test 34816 4 (by kernel_check_true)

private theorem tile34820 : Holds test 34820 34824 :=
  @tile test 34820 4 (by kernel_check_true)

private theorem tile34824 : Holds test 34824 34828 :=
  @tile test 34824 4 (by kernel_check_true)

private theorem tile34828 : Holds test 34828 34832 :=
  @tile test 34828 4 (by kernel_check_true)

private theorem tile34832 : Holds test 34832 34836 :=
  @tile test 34832 4 (by kernel_check_true)

private theorem tile34836 : Holds test 34836 34840 :=
  @tile test 34836 4 (by kernel_check_true)

private theorem tile34840 : Holds test 34840 34844 :=
  @tile test 34840 4 (by kernel_check_true)

private theorem tile34844 : Holds test 34844 34848 :=
  @tile test 34844 4 (by kernel_check_true)

private theorem tile34848 : Holds test 34848 34852 :=
  @tile test 34848 4 (by kernel_check_true)

private theorem tile34852 : Holds test 34852 34856 :=
  @tile test 34852 4 (by kernel_check_true)

private theorem tile34856 : Holds test 34856 34860 :=
  @tile test 34856 4 (by kernel_check_true)

private theorem tile34860 : Holds test 34860 34864 :=
  @tile test 34860 4 (by kernel_check_true)

private theorem tile34864 : Holds test 34864 34868 :=
  @tile test 34864 4 (by kernel_check_true)

private theorem tile34868 : Holds test 34868 34872 :=
  @tile test 34868 4 (by kernel_check_true)

private theorem tile34872 : Holds test 34872 34876 :=
  @tile test 34872 4 (by kernel_check_true)

private theorem tile34876 : Holds test 34876 34880 :=
  @tile test 34876 4 (by kernel_check_true)

private theorem tile34880 : Holds test 34880 34884 :=
  @tile test 34880 4 (by kernel_check_true)

private theorem tile34884 : Holds test 34884 34888 :=
  @tile test 34884 4 (by kernel_check_true)

private theorem tile34888 : Holds test 34888 34892 :=
  @tile test 34888 4 (by kernel_check_true)

private theorem tile34892 : Holds test 34892 34896 :=
  @tile test 34892 4 (by kernel_check_true)

private theorem tile34896 : Holds test 34896 34900 :=
  @tile test 34896 4 (by kernel_check_true)

private theorem tile34900 : Holds test 34900 34904 :=
  @tile test 34900 4 (by kernel_check_true)

private theorem tile34904 : Holds test 34904 34908 :=
  @tile test 34904 4 (by kernel_check_true)

private theorem tile34908 : Holds test 34908 34912 :=
  @tile test 34908 4 (by kernel_check_true)

private theorem tile34912 : Holds test 34912 34916 :=
  @tile test 34912 4 (by kernel_check_true)

private theorem tile34916 : Holds test 34916 34920 :=
  @tile test 34916 4 (by kernel_check_true)

private theorem tile34920 : Holds test 34920 34924 :=
  @tile test 34920 4 (by kernel_check_true)

private theorem tile34924 : Holds test 34924 34928 :=
  @tile test 34924 4 (by kernel_check_true)

private theorem tile34928 : Holds test 34928 34932 :=
  @tile test 34928 4 (by kernel_check_true)

private theorem tile34932 : Holds test 34932 34936 :=
  @tile test 34932 4 (by kernel_check_true)

private theorem tile34936 : Holds test 34936 34940 :=
  @tile test 34936 4 (by kernel_check_true)

private theorem tile34940 : Holds test 34940 34944 :=
  @tile test 34940 4 (by kernel_check_true)

private theorem tile34944 : Holds test 34944 34948 :=
  @tile test 34944 4 (by kernel_check_true)

private theorem tile34948 : Holds test 34948 34952 :=
  @tile test 34948 4 (by kernel_check_true)

private theorem tile34952 : Holds test 34952 34956 :=
  @tile test 34952 4 (by kernel_check_true)

private theorem tile34956 : Holds test 34956 34960 :=
  @tile test 34956 4 (by kernel_check_true)

private theorem tile34960 : Holds test 34960 34964 :=
  @tile test 34960 4 (by kernel_check_true)

private theorem tile34964 : Holds test 34964 34968 :=
  @tile test 34964 4 (by kernel_check_true)

private theorem tile34968 : Holds test 34968 34972 :=
  @tile test 34968 4 (by kernel_check_true)

private theorem tile34972 : Holds test 34972 34976 :=
  @tile test 34972 4 (by kernel_check_true)

private theorem tile34976 : Holds test 34976 34980 :=
  @tile test 34976 4 (by kernel_check_true)

private theorem tile34980 : Holds test 34980 34984 :=
  @tile test 34980 4 (by kernel_check_true)

private theorem tile34984 : Holds test 34984 34988 :=
  @tile test 34984 4 (by kernel_check_true)

private theorem tile34988 : Holds test 34988 34992 :=
  @tile test 34988 4 (by kernel_check_true)

private theorem tile34992 : Holds test 34992 34996 :=
  @tile test 34992 4 (by kernel_check_true)

private theorem tile34996 : Holds test 34996 35000 :=
  @tile test 34996 4 (by kernel_check_true)

private theorem tile35000 : Holds test 35000 35004 :=
  @tile test 35000 4 (by kernel_check_true)

private theorem tile35004 : Holds test 35004 35008 :=
  @tile test 35004 4 (by kernel_check_true)

private theorem tile35008 : Holds test 35008 35012 :=
  @tile test 35008 4 (by kernel_check_true)

private theorem tile35012 : Holds test 35012 35016 :=
  @tile test 35012 4 (by kernel_check_true)

private theorem tile35016 : Holds test 35016 35020 :=
  @tile test 35016 4 (by kernel_check_true)

private theorem tile35020 : Holds test 35020 35024 :=
  @tile test 35020 4 (by kernel_check_true)

private theorem tile35024 : Holds test 35024 35028 :=
  @tile test 35024 4 (by kernel_check_true)

private theorem tile35028 : Holds test 35028 35032 :=
  @tile test 35028 4 (by kernel_check_true)

private theorem tile35032 : Holds test 35032 35036 :=
  @tile test 35032 4 (by kernel_check_true)

private theorem tile35036 : Holds test 35036 35040 :=
  @tile test 35036 4 (by kernel_check_true)

private theorem tile35040 : Holds test 35040 35044 :=
  @tile test 35040 4 (by kernel_check_true)

private theorem tile35044 : Holds test 35044 35048 :=
  @tile test 35044 4 (by kernel_check_true)

private theorem tile35048 : Holds test 35048 35052 :=
  @tile test 35048 4 (by kernel_check_true)

private theorem tile35052 : Holds test 35052 35056 :=
  @tile test 35052 4 (by kernel_check_true)

private theorem tile35056 : Holds test 35056 35060 :=
  @tile test 35056 4 (by kernel_check_true)

private theorem tile35060 : Holds test 35060 35064 :=
  @tile test 35060 4 (by kernel_check_true)

private theorem tile35064 : Holds test 35064 35068 :=
  @tile test 35064 4 (by kernel_check_true)

private theorem tile35068 : Holds test 35068 35072 :=
  @tile test 35068 4 (by kernel_check_true)

theorem rows34816 : Holds test 34816 35072 :=
  (join (join (join (join (join (join tile34816 tile34820) (join tile34824 tile34828)) (join (join tile34832 tile34836) (join tile34840 tile34844))) (join (join (join tile34848 tile34852) (join tile34856 tile34860)) (join (join tile34864 tile34868) (join tile34872 tile34876)))) (join (join (join (join tile34880 tile34884) (join tile34888 tile34892)) (join (join tile34896 tile34900) (join tile34904 tile34908))) (join (join (join tile34912 tile34916) (join tile34920 tile34924)) (join (join tile34928 tile34932) (join tile34936 tile34940))))) (join (join (join (join (join tile34944 tile34948) (join tile34952 tile34956)) (join (join tile34960 tile34964) (join tile34968 tile34972))) (join (join (join tile34976 tile34980) (join tile34984 tile34988)) (join (join tile34992 tile34996) (join tile35000 tile35004)))) (join (join (join (join tile35008 tile35012) (join tile35016 tile35020)) (join (join tile35024 tile35028) (join tile35032 tile35036))) (join (join (join tile35040 tile35044) (join tile35048 tile35052)) (join (join tile35056 tile35060) (join tile35064 tile35068))))))

end Levine.RankThreeLowModel
