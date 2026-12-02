import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows3_640 : Holds (rowTest 3) 640 648 := @tile (rowTest 3) 640 8 (by decide)

private theorem tile_rows3_648 : Holds (rowTest 3) 648 656 := @tile (rowTest 3) 648 8 (by decide)

private theorem tile_rows3_656 : Holds (rowTest 3) 656 664 := @tile (rowTest 3) 656 8 (by decide)

private theorem tile_rows3_664 : Holds (rowTest 3) 664 672 := @tile (rowTest 3) 664 8 (by decide)

private theorem tile_rows3_672 : Holds (rowTest 3) 672 680 := @tile (rowTest 3) 672 8 (by decide)

private theorem tile_rows3_680 : Holds (rowTest 3) 680 688 := @tile (rowTest 3) 680 8 (by decide)

private theorem tile_rows3_688 : Holds (rowTest 3) 688 696 := @tile (rowTest 3) 688 8 (by decide)

private theorem tile_rows3_696 : Holds (rowTest 3) 696 704 := @tile (rowTest 3) 696 8 (by decide)

private theorem tile_rows3_704 : Holds (rowTest 3) 704 712 := @tile (rowTest 3) 704 8 (by decide)

private theorem tile_rows3_712 : Holds (rowTest 3) 712 720 := @tile (rowTest 3) 712 8 (by decide)

private theorem tile_rows3_720 : Holds (rowTest 3) 720 728 := @tile (rowTest 3) 720 8 (by decide)

private theorem tile_rows3_728 : Holds (rowTest 3) 728 736 := @tile (rowTest 3) 728 8 (by decide)

private theorem tile_rows3_736 : Holds (rowTest 3) 736 744 := @tile (rowTest 3) 736 8 (by decide)

private theorem tile_rows3_744 : Holds (rowTest 3) 744 752 := @tile (rowTest 3) 744 8 (by decide)

private theorem tile_rows3_752 : Holds (rowTest 3) 752 760 := @tile (rowTest 3) 752 8 (by decide)

private theorem tile_rows3_760 : Holds (rowTest 3) 760 768 := @tile (rowTest 3) 760 8 (by decide)

private theorem tile_rows3_768 : Holds (rowTest 3) 768 776 := @tile (rowTest 3) 768 8 (by decide)

private theorem tile_rows3_776 : Holds (rowTest 3) 776 784 := @tile (rowTest 3) 776 8 (by decide)

private theorem tile_rows3_784 : Holds (rowTest 3) 784 792 := @tile (rowTest 3) 784 8 (by decide)

private theorem tile_rows3_792 : Holds (rowTest 3) 792 800 := @tile (rowTest 3) 792 8 (by decide)

private theorem tile_rows3_800 : Holds (rowTest 3) 800 808 := @tile (rowTest 3) 800 8 (by decide)

private theorem tile_rows3_808 : Holds (rowTest 3) 808 816 := @tile (rowTest 3) 808 8 (by decide)

private theorem tile_rows3_816 : Holds (rowTest 3) 816 824 := @tile (rowTest 3) 816 8 (by decide)

private theorem tile_rows3_824 : Holds (rowTest 3) 824 832 := @tile (rowTest 3) 824 8 (by decide)

private theorem tile_rows3_832 : Holds (rowTest 3) 832 840 := @tile (rowTest 3) 832 8 (by decide)

private theorem tile_rows3_840 : Holds (rowTest 3) 840 848 := @tile (rowTest 3) 840 8 (by decide)

private theorem tile_rows3_848 : Holds (rowTest 3) 848 856 := @tile (rowTest 3) 848 8 (by decide)

private theorem tile_rows3_856 : Holds (rowTest 3) 856 864 := @tile (rowTest 3) 856 8 (by decide)

private theorem tile_rows3_864 : Holds (rowTest 3) 864 872 := @tile (rowTest 3) 864 8 (by decide)

private theorem tile_rows3_872 : Holds (rowTest 3) 872 880 := @tile (rowTest 3) 872 8 (by decide)

private theorem tile_rows3_880 : Holds (rowTest 3) 880 888 := @tile (rowTest 3) 880 8 (by decide)

private theorem tile_rows3_888 : Holds (rowTest 3) 888 896 := @tile (rowTest 3) 888 8 (by decide)

private theorem tile_rows3_896 : Holds (rowTest 3) 896 904 := @tile (rowTest 3) 896 8 (by decide)

private theorem tile_rows3_904 : Holds (rowTest 3) 904 912 := @tile (rowTest 3) 904 8 (by decide)

private theorem tile_rows3_912 : Holds (rowTest 3) 912 920 := @tile (rowTest 3) 912 8 (by decide)

private theorem tile_rows3_920 : Holds (rowTest 3) 920 928 := @tile (rowTest 3) 920 8 (by decide)

private theorem tile_rows3_928 : Holds (rowTest 3) 928 936 := @tile (rowTest 3) 928 8 (by decide)

private theorem tile_rows3_936 : Holds (rowTest 3) 936 944 := @tile (rowTest 3) 936 8 (by decide)

private theorem tile_rows3_944 : Holds (rowTest 3) 944 952 := @tile (rowTest 3) 944 8 (by decide)

private theorem tile_rows3_952 : Holds (rowTest 3) 952 960 := @tile (rowTest 3) 952 8 (by decide)

theorem rows3_640 : Holds (rowTest 3) 640 960 :=
  (join (join (join (join (join tile_rows3_640 tile_rows3_648) (join tile_rows3_656 (join tile_rows3_664 tile_rows3_672))) (join (join tile_rows3_680 tile_rows3_688) (join tile_rows3_696 (join tile_rows3_704 tile_rows3_712)))) (join (join (join tile_rows3_720 tile_rows3_728) (join tile_rows3_736 (join tile_rows3_744 tile_rows3_752))) (join (join tile_rows3_760 tile_rows3_768) (join tile_rows3_776 (join tile_rows3_784 tile_rows3_792))))) (join (join (join (join tile_rows3_800 tile_rows3_808) (join tile_rows3_816 (join tile_rows3_824 tile_rows3_832))) (join (join tile_rows3_840 tile_rows3_848) (join tile_rows3_856 (join tile_rows3_864 tile_rows3_872)))) (join (join (join tile_rows3_880 tile_rows3_888) (join tile_rows3_896 (join tile_rows3_904 tile_rows3_912))) (join (join tile_rows3_920 tile_rows3_928) (join tile_rows3_936 (join tile_rows3_944 tile_rows3_952))))))

end Levine.SpaceCensus.Archive
