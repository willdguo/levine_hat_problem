import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile2816 : Holds test 2816 2820 :=
  @tile test 2816 4 (by kernel_check_true)

private theorem tile2820 : Holds test 2820 2824 :=
  @tile test 2820 4 (by kernel_check_true)

private theorem tile2824 : Holds test 2824 2828 :=
  @tile test 2824 4 (by kernel_check_true)

private theorem tile2828 : Holds test 2828 2832 :=
  @tile test 2828 4 (by kernel_check_true)

private theorem tile2832 : Holds test 2832 2836 :=
  @tile test 2832 4 (by kernel_check_true)

private theorem tile2836 : Holds test 2836 2840 :=
  @tile test 2836 4 (by kernel_check_true)

private theorem tile2840 : Holds test 2840 2844 :=
  @tile test 2840 4 (by kernel_check_true)

private theorem tile2844 : Holds test 2844 2848 :=
  @tile test 2844 4 (by kernel_check_true)

private theorem tile2848 : Holds test 2848 2852 :=
  @tile test 2848 4 (by kernel_check_true)

private theorem tile2852 : Holds test 2852 2856 :=
  @tile test 2852 4 (by kernel_check_true)

private theorem tile2856 : Holds test 2856 2860 :=
  @tile test 2856 4 (by kernel_check_true)

private theorem tile2860 : Holds test 2860 2864 :=
  @tile test 2860 4 (by kernel_check_true)

private theorem tile2864 : Holds test 2864 2868 :=
  @tile test 2864 4 (by kernel_check_true)

private theorem tile2868 : Holds test 2868 2872 :=
  @tile test 2868 4 (by kernel_check_true)

private theorem tile2872 : Holds test 2872 2876 :=
  @tile test 2872 4 (by kernel_check_true)

private theorem tile2876 : Holds test 2876 2880 :=
  @tile test 2876 4 (by kernel_check_true)

private theorem tile2880 : Holds test 2880 2884 :=
  @tile test 2880 4 (by kernel_check_true)

private theorem tile2884 : Holds test 2884 2888 :=
  @tile test 2884 4 (by kernel_check_true)

private theorem tile2888 : Holds test 2888 2892 :=
  @tile test 2888 4 (by kernel_check_true)

private theorem tile2892 : Holds test 2892 2896 :=
  @tile test 2892 4 (by kernel_check_true)

private theorem tile2896 : Holds test 2896 2900 :=
  @tile test 2896 4 (by kernel_check_true)

private theorem tile2900 : Holds test 2900 2904 :=
  @tile test 2900 4 (by kernel_check_true)

private theorem tile2904 : Holds test 2904 2908 :=
  @tile test 2904 4 (by kernel_check_true)

private theorem tile2908 : Holds test 2908 2912 :=
  @tile test 2908 4 (by kernel_check_true)

private theorem tile2912 : Holds test 2912 2916 :=
  @tile test 2912 4 (by kernel_check_true)

private theorem tile2916 : Holds test 2916 2917 :=
  @tile test 2916 1 (by kernel_check_true)

private theorem tile2917 : Holds test 2917 2918 :=
  @tile test 2917 1 (by kernel_check_true)

private theorem tile2918 : Holds test 2918 2919 :=
  @tile test 2918 1 (by kernel_check_true)

private theorem tile2919 : Holds test 2919 2920 :=
  @tile test 2919 1 (by kernel_check_true)

private theorem tile2920 : Holds test 2920 2924 :=
  @tile test 2920 4 (by kernel_check_true)

private theorem tile2924 : Holds test 2924 2928 :=
  @tile test 2924 4 (by kernel_check_true)

private theorem tile2928 : Holds test 2928 2932 :=
  @tile test 2928 4 (by kernel_check_true)

private theorem tile2932 : Holds test 2932 2936 :=
  @tile test 2932 4 (by kernel_check_true)

private theorem tile2936 : Holds test 2936 2940 :=
  @tile test 2936 4 (by kernel_check_true)

private theorem tile2940 : Holds test 2940 2944 :=
  @tile test 2940 4 (by kernel_check_true)

private theorem tile2944 : Holds test 2944 2948 :=
  @tile test 2944 4 (by kernel_check_true)

private theorem tile2948 : Holds test 2948 2952 :=
  @tile test 2948 4 (by kernel_check_true)

private theorem tile2952 : Holds test 2952 2956 :=
  @tile test 2952 4 (by kernel_check_true)

private theorem tile2956 : Holds test 2956 2960 :=
  @tile test 2956 4 (by kernel_check_true)

private theorem tile2960 : Holds test 2960 2964 :=
  @tile test 2960 4 (by kernel_check_true)

private theorem tile2964 : Holds test 2964 2968 :=
  @tile test 2964 4 (by kernel_check_true)

private theorem tile2968 : Holds test 2968 2972 :=
  @tile test 2968 4 (by kernel_check_true)

private theorem tile2972 : Holds test 2972 2976 :=
  @tile test 2972 4 (by kernel_check_true)

private theorem tile2976 : Holds test 2976 2980 :=
  @tile test 2976 4 (by kernel_check_true)

private theorem tile2980 : Holds test 2980 2984 :=
  @tile test 2980 4 (by kernel_check_true)

private theorem tile2984 : Holds test 2984 2988 :=
  @tile test 2984 4 (by kernel_check_true)

private theorem tile2988 : Holds test 2988 2992 :=
  @tile test 2988 4 (by kernel_check_true)

private theorem tile2992 : Holds test 2992 2996 :=
  @tile test 2992 4 (by kernel_check_true)

private theorem tile2996 : Holds test 2996 3000 :=
  @tile test 2996 4 (by kernel_check_true)

private theorem tile3000 : Holds test 3000 3004 :=
  @tile test 3000 4 (by kernel_check_true)

private theorem tile3004 : Holds test 3004 3008 :=
  @tile test 3004 4 (by kernel_check_true)

private theorem tile3008 : Holds test 3008 3012 :=
  @tile test 3008 4 (by kernel_check_true)

private theorem tile3012 : Holds test 3012 3016 :=
  @tile test 3012 4 (by kernel_check_true)

private theorem tile3016 : Holds test 3016 3020 :=
  @tile test 3016 4 (by kernel_check_true)

private theorem tile3020 : Holds test 3020 3024 :=
  @tile test 3020 4 (by kernel_check_true)

private theorem tile3024 : Holds test 3024 3028 :=
  @tile test 3024 4 (by kernel_check_true)

private theorem tile3028 : Holds test 3028 3032 :=
  @tile test 3028 4 (by kernel_check_true)

private theorem tile3032 : Holds test 3032 3036 :=
  @tile test 3032 4 (by kernel_check_true)

private theorem tile3036 : Holds test 3036 3040 :=
  @tile test 3036 4 (by kernel_check_true)

private theorem tile3040 : Holds test 3040 3044 :=
  @tile test 3040 4 (by kernel_check_true)

private theorem tile3044 : Holds test 3044 3048 :=
  @tile test 3044 4 (by kernel_check_true)

private theorem tile3048 : Holds test 3048 3052 :=
  @tile test 3048 4 (by kernel_check_true)

private theorem tile3052 : Holds test 3052 3053 :=
  @tile test 3052 1 (by kernel_check_true)

private theorem tile3053 : Holds test 3053 3054 :=
  @tile test 3053 1 (by kernel_check_true)

private theorem tile3054 : Holds test 3054 3055 :=
  @tile test 3054 1 (by kernel_check_true)

private theorem tile3055 : Holds test 3055 3056 :=
  @tile test 3055 1 (by kernel_check_true)

private theorem tile3056 : Holds test 3056 3060 :=
  @tile test 3056 4 (by kernel_check_true)

private theorem tile3060 : Holds test 3060 3064 :=
  @tile test 3060 4 (by kernel_check_true)

private theorem tile3064 : Holds test 3064 3068 :=
  @tile test 3064 4 (by kernel_check_true)

private theorem tile3068 : Holds test 3068 3072 :=
  @tile test 3068 4 (by kernel_check_true)

theorem rows2816 : Holds test 2816 3072 :=
  (join (join (join (join (join (join tile2816 tile2820) (join tile2824 tile2828)) (join (join tile2832 tile2836) (join tile2840 tile2844))) (join (join (join tile2848 tile2852) (join tile2856 tile2860)) (join (join tile2864 tile2868) (join tile2872 (join tile2876 tile2880))))) (join (join (join (join tile2884 tile2888) (join tile2892 tile2896)) (join (join tile2900 tile2904) (join tile2908 (join tile2912 tile2916)))) (join (join (join tile2917 tile2918) (join tile2919 tile2920)) (join (join tile2924 tile2928) (join tile2932 (join tile2936 tile2940)))))) (join (join (join (join (join tile2944 tile2948) (join tile2952 tile2956)) (join (join tile2960 tile2964) (join tile2968 tile2972))) (join (join (join tile2976 tile2980) (join tile2984 tile2988)) (join (join tile2992 tile2996) (join tile3000 (join tile3004 tile3008))))) (join (join (join (join tile3012 tile3016) (join tile3020 tile3024)) (join (join tile3028 tile3032) (join tile3036 (join tile3040 tile3044)))) (join (join (join tile3048 tile3052) (join tile3053 tile3054)) (join (join tile3055 tile3056) (join tile3060 (join tile3064 tile3068)))))))

end Levine.RankThreeLowModel
