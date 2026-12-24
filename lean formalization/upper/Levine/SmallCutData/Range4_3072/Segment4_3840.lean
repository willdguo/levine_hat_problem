import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_3840 : Holds (test 4) 3840 3852 := @tile (test 4) 3840 12 (by kernel_check_true)
private theorem p4_3852 : Holds (test 4) 3852 3864 := @tile (test 4) 3852 12 (by kernel_check_true)
private theorem p4_3864 : Holds (test 4) 3864 3876 := @tile (test 4) 3864 12 (by kernel_check_true)
private theorem p4_3876 : Holds (test 4) 3876 3888 := @tile (test 4) 3876 12 (by kernel_check_true)
private theorem p4_3888 : Holds (test 4) 3888 3900 := @tile (test 4) 3888 12 (by kernel_check_true)
private theorem p4_3900 : Holds (test 4) 3900 3912 := @tile (test 4) 3900 12 (by kernel_check_true)
private theorem p4_3912 : Holds (test 4) 3912 3924 := @tile (test 4) 3912 12 (by kernel_check_true)
private theorem p4_3924 : Holds (test 4) 3924 3936 := @tile (test 4) 3924 12 (by kernel_check_true)
private theorem p4_3936 : Holds (test 4) 3936 3948 := @tile (test 4) 3936 12 (by kernel_check_true)
private theorem p4_3948 : Holds (test 4) 3948 3960 := @tile (test 4) 3948 12 (by kernel_check_true)
private theorem p4_3960 : Holds (test 4) 3960 3972 := @tile (test 4) 3960 12 (by kernel_check_true)
private theorem p4_3972 : Holds (test 4) 3972 3984 := @tile (test 4) 3972 12 (by kernel_check_true)
private theorem p4_3984 : Holds (test 4) 3984 3996 := @tile (test 4) 3984 12 (by kernel_check_true)
private theorem p4_3996 : Holds (test 4) 3996 4008 := @tile (test 4) 3996 12 (by kernel_check_true)
private theorem p4_4008 : Holds (test 4) 4008 4020 := @tile (test 4) 4008 12 (by kernel_check_true)
private theorem p4_4020 : Holds (test 4) 4020 4032 := @tile (test 4) 4020 12 (by kernel_check_true)
private theorem p4_4032 : Holds (test 4) 4032 4044 := @tile (test 4) 4032 12 (by kernel_check_true)
private theorem p4_4044 : Holds (test 4) 4044 4056 := @tile (test 4) 4044 12 (by kernel_check_true)
private theorem p4_4056 : Holds (test 4) 4056 4068 := @tile (test 4) 4056 12 (by kernel_check_true)
private theorem p4_4068 : Holds (test 4) 4068 4080 := @tile (test 4) 4068 12 (by kernel_check_true)
private theorem p4_4080 : Holds (test 4) 4080 4092 := @tile (test 4) 4080 12 (by kernel_check_true)
private theorem p4_4092 : Holds (test 4) 4092 4096 := @tile (test 4) 4092 4 (by kernel_check_true)

theorem segment4_3840 : Holds (test 4) 3840 4096 := (join (join (join (join p4_3840 p4_3852) (join p4_3864 (join p4_3876 p4_3888))) (join (join p4_3900 (join p4_3912 p4_3924)) (join p4_3936 (join p4_3948 p4_3960)))) (join (join (join p4_3972 p4_3984) (join p4_3996 (join p4_4008 p4_4020))) (join (join p4_4032 (join p4_4044 p4_4056)) (join p4_4068 (join p4_4080 p4_4092)))))

end Levine.SmallCutTests
