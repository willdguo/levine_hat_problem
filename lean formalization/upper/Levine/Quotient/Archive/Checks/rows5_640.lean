import Levine.Quotient.CensusBoolean
import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows5_640 : Holds (rowTest 5) 640 648 := @tile (rowTest 5) 640 8 (by kernel_check_true)

private theorem tile_rows5_648 : Holds (rowTest 5) 648 656 := @tile (rowTest 5) 648 8 (by kernel_check_true)

private theorem tile_rows5_656 : Holds (rowTest 5) 656 664 := @tile (rowTest 5) 656 8 (by kernel_check_true)

private theorem tile_rows5_664 : Holds (rowTest 5) 664 672 := @tile (rowTest 5) 664 8 (by kernel_check_true)

private theorem tile_rows5_672 : Holds (rowTest 5) 672 680 := @tile (rowTest 5) 672 8 (by kernel_check_true)

private theorem tile_rows5_680 : Holds (rowTest 5) 680 688 := @tile (rowTest 5) 680 8 (by kernel_check_true)

private theorem tile_rows5_688 : Holds (rowTest 5) 688 696 := @tile (rowTest 5) 688 8 (by kernel_check_true)

private theorem tile_rows5_696 : Holds (rowTest 5) 696 704 := @tile (rowTest 5) 696 8 (by kernel_check_true)

private theorem tile_rows5_704 : Holds (rowTest 5) 704 712 := @tile (rowTest 5) 704 8 (by kernel_check_true)

private theorem tile_rows5_712 : Holds (rowTest 5) 712 720 := @tile (rowTest 5) 712 8 (by kernel_check_true)

private theorem tile_rows5_720 : Holds (rowTest 5) 720 728 := @tile (rowTest 5) 720 8 (by kernel_check_true)

private theorem tile_rows5_728 : Holds (rowTest 5) 728 736 := @tile (rowTest 5) 728 8 (by kernel_check_true)

private theorem tile_rows5_736 : Holds (rowTest 5) 736 744 := @tile (rowTest 5) 736 8 (by kernel_check_true)

private theorem tile_rows5_744 : Holds (rowTest 5) 744 752 := @tile (rowTest 5) 744 8 (by kernel_check_true)

private theorem tile_rows5_752 : Holds (rowTest 5) 752 760 := @tile (rowTest 5) 752 8 (by kernel_check_true)

private theorem tile_rows5_760 : Holds (rowTest 5) 760 768 := @tile (rowTest 5) 760 8 (by kernel_check_true)

private theorem tile_rows5_768 : Holds (rowTest 5) 768 776 := @tile (rowTest 5) 768 8 (by kernel_check_true)

private theorem tile_rows5_776 : Holds (rowTest 5) 776 784 := @tile (rowTest 5) 776 8 (by kernel_check_true)

private theorem tile_rows5_784 : Holds (rowTest 5) 784 792 := @tile (rowTest 5) 784 8 (by kernel_check_true)

private theorem tile_rows5_792 : Holds (rowTest 5) 792 800 := @tile (rowTest 5) 792 8 (by kernel_check_true)

private theorem tile_rows5_800 : Holds (rowTest 5) 800 808 := @tile (rowTest 5) 800 8 (by kernel_check_true)

private theorem tile_rows5_808 : Holds (rowTest 5) 808 816 := @tile (rowTest 5) 808 8 (by kernel_check_true)

private theorem tile_rows5_816 : Holds (rowTest 5) 816 824 := @tile (rowTest 5) 816 8 (by kernel_check_true)

private theorem tile_rows5_824 : Holds (rowTest 5) 824 832 := @tile (rowTest 5) 824 8 (by kernel_check_true)

private theorem tile_rows5_832 : Holds (rowTest 5) 832 840 := @tile (rowTest 5) 832 8 (by kernel_check_true)

private theorem tile_rows5_840 : Holds (rowTest 5) 840 848 := @tile (rowTest 5) 840 8 (by kernel_check_true)

private theorem tile_rows5_848 : Holds (rowTest 5) 848 856 := @tile (rowTest 5) 848 8 (by kernel_check_true)

private theorem tile_rows5_856 : Holds (rowTest 5) 856 864 := @tile (rowTest 5) 856 8 (by kernel_check_true)

private theorem tile_rows5_864 : Holds (rowTest 5) 864 872 := @tile (rowTest 5) 864 8 (by kernel_check_true)

private theorem tile_rows5_872 : Holds (rowTest 5) 872 880 := @tile (rowTest 5) 872 8 (by kernel_check_true)

private theorem tile_rows5_880 : Holds (rowTest 5) 880 888 := @tile (rowTest 5) 880 8 (by kernel_check_true)

private theorem tile_rows5_888 : Holds (rowTest 5) 888 896 := @tile (rowTest 5) 888 8 (by kernel_check_true)

private theorem tile_rows5_896 : Holds (rowTest 5) 896 904 := @tile (rowTest 5) 896 8 (by kernel_check_true)

private theorem tile_rows5_904 : Holds (rowTest 5) 904 912 := @tile (rowTest 5) 904 8 (by kernel_check_true)

private theorem tile_rows5_912 : Holds (rowTest 5) 912 920 := @tile (rowTest 5) 912 8 (by kernel_check_true)

private theorem tile_rows5_920 : Holds (rowTest 5) 920 928 := @tile (rowTest 5) 920 8 (by kernel_check_true)

private theorem tile_rows5_928 : Holds (rowTest 5) 928 936 := @tile (rowTest 5) 928 8 (by kernel_check_true)

private theorem tile_rows5_936 : Holds (rowTest 5) 936 944 := @tile (rowTest 5) 936 8 (by kernel_check_true)

private theorem tile_rows5_944 : Holds (rowTest 5) 944 952 := @tile (rowTest 5) 944 8 (by kernel_check_true)

private theorem tile_rows5_952 : Holds (rowTest 5) 952 960 := @tile (rowTest 5) 952 8 (by kernel_check_true)

theorem rows5_640 : Holds (rowTest 5) 640 960 :=
  (join (join (join (join (join tile_rows5_640 tile_rows5_648) (join tile_rows5_656 (join tile_rows5_664 tile_rows5_672))) (join (join tile_rows5_680 tile_rows5_688) (join tile_rows5_696 (join tile_rows5_704 tile_rows5_712)))) (join (join (join tile_rows5_720 tile_rows5_728) (join tile_rows5_736 (join tile_rows5_744 tile_rows5_752))) (join (join tile_rows5_760 tile_rows5_768) (join tile_rows5_776 (join tile_rows5_784 tile_rows5_792))))) (join (join (join (join tile_rows5_800 tile_rows5_808) (join tile_rows5_816 (join tile_rows5_824 tile_rows5_832))) (join (join tile_rows5_840 tile_rows5_848) (join tile_rows5_856 (join tile_rows5_864 tile_rows5_872)))) (join (join (join tile_rows5_880 tile_rows5_888) (join tile_rows5_896 (join tile_rows5_904 tile_rows5_912))) (join (join tile_rows5_920 tile_rows5_928) (join tile_rows5_936 (join tile_rows5_944 tile_rows5_952))))))

private theorem tile_rows5_960 : Holds (rowTest 5) 960 968 := @tile (rowTest 5) 960 8 (by kernel_check_true)

private theorem tile_rows5_968 : Holds (rowTest 5) 968 976 := @tile (rowTest 5) 968 8 (by kernel_check_true)

private theorem tile_rows5_976 : Holds (rowTest 5) 976 984 := @tile (rowTest 5) 976 8 (by kernel_check_true)

private theorem tile_rows5_984 : Holds (rowTest 5) 984 992 := @tile (rowTest 5) 984 8 (by kernel_check_true)

private theorem tile_rows5_992 : Holds (rowTest 5) 992 1000 := @tile (rowTest 5) 992 8 (by kernel_check_true)

private theorem tile_rows5_1000 : Holds (rowTest 5) 1000 1008 := @tile (rowTest 5) 1000 8 (by kernel_check_true)

private theorem tile_rows5_1008 : Holds (rowTest 5) 1008 1016 := @tile (rowTest 5) 1008 8 (by kernel_check_true)

private theorem tile_rows5_1016 : Holds (rowTest 5) 1016 1024 := @tile (rowTest 5) 1016 8 (by kernel_check_true)

private theorem tile_rows5_1024 : Holds (rowTest 5) 1024 1032 := @tile (rowTest 5) 1024 8 (by kernel_check_true)

private theorem tile_rows5_1032 : Holds (rowTest 5) 1032 1040 := @tile (rowTest 5) 1032 8 (by kernel_check_true)

private theorem tile_rows5_1040 : Holds (rowTest 5) 1040 1048 := @tile (rowTest 5) 1040 8 (by kernel_check_true)

private theorem tile_rows5_1048 : Holds (rowTest 5) 1048 1056 := @tile (rowTest 5) 1048 8 (by kernel_check_true)

private theorem tile_rows5_1056 : Holds (rowTest 5) 1056 1064 := @tile (rowTest 5) 1056 8 (by kernel_check_true)

private theorem tile_rows5_1064 : Holds (rowTest 5) 1064 1072 := @tile (rowTest 5) 1064 8 (by kernel_check_true)

private theorem tile_rows5_1072 : Holds (rowTest 5) 1072 1080 := @tile (rowTest 5) 1072 8 (by kernel_check_true)

private theorem tile_rows5_1080 : Holds (rowTest 5) 1080 1088 := @tile (rowTest 5) 1080 8 (by kernel_check_true)

private theorem tile_rows5_1088 : Holds (rowTest 5) 1088 1096 := @tile (rowTest 5) 1088 8 (by kernel_check_true)

private theorem tile_rows5_1096 : Holds (rowTest 5) 1096 1104 := @tile (rowTest 5) 1096 8 (by kernel_check_true)

private theorem tile_rows5_1104 : Holds (rowTest 5) 1104 1112 := @tile (rowTest 5) 1104 8 (by kernel_check_true)

private theorem tile_rows5_1112 : Holds (rowTest 5) 1112 1120 := @tile (rowTest 5) 1112 8 (by kernel_check_true)

private theorem tile_rows5_1120 : Holds (rowTest 5) 1120 1128 := @tile (rowTest 5) 1120 8 (by kernel_check_true)

private theorem tile_rows5_1128 : Holds (rowTest 5) 1128 1136 := @tile (rowTest 5) 1128 8 (by kernel_check_true)

private theorem tile_rows5_1136 : Holds (rowTest 5) 1136 1144 := @tile (rowTest 5) 1136 8 (by kernel_check_true)

private theorem tile_rows5_1144 : Holds (rowTest 5) 1144 1152 := @tile (rowTest 5) 1144 8 (by kernel_check_true)

private theorem tile_rows5_1152 : Holds (rowTest 5) 1152 1160 := @tile (rowTest 5) 1152 8 (by kernel_check_true)

private theorem tile_rows5_1160 : Holds (rowTest 5) 1160 1168 := @tile (rowTest 5) 1160 8 (by kernel_check_true)

private theorem tile_rows5_1168 : Holds (rowTest 5) 1168 1176 := @tile (rowTest 5) 1168 8 (by kernel_check_true)

private theorem tile_rows5_1176 : Holds (rowTest 5) 1176 1184 := @tile (rowTest 5) 1176 8 (by kernel_check_true)

private theorem tile_rows5_1184 : Holds (rowTest 5) 1184 1192 := @tile (rowTest 5) 1184 8 (by kernel_check_true)

private theorem tile_rows5_1192 : Holds (rowTest 5) 1192 1200 := @tile (rowTest 5) 1192 8 (by kernel_check_true)

private theorem tile_rows5_1200 : Holds (rowTest 5) 1200 1208 := @tile (rowTest 5) 1200 8 (by kernel_check_true)

private theorem tile_rows5_1208 : Holds (rowTest 5) 1208 1216 := @tile (rowTest 5) 1208 8 (by kernel_check_true)

private theorem tile_rows5_1216 : Holds (rowTest 5) 1216 1224 := @tile (rowTest 5) 1216 8 (by kernel_check_true)

private theorem tile_rows5_1224 : Holds (rowTest 5) 1224 1232 := @tile (rowTest 5) 1224 8 (by kernel_check_true)

private theorem tile_rows5_1232 : Holds (rowTest 5) 1232 1240 := @tile (rowTest 5) 1232 8 (by kernel_check_true)

private theorem tile_rows5_1240 : Holds (rowTest 5) 1240 1248 := @tile (rowTest 5) 1240 8 (by kernel_check_true)

private theorem tile_rows5_1248 : Holds (rowTest 5) 1248 1256 := @tile (rowTest 5) 1248 8 (by kernel_check_true)

private theorem tile_rows5_1256 : Holds (rowTest 5) 1256 1264 := @tile (rowTest 5) 1256 8 (by kernel_check_true)

private theorem tile_rows5_1264 : Holds (rowTest 5) 1264 1272 := @tile (rowTest 5) 1264 8 (by kernel_check_true)

private theorem tile_rows5_1272 : Holds (rowTest 5) 1272 1280 := @tile (rowTest 5) 1272 8 (by kernel_check_true)

theorem rows5_960 : Holds (rowTest 5) 960 1280 :=
  (join (join (join (join (join tile_rows5_960 tile_rows5_968) (join tile_rows5_976 (join tile_rows5_984 tile_rows5_992))) (join (join tile_rows5_1000 tile_rows5_1008) (join tile_rows5_1016 (join tile_rows5_1024 tile_rows5_1032)))) (join (join (join tile_rows5_1040 tile_rows5_1048) (join tile_rows5_1056 (join tile_rows5_1064 tile_rows5_1072))) (join (join tile_rows5_1080 tile_rows5_1088) (join tile_rows5_1096 (join tile_rows5_1104 tile_rows5_1112))))) (join (join (join (join tile_rows5_1120 tile_rows5_1128) (join tile_rows5_1136 (join tile_rows5_1144 tile_rows5_1152))) (join (join tile_rows5_1160 tile_rows5_1168) (join tile_rows5_1176 (join tile_rows5_1184 tile_rows5_1192)))) (join (join (join tile_rows5_1200 tile_rows5_1208) (join tile_rows5_1216 (join tile_rows5_1224 tile_rows5_1232))) (join (join tile_rows5_1240 tile_rows5_1248) (join tile_rows5_1256 (join tile_rows5_1264 tile_rows5_1272))))))

end Levine.SpaceCensus.Archive
