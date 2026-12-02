import Levine.Quotient.CensusBoolean
import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows4_640 : Holds (rowTest 4) 640 648 := @tile (rowTest 4) 640 8 (by kernel_check_true)

private theorem tile_rows4_648 : Holds (rowTest 4) 648 656 := @tile (rowTest 4) 648 8 (by kernel_check_true)

private theorem tile_rows4_656 : Holds (rowTest 4) 656 664 := @tile (rowTest 4) 656 8 (by kernel_check_true)

private theorem tile_rows4_664 : Holds (rowTest 4) 664 672 := @tile (rowTest 4) 664 8 (by kernel_check_true)

private theorem tile_rows4_672 : Holds (rowTest 4) 672 680 := @tile (rowTest 4) 672 8 (by kernel_check_true)

private theorem tile_rows4_680 : Holds (rowTest 4) 680 688 := @tile (rowTest 4) 680 8 (by kernel_check_true)

private theorem tile_rows4_688 : Holds (rowTest 4) 688 696 := @tile (rowTest 4) 688 8 (by kernel_check_true)

private theorem tile_rows4_696 : Holds (rowTest 4) 696 704 := @tile (rowTest 4) 696 8 (by kernel_check_true)

private theorem tile_rows4_704 : Holds (rowTest 4) 704 712 := @tile (rowTest 4) 704 8 (by kernel_check_true)

private theorem tile_rows4_712 : Holds (rowTest 4) 712 720 := @tile (rowTest 4) 712 8 (by kernel_check_true)

private theorem tile_rows4_720 : Holds (rowTest 4) 720 728 := @tile (rowTest 4) 720 8 (by kernel_check_true)

private theorem tile_rows4_728 : Holds (rowTest 4) 728 736 := @tile (rowTest 4) 728 8 (by kernel_check_true)

private theorem tile_rows4_736 : Holds (rowTest 4) 736 744 := @tile (rowTest 4) 736 8 (by kernel_check_true)

private theorem tile_rows4_744 : Holds (rowTest 4) 744 752 := @tile (rowTest 4) 744 8 (by kernel_check_true)

private theorem tile_rows4_752 : Holds (rowTest 4) 752 760 := @tile (rowTest 4) 752 8 (by kernel_check_true)

private theorem tile_rows4_760 : Holds (rowTest 4) 760 768 := @tile (rowTest 4) 760 8 (by kernel_check_true)

private theorem tile_rows4_768 : Holds (rowTest 4) 768 776 := @tile (rowTest 4) 768 8 (by kernel_check_true)

private theorem tile_rows4_776 : Holds (rowTest 4) 776 784 := @tile (rowTest 4) 776 8 (by kernel_check_true)

private theorem tile_rows4_784 : Holds (rowTest 4) 784 792 := @tile (rowTest 4) 784 8 (by kernel_check_true)

private theorem tile_rows4_792 : Holds (rowTest 4) 792 800 := @tile (rowTest 4) 792 8 (by kernel_check_true)

private theorem tile_rows4_800 : Holds (rowTest 4) 800 808 := @tile (rowTest 4) 800 8 (by kernel_check_true)

private theorem tile_rows4_808 : Holds (rowTest 4) 808 816 := @tile (rowTest 4) 808 8 (by kernel_check_true)

private theorem tile_rows4_816 : Holds (rowTest 4) 816 824 := @tile (rowTest 4) 816 8 (by kernel_check_true)

private theorem tile_rows4_824 : Holds (rowTest 4) 824 832 := @tile (rowTest 4) 824 8 (by kernel_check_true)

private theorem tile_rows4_832 : Holds (rowTest 4) 832 840 := @tile (rowTest 4) 832 8 (by kernel_check_true)

private theorem tile_rows4_840 : Holds (rowTest 4) 840 848 := @tile (rowTest 4) 840 8 (by kernel_check_true)

private theorem tile_rows4_848 : Holds (rowTest 4) 848 856 := @tile (rowTest 4) 848 8 (by kernel_check_true)

private theorem tile_rows4_856 : Holds (rowTest 4) 856 864 := @tile (rowTest 4) 856 8 (by kernel_check_true)

private theorem tile_rows4_864 : Holds (rowTest 4) 864 872 := @tile (rowTest 4) 864 8 (by kernel_check_true)

private theorem tile_rows4_872 : Holds (rowTest 4) 872 880 := @tile (rowTest 4) 872 8 (by kernel_check_true)

private theorem tile_rows4_880 : Holds (rowTest 4) 880 888 := @tile (rowTest 4) 880 8 (by kernel_check_true)

private theorem tile_rows4_888 : Holds (rowTest 4) 888 896 := @tile (rowTest 4) 888 8 (by kernel_check_true)

private theorem tile_rows4_896 : Holds (rowTest 4) 896 904 := @tile (rowTest 4) 896 8 (by kernel_check_true)

private theorem tile_rows4_904 : Holds (rowTest 4) 904 912 := @tile (rowTest 4) 904 8 (by kernel_check_true)

private theorem tile_rows4_912 : Holds (rowTest 4) 912 920 := @tile (rowTest 4) 912 8 (by kernel_check_true)

private theorem tile_rows4_920 : Holds (rowTest 4) 920 928 := @tile (rowTest 4) 920 8 (by kernel_check_true)

private theorem tile_rows4_928 : Holds (rowTest 4) 928 936 := @tile (rowTest 4) 928 8 (by kernel_check_true)

private theorem tile_rows4_936 : Holds (rowTest 4) 936 944 := @tile (rowTest 4) 936 8 (by kernel_check_true)

private theorem tile_rows4_944 : Holds (rowTest 4) 944 952 := @tile (rowTest 4) 944 8 (by kernel_check_true)

private theorem tile_rows4_952 : Holds (rowTest 4) 952 960 := @tile (rowTest 4) 952 8 (by kernel_check_true)

theorem rows4_640 : Holds (rowTest 4) 640 960 :=
  (join (join (join (join (join tile_rows4_640 tile_rows4_648) (join tile_rows4_656 (join tile_rows4_664 tile_rows4_672))) (join (join tile_rows4_680 tile_rows4_688) (join tile_rows4_696 (join tile_rows4_704 tile_rows4_712)))) (join (join (join tile_rows4_720 tile_rows4_728) (join tile_rows4_736 (join tile_rows4_744 tile_rows4_752))) (join (join tile_rows4_760 tile_rows4_768) (join tile_rows4_776 (join tile_rows4_784 tile_rows4_792))))) (join (join (join (join tile_rows4_800 tile_rows4_808) (join tile_rows4_816 (join tile_rows4_824 tile_rows4_832))) (join (join tile_rows4_840 tile_rows4_848) (join tile_rows4_856 (join tile_rows4_864 tile_rows4_872)))) (join (join (join tile_rows4_880 tile_rows4_888) (join tile_rows4_896 (join tile_rows4_904 tile_rows4_912))) (join (join tile_rows4_920 tile_rows4_928) (join tile_rows4_936 (join tile_rows4_944 tile_rows4_952))))))

private theorem tile_rows4_960 : Holds (rowTest 4) 960 968 := @tile (rowTest 4) 960 8 (by kernel_check_true)

private theorem tile_rows4_968 : Holds (rowTest 4) 968 976 := @tile (rowTest 4) 968 8 (by kernel_check_true)

private theorem tile_rows4_976 : Holds (rowTest 4) 976 984 := @tile (rowTest 4) 976 8 (by kernel_check_true)

private theorem tile_rows4_984 : Holds (rowTest 4) 984 992 := @tile (rowTest 4) 984 8 (by kernel_check_true)

private theorem tile_rows4_992 : Holds (rowTest 4) 992 1000 := @tile (rowTest 4) 992 8 (by kernel_check_true)

private theorem tile_rows4_1000 : Holds (rowTest 4) 1000 1008 := @tile (rowTest 4) 1000 8 (by kernel_check_true)

private theorem tile_rows4_1008 : Holds (rowTest 4) 1008 1016 := @tile (rowTest 4) 1008 8 (by kernel_check_true)

private theorem tile_rows4_1016 : Holds (rowTest 4) 1016 1024 := @tile (rowTest 4) 1016 8 (by kernel_check_true)

private theorem tile_rows4_1024 : Holds (rowTest 4) 1024 1032 := @tile (rowTest 4) 1024 8 (by kernel_check_true)

private theorem tile_rows4_1032 : Holds (rowTest 4) 1032 1040 := @tile (rowTest 4) 1032 8 (by kernel_check_true)

private theorem tile_rows4_1040 : Holds (rowTest 4) 1040 1048 := @tile (rowTest 4) 1040 8 (by kernel_check_true)

private theorem tile_rows4_1048 : Holds (rowTest 4) 1048 1056 := @tile (rowTest 4) 1048 8 (by kernel_check_true)

private theorem tile_rows4_1056 : Holds (rowTest 4) 1056 1064 := @tile (rowTest 4) 1056 8 (by kernel_check_true)

private theorem tile_rows4_1064 : Holds (rowTest 4) 1064 1072 := @tile (rowTest 4) 1064 8 (by kernel_check_true)

private theorem tile_rows4_1072 : Holds (rowTest 4) 1072 1080 := @tile (rowTest 4) 1072 8 (by kernel_check_true)

private theorem tile_rows4_1080 : Holds (rowTest 4) 1080 1088 := @tile (rowTest 4) 1080 8 (by kernel_check_true)

private theorem tile_rows4_1088 : Holds (rowTest 4) 1088 1096 := @tile (rowTest 4) 1088 8 (by kernel_check_true)

private theorem tile_rows4_1096 : Holds (rowTest 4) 1096 1104 := @tile (rowTest 4) 1096 8 (by kernel_check_true)

private theorem tile_rows4_1104 : Holds (rowTest 4) 1104 1112 := @tile (rowTest 4) 1104 8 (by kernel_check_true)

private theorem tile_rows4_1112 : Holds (rowTest 4) 1112 1120 := @tile (rowTest 4) 1112 8 (by kernel_check_true)

private theorem tile_rows4_1120 : Holds (rowTest 4) 1120 1128 := @tile (rowTest 4) 1120 8 (by kernel_check_true)

private theorem tile_rows4_1128 : Holds (rowTest 4) 1128 1136 := @tile (rowTest 4) 1128 8 (by kernel_check_true)

private theorem tile_rows4_1136 : Holds (rowTest 4) 1136 1144 := @tile (rowTest 4) 1136 8 (by kernel_check_true)

private theorem tile_rows4_1144 : Holds (rowTest 4) 1144 1152 := @tile (rowTest 4) 1144 8 (by kernel_check_true)

private theorem tile_rows4_1152 : Holds (rowTest 4) 1152 1160 := @tile (rowTest 4) 1152 8 (by kernel_check_true)

private theorem tile_rows4_1160 : Holds (rowTest 4) 1160 1168 := @tile (rowTest 4) 1160 8 (by kernel_check_true)

private theorem tile_rows4_1168 : Holds (rowTest 4) 1168 1176 := @tile (rowTest 4) 1168 8 (by kernel_check_true)

private theorem tile_rows4_1176 : Holds (rowTest 4) 1176 1184 := @tile (rowTest 4) 1176 8 (by kernel_check_true)

private theorem tile_rows4_1184 : Holds (rowTest 4) 1184 1192 := @tile (rowTest 4) 1184 8 (by kernel_check_true)

private theorem tile_rows4_1192 : Holds (rowTest 4) 1192 1200 := @tile (rowTest 4) 1192 8 (by kernel_check_true)

private theorem tile_rows4_1200 : Holds (rowTest 4) 1200 1208 := @tile (rowTest 4) 1200 8 (by kernel_check_true)

private theorem tile_rows4_1208 : Holds (rowTest 4) 1208 1216 := @tile (rowTest 4) 1208 8 (by kernel_check_true)

private theorem tile_rows4_1216 : Holds (rowTest 4) 1216 1224 := @tile (rowTest 4) 1216 8 (by kernel_check_true)

private theorem tile_rows4_1224 : Holds (rowTest 4) 1224 1232 := @tile (rowTest 4) 1224 8 (by kernel_check_true)

private theorem tile_rows4_1232 : Holds (rowTest 4) 1232 1240 := @tile (rowTest 4) 1232 8 (by kernel_check_true)

private theorem tile_rows4_1240 : Holds (rowTest 4) 1240 1248 := @tile (rowTest 4) 1240 8 (by kernel_check_true)

private theorem tile_rows4_1248 : Holds (rowTest 4) 1248 1256 := @tile (rowTest 4) 1248 8 (by kernel_check_true)

private theorem tile_rows4_1256 : Holds (rowTest 4) 1256 1264 := @tile (rowTest 4) 1256 8 (by kernel_check_true)

private theorem tile_rows4_1264 : Holds (rowTest 4) 1264 1272 := @tile (rowTest 4) 1264 8 (by kernel_check_true)

private theorem tile_rows4_1272 : Holds (rowTest 4) 1272 1280 := @tile (rowTest 4) 1272 8 (by kernel_check_true)

theorem rows4_960 : Holds (rowTest 4) 960 1280 :=
  (join (join (join (join (join tile_rows4_960 tile_rows4_968) (join tile_rows4_976 (join tile_rows4_984 tile_rows4_992))) (join (join tile_rows4_1000 tile_rows4_1008) (join tile_rows4_1016 (join tile_rows4_1024 tile_rows4_1032)))) (join (join (join tile_rows4_1040 tile_rows4_1048) (join tile_rows4_1056 (join tile_rows4_1064 tile_rows4_1072))) (join (join tile_rows4_1080 tile_rows4_1088) (join tile_rows4_1096 (join tile_rows4_1104 tile_rows4_1112))))) (join (join (join (join tile_rows4_1120 tile_rows4_1128) (join tile_rows4_1136 (join tile_rows4_1144 tile_rows4_1152))) (join (join tile_rows4_1160 tile_rows4_1168) (join tile_rows4_1176 (join tile_rows4_1184 tile_rows4_1192)))) (join (join (join tile_rows4_1200 tile_rows4_1208) (join tile_rows4_1216 (join tile_rows4_1224 tile_rows4_1232))) (join (join tile_rows4_1240 tile_rows4_1248) (join tile_rows4_1256 (join tile_rows4_1264 tile_rows4_1272))))))

end Levine.SpaceCensus.Archive
