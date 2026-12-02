import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem dimTile0 : Holds (rankTest 4) 0 64 := @tile (rankTest 4) 0 64 (by decide)

private theorem dimTile64 : Holds (rankTest 4) 64 128 := @tile (rankTest 4) 64 64 (by decide)

private theorem dimTile128 : Holds (rankTest 4) 128 192 := @tile (rankTest 4) 128 64 (by decide)

private theorem dimTile192 : Holds (rankTest 4) 192 256 := @tile (rankTest 4) 192 64 (by decide)

private theorem dimTile256 : Holds (rankTest 4) 256 320 := @tile (rankTest 4) 256 64 (by decide)

private theorem dimTile320 : Holds (rankTest 4) 320 384 := @tile (rankTest 4) 320 64 (by decide)

private theorem dimTile384 : Holds (rankTest 4) 384 448 := @tile (rankTest 4) 384 64 (by decide)

private theorem dimTile448 : Holds (rankTest 4) 448 512 := @tile (rankTest 4) 448 64 (by decide)

private theorem dimTile512 : Holds (rankTest 4) 512 576 := @tile (rankTest 4) 512 64 (by decide)

private theorem dimTile576 : Holds (rankTest 4) 576 640 := @tile (rankTest 4) 576 64 (by decide)

private theorem dimTile640 : Holds (rankTest 4) 640 704 := @tile (rankTest 4) 640 64 (by decide)

private theorem dimTile704 : Holds (rankTest 4) 704 768 := @tile (rankTest 4) 704 64 (by decide)

private theorem dimTile768 : Holds (rankTest 4) 768 832 := @tile (rankTest 4) 768 64 (by decide)

private theorem dimTile832 : Holds (rankTest 4) 832 896 := @tile (rankTest 4) 832 64 (by decide)

private theorem dimTile896 : Holds (rankTest 4) 896 960 := @tile (rankTest 4) 896 64 (by decide)

private theorem dimTile960 : Holds (rankTest 4) 960 1024 := @tile (rankTest 4) 960 64 (by decide)

private theorem dimTile1024 : Holds (rankTest 4) 1024 1088 := @tile (rankTest 4) 1024 64 (by decide)

private theorem dimTile1088 : Holds (rankTest 4) 1088 1152 := @tile (rankTest 4) 1088 64 (by decide)

private theorem dimTile1152 : Holds (rankTest 4) 1152 1216 := @tile (rankTest 4) 1152 64 (by decide)

private theorem dimTile1216 : Holds (rankTest 4) 1216 1280 := @tile (rankTest 4) 1216 64 (by decide)

private theorem dimTile1280 : Holds (rankTest 4) 1280 1344 := @tile (rankTest 4) 1280 64 (by decide)

private theorem dimTile1344 : Holds (rankTest 4) 1344 1408 := @tile (rankTest 4) 1344 64 (by decide)

private theorem dimTile1408 : Holds (rankTest 4) 1408 1472 := @tile (rankTest 4) 1408 64 (by decide)

private theorem dimTile1472 : Holds (rankTest 4) 1472 1536 := @tile (rankTest 4) 1472 64 (by decide)

private theorem dimTile1536 : Holds (rankTest 4) 1536 1600 := @tile (rankTest 4) 1536 64 (by decide)

private theorem dimTile1600 : Holds (rankTest 4) 1600 1664 := @tile (rankTest 4) 1600 64 (by decide)

private theorem dimTile1664 : Holds (rankTest 4) 1664 1728 := @tile (rankTest 4) 1664 64 (by decide)

private theorem dimTile1728 : Holds (rankTest 4) 1728 1792 := @tile (rankTest 4) 1728 64 (by decide)

private theorem dimTile1792 : Holds (rankTest 4) 1792 1856 := @tile (rankTest 4) 1792 64 (by decide)

private theorem dimTile1856 : Holds (rankTest 4) 1856 1920 := @tile (rankTest 4) 1856 64 (by decide)

private theorem dimTile1920 : Holds (rankTest 4) 1920 1984 := @tile (rankTest 4) 1920 64 (by decide)

private theorem dimTile1984 : Holds (rankTest 4) 1984 2048 := @tile (rankTest 4) 1984 64 (by decide)

private theorem dimTile2048 : Holds (rankTest 4) 2048 2112 := @tile (rankTest 4) 2048 64 (by decide)

private theorem dimTile2112 : Holds (rankTest 4) 2112 2176 := @tile (rankTest 4) 2112 64 (by decide)

private theorem dimTile2176 : Holds (rankTest 4) 2176 2240 := @tile (rankTest 4) 2176 64 (by decide)

private theorem dimTile2240 : Holds (rankTest 4) 2240 2304 := @tile (rankTest 4) 2240 64 (by decide)

private theorem dimTile2304 : Holds (rankTest 4) 2304 2368 := @tile (rankTest 4) 2304 64 (by decide)

private theorem dimTile2368 : Holds (rankTest 4) 2368 2432 := @tile (rankTest 4) 2368 64 (by decide)

private theorem dimTile2432 : Holds (rankTest 4) 2432 2496 := @tile (rankTest 4) 2432 64 (by decide)

private theorem dimTile2496 : Holds (rankTest 4) 2496 2560 := @tile (rankTest 4) 2496 64 (by decide)

private theorem dimTile2560 : Holds (rankTest 4) 2560 2624 := @tile (rankTest 4) 2560 64 (by decide)

private theorem dimTile2624 : Holds (rankTest 4) 2624 2688 := @tile (rankTest 4) 2624 64 (by decide)

private theorem dimTile2688 : Holds (rankTest 4) 2688 2752 := @tile (rankTest 4) 2688 64 (by decide)

private theorem dimTile2752 : Holds (rankTest 4) 2752 2816 := @tile (rankTest 4) 2752 64 (by decide)

private theorem dimTile2816 : Holds (rankTest 4) 2816 2880 := @tile (rankTest 4) 2816 64 (by decide)

private theorem dimTile2880 : Holds (rankTest 4) 2880 2944 := @tile (rankTest 4) 2880 64 (by decide)

private theorem dimTile2944 : Holds (rankTest 4) 2944 3008 := @tile (rankTest 4) 2944 64 (by decide)

private theorem dimTile3008 : Holds (rankTest 4) 3008 3072 := @tile (rankTest 4) 3008 64 (by decide)

private theorem dimTile3072 : Holds (rankTest 4) 3072 3136 := @tile (rankTest 4) 3072 64 (by decide)

private theorem dimTile3136 : Holds (rankTest 4) 3136 3200 := @tile (rankTest 4) 3136 64 (by decide)

private theorem dimTile3200 : Holds (rankTest 4) 3200 3264 := @tile (rankTest 4) 3200 64 (by decide)

private theorem dimTile3264 : Holds (rankTest 4) 3264 3328 := @tile (rankTest 4) 3264 64 (by decide)

private theorem dimTile3328 : Holds (rankTest 4) 3328 3392 := @tile (rankTest 4) 3328 64 (by decide)

private theorem dimTile3392 : Holds (rankTest 4) 3392 3456 := @tile (rankTest 4) 3392 64 (by decide)

private theorem dimTile3456 : Holds (rankTest 4) 3456 3520 := @tile (rankTest 4) 3456 64 (by decide)

private theorem dimTile3520 : Holds (rankTest 4) 3520 3584 := @tile (rankTest 4) 3520 64 (by decide)

private theorem dimTile3584 : Holds (rankTest 4) 3584 3648 := @tile (rankTest 4) 3584 64 (by decide)

private theorem dimTile3648 : Holds (rankTest 4) 3648 3712 := @tile (rankTest 4) 3648 64 (by decide)

private theorem dimTile3712 : Holds (rankTest 4) 3712 3776 := @tile (rankTest 4) 3712 64 (by decide)

private theorem dimTile3776 : Holds (rankTest 4) 3776 3840 := @tile (rankTest 4) 3776 64 (by decide)

private theorem dimTile3840 : Holds (rankTest 4) 3840 3904 := @tile (rankTest 4) 3840 64 (by decide)

private theorem dimTile3904 : Holds (rankTest 4) 3904 3968 := @tile (rankTest 4) 3904 64 (by decide)

private theorem dimTile3968 : Holds (rankTest 4) 3968 4032 := @tile (rankTest 4) 3968 64 (by decide)

private theorem dimTile4032 : Holds (rankTest 4) 4032 4096 := @tile (rankTest 4) 4032 64 (by decide)

private theorem dimTile4096 : Holds (rankTest 4) 4096 4160 := @tile (rankTest 4) 4096 64 (by decide)

private theorem dimTile4160 : Holds (rankTest 4) 4160 4224 := @tile (rankTest 4) 4160 64 (by decide)

private theorem dimTile4224 : Holds (rankTest 4) 4224 4288 := @tile (rankTest 4) 4224 64 (by decide)

private theorem dimTile4288 : Holds (rankTest 4) 4288 4352 := @tile (rankTest 4) 4288 64 (by decide)

private theorem dimTile4352 : Holds (rankTest 4) 4352 4416 := @tile (rankTest 4) 4352 64 (by decide)

private theorem dimTile4416 : Holds (rankTest 4) 4416 4480 := @tile (rankTest 4) 4416 64 (by decide)

private theorem dimTile4480 : Holds (rankTest 4) 4480 4544 := @tile (rankTest 4) 4480 64 (by decide)

private theorem dimTile4544 : Holds (rankTest 4) 4544 4608 := @tile (rankTest 4) 4544 64 (by decide)

private theorem dimTile4608 : Holds (rankTest 4) 4608 4672 := @tile (rankTest 4) 4608 64 (by decide)

private theorem dimTile4672 : Holds (rankTest 4) 4672 4736 := @tile (rankTest 4) 4672 64 (by decide)

private theorem dimTile4736 : Holds (rankTest 4) 4736 4800 := @tile (rankTest 4) 4736 64 (by decide)

private theorem dimTile4800 : Holds (rankTest 4) 4800 4864 := @tile (rankTest 4) 4800 64 (by decide)

private theorem dimTile4864 : Holds (rankTest 4) 4864 4928 := @tile (rankTest 4) 4864 64 (by decide)

private theorem dimTile4928 : Holds (rankTest 4) 4928 4992 := @tile (rankTest 4) 4928 64 (by decide)

private theorem dimTile4992 : Holds (rankTest 4) 4992 5056 := @tile (rankTest 4) 4992 64 (by decide)

private theorem dimTile5056 : Holds (rankTest 4) 5056 5120 := @tile (rankTest 4) 5056 64 (by decide)

private theorem dimTile5120 : Holds (rankTest 4) 5120 5184 := @tile (rankTest 4) 5120 64 (by decide)

private theorem dimTile5184 : Holds (rankTest 4) 5184 5248 := @tile (rankTest 4) 5184 64 (by decide)

private theorem dimTile5248 : Holds (rankTest 4) 5248 5312 := @tile (rankTest 4) 5248 64 (by decide)

private theorem dimTile5312 : Holds (rankTest 4) 5312 5376 := @tile (rankTest 4) 5312 64 (by decide)

private theorem dimTile5376 : Holds (rankTest 4) 5376 5440 := @tile (rankTest 4) 5376 64 (by decide)

private theorem dimTile5440 : Holds (rankTest 4) 5440 5504 := @tile (rankTest 4) 5440 64 (by decide)

private theorem dimTile5504 : Holds (rankTest 4) 5504 5568 := @tile (rankTest 4) 5504 64 (by decide)

private theorem dimTile5568 : Holds (rankTest 4) 5568 5632 := @tile (rankTest 4) 5568 64 (by decide)

private theorem dimTile5632 : Holds (rankTest 4) 5632 5696 := @tile (rankTest 4) 5632 64 (by decide)

private theorem dimTile5696 : Holds (rankTest 4) 5696 5760 := @tile (rankTest 4) 5696 64 (by decide)

private theorem dimTile5760 : Holds (rankTest 4) 5760 5824 := @tile (rankTest 4) 5760 64 (by decide)

private theorem dimTile5824 : Holds (rankTest 4) 5824 5888 := @tile (rankTest 4) 5824 64 (by decide)

private theorem dimTile5888 : Holds (rankTest 4) 5888 5952 := @tile (rankTest 4) 5888 64 (by decide)

theorem dims4 : Holds (rankTest 4) 0 (count 4) :=
  (join (join (join (join (join (join dimTile0 dimTile64) (join dimTile128 (join dimTile192 dimTile256))) (join (join dimTile320 (join dimTile384 dimTile448)) (join dimTile512 (join dimTile576 dimTile640)))) (join (join (join dimTile704 (join dimTile768 dimTile832)) (join dimTile896 (join dimTile960 dimTile1024))) (join (join dimTile1088 (join dimTile1152 dimTile1216)) (join dimTile1280 (join dimTile1344 dimTile1408))))) (join (join (join (join dimTile1472 dimTile1536) (join dimTile1600 (join dimTile1664 dimTile1728))) (join (join dimTile1792 (join dimTile1856 dimTile1920)) (join dimTile1984 (join dimTile2048 dimTile2112)))) (join (join (join dimTile2176 (join dimTile2240 dimTile2304)) (join dimTile2368 (join dimTile2432 dimTile2496))) (join (join dimTile2560 (join dimTile2624 dimTile2688)) (join dimTile2752 (join dimTile2816 dimTile2880)))))) (join (join (join (join (join dimTile2944 dimTile3008) (join dimTile3072 (join dimTile3136 dimTile3200))) (join (join dimTile3264 (join dimTile3328 dimTile3392)) (join dimTile3456 (join dimTile3520 dimTile3584)))) (join (join (join dimTile3648 (join dimTile3712 dimTile3776)) (join dimTile3840 (join dimTile3904 dimTile3968))) (join (join dimTile4032 (join dimTile4096 dimTile4160)) (join dimTile4224 (join dimTile4288 dimTile4352))))) (join (join (join (join dimTile4416 (join dimTile4480 dimTile4544)) (join dimTile4608 (join dimTile4672 dimTile4736))) (join (join dimTile4800 (join dimTile4864 dimTile4928)) (join dimTile4992 (join dimTile5056 dimTile5120)))) (join (join (join dimTile5184 (join dimTile5248 dimTile5312)) (join dimTile5376 (join dimTile5440 dimTile5504))) (join (join dimTile5568 (join dimTile5632 dimTile5696)) (join dimTile5760 (join dimTile5824 dimTile5888)))))))

end Levine.SpaceCensus.Archive
