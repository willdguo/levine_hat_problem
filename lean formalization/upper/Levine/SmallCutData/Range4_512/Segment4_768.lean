import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_768 : Holds (test 4) 768 780 := @tile (test 4) 768 12 (by kernel_check_true)
private theorem p4_780 : Holds (test 4) 780 792 := @tile (test 4) 780 12 (by kernel_check_true)
private theorem p4_792 : Holds (test 4) 792 804 := @tile (test 4) 792 12 (by kernel_check_true)
private theorem p4_804 : Holds (test 4) 804 816 := @tile (test 4) 804 12 (by kernel_check_true)
private theorem p4_816 : Holds (test 4) 816 828 := @tile (test 4) 816 12 (by kernel_check_true)
private theorem p4_828 : Holds (test 4) 828 840 := @tile (test 4) 828 12 (by kernel_check_true)
private theorem p4_840 : Holds (test 4) 840 852 := @tile (test 4) 840 12 (by kernel_check_true)
private theorem p4_852 : Holds (test 4) 852 864 := @tile (test 4) 852 12 (by kernel_check_true)
private theorem p4_864 : Holds (test 4) 864 876 := @tile (test 4) 864 12 (by kernel_check_true)
private theorem p4_876 : Holds (test 4) 876 888 := @tile (test 4) 876 12 (by kernel_check_true)
private theorem p4_888 : Holds (test 4) 888 900 := @tile (test 4) 888 12 (by kernel_check_true)
private theorem p4_900 : Holds (test 4) 900 912 := @tile (test 4) 900 12 (by kernel_check_true)
private theorem p4_912 : Holds (test 4) 912 924 := @tile (test 4) 912 12 (by kernel_check_true)
private theorem p4_924 : Holds (test 4) 924 936 := @tile (test 4) 924 12 (by kernel_check_true)
private theorem p4_936 : Holds (test 4) 936 948 := @tile (test 4) 936 12 (by kernel_check_true)
private theorem p4_948 : Holds (test 4) 948 960 := @tile (test 4) 948 12 (by kernel_check_true)
private theorem p4_960 : Holds (test 4) 960 972 := @tile (test 4) 960 12 (by kernel_check_true)
private theorem p4_972 : Holds (test 4) 972 984 := @tile (test 4) 972 12 (by kernel_check_true)
private theorem p4_984 : Holds (test 4) 984 996 := @tile (test 4) 984 12 (by kernel_check_true)
private theorem p4_996 : Holds (test 4) 996 1008 := @tile (test 4) 996 12 (by kernel_check_true)
private theorem p4_1008 : Holds (test 4) 1008 1020 := @tile (test 4) 1008 12 (by kernel_check_true)
private theorem p4_1020 : Holds (test 4) 1020 1024 := @tile (test 4) 1020 4 (by kernel_check_true)

theorem segment4_768 : Holds (test 4) 768 1024 := (join (join (join (join p4_768 p4_780) (join p4_792 (join p4_804 p4_816))) (join (join p4_828 (join p4_840 p4_852)) (join p4_864 (join p4_876 p4_888)))) (join (join (join p4_900 p4_912) (join p4_924 (join p4_936 p4_948))) (join (join p4_960 (join p4_972 p4_984)) (join p4_996 (join p4_1008 p4_1020)))))

end Levine.SmallCutTests
