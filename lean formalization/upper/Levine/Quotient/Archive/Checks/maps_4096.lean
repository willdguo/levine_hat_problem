import Levine.Quotient.Archive.Atlas
import Levine.Quotient.CensusActionsWide

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_maps_4096 : Holds (wideChecked groupMap groupEdge) 4096 4128 := @tile (wideChecked groupMap groupEdge) 4096 32 (by decide)

private theorem tile_maps_4128 : Holds (wideChecked groupMap groupEdge) 4128 4160 := @tile (wideChecked groupMap groupEdge) 4128 32 (by decide)

private theorem tile_maps_4160 : Holds (wideChecked groupMap groupEdge) 4160 4192 := @tile (wideChecked groupMap groupEdge) 4160 32 (by decide)

private theorem tile_maps_4192 : Holds (wideChecked groupMap groupEdge) 4192 4224 := @tile (wideChecked groupMap groupEdge) 4192 32 (by decide)

private theorem tile_maps_4224 : Holds (wideChecked groupMap groupEdge) 4224 4256 := @tile (wideChecked groupMap groupEdge) 4224 32 (by decide)

private theorem tile_maps_4256 : Holds (wideChecked groupMap groupEdge) 4256 4288 := @tile (wideChecked groupMap groupEdge) 4256 32 (by decide)

private theorem tile_maps_4288 : Holds (wideChecked groupMap groupEdge) 4288 4320 := @tile (wideChecked groupMap groupEdge) 4288 32 (by decide)

private theorem tile_maps_4320 : Holds (wideChecked groupMap groupEdge) 4320 4352 := @tile (wideChecked groupMap groupEdge) 4320 32 (by decide)

private theorem tile_maps_4352 : Holds (wideChecked groupMap groupEdge) 4352 4384 := @tile (wideChecked groupMap groupEdge) 4352 32 (by decide)

private theorem tile_maps_4384 : Holds (wideChecked groupMap groupEdge) 4384 4416 := @tile (wideChecked groupMap groupEdge) 4384 32 (by decide)

private theorem tile_maps_4416 : Holds (wideChecked groupMap groupEdge) 4416 4448 := @tile (wideChecked groupMap groupEdge) 4416 32 (by decide)

private theorem tile_maps_4448 : Holds (wideChecked groupMap groupEdge) 4448 4480 := @tile (wideChecked groupMap groupEdge) 4448 32 (by decide)

private theorem tile_maps_4480 : Holds (wideChecked groupMap groupEdge) 4480 4512 := @tile (wideChecked groupMap groupEdge) 4480 32 (by decide)

private theorem tile_maps_4512 : Holds (wideChecked groupMap groupEdge) 4512 4544 := @tile (wideChecked groupMap groupEdge) 4512 32 (by decide)

private theorem tile_maps_4544 : Holds (wideChecked groupMap groupEdge) 4544 4576 := @tile (wideChecked groupMap groupEdge) 4544 32 (by decide)

private theorem tile_maps_4576 : Holds (wideChecked groupMap groupEdge) 4576 4608 := @tile (wideChecked groupMap groupEdge) 4576 32 (by decide)

private theorem tile_maps_4608 : Holds (wideChecked groupMap groupEdge) 4608 4640 := @tile (wideChecked groupMap groupEdge) 4608 32 (by decide)

private theorem tile_maps_4640 : Holds (wideChecked groupMap groupEdge) 4640 4672 := @tile (wideChecked groupMap groupEdge) 4640 32 (by decide)

private theorem tile_maps_4672 : Holds (wideChecked groupMap groupEdge) 4672 4704 := @tile (wideChecked groupMap groupEdge) 4672 32 (by decide)

private theorem tile_maps_4704 : Holds (wideChecked groupMap groupEdge) 4704 4736 := @tile (wideChecked groupMap groupEdge) 4704 32 (by decide)

private theorem tile_maps_4736 : Holds (wideChecked groupMap groupEdge) 4736 4768 := @tile (wideChecked groupMap groupEdge) 4736 32 (by decide)

private theorem tile_maps_4768 : Holds (wideChecked groupMap groupEdge) 4768 4800 := @tile (wideChecked groupMap groupEdge) 4768 32 (by decide)

private theorem tile_maps_4800 : Holds (wideChecked groupMap groupEdge) 4800 4832 := @tile (wideChecked groupMap groupEdge) 4800 32 (by decide)

private theorem tile_maps_4832 : Holds (wideChecked groupMap groupEdge) 4832 4864 := @tile (wideChecked groupMap groupEdge) 4832 32 (by decide)

private theorem tile_maps_4864 : Holds (wideChecked groupMap groupEdge) 4864 4896 := @tile (wideChecked groupMap groupEdge) 4864 32 (by decide)

private theorem tile_maps_4896 : Holds (wideChecked groupMap groupEdge) 4896 4928 := @tile (wideChecked groupMap groupEdge) 4896 32 (by decide)

private theorem tile_maps_4928 : Holds (wideChecked groupMap groupEdge) 4928 4960 := @tile (wideChecked groupMap groupEdge) 4928 32 (by decide)

private theorem tile_maps_4960 : Holds (wideChecked groupMap groupEdge) 4960 4992 := @tile (wideChecked groupMap groupEdge) 4960 32 (by decide)

private theorem tile_maps_4992 : Holds (wideChecked groupMap groupEdge) 4992 5024 := @tile (wideChecked groupMap groupEdge) 4992 32 (by decide)

private theorem tile_maps_5024 : Holds (wideChecked groupMap groupEdge) 5024 5056 := @tile (wideChecked groupMap groupEdge) 5024 32 (by decide)

private theorem tile_maps_5056 : Holds (wideChecked groupMap groupEdge) 5056 5088 := @tile (wideChecked groupMap groupEdge) 5056 32 (by decide)

private theorem tile_maps_5088 : Holds (wideChecked groupMap groupEdge) 5088 5120 := @tile (wideChecked groupMap groupEdge) 5088 32 (by decide)

theorem maps_4096 : Holds (wideChecked groupMap groupEdge) 4096 5120 :=
  (join (join (join (join (join tile_maps_4096 tile_maps_4128) (join tile_maps_4160 tile_maps_4192)) (join (join tile_maps_4224 tile_maps_4256) (join tile_maps_4288 tile_maps_4320))) (join (join (join tile_maps_4352 tile_maps_4384) (join tile_maps_4416 tile_maps_4448)) (join (join tile_maps_4480 tile_maps_4512) (join tile_maps_4544 tile_maps_4576)))) (join (join (join (join tile_maps_4608 tile_maps_4640) (join tile_maps_4672 tile_maps_4704)) (join (join tile_maps_4736 tile_maps_4768) (join tile_maps_4800 tile_maps_4832))) (join (join (join tile_maps_4864 tile_maps_4896) (join tile_maps_4928 tile_maps_4960)) (join (join tile_maps_4992 tile_maps_5024) (join tile_maps_5056 tile_maps_5088)))))

private theorem tile_maps_5120 : Holds (wideChecked groupMap groupEdge) 5120 5152 := @tile (wideChecked groupMap groupEdge) 5120 32 (by decide)

private theorem tile_maps_5152 : Holds (wideChecked groupMap groupEdge) 5152 5184 := @tile (wideChecked groupMap groupEdge) 5152 32 (by decide)

private theorem tile_maps_5184 : Holds (wideChecked groupMap groupEdge) 5184 5216 := @tile (wideChecked groupMap groupEdge) 5184 32 (by decide)

private theorem tile_maps_5216 : Holds (wideChecked groupMap groupEdge) 5216 5248 := @tile (wideChecked groupMap groupEdge) 5216 32 (by decide)

private theorem tile_maps_5248 : Holds (wideChecked groupMap groupEdge) 5248 5280 := @tile (wideChecked groupMap groupEdge) 5248 32 (by decide)

private theorem tile_maps_5280 : Holds (wideChecked groupMap groupEdge) 5280 5312 := @tile (wideChecked groupMap groupEdge) 5280 32 (by decide)

private theorem tile_maps_5312 : Holds (wideChecked groupMap groupEdge) 5312 5344 := @tile (wideChecked groupMap groupEdge) 5312 32 (by decide)

private theorem tile_maps_5344 : Holds (wideChecked groupMap groupEdge) 5344 5376 := @tile (wideChecked groupMap groupEdge) 5344 32 (by decide)

private theorem tile_maps_5376 : Holds (wideChecked groupMap groupEdge) 5376 5408 := @tile (wideChecked groupMap groupEdge) 5376 32 (by decide)

private theorem tile_maps_5408 : Holds (wideChecked groupMap groupEdge) 5408 5440 := @tile (wideChecked groupMap groupEdge) 5408 32 (by decide)

private theorem tile_maps_5440 : Holds (wideChecked groupMap groupEdge) 5440 5472 := @tile (wideChecked groupMap groupEdge) 5440 32 (by decide)

private theorem tile_maps_5472 : Holds (wideChecked groupMap groupEdge) 5472 5504 := @tile (wideChecked groupMap groupEdge) 5472 32 (by decide)

private theorem tile_maps_5504 : Holds (wideChecked groupMap groupEdge) 5504 5536 := @tile (wideChecked groupMap groupEdge) 5504 32 (by decide)

private theorem tile_maps_5536 : Holds (wideChecked groupMap groupEdge) 5536 5568 := @tile (wideChecked groupMap groupEdge) 5536 32 (by decide)

private theorem tile_maps_5568 : Holds (wideChecked groupMap groupEdge) 5568 5600 := @tile (wideChecked groupMap groupEdge) 5568 32 (by decide)

private theorem tile_maps_5600 : Holds (wideChecked groupMap groupEdge) 5600 5632 := @tile (wideChecked groupMap groupEdge) 5600 32 (by decide)

private theorem tile_maps_5632 : Holds (wideChecked groupMap groupEdge) 5632 5664 := @tile (wideChecked groupMap groupEdge) 5632 32 (by decide)

private theorem tile_maps_5664 : Holds (wideChecked groupMap groupEdge) 5664 5696 := @tile (wideChecked groupMap groupEdge) 5664 32 (by decide)

private theorem tile_maps_5696 : Holds (wideChecked groupMap groupEdge) 5696 5728 := @tile (wideChecked groupMap groupEdge) 5696 32 (by decide)

private theorem tile_maps_5728 : Holds (wideChecked groupMap groupEdge) 5728 5760 := @tile (wideChecked groupMap groupEdge) 5728 32 (by decide)

private theorem tile_maps_5760 : Holds (wideChecked groupMap groupEdge) 5760 5792 := @tile (wideChecked groupMap groupEdge) 5760 32 (by decide)

private theorem tile_maps_5792 : Holds (wideChecked groupMap groupEdge) 5792 5824 := @tile (wideChecked groupMap groupEdge) 5792 32 (by decide)

private theorem tile_maps_5824 : Holds (wideChecked groupMap groupEdge) 5824 5856 := @tile (wideChecked groupMap groupEdge) 5824 32 (by decide)

private theorem tile_maps_5856 : Holds (wideChecked groupMap groupEdge) 5856 5888 := @tile (wideChecked groupMap groupEdge) 5856 32 (by decide)

private theorem tile_maps_5888 : Holds (wideChecked groupMap groupEdge) 5888 5920 := @tile (wideChecked groupMap groupEdge) 5888 32 (by decide)

private theorem tile_maps_5920 : Holds (wideChecked groupMap groupEdge) 5920 5952 := @tile (wideChecked groupMap groupEdge) 5920 32 (by decide)

private theorem tile_maps_5952 : Holds (wideChecked groupMap groupEdge) 5952 5984 := @tile (wideChecked groupMap groupEdge) 5952 32 (by decide)

private theorem tile_maps_5984 : Holds (wideChecked groupMap groupEdge) 5984 6016 := @tile (wideChecked groupMap groupEdge) 5984 32 (by decide)

private theorem tile_maps_6016 : Holds (wideChecked groupMap groupEdge) 6016 6048 := @tile (wideChecked groupMap groupEdge) 6016 32 (by decide)

private theorem tile_maps_6048 : Holds (wideChecked groupMap groupEdge) 6048 6080 := @tile (wideChecked groupMap groupEdge) 6048 32 (by decide)

private theorem tile_maps_6080 : Holds (wideChecked groupMap groupEdge) 6080 6112 := @tile (wideChecked groupMap groupEdge) 6080 32 (by decide)

private theorem tile_maps_6112 : Holds (wideChecked groupMap groupEdge) 6112 6144 := @tile (wideChecked groupMap groupEdge) 6112 32 (by decide)

theorem maps_5120 : Holds (wideChecked groupMap groupEdge) 5120 6144 :=
  (join (join (join (join (join tile_maps_5120 tile_maps_5152) (join tile_maps_5184 tile_maps_5216)) (join (join tile_maps_5248 tile_maps_5280) (join tile_maps_5312 tile_maps_5344))) (join (join (join tile_maps_5376 tile_maps_5408) (join tile_maps_5440 tile_maps_5472)) (join (join tile_maps_5504 tile_maps_5536) (join tile_maps_5568 tile_maps_5600)))) (join (join (join (join tile_maps_5632 tile_maps_5664) (join tile_maps_5696 tile_maps_5728)) (join (join tile_maps_5760 tile_maps_5792) (join tile_maps_5824 tile_maps_5856))) (join (join (join tile_maps_5888 tile_maps_5920) (join tile_maps_5952 tile_maps_5984)) (join (join tile_maps_6016 tile_maps_6048) (join tile_maps_6080 tile_maps_6112)))))

private theorem tile_maps_6144 : Holds (wideChecked groupMap groupEdge) 6144 6176 := @tile (wideChecked groupMap groupEdge) 6144 32 (by decide)

private theorem tile_maps_6176 : Holds (wideChecked groupMap groupEdge) 6176 6208 := @tile (wideChecked groupMap groupEdge) 6176 32 (by decide)

private theorem tile_maps_6208 : Holds (wideChecked groupMap groupEdge) 6208 6240 := @tile (wideChecked groupMap groupEdge) 6208 32 (by decide)

private theorem tile_maps_6240 : Holds (wideChecked groupMap groupEdge) 6240 6272 := @tile (wideChecked groupMap groupEdge) 6240 32 (by decide)

private theorem tile_maps_6272 : Holds (wideChecked groupMap groupEdge) 6272 6304 := @tile (wideChecked groupMap groupEdge) 6272 32 (by decide)

private theorem tile_maps_6304 : Holds (wideChecked groupMap groupEdge) 6304 6336 := @tile (wideChecked groupMap groupEdge) 6304 32 (by decide)

private theorem tile_maps_6336 : Holds (wideChecked groupMap groupEdge) 6336 6368 := @tile (wideChecked groupMap groupEdge) 6336 32 (by decide)

private theorem tile_maps_6368 : Holds (wideChecked groupMap groupEdge) 6368 6400 := @tile (wideChecked groupMap groupEdge) 6368 32 (by decide)

private theorem tile_maps_6400 : Holds (wideChecked groupMap groupEdge) 6400 6432 := @tile (wideChecked groupMap groupEdge) 6400 32 (by decide)

private theorem tile_maps_6432 : Holds (wideChecked groupMap groupEdge) 6432 6464 := @tile (wideChecked groupMap groupEdge) 6432 32 (by decide)

private theorem tile_maps_6464 : Holds (wideChecked groupMap groupEdge) 6464 6496 := @tile (wideChecked groupMap groupEdge) 6464 32 (by decide)

private theorem tile_maps_6496 : Holds (wideChecked groupMap groupEdge) 6496 6528 := @tile (wideChecked groupMap groupEdge) 6496 32 (by decide)

private theorem tile_maps_6528 : Holds (wideChecked groupMap groupEdge) 6528 6560 := @tile (wideChecked groupMap groupEdge) 6528 32 (by decide)

private theorem tile_maps_6560 : Holds (wideChecked groupMap groupEdge) 6560 6592 := @tile (wideChecked groupMap groupEdge) 6560 32 (by decide)

private theorem tile_maps_6592 : Holds (wideChecked groupMap groupEdge) 6592 6624 := @tile (wideChecked groupMap groupEdge) 6592 32 (by decide)

private theorem tile_maps_6624 : Holds (wideChecked groupMap groupEdge) 6624 6656 := @tile (wideChecked groupMap groupEdge) 6624 32 (by decide)

private theorem tile_maps_6656 : Holds (wideChecked groupMap groupEdge) 6656 6688 := @tile (wideChecked groupMap groupEdge) 6656 32 (by decide)

private theorem tile_maps_6688 : Holds (wideChecked groupMap groupEdge) 6688 6720 := @tile (wideChecked groupMap groupEdge) 6688 32 (by decide)

private theorem tile_maps_6720 : Holds (wideChecked groupMap groupEdge) 6720 6752 := @tile (wideChecked groupMap groupEdge) 6720 32 (by decide)

private theorem tile_maps_6752 : Holds (wideChecked groupMap groupEdge) 6752 6784 := @tile (wideChecked groupMap groupEdge) 6752 32 (by decide)

private theorem tile_maps_6784 : Holds (wideChecked groupMap groupEdge) 6784 6816 := @tile (wideChecked groupMap groupEdge) 6784 32 (by decide)

private theorem tile_maps_6816 : Holds (wideChecked groupMap groupEdge) 6816 6848 := @tile (wideChecked groupMap groupEdge) 6816 32 (by decide)

private theorem tile_maps_6848 : Holds (wideChecked groupMap groupEdge) 6848 6880 := @tile (wideChecked groupMap groupEdge) 6848 32 (by decide)

private theorem tile_maps_6880 : Holds (wideChecked groupMap groupEdge) 6880 6912 := @tile (wideChecked groupMap groupEdge) 6880 32 (by decide)

private theorem tile_maps_6912 : Holds (wideChecked groupMap groupEdge) 6912 6944 := @tile (wideChecked groupMap groupEdge) 6912 32 (by decide)

private theorem tile_maps_6944 : Holds (wideChecked groupMap groupEdge) 6944 6976 := @tile (wideChecked groupMap groupEdge) 6944 32 (by decide)

private theorem tile_maps_6976 : Holds (wideChecked groupMap groupEdge) 6976 7008 := @tile (wideChecked groupMap groupEdge) 6976 32 (by decide)

private theorem tile_maps_7008 : Holds (wideChecked groupMap groupEdge) 7008 7040 := @tile (wideChecked groupMap groupEdge) 7008 32 (by decide)

private theorem tile_maps_7040 : Holds (wideChecked groupMap groupEdge) 7040 7072 := @tile (wideChecked groupMap groupEdge) 7040 32 (by decide)

private theorem tile_maps_7072 : Holds (wideChecked groupMap groupEdge) 7072 7104 := @tile (wideChecked groupMap groupEdge) 7072 32 (by decide)

private theorem tile_maps_7104 : Holds (wideChecked groupMap groupEdge) 7104 7136 := @tile (wideChecked groupMap groupEdge) 7104 32 (by decide)

private theorem tile_maps_7136 : Holds (wideChecked groupMap groupEdge) 7136 7168 := @tile (wideChecked groupMap groupEdge) 7136 32 (by decide)

theorem maps_6144 : Holds (wideChecked groupMap groupEdge) 6144 7168 :=
  (join (join (join (join (join tile_maps_6144 tile_maps_6176) (join tile_maps_6208 tile_maps_6240)) (join (join tile_maps_6272 tile_maps_6304) (join tile_maps_6336 tile_maps_6368))) (join (join (join tile_maps_6400 tile_maps_6432) (join tile_maps_6464 tile_maps_6496)) (join (join tile_maps_6528 tile_maps_6560) (join tile_maps_6592 tile_maps_6624)))) (join (join (join (join tile_maps_6656 tile_maps_6688) (join tile_maps_6720 tile_maps_6752)) (join (join tile_maps_6784 tile_maps_6816) (join tile_maps_6848 tile_maps_6880))) (join (join (join tile_maps_6912 tile_maps_6944) (join tile_maps_6976 tile_maps_7008)) (join (join tile_maps_7040 tile_maps_7072) (join tile_maps_7104 tile_maps_7136)))))

private theorem tile_maps_7168 : Holds (wideChecked groupMap groupEdge) 7168 7200 := @tile (wideChecked groupMap groupEdge) 7168 32 (by decide)

private theorem tile_maps_7200 : Holds (wideChecked groupMap groupEdge) 7200 7232 := @tile (wideChecked groupMap groupEdge) 7200 32 (by decide)

private theorem tile_maps_7232 : Holds (wideChecked groupMap groupEdge) 7232 7264 := @tile (wideChecked groupMap groupEdge) 7232 32 (by decide)

private theorem tile_maps_7264 : Holds (wideChecked groupMap groupEdge) 7264 7296 := @tile (wideChecked groupMap groupEdge) 7264 32 (by decide)

private theorem tile_maps_7296 : Holds (wideChecked groupMap groupEdge) 7296 7328 := @tile (wideChecked groupMap groupEdge) 7296 32 (by decide)

private theorem tile_maps_7328 : Holds (wideChecked groupMap groupEdge) 7328 7360 := @tile (wideChecked groupMap groupEdge) 7328 32 (by decide)

private theorem tile_maps_7360 : Holds (wideChecked groupMap groupEdge) 7360 7392 := @tile (wideChecked groupMap groupEdge) 7360 32 (by decide)

private theorem tile_maps_7392 : Holds (wideChecked groupMap groupEdge) 7392 7424 := @tile (wideChecked groupMap groupEdge) 7392 32 (by decide)

private theorem tile_maps_7424 : Holds (wideChecked groupMap groupEdge) 7424 7456 := @tile (wideChecked groupMap groupEdge) 7424 32 (by decide)

private theorem tile_maps_7456 : Holds (wideChecked groupMap groupEdge) 7456 7488 := @tile (wideChecked groupMap groupEdge) 7456 32 (by decide)

private theorem tile_maps_7488 : Holds (wideChecked groupMap groupEdge) 7488 7520 := @tile (wideChecked groupMap groupEdge) 7488 32 (by decide)

private theorem tile_maps_7520 : Holds (wideChecked groupMap groupEdge) 7520 7552 := @tile (wideChecked groupMap groupEdge) 7520 32 (by decide)

private theorem tile_maps_7552 : Holds (wideChecked groupMap groupEdge) 7552 7584 := @tile (wideChecked groupMap groupEdge) 7552 32 (by decide)

private theorem tile_maps_7584 : Holds (wideChecked groupMap groupEdge) 7584 7616 := @tile (wideChecked groupMap groupEdge) 7584 32 (by decide)

private theorem tile_maps_7616 : Holds (wideChecked groupMap groupEdge) 7616 7648 := @tile (wideChecked groupMap groupEdge) 7616 32 (by decide)

private theorem tile_maps_7648 : Holds (wideChecked groupMap groupEdge) 7648 7680 := @tile (wideChecked groupMap groupEdge) 7648 32 (by decide)

private theorem tile_maps_7680 : Holds (wideChecked groupMap groupEdge) 7680 7712 := @tile (wideChecked groupMap groupEdge) 7680 32 (by decide)

private theorem tile_maps_7712 : Holds (wideChecked groupMap groupEdge) 7712 7744 := @tile (wideChecked groupMap groupEdge) 7712 32 (by decide)

private theorem tile_maps_7744 : Holds (wideChecked groupMap groupEdge) 7744 7776 := @tile (wideChecked groupMap groupEdge) 7744 32 (by decide)

private theorem tile_maps_7776 : Holds (wideChecked groupMap groupEdge) 7776 7808 := @tile (wideChecked groupMap groupEdge) 7776 32 (by decide)

private theorem tile_maps_7808 : Holds (wideChecked groupMap groupEdge) 7808 7840 := @tile (wideChecked groupMap groupEdge) 7808 32 (by decide)

private theorem tile_maps_7840 : Holds (wideChecked groupMap groupEdge) 7840 7872 := @tile (wideChecked groupMap groupEdge) 7840 32 (by decide)

private theorem tile_maps_7872 : Holds (wideChecked groupMap groupEdge) 7872 7904 := @tile (wideChecked groupMap groupEdge) 7872 32 (by decide)

private theorem tile_maps_7904 : Holds (wideChecked groupMap groupEdge) 7904 7936 := @tile (wideChecked groupMap groupEdge) 7904 32 (by decide)

private theorem tile_maps_7936 : Holds (wideChecked groupMap groupEdge) 7936 7968 := @tile (wideChecked groupMap groupEdge) 7936 32 (by decide)

private theorem tile_maps_7968 : Holds (wideChecked groupMap groupEdge) 7968 8000 := @tile (wideChecked groupMap groupEdge) 7968 32 (by decide)

private theorem tile_maps_8000 : Holds (wideChecked groupMap groupEdge) 8000 8032 := @tile (wideChecked groupMap groupEdge) 8000 32 (by decide)

private theorem tile_maps_8032 : Holds (wideChecked groupMap groupEdge) 8032 8064 := @tile (wideChecked groupMap groupEdge) 8032 32 (by decide)

private theorem tile_maps_8064 : Holds (wideChecked groupMap groupEdge) 8064 8096 := @tile (wideChecked groupMap groupEdge) 8064 32 (by decide)

private theorem tile_maps_8096 : Holds (wideChecked groupMap groupEdge) 8096 8128 := @tile (wideChecked groupMap groupEdge) 8096 32 (by decide)

private theorem tile_maps_8128 : Holds (wideChecked groupMap groupEdge) 8128 8160 := @tile (wideChecked groupMap groupEdge) 8128 32 (by decide)

private theorem tile_maps_8160 : Holds (wideChecked groupMap groupEdge) 8160 8192 := @tile (wideChecked groupMap groupEdge) 8160 32 (by decide)

theorem maps_7168 : Holds (wideChecked groupMap groupEdge) 7168 8192 :=
  (join (join (join (join (join tile_maps_7168 tile_maps_7200) (join tile_maps_7232 tile_maps_7264)) (join (join tile_maps_7296 tile_maps_7328) (join tile_maps_7360 tile_maps_7392))) (join (join (join tile_maps_7424 tile_maps_7456) (join tile_maps_7488 tile_maps_7520)) (join (join tile_maps_7552 tile_maps_7584) (join tile_maps_7616 tile_maps_7648)))) (join (join (join (join tile_maps_7680 tile_maps_7712) (join tile_maps_7744 tile_maps_7776)) (join (join tile_maps_7808 tile_maps_7840) (join tile_maps_7872 tile_maps_7904))) (join (join (join tile_maps_7936 tile_maps_7968) (join tile_maps_8000 tile_maps_8032)) (join (join tile_maps_8064 tile_maps_8096) (join tile_maps_8128 tile_maps_8160)))))

end Levine.SpaceCensus.Archive
