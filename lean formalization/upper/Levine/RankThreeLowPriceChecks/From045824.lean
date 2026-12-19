import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile45824 : Holds test 45824 45828 :=
  @tile test 45824 4 (by kernel_check_true)

private theorem tile45828 : Holds test 45828 45832 :=
  @tile test 45828 4 (by kernel_check_true)

private theorem tile45832 : Holds test 45832 45836 :=
  @tile test 45832 4 (by kernel_check_true)

private theorem tile45836 : Holds test 45836 45840 :=
  @tile test 45836 4 (by kernel_check_true)

private theorem tile45840 : Holds test 45840 45844 :=
  @tile test 45840 4 (by kernel_check_true)

private theorem tile45844 : Holds test 45844 45848 :=
  @tile test 45844 4 (by kernel_check_true)

private theorem tile45848 : Holds test 45848 45852 :=
  @tile test 45848 4 (by kernel_check_true)

private theorem tile45852 : Holds test 45852 45856 :=
  @tile test 45852 4 (by kernel_check_true)

private theorem tile45856 : Holds test 45856 45860 :=
  @tile test 45856 4 (by kernel_check_true)

private theorem tile45860 : Holds test 45860 45864 :=
  @tile test 45860 4 (by kernel_check_true)

private theorem tile45864 : Holds test 45864 45868 :=
  @tile test 45864 4 (by kernel_check_true)

private theorem tile45868 : Holds test 45868 45872 :=
  @tile test 45868 4 (by kernel_check_true)

private theorem tile45872 : Holds test 45872 45876 :=
  @tile test 45872 4 (by kernel_check_true)

private theorem tile45876 : Holds test 45876 45880 :=
  @tile test 45876 4 (by kernel_check_true)

private theorem tile45880 : Holds test 45880 45884 :=
  @tile test 45880 4 (by kernel_check_true)

private theorem tile45884 : Holds test 45884 45888 :=
  @tile test 45884 4 (by kernel_check_true)

private theorem tile45888 : Holds test 45888 45892 :=
  @tile test 45888 4 (by kernel_check_true)

private theorem tile45892 : Holds test 45892 45896 :=
  @tile test 45892 4 (by kernel_check_true)

private theorem tile45896 : Holds test 45896 45900 :=
  @tile test 45896 4 (by kernel_check_true)

private theorem tile45900 : Holds test 45900 45904 :=
  @tile test 45900 4 (by kernel_check_true)

private theorem tile45904 : Holds test 45904 45908 :=
  @tile test 45904 4 (by kernel_check_true)

private theorem tile45908 : Holds test 45908 45912 :=
  @tile test 45908 4 (by kernel_check_true)

private theorem tile45912 : Holds test 45912 45916 :=
  @tile test 45912 4 (by kernel_check_true)

private theorem tile45916 : Holds test 45916 45920 :=
  @tile test 45916 4 (by kernel_check_true)

private theorem tile45920 : Holds test 45920 45924 :=
  @tile test 45920 4 (by kernel_check_true)

private theorem tile45924 : Holds test 45924 45928 :=
  @tile test 45924 4 (by kernel_check_true)

private theorem tile45928 : Holds test 45928 45932 :=
  @tile test 45928 4 (by kernel_check_true)

private theorem tile45932 : Holds test 45932 45936 :=
  @tile test 45932 4 (by kernel_check_true)

private theorem tile45936 : Holds test 45936 45940 :=
  @tile test 45936 4 (by kernel_check_true)

private theorem tile45940 : Holds test 45940 45944 :=
  @tile test 45940 4 (by kernel_check_true)

private theorem tile45944 : Holds test 45944 45948 :=
  @tile test 45944 4 (by kernel_check_true)

private theorem tile45948 : Holds test 45948 45952 :=
  @tile test 45948 4 (by kernel_check_true)

private theorem tile45952 : Holds test 45952 45956 :=
  @tile test 45952 4 (by kernel_check_true)

private theorem tile45956 : Holds test 45956 45960 :=
  @tile test 45956 4 (by kernel_check_true)

private theorem tile45960 : Holds test 45960 45964 :=
  @tile test 45960 4 (by kernel_check_true)

private theorem tile45964 : Holds test 45964 45968 :=
  @tile test 45964 4 (by kernel_check_true)

private theorem tile45968 : Holds test 45968 45972 :=
  @tile test 45968 4 (by kernel_check_true)

private theorem tile45972 : Holds test 45972 45976 :=
  @tile test 45972 4 (by kernel_check_true)

private theorem tile45976 : Holds test 45976 45980 :=
  @tile test 45976 4 (by kernel_check_true)

private theorem tile45980 : Holds test 45980 45984 :=
  @tile test 45980 4 (by kernel_check_true)

private theorem tile45984 : Holds test 45984 45988 :=
  @tile test 45984 4 (by kernel_check_true)

private theorem tile45988 : Holds test 45988 45992 :=
  @tile test 45988 4 (by kernel_check_true)

private theorem tile45992 : Holds test 45992 45996 :=
  @tile test 45992 4 (by kernel_check_true)

private theorem tile45996 : Holds test 45996 46000 :=
  @tile test 45996 4 (by kernel_check_true)

private theorem tile46000 : Holds test 46000 46004 :=
  @tile test 46000 4 (by kernel_check_true)

private theorem tile46004 : Holds test 46004 46008 :=
  @tile test 46004 4 (by kernel_check_true)

private theorem tile46008 : Holds test 46008 46012 :=
  @tile test 46008 4 (by kernel_check_true)

private theorem tile46012 : Holds test 46012 46016 :=
  @tile test 46012 4 (by kernel_check_true)

private theorem tile46016 : Holds test 46016 46020 :=
  @tile test 46016 4 (by kernel_check_true)

private theorem tile46020 : Holds test 46020 46024 :=
  @tile test 46020 4 (by kernel_check_true)

private theorem tile46024 : Holds test 46024 46028 :=
  @tile test 46024 4 (by kernel_check_true)

private theorem tile46028 : Holds test 46028 46032 :=
  @tile test 46028 4 (by kernel_check_true)

private theorem tile46032 : Holds test 46032 46036 :=
  @tile test 46032 4 (by kernel_check_true)

private theorem tile46036 : Holds test 46036 46040 :=
  @tile test 46036 4 (by kernel_check_true)

private theorem tile46040 : Holds test 46040 46044 :=
  @tile test 46040 4 (by kernel_check_true)

private theorem tile46044 : Holds test 46044 46048 :=
  @tile test 46044 4 (by kernel_check_true)

private theorem tile46048 : Holds test 46048 46052 :=
  @tile test 46048 4 (by kernel_check_true)

private theorem tile46052 : Holds test 46052 46056 :=
  @tile test 46052 4 (by kernel_check_true)

private theorem tile46056 : Holds test 46056 46060 :=
  @tile test 46056 4 (by kernel_check_true)

private theorem tile46060 : Holds test 46060 46064 :=
  @tile test 46060 4 (by kernel_check_true)

private theorem tile46064 : Holds test 46064 46068 :=
  @tile test 46064 4 (by kernel_check_true)

private theorem tile46068 : Holds test 46068 46072 :=
  @tile test 46068 4 (by kernel_check_true)

private theorem tile46072 : Holds test 46072 46076 :=
  @tile test 46072 4 (by kernel_check_true)

private theorem tile46076 : Holds test 46076 46080 :=
  @tile test 46076 4 (by kernel_check_true)

theorem rows45824 : Holds test 45824 46080 :=
  (join (join (join (join (join (join tile45824 tile45828) (join tile45832 tile45836)) (join (join tile45840 tile45844) (join tile45848 tile45852))) (join (join (join tile45856 tile45860) (join tile45864 tile45868)) (join (join tile45872 tile45876) (join tile45880 tile45884)))) (join (join (join (join tile45888 tile45892) (join tile45896 tile45900)) (join (join tile45904 tile45908) (join tile45912 tile45916))) (join (join (join tile45920 tile45924) (join tile45928 tile45932)) (join (join tile45936 tile45940) (join tile45944 tile45948))))) (join (join (join (join (join tile45952 tile45956) (join tile45960 tile45964)) (join (join tile45968 tile45972) (join tile45976 tile45980))) (join (join (join tile45984 tile45988) (join tile45992 tile45996)) (join (join tile46000 tile46004) (join tile46008 tile46012)))) (join (join (join (join tile46016 tile46020) (join tile46024 tile46028)) (join (join tile46032 tile46036) (join tile46040 tile46044))) (join (join (join tile46048 tile46052) (join tile46056 tile46060)) (join (join tile46064 tile46068) (join tile46072 tile46076))))))

end Levine.RankThreeLowModel
