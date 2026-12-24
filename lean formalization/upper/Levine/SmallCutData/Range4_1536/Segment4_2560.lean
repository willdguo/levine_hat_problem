import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_2560 : Holds (test 4) 2560 2572 := @tile (test 4) 2560 12 (by kernel_check_true)
private theorem p4_2572 : Holds (test 4) 2572 2584 := @tile (test 4) 2572 12 (by kernel_check_true)
private theorem p4_2584 : Holds (test 4) 2584 2596 := @tile (test 4) 2584 12 (by kernel_check_true)
private theorem p4_2596 : Holds (test 4) 2596 2608 := @tile (test 4) 2596 12 (by kernel_check_true)
private theorem p4_2608 : Holds (test 4) 2608 2620 := @tile (test 4) 2608 12 (by kernel_check_true)
private theorem p4_2620 : Holds (test 4) 2620 2632 := @tile (test 4) 2620 12 (by kernel_check_true)
private theorem p4_2632 : Holds (test 4) 2632 2644 := @tile (test 4) 2632 12 (by kernel_check_true)
private theorem p4_2644 : Holds (test 4) 2644 2656 := @tile (test 4) 2644 12 (by kernel_check_true)
private theorem p4_2656 : Holds (test 4) 2656 2668 := @tile (test 4) 2656 12 (by kernel_check_true)
private theorem p4_2668 : Holds (test 4) 2668 2680 := @tile (test 4) 2668 12 (by kernel_check_true)
private theorem p4_2680 : Holds (test 4) 2680 2692 := @tile (test 4) 2680 12 (by kernel_check_true)
private theorem p4_2692 : Holds (test 4) 2692 2704 := @tile (test 4) 2692 12 (by kernel_check_true)
private theorem p4_2704 : Holds (test 4) 2704 2716 := @tile (test 4) 2704 12 (by kernel_check_true)
private theorem p4_2716 : Holds (test 4) 2716 2728 := @tile (test 4) 2716 12 (by kernel_check_true)
private theorem p4_2728 : Holds (test 4) 2728 2740 := @tile (test 4) 2728 12 (by kernel_check_true)
private theorem p4_2740 : Holds (test 4) 2740 2752 := @tile (test 4) 2740 12 (by kernel_check_true)
private theorem p4_2752 : Holds (test 4) 2752 2764 := @tile (test 4) 2752 12 (by kernel_check_true)
private theorem p4_2764 : Holds (test 4) 2764 2776 := @tile (test 4) 2764 12 (by kernel_check_true)
private theorem p4_2776 : Holds (test 4) 2776 2788 := @tile (test 4) 2776 12 (by kernel_check_true)
private theorem p4_2788 : Holds (test 4) 2788 2800 := @tile (test 4) 2788 12 (by kernel_check_true)
private theorem p4_2800 : Holds (test 4) 2800 2812 := @tile (test 4) 2800 12 (by kernel_check_true)
private theorem p4_2812 : Holds (test 4) 2812 2816 := @tile (test 4) 2812 4 (by kernel_check_true)

theorem segment4_2560 : Holds (test 4) 2560 2816 := (join (join (join (join p4_2560 p4_2572) (join p4_2584 (join p4_2596 p4_2608))) (join (join p4_2620 (join p4_2632 p4_2644)) (join p4_2656 (join p4_2668 p4_2680)))) (join (join (join p4_2692 p4_2704) (join p4_2716 (join p4_2728 p4_2740))) (join (join p4_2752 (join p4_2764 p4_2776)) (join p4_2788 (join p4_2800 p4_2812)))))

end Levine.SmallCutTests
