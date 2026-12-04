import Levine.RankThreeLowModel
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile2560 : Holds test 2560 2564 :=
  @tile test 2560 4 (by kernel_check_true)

private theorem tile2564 : Holds test 2564 2568 :=
  @tile test 2564 4 (by kernel_check_true)

private theorem tile2568 : Holds test 2568 2572 :=
  @tile test 2568 4 (by kernel_check_true)

private theorem tile2572 : Holds test 2572 2576 :=
  @tile test 2572 4 (by kernel_check_true)

private theorem tile2576 : Holds test 2576 2580 :=
  @tile test 2576 4 (by kernel_check_true)

private theorem tile2580 : Holds test 2580 2584 :=
  @tile test 2580 4 (by kernel_check_true)

private theorem tile2584 : Holds test 2584 2588 :=
  @tile test 2584 4 (by kernel_check_true)

private theorem tile2588 : Holds test 2588 2592 :=
  @tile test 2588 4 (by kernel_check_true)

private theorem tile2592 : Holds test 2592 2596 :=
  @tile test 2592 4 (by kernel_check_true)

private theorem tile2596 : Holds test 2596 2600 :=
  @tile test 2596 4 (by kernel_check_true)

private theorem tile2600 : Holds test 2600 2604 :=
  @tile test 2600 4 (by kernel_check_true)

private theorem tile2604 : Holds test 2604 2608 :=
  @tile test 2604 4 (by kernel_check_true)

private theorem tile2608 : Holds test 2608 2612 :=
  @tile test 2608 4 (by kernel_check_true)

private theorem tile2612 : Holds test 2612 2616 :=
  @tile test 2612 4 (by kernel_check_true)

private theorem tile2616 : Holds test 2616 2620 :=
  @tile test 2616 4 (by kernel_check_true)

private theorem tile2620 : Holds test 2620 2624 :=
  @tile test 2620 4 (by kernel_check_true)

private theorem tile2624 : Holds test 2624 2628 :=
  @tile test 2624 4 (by kernel_check_true)

private theorem tile2628 : Holds test 2628 2632 :=
  @tile test 2628 4 (by kernel_check_true)

private theorem tile2632 : Holds test 2632 2636 :=
  @tile test 2632 4 (by kernel_check_true)

private theorem tile2636 : Holds test 2636 2640 :=
  @tile test 2636 4 (by kernel_check_true)

private theorem tile2640 : Holds test 2640 2644 :=
  @tile test 2640 4 (by kernel_check_true)

private theorem tile2644 : Holds test 2644 2648 :=
  @tile test 2644 4 (by kernel_check_true)

private theorem tile2648 : Holds test 2648 2652 :=
  @tile test 2648 4 (by kernel_check_true)

private theorem tile2652 : Holds test 2652 2656 :=
  @tile test 2652 4 (by kernel_check_true)

private theorem tile2656 : Holds test 2656 2660 :=
  @tile test 2656 4 (by kernel_check_true)

private theorem tile2660 : Holds test 2660 2664 :=
  @tile test 2660 4 (by kernel_check_true)

private theorem tile2664 : Holds test 2664 2668 :=
  @tile test 2664 4 (by kernel_check_true)

private theorem tile2668 : Holds test 2668 2672 :=
  @tile test 2668 4 (by kernel_check_true)

private theorem tile2672 : Holds test 2672 2676 :=
  @tile test 2672 4 (by kernel_check_true)

private theorem tile2676 : Holds test 2676 2680 :=
  @tile test 2676 4 (by kernel_check_true)

private theorem tile2680 : Holds test 2680 2684 :=
  @tile test 2680 4 (by kernel_check_true)

private theorem tile2684 : Holds test 2684 2688 :=
  @tile test 2684 4 (by kernel_check_true)

private theorem tile2688 : Holds test 2688 2692 :=
  @tile test 2688 4 (by kernel_check_true)

private theorem tile2692 : Holds test 2692 2696 :=
  @tile test 2692 4 (by kernel_check_true)

private theorem tile2696 : Holds test 2696 2700 :=
  @tile test 2696 4 (by kernel_check_true)

private theorem tile2700 : Holds test 2700 2704 :=
  @tile test 2700 4 (by kernel_check_true)

private theorem tile2704 : Holds test 2704 2708 :=
  @tile test 2704 4 (by kernel_check_true)

private theorem tile2708 : Holds test 2708 2712 :=
  @tile test 2708 4 (by kernel_check_true)

private theorem tile2712 : Holds test 2712 2716 :=
  @tile test 2712 4 (by kernel_check_true)

private theorem tile2716 : Holds test 2716 2720 :=
  @tile test 2716 4 (by kernel_check_true)

private theorem tile2720 : Holds test 2720 2724 :=
  @tile test 2720 4 (by kernel_check_true)

private theorem tile2724 : Holds test 2724 2728 :=
  @tile test 2724 4 (by kernel_check_true)

private theorem tile2728 : Holds test 2728 2732 :=
  @tile test 2728 4 (by kernel_check_true)

private theorem tile2732 : Holds test 2732 2736 :=
  @tile test 2732 4 (by kernel_check_true)

private theorem tile2736 : Holds test 2736 2740 :=
  @tile test 2736 4 (by kernel_check_true)

private theorem tile2740 : Holds test 2740 2744 :=
  @tile test 2740 4 (by kernel_check_true)

private theorem tile2744 : Holds test 2744 2748 :=
  @tile test 2744 4 (by kernel_check_true)

private theorem tile2748 : Holds test 2748 2752 :=
  @tile test 2748 4 (by kernel_check_true)

private theorem tile2752 : Holds test 2752 2756 :=
  @tile test 2752 4 (by kernel_check_true)

private theorem tile2756 : Holds test 2756 2760 :=
  @tile test 2756 4 (by kernel_check_true)

private theorem tile2760 : Holds test 2760 2764 :=
  @tile test 2760 4 (by kernel_check_true)

private theorem tile2764 : Holds test 2764 2768 :=
  @tile test 2764 4 (by kernel_check_true)

private theorem tile2768 : Holds test 2768 2772 :=
  @tile test 2768 4 (by kernel_check_true)

private theorem tile2772 : Holds test 2772 2776 :=
  @tile test 2772 4 (by kernel_check_true)

private theorem tile2776 : Holds test 2776 2780 :=
  @tile test 2776 4 (by kernel_check_true)

private theorem tile2780 : Holds test 2780 2784 :=
  @tile test 2780 4 (by kernel_check_true)

private theorem tile2784 : Holds test 2784 2788 :=
  @tile test 2784 4 (by kernel_check_true)

private theorem tile2788 : Holds test 2788 2792 :=
  @tile test 2788 4 (by kernel_check_true)

private theorem tile2792 : Holds test 2792 2796 :=
  @tile test 2792 4 (by kernel_check_true)

private theorem tile2796 : Holds test 2796 2800 :=
  @tile test 2796 4 (by kernel_check_true)

private theorem tile2800 : Holds test 2800 2804 :=
  @tile test 2800 4 (by kernel_check_true)

private theorem tile2804 : Holds test 2804 2808 :=
  @tile test 2804 4 (by kernel_check_true)

private theorem tile2808 : Holds test 2808 2812 :=
  @tile test 2808 4 (by kernel_check_true)

private theorem tile2812 : Holds test 2812 2816 :=
  @tile test 2812 4 (by kernel_check_true)

theorem rows2560 : Holds test 2560 2816 :=
  (join (join (join (join (join (join tile2560 tile2564) (join tile2568 tile2572)) (join (join tile2576 tile2580) (join tile2584 tile2588))) (join (join (join tile2592 tile2596) (join tile2600 tile2604)) (join (join tile2608 tile2612) (join tile2616 tile2620)))) (join (join (join (join tile2624 tile2628) (join tile2632 tile2636)) (join (join tile2640 tile2644) (join tile2648 tile2652))) (join (join (join tile2656 tile2660) (join tile2664 tile2668)) (join (join tile2672 tile2676) (join tile2680 tile2684))))) (join (join (join (join (join tile2688 tile2692) (join tile2696 tile2700)) (join (join tile2704 tile2708) (join tile2712 tile2716))) (join (join (join tile2720 tile2724) (join tile2728 tile2732)) (join (join tile2736 tile2740) (join tile2744 tile2748)))) (join (join (join (join tile2752 tile2756) (join tile2760 tile2764)) (join (join tile2768 tile2772) (join tile2776 tile2780))) (join (join (join tile2784 tile2788) (join tile2792 tile2796)) (join (join tile2800 tile2804) (join tile2808 tile2812))))))

end Levine.RankThreeLowModel
