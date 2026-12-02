import Levine.Quotient.CensusBoolean
import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows5_2560 : Holds (rowTest 5) 2560 2568 := @tile (rowTest 5) 2560 8 (by kernel_check_true)

private theorem tile_rows5_2568 : Holds (rowTest 5) 2568 2576 := @tile (rowTest 5) 2568 8 (by kernel_check_true)

private theorem tile_rows5_2576 : Holds (rowTest 5) 2576 2584 := @tile (rowTest 5) 2576 8 (by kernel_check_true)

private theorem tile_rows5_2584 : Holds (rowTest 5) 2584 2592 := @tile (rowTest 5) 2584 8 (by kernel_check_true)

private theorem tile_rows5_2592 : Holds (rowTest 5) 2592 2600 := @tile (rowTest 5) 2592 8 (by kernel_check_true)

private theorem tile_rows5_2600 : Holds (rowTest 5) 2600 2608 := @tile (rowTest 5) 2600 8 (by kernel_check_true)

private theorem tile_rows5_2608 : Holds (rowTest 5) 2608 2616 := @tile (rowTest 5) 2608 8 (by kernel_check_true)

private theorem tile_rows5_2616 : Holds (rowTest 5) 2616 2624 := @tile (rowTest 5) 2616 8 (by kernel_check_true)

private theorem tile_rows5_2624 : Holds (rowTest 5) 2624 2632 := @tile (rowTest 5) 2624 8 (by kernel_check_true)

private theorem tile_rows5_2632 : Holds (rowTest 5) 2632 2640 := @tile (rowTest 5) 2632 8 (by kernel_check_true)

private theorem tile_rows5_2640 : Holds (rowTest 5) 2640 2648 := @tile (rowTest 5) 2640 8 (by kernel_check_true)

private theorem tile_rows5_2648 : Holds (rowTest 5) 2648 2656 := @tile (rowTest 5) 2648 8 (by kernel_check_true)

private theorem tile_rows5_2656 : Holds (rowTest 5) 2656 2664 := @tile (rowTest 5) 2656 8 (by kernel_check_true)

private theorem tile_rows5_2664 : Holds (rowTest 5) 2664 2672 := @tile (rowTest 5) 2664 8 (by kernel_check_true)

private theorem tile_rows5_2672 : Holds (rowTest 5) 2672 2680 := @tile (rowTest 5) 2672 8 (by kernel_check_true)

private theorem tile_rows5_2680 : Holds (rowTest 5) 2680 2688 := @tile (rowTest 5) 2680 8 (by kernel_check_true)

private theorem tile_rows5_2688 : Holds (rowTest 5) 2688 2696 := @tile (rowTest 5) 2688 8 (by kernel_check_true)

private theorem tile_rows5_2696 : Holds (rowTest 5) 2696 2704 := @tile (rowTest 5) 2696 8 (by kernel_check_true)

private theorem tile_rows5_2704 : Holds (rowTest 5) 2704 2712 := @tile (rowTest 5) 2704 8 (by kernel_check_true)

private theorem tile_rows5_2712 : Holds (rowTest 5) 2712 2720 := @tile (rowTest 5) 2712 8 (by kernel_check_true)

private theorem tile_rows5_2720 : Holds (rowTest 5) 2720 2728 := @tile (rowTest 5) 2720 8 (by kernel_check_true)

private theorem tile_rows5_2728 : Holds (rowTest 5) 2728 2736 := @tile (rowTest 5) 2728 8 (by kernel_check_true)

private theorem tile_rows5_2736 : Holds (rowTest 5) 2736 2744 := @tile (rowTest 5) 2736 8 (by kernel_check_true)

private theorem tile_rows5_2744 : Holds (rowTest 5) 2744 2752 := @tile (rowTest 5) 2744 8 (by kernel_check_true)

private theorem tile_rows5_2752 : Holds (rowTest 5) 2752 2760 := @tile (rowTest 5) 2752 8 (by kernel_check_true)

private theorem tile_rows5_2760 : Holds (rowTest 5) 2760 2768 := @tile (rowTest 5) 2760 8 (by kernel_check_true)

private theorem tile_rows5_2768 : Holds (rowTest 5) 2768 2776 := @tile (rowTest 5) 2768 8 (by kernel_check_true)

private theorem tile_rows5_2776 : Holds (rowTest 5) 2776 2784 := @tile (rowTest 5) 2776 8 (by kernel_check_true)

private theorem tile_rows5_2784 : Holds (rowTest 5) 2784 2792 := @tile (rowTest 5) 2784 8 (by kernel_check_true)

private theorem tile_rows5_2792 : Holds (rowTest 5) 2792 2800 := @tile (rowTest 5) 2792 8 (by kernel_check_true)

private theorem tile_rows5_2800 : Holds (rowTest 5) 2800 2808 := @tile (rowTest 5) 2800 8 (by kernel_check_true)

private theorem tile_rows5_2808 : Holds (rowTest 5) 2808 2816 := @tile (rowTest 5) 2808 8 (by kernel_check_true)

private theorem tile_rows5_2816 : Holds (rowTest 5) 2816 2824 := @tile (rowTest 5) 2816 8 (by kernel_check_true)

private theorem tile_rows5_2824 : Holds (rowTest 5) 2824 2832 := @tile (rowTest 5) 2824 8 (by kernel_check_true)

private theorem tile_rows5_2832 : Holds (rowTest 5) 2832 2840 := @tile (rowTest 5) 2832 8 (by kernel_check_true)

private theorem tile_rows5_2840 : Holds (rowTest 5) 2840 2848 := @tile (rowTest 5) 2840 8 (by kernel_check_true)

private theorem tile_rows5_2848 : Holds (rowTest 5) 2848 2856 := @tile (rowTest 5) 2848 8 (by kernel_check_true)

private theorem tile_rows5_2856 : Holds (rowTest 5) 2856 2864 := @tile (rowTest 5) 2856 8 (by kernel_check_true)

private theorem tile_rows5_2864 : Holds (rowTest 5) 2864 2872 := @tile (rowTest 5) 2864 8 (by kernel_check_true)

private theorem tile_rows5_2872 : Holds (rowTest 5) 2872 2880 := @tile (rowTest 5) 2872 8 (by kernel_check_true)

theorem rows5_2560 : Holds (rowTest 5) 2560 2880 :=
  (join (join (join (join (join tile_rows5_2560 tile_rows5_2568) (join tile_rows5_2576 (join tile_rows5_2584 tile_rows5_2592))) (join (join tile_rows5_2600 tile_rows5_2608) (join tile_rows5_2616 (join tile_rows5_2624 tile_rows5_2632)))) (join (join (join tile_rows5_2640 tile_rows5_2648) (join tile_rows5_2656 (join tile_rows5_2664 tile_rows5_2672))) (join (join tile_rows5_2680 tile_rows5_2688) (join tile_rows5_2696 (join tile_rows5_2704 tile_rows5_2712))))) (join (join (join (join tile_rows5_2720 tile_rows5_2728) (join tile_rows5_2736 (join tile_rows5_2744 tile_rows5_2752))) (join (join tile_rows5_2760 tile_rows5_2768) (join tile_rows5_2776 (join tile_rows5_2784 tile_rows5_2792)))) (join (join (join tile_rows5_2800 tile_rows5_2808) (join tile_rows5_2816 (join tile_rows5_2824 tile_rows5_2832))) (join (join tile_rows5_2840 tile_rows5_2848) (join tile_rows5_2856 (join tile_rows5_2864 tile_rows5_2872))))))

private theorem tile_rows5_2880 : Holds (rowTest 5) 2880 2888 := @tile (rowTest 5) 2880 8 (by kernel_check_true)

private theorem tile_rows5_2888 : Holds (rowTest 5) 2888 2896 := @tile (rowTest 5) 2888 8 (by kernel_check_true)

private theorem tile_rows5_2896 : Holds (rowTest 5) 2896 2904 := @tile (rowTest 5) 2896 8 (by kernel_check_true)

private theorem tile_rows5_2904 : Holds (rowTest 5) 2904 2912 := @tile (rowTest 5) 2904 8 (by kernel_check_true)

private theorem tile_rows5_2912 : Holds (rowTest 5) 2912 2920 := @tile (rowTest 5) 2912 8 (by kernel_check_true)

private theorem tile_rows5_2920 : Holds (rowTest 5) 2920 2928 := @tile (rowTest 5) 2920 8 (by kernel_check_true)

private theorem tile_rows5_2928 : Holds (rowTest 5) 2928 2936 := @tile (rowTest 5) 2928 8 (by kernel_check_true)

private theorem tile_rows5_2936 : Holds (rowTest 5) 2936 2944 := @tile (rowTest 5) 2936 8 (by kernel_check_true)

private theorem tile_rows5_2944 : Holds (rowTest 5) 2944 2952 := @tile (rowTest 5) 2944 8 (by kernel_check_true)

private theorem tile_rows5_2952 : Holds (rowTest 5) 2952 2960 := @tile (rowTest 5) 2952 8 (by kernel_check_true)

private theorem tile_rows5_2960 : Holds (rowTest 5) 2960 2968 := @tile (rowTest 5) 2960 8 (by kernel_check_true)

private theorem tile_rows5_2968 : Holds (rowTest 5) 2968 2976 := @tile (rowTest 5) 2968 8 (by kernel_check_true)

private theorem tile_rows5_2976 : Holds (rowTest 5) 2976 2984 := @tile (rowTest 5) 2976 8 (by kernel_check_true)

private theorem tile_rows5_2984 : Holds (rowTest 5) 2984 2992 := @tile (rowTest 5) 2984 8 (by kernel_check_true)

private theorem tile_rows5_2992 : Holds (rowTest 5) 2992 3000 := @tile (rowTest 5) 2992 8 (by kernel_check_true)

private theorem tile_rows5_3000 : Holds (rowTest 5) 3000 3008 := @tile (rowTest 5) 3000 8 (by kernel_check_true)

private theorem tile_rows5_3008 : Holds (rowTest 5) 3008 3016 := @tile (rowTest 5) 3008 8 (by kernel_check_true)

private theorem tile_rows5_3016 : Holds (rowTest 5) 3016 3024 := @tile (rowTest 5) 3016 8 (by kernel_check_true)

private theorem tile_rows5_3024 : Holds (rowTest 5) 3024 3032 := @tile (rowTest 5) 3024 8 (by kernel_check_true)

private theorem tile_rows5_3032 : Holds (rowTest 5) 3032 3040 := @tile (rowTest 5) 3032 8 (by kernel_check_true)

private theorem tile_rows5_3040 : Holds (rowTest 5) 3040 3048 := @tile (rowTest 5) 3040 8 (by kernel_check_true)

private theorem tile_rows5_3048 : Holds (rowTest 5) 3048 3056 := @tile (rowTest 5) 3048 8 (by kernel_check_true)

private theorem tile_rows5_3056 : Holds (rowTest 5) 3056 3064 := @tile (rowTest 5) 3056 8 (by kernel_check_true)

private theorem tile_rows5_3064 : Holds (rowTest 5) 3064 3072 := @tile (rowTest 5) 3064 8 (by kernel_check_true)

private theorem tile_rows5_3072 : Holds (rowTest 5) 3072 3080 := @tile (rowTest 5) 3072 8 (by kernel_check_true)

private theorem tile_rows5_3080 : Holds (rowTest 5) 3080 3088 := @tile (rowTest 5) 3080 8 (by kernel_check_true)

private theorem tile_rows5_3088 : Holds (rowTest 5) 3088 3096 := @tile (rowTest 5) 3088 8 (by kernel_check_true)

private theorem tile_rows5_3096 : Holds (rowTest 5) 3096 3104 := @tile (rowTest 5) 3096 8 (by kernel_check_true)

private theorem tile_rows5_3104 : Holds (rowTest 5) 3104 3112 := @tile (rowTest 5) 3104 8 (by kernel_check_true)

private theorem tile_rows5_3112 : Holds (rowTest 5) 3112 3120 := @tile (rowTest 5) 3112 8 (by kernel_check_true)

private theorem tile_rows5_3120 : Holds (rowTest 5) 3120 3128 := @tile (rowTest 5) 3120 8 (by kernel_check_true)

private theorem tile_rows5_3128 : Holds (rowTest 5) 3128 3136 := @tile (rowTest 5) 3128 8 (by kernel_check_true)

private theorem tile_rows5_3136 : Holds (rowTest 5) 3136 3144 := @tile (rowTest 5) 3136 8 (by kernel_check_true)

private theorem tile_rows5_3144 : Holds (rowTest 5) 3144 3152 := @tile (rowTest 5) 3144 8 (by kernel_check_true)

private theorem tile_rows5_3152 : Holds (rowTest 5) 3152 3160 := @tile (rowTest 5) 3152 8 (by kernel_check_true)

private theorem tile_rows5_3160 : Holds (rowTest 5) 3160 3168 := @tile (rowTest 5) 3160 8 (by kernel_check_true)

private theorem tile_rows5_3168 : Holds (rowTest 5) 3168 3176 := @tile (rowTest 5) 3168 8 (by kernel_check_true)

private theorem tile_rows5_3176 : Holds (rowTest 5) 3176 3184 := @tile (rowTest 5) 3176 8 (by kernel_check_true)

private theorem tile_rows5_3184 : Holds (rowTest 5) 3184 3192 := @tile (rowTest 5) 3184 8 (by kernel_check_true)

private theorem tile_rows5_3192 : Holds (rowTest 5) 3192 3200 := @tile (rowTest 5) 3192 8 (by kernel_check_true)

theorem rows5_2880 : Holds (rowTest 5) 2880 3200 :=
  (join (join (join (join (join tile_rows5_2880 tile_rows5_2888) (join tile_rows5_2896 (join tile_rows5_2904 tile_rows5_2912))) (join (join tile_rows5_2920 tile_rows5_2928) (join tile_rows5_2936 (join tile_rows5_2944 tile_rows5_2952)))) (join (join (join tile_rows5_2960 tile_rows5_2968) (join tile_rows5_2976 (join tile_rows5_2984 tile_rows5_2992))) (join (join tile_rows5_3000 tile_rows5_3008) (join tile_rows5_3016 (join tile_rows5_3024 tile_rows5_3032))))) (join (join (join (join tile_rows5_3040 tile_rows5_3048) (join tile_rows5_3056 (join tile_rows5_3064 tile_rows5_3072))) (join (join tile_rows5_3080 tile_rows5_3088) (join tile_rows5_3096 (join tile_rows5_3104 tile_rows5_3112)))) (join (join (join tile_rows5_3120 tile_rows5_3128) (join tile_rows5_3136 (join tile_rows5_3144 tile_rows5_3152))) (join (join tile_rows5_3160 tile_rows5_3168) (join tile_rows5_3176 (join tile_rows5_3184 tile_rows5_3192))))))

end Levine.SpaceCensus.Archive
