import Levine.RankThreeLowModel
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile3840 : Holds test 3840 3844 :=
  @tile test 3840 4 (by kernel_check_true)

private theorem tile3844 : Holds test 3844 3848 :=
  @tile test 3844 4 (by kernel_check_true)

private theorem tile3848 : Holds test 3848 3852 :=
  @tile test 3848 4 (by kernel_check_true)

private theorem tile3852 : Holds test 3852 3856 :=
  @tile test 3852 4 (by kernel_check_true)

private theorem tile3856 : Holds test 3856 3860 :=
  @tile test 3856 4 (by kernel_check_true)

private theorem tile3860 : Holds test 3860 3864 :=
  @tile test 3860 4 (by kernel_check_true)

private theorem tile3864 : Holds test 3864 3868 :=
  @tile test 3864 4 (by kernel_check_true)

private theorem tile3868 : Holds test 3868 3872 :=
  @tile test 3868 4 (by kernel_check_true)

private theorem tile3872 : Holds test 3872 3876 :=
  @tile test 3872 4 (by kernel_check_true)

private theorem tile3876 : Holds test 3876 3880 :=
  @tile test 3876 4 (by kernel_check_true)

private theorem tile3880 : Holds test 3880 3884 :=
  @tile test 3880 4 (by kernel_check_true)

private theorem tile3884 : Holds test 3884 3888 :=
  @tile test 3884 4 (by kernel_check_true)

private theorem tile3888 : Holds test 3888 3892 :=
  @tile test 3888 4 (by kernel_check_true)

private theorem tile3892 : Holds test 3892 3896 :=
  @tile test 3892 4 (by kernel_check_true)

private theorem tile3896 : Holds test 3896 3900 :=
  @tile test 3896 4 (by kernel_check_true)

private theorem tile3900 : Holds test 3900 3904 :=
  @tile test 3900 4 (by kernel_check_true)

private theorem tile3904 : Holds test 3904 3908 :=
  @tile test 3904 4 (by kernel_check_true)

private theorem tile3908 : Holds test 3908 3912 :=
  @tile test 3908 4 (by kernel_check_true)

private theorem tile3912 : Holds test 3912 3916 :=
  @tile test 3912 4 (by kernel_check_true)

private theorem tile3916 : Holds test 3916 3920 :=
  @tile test 3916 4 (by kernel_check_true)

private theorem tile3920 : Holds test 3920 3924 :=
  @tile test 3920 4 (by kernel_check_true)

private theorem tile3924 : Holds test 3924 3928 :=
  @tile test 3924 4 (by kernel_check_true)

private theorem tile3928 : Holds test 3928 3932 :=
  @tile test 3928 4 (by kernel_check_true)

private theorem tile3932 : Holds test 3932 3936 :=
  @tile test 3932 4 (by kernel_check_true)

private theorem tile3936 : Holds test 3936 3940 :=
  @tile test 3936 4 (by kernel_check_true)

private theorem tile3940 : Holds test 3940 3944 :=
  @tile test 3940 4 (by kernel_check_true)

private theorem tile3944 : Holds test 3944 3948 :=
  @tile test 3944 4 (by kernel_check_true)

private theorem tile3948 : Holds test 3948 3952 :=
  @tile test 3948 4 (by kernel_check_true)

private theorem tile3952 : Holds test 3952 3956 :=
  @tile test 3952 4 (by kernel_check_true)

private theorem tile3956 : Holds test 3956 3960 :=
  @tile test 3956 4 (by kernel_check_true)

private theorem tile3960 : Holds test 3960 3964 :=
  @tile test 3960 4 (by kernel_check_true)

private theorem tile3964 : Holds test 3964 3968 :=
  @tile test 3964 4 (by kernel_check_true)

private theorem tile3968 : Holds test 3968 3972 :=
  @tile test 3968 4 (by kernel_check_true)

private theorem tile3972 : Holds test 3972 3976 :=
  @tile test 3972 4 (by kernel_check_true)

private theorem tile3976 : Holds test 3976 3980 :=
  @tile test 3976 4 (by kernel_check_true)

private theorem tile3980 : Holds test 3980 3984 :=
  @tile test 3980 4 (by kernel_check_true)

private theorem tile3984 : Holds test 3984 3988 :=
  @tile test 3984 4 (by kernel_check_true)

private theorem tile3988 : Holds test 3988 3992 :=
  @tile test 3988 4 (by kernel_check_true)

private theorem tile3992 : Holds test 3992 3996 :=
  @tile test 3992 4 (by kernel_check_true)

private theorem tile3996 : Holds test 3996 4000 :=
  @tile test 3996 4 (by kernel_check_true)

private theorem tile4000 : Holds test 4000 4004 :=
  @tile test 4000 4 (by kernel_check_true)

private theorem tile4004 : Holds test 4004 4008 :=
  @tile test 4004 4 (by kernel_check_true)

private theorem tile4008 : Holds test 4008 4012 :=
  @tile test 4008 4 (by kernel_check_true)

private theorem tile4012 : Holds test 4012 4016 :=
  @tile test 4012 4 (by kernel_check_true)

private theorem tile4016 : Holds test 4016 4020 :=
  @tile test 4016 4 (by kernel_check_true)

private theorem tile4020 : Holds test 4020 4024 :=
  @tile test 4020 4 (by kernel_check_true)

private theorem tile4024 : Holds test 4024 4028 :=
  @tile test 4024 4 (by kernel_check_true)

private theorem tile4028 : Holds test 4028 4032 :=
  @tile test 4028 4 (by kernel_check_true)

private theorem tile4032 : Holds test 4032 4036 :=
  @tile test 4032 4 (by kernel_check_true)

private theorem tile4036 : Holds test 4036 4040 :=
  @tile test 4036 4 (by kernel_check_true)

private theorem tile4040 : Holds test 4040 4044 :=
  @tile test 4040 4 (by kernel_check_true)

private theorem tile4044 : Holds test 4044 4048 :=
  @tile test 4044 4 (by kernel_check_true)

private theorem tile4048 : Holds test 4048 4052 :=
  @tile test 4048 4 (by kernel_check_true)

private theorem tile4052 : Holds test 4052 4056 :=
  @tile test 4052 4 (by kernel_check_true)

private theorem tile4056 : Holds test 4056 4060 :=
  @tile test 4056 4 (by kernel_check_true)

private theorem tile4060 : Holds test 4060 4064 :=
  @tile test 4060 4 (by kernel_check_true)

private theorem tile4064 : Holds test 4064 4068 :=
  @tile test 4064 4 (by kernel_check_true)

private theorem tile4068 : Holds test 4068 4072 :=
  @tile test 4068 4 (by kernel_check_true)

private theorem tile4072 : Holds test 4072 4076 :=
  @tile test 4072 4 (by kernel_check_true)

private theorem tile4076 : Holds test 4076 4080 :=
  @tile test 4076 4 (by kernel_check_true)

private theorem tile4080 : Holds test 4080 4084 :=
  @tile test 4080 4 (by kernel_check_true)

private theorem tile4084 : Holds test 4084 4088 :=
  @tile test 4084 4 (by kernel_check_true)

private theorem tile4088 : Holds test 4088 4092 :=
  @tile test 4088 4 (by kernel_check_true)

private theorem tile4092 : Holds test 4092 4096 :=
  @tile test 4092 4 (by kernel_check_true)

theorem rows3840 : Holds test 3840 4096 :=
  (join (join (join (join (join (join tile3840 tile3844) (join tile3848 tile3852)) (join (join tile3856 tile3860) (join tile3864 tile3868))) (join (join (join tile3872 tile3876) (join tile3880 tile3884)) (join (join tile3888 tile3892) (join tile3896 tile3900)))) (join (join (join (join tile3904 tile3908) (join tile3912 tile3916)) (join (join tile3920 tile3924) (join tile3928 tile3932))) (join (join (join tile3936 tile3940) (join tile3944 tile3948)) (join (join tile3952 tile3956) (join tile3960 tile3964))))) (join (join (join (join (join tile3968 tile3972) (join tile3976 tile3980)) (join (join tile3984 tile3988) (join tile3992 tile3996))) (join (join (join tile4000 tile4004) (join tile4008 tile4012)) (join (join tile4016 tile4020) (join tile4024 tile4028)))) (join (join (join (join tile4032 tile4036) (join tile4040 tile4044)) (join (join tile4048 tile4052) (join tile4056 tile4060))) (join (join (join tile4064 tile4068) (join tile4072 tile4076)) (join (join tile4080 tile4084) (join tile4088 tile4092))))))

end Levine.RankThreeLowModel
