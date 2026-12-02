import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem dimTile0 : Holds (rankTest 5) 0 64 := @tile (rankTest 5) 0 64 (by decide)

private theorem dimTile64 : Holds (rankTest 5) 64 128 := @tile (rankTest 5) 64 64 (by decide)

private theorem dimTile128 : Holds (rankTest 5) 128 192 := @tile (rankTest 5) 128 64 (by decide)

private theorem dimTile192 : Holds (rankTest 5) 192 256 := @tile (rankTest 5) 192 64 (by decide)

private theorem dimTile256 : Holds (rankTest 5) 256 320 := @tile (rankTest 5) 256 64 (by decide)

private theorem dimTile320 : Holds (rankTest 5) 320 384 := @tile (rankTest 5) 320 64 (by decide)

private theorem dimTile384 : Holds (rankTest 5) 384 448 := @tile (rankTest 5) 384 64 (by decide)

private theorem dimTile448 : Holds (rankTest 5) 448 512 := @tile (rankTest 5) 448 64 (by decide)

private theorem dimTile512 : Holds (rankTest 5) 512 576 := @tile (rankTest 5) 512 64 (by decide)

private theorem dimTile576 : Holds (rankTest 5) 576 640 := @tile (rankTest 5) 576 64 (by decide)

private theorem dimTile640 : Holds (rankTest 5) 640 704 := @tile (rankTest 5) 640 64 (by decide)

private theorem dimTile704 : Holds (rankTest 5) 704 768 := @tile (rankTest 5) 704 64 (by decide)

private theorem dimTile768 : Holds (rankTest 5) 768 832 := @tile (rankTest 5) 768 64 (by decide)

private theorem dimTile832 : Holds (rankTest 5) 832 896 := @tile (rankTest 5) 832 64 (by decide)

private theorem dimTile896 : Holds (rankTest 5) 896 960 := @tile (rankTest 5) 896 64 (by decide)

private theorem dimTile960 : Holds (rankTest 5) 960 1024 := @tile (rankTest 5) 960 64 (by decide)

private theorem dimTile1024 : Holds (rankTest 5) 1024 1088 := @tile (rankTest 5) 1024 64 (by decide)

private theorem dimTile1088 : Holds (rankTest 5) 1088 1152 := @tile (rankTest 5) 1088 64 (by decide)

private theorem dimTile1152 : Holds (rankTest 5) 1152 1216 := @tile (rankTest 5) 1152 64 (by decide)

private theorem dimTile1216 : Holds (rankTest 5) 1216 1280 := @tile (rankTest 5) 1216 64 (by decide)

private theorem dimTile1280 : Holds (rankTest 5) 1280 1344 := @tile (rankTest 5) 1280 64 (by decide)

private theorem dimTile1344 : Holds (rankTest 5) 1344 1408 := @tile (rankTest 5) 1344 64 (by decide)

private theorem dimTile1408 : Holds (rankTest 5) 1408 1472 := @tile (rankTest 5) 1408 64 (by decide)

private theorem dimTile1472 : Holds (rankTest 5) 1472 1536 := @tile (rankTest 5) 1472 64 (by decide)

private theorem dimTile1536 : Holds (rankTest 5) 1536 1600 := @tile (rankTest 5) 1536 64 (by decide)

private theorem dimTile1600 : Holds (rankTest 5) 1600 1664 := @tile (rankTest 5) 1600 64 (by decide)

private theorem dimTile1664 : Holds (rankTest 5) 1664 1728 := @tile (rankTest 5) 1664 64 (by decide)

private theorem dimTile1728 : Holds (rankTest 5) 1728 1792 := @tile (rankTest 5) 1728 64 (by decide)

private theorem dimTile1792 : Holds (rankTest 5) 1792 1856 := @tile (rankTest 5) 1792 64 (by decide)

private theorem dimTile1856 : Holds (rankTest 5) 1856 1920 := @tile (rankTest 5) 1856 64 (by decide)

private theorem dimTile1920 : Holds (rankTest 5) 1920 1984 := @tile (rankTest 5) 1920 64 (by decide)

private theorem dimTile1984 : Holds (rankTest 5) 1984 2048 := @tile (rankTest 5) 1984 64 (by decide)

private theorem dimTile2048 : Holds (rankTest 5) 2048 2112 := @tile (rankTest 5) 2048 64 (by decide)

private theorem dimTile2112 : Holds (rankTest 5) 2112 2176 := @tile (rankTest 5) 2112 64 (by decide)

private theorem dimTile2176 : Holds (rankTest 5) 2176 2240 := @tile (rankTest 5) 2176 64 (by decide)

private theorem dimTile2240 : Holds (rankTest 5) 2240 2304 := @tile (rankTest 5) 2240 64 (by decide)

private theorem dimTile2304 : Holds (rankTest 5) 2304 2368 := @tile (rankTest 5) 2304 64 (by decide)

private theorem dimTile2368 : Holds (rankTest 5) 2368 2432 := @tile (rankTest 5) 2368 64 (by decide)

private theorem dimTile2432 : Holds (rankTest 5) 2432 2496 := @tile (rankTest 5) 2432 64 (by decide)

private theorem dimTile2496 : Holds (rankTest 5) 2496 2560 := @tile (rankTest 5) 2496 64 (by decide)

private theorem dimTile2560 : Holds (rankTest 5) 2560 2624 := @tile (rankTest 5) 2560 64 (by decide)

private theorem dimTile2624 : Holds (rankTest 5) 2624 2688 := @tile (rankTest 5) 2624 64 (by decide)

private theorem dimTile2688 : Holds (rankTest 5) 2688 2752 := @tile (rankTest 5) 2688 64 (by decide)

private theorem dimTile2752 : Holds (rankTest 5) 2752 2816 := @tile (rankTest 5) 2752 64 (by decide)

private theorem dimTile2816 : Holds (rankTest 5) 2816 2880 := @tile (rankTest 5) 2816 64 (by decide)

private theorem dimTile2880 : Holds (rankTest 5) 2880 2944 := @tile (rankTest 5) 2880 64 (by decide)

private theorem dimTile2944 : Holds (rankTest 5) 2944 3008 := @tile (rankTest 5) 2944 64 (by decide)

private theorem dimTile3008 : Holds (rankTest 5) 3008 3072 := @tile (rankTest 5) 3008 64 (by decide)

private theorem dimTile3072 : Holds (rankTest 5) 3072 3136 := @tile (rankTest 5) 3072 64 (by decide)

private theorem dimTile3136 : Holds (rankTest 5) 3136 3200 := @tile (rankTest 5) 3136 64 (by decide)

private theorem dimTile3200 : Holds (rankTest 5) 3200 3264 := @tile (rankTest 5) 3200 64 (by decide)

private theorem dimTile3264 : Holds (rankTest 5) 3264 3328 := @tile (rankTest 5) 3264 64 (by decide)

private theorem dimTile3328 : Holds (rankTest 5) 3328 3392 := @tile (rankTest 5) 3328 64 (by decide)

private theorem dimTile3392 : Holds (rankTest 5) 3392 3456 := @tile (rankTest 5) 3392 64 (by decide)

private theorem dimTile3456 : Holds (rankTest 5) 3456 3520 := @tile (rankTest 5) 3456 64 (by decide)

private theorem dimTile3520 : Holds (rankTest 5) 3520 3584 := @tile (rankTest 5) 3520 64 (by decide)

private theorem dimTile3584 : Holds (rankTest 5) 3584 3648 := @tile (rankTest 5) 3584 64 (by decide)

private theorem dimTile3648 : Holds (rankTest 5) 3648 3712 := @tile (rankTest 5) 3648 64 (by decide)

private theorem dimTile3712 : Holds (rankTest 5) 3712 3776 := @tile (rankTest 5) 3712 64 (by decide)

private theorem dimTile3776 : Holds (rankTest 5) 3776 3840 := @tile (rankTest 5) 3776 64 (by decide)

private theorem dimTile3840 : Holds (rankTest 5) 3840 3904 := @tile (rankTest 5) 3840 64 (by decide)

private theorem dimTile3904 : Holds (rankTest 5) 3904 3968 := @tile (rankTest 5) 3904 64 (by decide)

private theorem dimTile3968 : Holds (rankTest 5) 3968 4032 := @tile (rankTest 5) 3968 64 (by decide)

private theorem dimTile4032 : Holds (rankTest 5) 4032 4096 := @tile (rankTest 5) 4032 64 (by decide)

private theorem dimTile4096 : Holds (rankTest 5) 4096 4160 := @tile (rankTest 5) 4096 64 (by decide)

private theorem dimTile4160 : Holds (rankTest 5) 4160 4224 := @tile (rankTest 5) 4160 64 (by decide)

private theorem dimTile4224 : Holds (rankTest 5) 4224 4288 := @tile (rankTest 5) 4224 64 (by decide)

private theorem dimTile4288 : Holds (rankTest 5) 4288 4349 := @tile (rankTest 5) 4288 61 (by decide)

theorem dims5 : Holds (rankTest 5) 0 (count 5) :=
  (join (join (join (join (join (join dimTile0 dimTile64) (join dimTile128 dimTile192)) (join (join dimTile256 dimTile320) (join dimTile384 dimTile448))) (join (join (join dimTile512 dimTile576) (join dimTile640 dimTile704)) (join (join dimTile768 dimTile832) (join dimTile896 (join dimTile960 dimTile1024))))) (join (join (join (join dimTile1088 dimTile1152) (join dimTile1216 dimTile1280)) (join (join dimTile1344 dimTile1408) (join dimTile1472 dimTile1536))) (join (join (join dimTile1600 dimTile1664) (join dimTile1728 dimTile1792)) (join (join dimTile1856 dimTile1920) (join dimTile1984 (join dimTile2048 dimTile2112)))))) (join (join (join (join (join dimTile2176 dimTile2240) (join dimTile2304 dimTile2368)) (join (join dimTile2432 dimTile2496) (join dimTile2560 dimTile2624))) (join (join (join dimTile2688 dimTile2752) (join dimTile2816 dimTile2880)) (join (join dimTile2944 dimTile3008) (join dimTile3072 (join dimTile3136 dimTile3200))))) (join (join (join (join dimTile3264 dimTile3328) (join dimTile3392 dimTile3456)) (join (join dimTile3520 dimTile3584) (join dimTile3648 dimTile3712))) (join (join (join dimTile3776 dimTile3840) (join dimTile3904 dimTile3968)) (join (join dimTile4032 dimTile4096) (join dimTile4160 (join dimTile4224 dimTile4288)))))))

end Levine.SpaceCensus.Archive
