import Levine.Quotient.Archive.Atlas
import Levine.Quotient.CensusActionsWide

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_maps_0 : Holds (wideChecked groupMap groupEdge) 0 32 := @tile (wideChecked groupMap groupEdge) 0 32 (by decide)

private theorem tile_maps_32 : Holds (wideChecked groupMap groupEdge) 32 64 := @tile (wideChecked groupMap groupEdge) 32 32 (by decide)

private theorem tile_maps_64 : Holds (wideChecked groupMap groupEdge) 64 96 := @tile (wideChecked groupMap groupEdge) 64 32 (by decide)

private theorem tile_maps_96 : Holds (wideChecked groupMap groupEdge) 96 128 := @tile (wideChecked groupMap groupEdge) 96 32 (by decide)

private theorem tile_maps_128 : Holds (wideChecked groupMap groupEdge) 128 160 := @tile (wideChecked groupMap groupEdge) 128 32 (by decide)

private theorem tile_maps_160 : Holds (wideChecked groupMap groupEdge) 160 192 := @tile (wideChecked groupMap groupEdge) 160 32 (by decide)

private theorem tile_maps_192 : Holds (wideChecked groupMap groupEdge) 192 224 := @tile (wideChecked groupMap groupEdge) 192 32 (by decide)

private theorem tile_maps_224 : Holds (wideChecked groupMap groupEdge) 224 256 := @tile (wideChecked groupMap groupEdge) 224 32 (by decide)

private theorem tile_maps_256 : Holds (wideChecked groupMap groupEdge) 256 288 := @tile (wideChecked groupMap groupEdge) 256 32 (by decide)

private theorem tile_maps_288 : Holds (wideChecked groupMap groupEdge) 288 320 := @tile (wideChecked groupMap groupEdge) 288 32 (by decide)

private theorem tile_maps_320 : Holds (wideChecked groupMap groupEdge) 320 352 := @tile (wideChecked groupMap groupEdge) 320 32 (by decide)

private theorem tile_maps_352 : Holds (wideChecked groupMap groupEdge) 352 384 := @tile (wideChecked groupMap groupEdge) 352 32 (by decide)

private theorem tile_maps_384 : Holds (wideChecked groupMap groupEdge) 384 416 := @tile (wideChecked groupMap groupEdge) 384 32 (by decide)

private theorem tile_maps_416 : Holds (wideChecked groupMap groupEdge) 416 448 := @tile (wideChecked groupMap groupEdge) 416 32 (by decide)

private theorem tile_maps_448 : Holds (wideChecked groupMap groupEdge) 448 480 := @tile (wideChecked groupMap groupEdge) 448 32 (by decide)

private theorem tile_maps_480 : Holds (wideChecked groupMap groupEdge) 480 512 := @tile (wideChecked groupMap groupEdge) 480 32 (by decide)

private theorem tile_maps_512 : Holds (wideChecked groupMap groupEdge) 512 544 := @tile (wideChecked groupMap groupEdge) 512 32 (by decide)

private theorem tile_maps_544 : Holds (wideChecked groupMap groupEdge) 544 576 := @tile (wideChecked groupMap groupEdge) 544 32 (by decide)

private theorem tile_maps_576 : Holds (wideChecked groupMap groupEdge) 576 608 := @tile (wideChecked groupMap groupEdge) 576 32 (by decide)

private theorem tile_maps_608 : Holds (wideChecked groupMap groupEdge) 608 640 := @tile (wideChecked groupMap groupEdge) 608 32 (by decide)

private theorem tile_maps_640 : Holds (wideChecked groupMap groupEdge) 640 672 := @tile (wideChecked groupMap groupEdge) 640 32 (by decide)

private theorem tile_maps_672 : Holds (wideChecked groupMap groupEdge) 672 704 := @tile (wideChecked groupMap groupEdge) 672 32 (by decide)

private theorem tile_maps_704 : Holds (wideChecked groupMap groupEdge) 704 736 := @tile (wideChecked groupMap groupEdge) 704 32 (by decide)

private theorem tile_maps_736 : Holds (wideChecked groupMap groupEdge) 736 768 := @tile (wideChecked groupMap groupEdge) 736 32 (by decide)

private theorem tile_maps_768 : Holds (wideChecked groupMap groupEdge) 768 800 := @tile (wideChecked groupMap groupEdge) 768 32 (by decide)

private theorem tile_maps_800 : Holds (wideChecked groupMap groupEdge) 800 832 := @tile (wideChecked groupMap groupEdge) 800 32 (by decide)

private theorem tile_maps_832 : Holds (wideChecked groupMap groupEdge) 832 864 := @tile (wideChecked groupMap groupEdge) 832 32 (by decide)

private theorem tile_maps_864 : Holds (wideChecked groupMap groupEdge) 864 896 := @tile (wideChecked groupMap groupEdge) 864 32 (by decide)

private theorem tile_maps_896 : Holds (wideChecked groupMap groupEdge) 896 928 := @tile (wideChecked groupMap groupEdge) 896 32 (by decide)

private theorem tile_maps_928 : Holds (wideChecked groupMap groupEdge) 928 960 := @tile (wideChecked groupMap groupEdge) 928 32 (by decide)

private theorem tile_maps_960 : Holds (wideChecked groupMap groupEdge) 960 992 := @tile (wideChecked groupMap groupEdge) 960 32 (by decide)

private theorem tile_maps_992 : Holds (wideChecked groupMap groupEdge) 992 1024 := @tile (wideChecked groupMap groupEdge) 992 32 (by decide)

theorem maps_0 : Holds (wideChecked groupMap groupEdge) 0 1024 :=
  (join (join (join (join (join tile_maps_0 tile_maps_32) (join tile_maps_64 tile_maps_96)) (join (join tile_maps_128 tile_maps_160) (join tile_maps_192 tile_maps_224))) (join (join (join tile_maps_256 tile_maps_288) (join tile_maps_320 tile_maps_352)) (join (join tile_maps_384 tile_maps_416) (join tile_maps_448 tile_maps_480)))) (join (join (join (join tile_maps_512 tile_maps_544) (join tile_maps_576 tile_maps_608)) (join (join tile_maps_640 tile_maps_672) (join tile_maps_704 tile_maps_736))) (join (join (join tile_maps_768 tile_maps_800) (join tile_maps_832 tile_maps_864)) (join (join tile_maps_896 tile_maps_928) (join tile_maps_960 tile_maps_992)))))

private theorem tile_maps_1024 : Holds (wideChecked groupMap groupEdge) 1024 1056 := @tile (wideChecked groupMap groupEdge) 1024 32 (by decide)

private theorem tile_maps_1056 : Holds (wideChecked groupMap groupEdge) 1056 1088 := @tile (wideChecked groupMap groupEdge) 1056 32 (by decide)

private theorem tile_maps_1088 : Holds (wideChecked groupMap groupEdge) 1088 1120 := @tile (wideChecked groupMap groupEdge) 1088 32 (by decide)

private theorem tile_maps_1120 : Holds (wideChecked groupMap groupEdge) 1120 1152 := @tile (wideChecked groupMap groupEdge) 1120 32 (by decide)

private theorem tile_maps_1152 : Holds (wideChecked groupMap groupEdge) 1152 1184 := @tile (wideChecked groupMap groupEdge) 1152 32 (by decide)

private theorem tile_maps_1184 : Holds (wideChecked groupMap groupEdge) 1184 1216 := @tile (wideChecked groupMap groupEdge) 1184 32 (by decide)

private theorem tile_maps_1216 : Holds (wideChecked groupMap groupEdge) 1216 1248 := @tile (wideChecked groupMap groupEdge) 1216 32 (by decide)

private theorem tile_maps_1248 : Holds (wideChecked groupMap groupEdge) 1248 1280 := @tile (wideChecked groupMap groupEdge) 1248 32 (by decide)

private theorem tile_maps_1280 : Holds (wideChecked groupMap groupEdge) 1280 1312 := @tile (wideChecked groupMap groupEdge) 1280 32 (by decide)

private theorem tile_maps_1312 : Holds (wideChecked groupMap groupEdge) 1312 1344 := @tile (wideChecked groupMap groupEdge) 1312 32 (by decide)

private theorem tile_maps_1344 : Holds (wideChecked groupMap groupEdge) 1344 1376 := @tile (wideChecked groupMap groupEdge) 1344 32 (by decide)

private theorem tile_maps_1376 : Holds (wideChecked groupMap groupEdge) 1376 1408 := @tile (wideChecked groupMap groupEdge) 1376 32 (by decide)

private theorem tile_maps_1408 : Holds (wideChecked groupMap groupEdge) 1408 1440 := @tile (wideChecked groupMap groupEdge) 1408 32 (by decide)

private theorem tile_maps_1440 : Holds (wideChecked groupMap groupEdge) 1440 1472 := @tile (wideChecked groupMap groupEdge) 1440 32 (by decide)

private theorem tile_maps_1472 : Holds (wideChecked groupMap groupEdge) 1472 1504 := @tile (wideChecked groupMap groupEdge) 1472 32 (by decide)

private theorem tile_maps_1504 : Holds (wideChecked groupMap groupEdge) 1504 1536 := @tile (wideChecked groupMap groupEdge) 1504 32 (by decide)

private theorem tile_maps_1536 : Holds (wideChecked groupMap groupEdge) 1536 1568 := @tile (wideChecked groupMap groupEdge) 1536 32 (by decide)

private theorem tile_maps_1568 : Holds (wideChecked groupMap groupEdge) 1568 1600 := @tile (wideChecked groupMap groupEdge) 1568 32 (by decide)

private theorem tile_maps_1600 : Holds (wideChecked groupMap groupEdge) 1600 1632 := @tile (wideChecked groupMap groupEdge) 1600 32 (by decide)

private theorem tile_maps_1632 : Holds (wideChecked groupMap groupEdge) 1632 1664 := @tile (wideChecked groupMap groupEdge) 1632 32 (by decide)

private theorem tile_maps_1664 : Holds (wideChecked groupMap groupEdge) 1664 1696 := @tile (wideChecked groupMap groupEdge) 1664 32 (by decide)

private theorem tile_maps_1696 : Holds (wideChecked groupMap groupEdge) 1696 1728 := @tile (wideChecked groupMap groupEdge) 1696 32 (by decide)

private theorem tile_maps_1728 : Holds (wideChecked groupMap groupEdge) 1728 1760 := @tile (wideChecked groupMap groupEdge) 1728 32 (by decide)

private theorem tile_maps_1760 : Holds (wideChecked groupMap groupEdge) 1760 1792 := @tile (wideChecked groupMap groupEdge) 1760 32 (by decide)

private theorem tile_maps_1792 : Holds (wideChecked groupMap groupEdge) 1792 1824 := @tile (wideChecked groupMap groupEdge) 1792 32 (by decide)

private theorem tile_maps_1824 : Holds (wideChecked groupMap groupEdge) 1824 1856 := @tile (wideChecked groupMap groupEdge) 1824 32 (by decide)

private theorem tile_maps_1856 : Holds (wideChecked groupMap groupEdge) 1856 1888 := @tile (wideChecked groupMap groupEdge) 1856 32 (by decide)

private theorem tile_maps_1888 : Holds (wideChecked groupMap groupEdge) 1888 1920 := @tile (wideChecked groupMap groupEdge) 1888 32 (by decide)

private theorem tile_maps_1920 : Holds (wideChecked groupMap groupEdge) 1920 1952 := @tile (wideChecked groupMap groupEdge) 1920 32 (by decide)

private theorem tile_maps_1952 : Holds (wideChecked groupMap groupEdge) 1952 1984 := @tile (wideChecked groupMap groupEdge) 1952 32 (by decide)

private theorem tile_maps_1984 : Holds (wideChecked groupMap groupEdge) 1984 2016 := @tile (wideChecked groupMap groupEdge) 1984 32 (by decide)

private theorem tile_maps_2016 : Holds (wideChecked groupMap groupEdge) 2016 2048 := @tile (wideChecked groupMap groupEdge) 2016 32 (by decide)

theorem maps_1024 : Holds (wideChecked groupMap groupEdge) 1024 2048 :=
  (join (join (join (join (join tile_maps_1024 tile_maps_1056) (join tile_maps_1088 tile_maps_1120)) (join (join tile_maps_1152 tile_maps_1184) (join tile_maps_1216 tile_maps_1248))) (join (join (join tile_maps_1280 tile_maps_1312) (join tile_maps_1344 tile_maps_1376)) (join (join tile_maps_1408 tile_maps_1440) (join tile_maps_1472 tile_maps_1504)))) (join (join (join (join tile_maps_1536 tile_maps_1568) (join tile_maps_1600 tile_maps_1632)) (join (join tile_maps_1664 tile_maps_1696) (join tile_maps_1728 tile_maps_1760))) (join (join (join tile_maps_1792 tile_maps_1824) (join tile_maps_1856 tile_maps_1888)) (join (join tile_maps_1920 tile_maps_1952) (join tile_maps_1984 tile_maps_2016)))))

private theorem tile_maps_2048 : Holds (wideChecked groupMap groupEdge) 2048 2080 := @tile (wideChecked groupMap groupEdge) 2048 32 (by decide)

private theorem tile_maps_2080 : Holds (wideChecked groupMap groupEdge) 2080 2112 := @tile (wideChecked groupMap groupEdge) 2080 32 (by decide)

private theorem tile_maps_2112 : Holds (wideChecked groupMap groupEdge) 2112 2144 := @tile (wideChecked groupMap groupEdge) 2112 32 (by decide)

private theorem tile_maps_2144 : Holds (wideChecked groupMap groupEdge) 2144 2176 := @tile (wideChecked groupMap groupEdge) 2144 32 (by decide)

private theorem tile_maps_2176 : Holds (wideChecked groupMap groupEdge) 2176 2208 := @tile (wideChecked groupMap groupEdge) 2176 32 (by decide)

private theorem tile_maps_2208 : Holds (wideChecked groupMap groupEdge) 2208 2240 := @tile (wideChecked groupMap groupEdge) 2208 32 (by decide)

private theorem tile_maps_2240 : Holds (wideChecked groupMap groupEdge) 2240 2272 := @tile (wideChecked groupMap groupEdge) 2240 32 (by decide)

private theorem tile_maps_2272 : Holds (wideChecked groupMap groupEdge) 2272 2304 := @tile (wideChecked groupMap groupEdge) 2272 32 (by decide)

private theorem tile_maps_2304 : Holds (wideChecked groupMap groupEdge) 2304 2336 := @tile (wideChecked groupMap groupEdge) 2304 32 (by decide)

private theorem tile_maps_2336 : Holds (wideChecked groupMap groupEdge) 2336 2368 := @tile (wideChecked groupMap groupEdge) 2336 32 (by decide)

private theorem tile_maps_2368 : Holds (wideChecked groupMap groupEdge) 2368 2400 := @tile (wideChecked groupMap groupEdge) 2368 32 (by decide)

private theorem tile_maps_2400 : Holds (wideChecked groupMap groupEdge) 2400 2432 := @tile (wideChecked groupMap groupEdge) 2400 32 (by decide)

private theorem tile_maps_2432 : Holds (wideChecked groupMap groupEdge) 2432 2464 := @tile (wideChecked groupMap groupEdge) 2432 32 (by decide)

private theorem tile_maps_2464 : Holds (wideChecked groupMap groupEdge) 2464 2496 := @tile (wideChecked groupMap groupEdge) 2464 32 (by decide)

private theorem tile_maps_2496 : Holds (wideChecked groupMap groupEdge) 2496 2528 := @tile (wideChecked groupMap groupEdge) 2496 32 (by decide)

private theorem tile_maps_2528 : Holds (wideChecked groupMap groupEdge) 2528 2560 := @tile (wideChecked groupMap groupEdge) 2528 32 (by decide)

private theorem tile_maps_2560 : Holds (wideChecked groupMap groupEdge) 2560 2592 := @tile (wideChecked groupMap groupEdge) 2560 32 (by decide)

private theorem tile_maps_2592 : Holds (wideChecked groupMap groupEdge) 2592 2624 := @tile (wideChecked groupMap groupEdge) 2592 32 (by decide)

private theorem tile_maps_2624 : Holds (wideChecked groupMap groupEdge) 2624 2656 := @tile (wideChecked groupMap groupEdge) 2624 32 (by decide)

private theorem tile_maps_2656 : Holds (wideChecked groupMap groupEdge) 2656 2688 := @tile (wideChecked groupMap groupEdge) 2656 32 (by decide)

private theorem tile_maps_2688 : Holds (wideChecked groupMap groupEdge) 2688 2720 := @tile (wideChecked groupMap groupEdge) 2688 32 (by decide)

private theorem tile_maps_2720 : Holds (wideChecked groupMap groupEdge) 2720 2752 := @tile (wideChecked groupMap groupEdge) 2720 32 (by decide)

private theorem tile_maps_2752 : Holds (wideChecked groupMap groupEdge) 2752 2784 := @tile (wideChecked groupMap groupEdge) 2752 32 (by decide)

private theorem tile_maps_2784 : Holds (wideChecked groupMap groupEdge) 2784 2816 := @tile (wideChecked groupMap groupEdge) 2784 32 (by decide)

private theorem tile_maps_2816 : Holds (wideChecked groupMap groupEdge) 2816 2848 := @tile (wideChecked groupMap groupEdge) 2816 32 (by decide)

private theorem tile_maps_2848 : Holds (wideChecked groupMap groupEdge) 2848 2880 := @tile (wideChecked groupMap groupEdge) 2848 32 (by decide)

private theorem tile_maps_2880 : Holds (wideChecked groupMap groupEdge) 2880 2912 := @tile (wideChecked groupMap groupEdge) 2880 32 (by decide)

private theorem tile_maps_2912 : Holds (wideChecked groupMap groupEdge) 2912 2944 := @tile (wideChecked groupMap groupEdge) 2912 32 (by decide)

private theorem tile_maps_2944 : Holds (wideChecked groupMap groupEdge) 2944 2976 := @tile (wideChecked groupMap groupEdge) 2944 32 (by decide)

private theorem tile_maps_2976 : Holds (wideChecked groupMap groupEdge) 2976 3008 := @tile (wideChecked groupMap groupEdge) 2976 32 (by decide)

private theorem tile_maps_3008 : Holds (wideChecked groupMap groupEdge) 3008 3040 := @tile (wideChecked groupMap groupEdge) 3008 32 (by decide)

private theorem tile_maps_3040 : Holds (wideChecked groupMap groupEdge) 3040 3072 := @tile (wideChecked groupMap groupEdge) 3040 32 (by decide)

theorem maps_2048 : Holds (wideChecked groupMap groupEdge) 2048 3072 :=
  (join (join (join (join (join tile_maps_2048 tile_maps_2080) (join tile_maps_2112 tile_maps_2144)) (join (join tile_maps_2176 tile_maps_2208) (join tile_maps_2240 tile_maps_2272))) (join (join (join tile_maps_2304 tile_maps_2336) (join tile_maps_2368 tile_maps_2400)) (join (join tile_maps_2432 tile_maps_2464) (join tile_maps_2496 tile_maps_2528)))) (join (join (join (join tile_maps_2560 tile_maps_2592) (join tile_maps_2624 tile_maps_2656)) (join (join tile_maps_2688 tile_maps_2720) (join tile_maps_2752 tile_maps_2784))) (join (join (join tile_maps_2816 tile_maps_2848) (join tile_maps_2880 tile_maps_2912)) (join (join tile_maps_2944 tile_maps_2976) (join tile_maps_3008 tile_maps_3040)))))

private theorem tile_maps_3072 : Holds (wideChecked groupMap groupEdge) 3072 3104 := @tile (wideChecked groupMap groupEdge) 3072 32 (by decide)

private theorem tile_maps_3104 : Holds (wideChecked groupMap groupEdge) 3104 3136 := @tile (wideChecked groupMap groupEdge) 3104 32 (by decide)

private theorem tile_maps_3136 : Holds (wideChecked groupMap groupEdge) 3136 3168 := @tile (wideChecked groupMap groupEdge) 3136 32 (by decide)

private theorem tile_maps_3168 : Holds (wideChecked groupMap groupEdge) 3168 3200 := @tile (wideChecked groupMap groupEdge) 3168 32 (by decide)

private theorem tile_maps_3200 : Holds (wideChecked groupMap groupEdge) 3200 3232 := @tile (wideChecked groupMap groupEdge) 3200 32 (by decide)

private theorem tile_maps_3232 : Holds (wideChecked groupMap groupEdge) 3232 3264 := @tile (wideChecked groupMap groupEdge) 3232 32 (by decide)

private theorem tile_maps_3264 : Holds (wideChecked groupMap groupEdge) 3264 3296 := @tile (wideChecked groupMap groupEdge) 3264 32 (by decide)

private theorem tile_maps_3296 : Holds (wideChecked groupMap groupEdge) 3296 3328 := @tile (wideChecked groupMap groupEdge) 3296 32 (by decide)

private theorem tile_maps_3328 : Holds (wideChecked groupMap groupEdge) 3328 3360 := @tile (wideChecked groupMap groupEdge) 3328 32 (by decide)

private theorem tile_maps_3360 : Holds (wideChecked groupMap groupEdge) 3360 3392 := @tile (wideChecked groupMap groupEdge) 3360 32 (by decide)

private theorem tile_maps_3392 : Holds (wideChecked groupMap groupEdge) 3392 3424 := @tile (wideChecked groupMap groupEdge) 3392 32 (by decide)

private theorem tile_maps_3424 : Holds (wideChecked groupMap groupEdge) 3424 3456 := @tile (wideChecked groupMap groupEdge) 3424 32 (by decide)

private theorem tile_maps_3456 : Holds (wideChecked groupMap groupEdge) 3456 3488 := @tile (wideChecked groupMap groupEdge) 3456 32 (by decide)

private theorem tile_maps_3488 : Holds (wideChecked groupMap groupEdge) 3488 3520 := @tile (wideChecked groupMap groupEdge) 3488 32 (by decide)

private theorem tile_maps_3520 : Holds (wideChecked groupMap groupEdge) 3520 3552 := @tile (wideChecked groupMap groupEdge) 3520 32 (by decide)

private theorem tile_maps_3552 : Holds (wideChecked groupMap groupEdge) 3552 3584 := @tile (wideChecked groupMap groupEdge) 3552 32 (by decide)

private theorem tile_maps_3584 : Holds (wideChecked groupMap groupEdge) 3584 3616 := @tile (wideChecked groupMap groupEdge) 3584 32 (by decide)

private theorem tile_maps_3616 : Holds (wideChecked groupMap groupEdge) 3616 3648 := @tile (wideChecked groupMap groupEdge) 3616 32 (by decide)

private theorem tile_maps_3648 : Holds (wideChecked groupMap groupEdge) 3648 3680 := @tile (wideChecked groupMap groupEdge) 3648 32 (by decide)

private theorem tile_maps_3680 : Holds (wideChecked groupMap groupEdge) 3680 3712 := @tile (wideChecked groupMap groupEdge) 3680 32 (by decide)

private theorem tile_maps_3712 : Holds (wideChecked groupMap groupEdge) 3712 3744 := @tile (wideChecked groupMap groupEdge) 3712 32 (by decide)

private theorem tile_maps_3744 : Holds (wideChecked groupMap groupEdge) 3744 3776 := @tile (wideChecked groupMap groupEdge) 3744 32 (by decide)

private theorem tile_maps_3776 : Holds (wideChecked groupMap groupEdge) 3776 3808 := @tile (wideChecked groupMap groupEdge) 3776 32 (by decide)

private theorem tile_maps_3808 : Holds (wideChecked groupMap groupEdge) 3808 3840 := @tile (wideChecked groupMap groupEdge) 3808 32 (by decide)

private theorem tile_maps_3840 : Holds (wideChecked groupMap groupEdge) 3840 3872 := @tile (wideChecked groupMap groupEdge) 3840 32 (by decide)

private theorem tile_maps_3872 : Holds (wideChecked groupMap groupEdge) 3872 3904 := @tile (wideChecked groupMap groupEdge) 3872 32 (by decide)

private theorem tile_maps_3904 : Holds (wideChecked groupMap groupEdge) 3904 3936 := @tile (wideChecked groupMap groupEdge) 3904 32 (by decide)

private theorem tile_maps_3936 : Holds (wideChecked groupMap groupEdge) 3936 3968 := @tile (wideChecked groupMap groupEdge) 3936 32 (by decide)

private theorem tile_maps_3968 : Holds (wideChecked groupMap groupEdge) 3968 4000 := @tile (wideChecked groupMap groupEdge) 3968 32 (by decide)

private theorem tile_maps_4000 : Holds (wideChecked groupMap groupEdge) 4000 4032 := @tile (wideChecked groupMap groupEdge) 4000 32 (by decide)

private theorem tile_maps_4032 : Holds (wideChecked groupMap groupEdge) 4032 4064 := @tile (wideChecked groupMap groupEdge) 4032 32 (by decide)

private theorem tile_maps_4064 : Holds (wideChecked groupMap groupEdge) 4064 4096 := @tile (wideChecked groupMap groupEdge) 4064 32 (by decide)

theorem maps_3072 : Holds (wideChecked groupMap groupEdge) 3072 4096 :=
  (join (join (join (join (join tile_maps_3072 tile_maps_3104) (join tile_maps_3136 tile_maps_3168)) (join (join tile_maps_3200 tile_maps_3232) (join tile_maps_3264 tile_maps_3296))) (join (join (join tile_maps_3328 tile_maps_3360) (join tile_maps_3392 tile_maps_3424)) (join (join tile_maps_3456 tile_maps_3488) (join tile_maps_3520 tile_maps_3552)))) (join (join (join (join tile_maps_3584 tile_maps_3616) (join tile_maps_3648 tile_maps_3680)) (join (join tile_maps_3712 tile_maps_3744) (join tile_maps_3776 tile_maps_3808))) (join (join (join tile_maps_3840 tile_maps_3872) (join tile_maps_3904 tile_maps_3936)) (join (join tile_maps_3968 tile_maps_4000) (join tile_maps_4032 tile_maps_4064)))))

end Levine.SpaceCensus.Archive
