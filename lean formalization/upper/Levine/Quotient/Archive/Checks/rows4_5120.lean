import Levine.Quotient.CensusBoolean
import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows4_5120 : Holds (rowTest 4) 5120 5128 := @tile (rowTest 4) 5120 8 (by kernel_check_true)

private theorem tile_rows4_5128 : Holds (rowTest 4) 5128 5136 := @tile (rowTest 4) 5128 8 (by kernel_check_true)

private theorem tile_rows4_5136 : Holds (rowTest 4) 5136 5144 := @tile (rowTest 4) 5136 8 (by kernel_check_true)

private theorem tile_rows4_5144 : Holds (rowTest 4) 5144 5152 := @tile (rowTest 4) 5144 8 (by kernel_check_true)

private theorem tile_rows4_5152 : Holds (rowTest 4) 5152 5160 := @tile (rowTest 4) 5152 8 (by kernel_check_true)

private theorem tile_rows4_5160 : Holds (rowTest 4) 5160 5168 := @tile (rowTest 4) 5160 8 (by kernel_check_true)

private theorem tile_rows4_5168 : Holds (rowTest 4) 5168 5176 := @tile (rowTest 4) 5168 8 (by kernel_check_true)

private theorem tile_rows4_5176 : Holds (rowTest 4) 5176 5184 := @tile (rowTest 4) 5176 8 (by kernel_check_true)

private theorem tile_rows4_5184 : Holds (rowTest 4) 5184 5192 := @tile (rowTest 4) 5184 8 (by kernel_check_true)

private theorem tile_rows4_5192 : Holds (rowTest 4) 5192 5200 := @tile (rowTest 4) 5192 8 (by kernel_check_true)

private theorem tile_rows4_5200 : Holds (rowTest 4) 5200 5208 := @tile (rowTest 4) 5200 8 (by kernel_check_true)

private theorem tile_rows4_5208 : Holds (rowTest 4) 5208 5216 := @tile (rowTest 4) 5208 8 (by kernel_check_true)

private theorem tile_rows4_5216 : Holds (rowTest 4) 5216 5224 := @tile (rowTest 4) 5216 8 (by kernel_check_true)

private theorem tile_rows4_5224 : Holds (rowTest 4) 5224 5232 := @tile (rowTest 4) 5224 8 (by kernel_check_true)

private theorem tile_rows4_5232 : Holds (rowTest 4) 5232 5240 := @tile (rowTest 4) 5232 8 (by kernel_check_true)

private theorem tile_rows4_5240 : Holds (rowTest 4) 5240 5248 := @tile (rowTest 4) 5240 8 (by kernel_check_true)

private theorem tile_rows4_5248 : Holds (rowTest 4) 5248 5256 := @tile (rowTest 4) 5248 8 (by kernel_check_true)

private theorem tile_rows4_5256 : Holds (rowTest 4) 5256 5264 := @tile (rowTest 4) 5256 8 (by kernel_check_true)

private theorem tile_rows4_5264 : Holds (rowTest 4) 5264 5272 := @tile (rowTest 4) 5264 8 (by kernel_check_true)

private theorem tile_rows4_5272 : Holds (rowTest 4) 5272 5280 := @tile (rowTest 4) 5272 8 (by kernel_check_true)

private theorem tile_rows4_5280 : Holds (rowTest 4) 5280 5288 := @tile (rowTest 4) 5280 8 (by kernel_check_true)

private theorem tile_rows4_5288 : Holds (rowTest 4) 5288 5296 := @tile (rowTest 4) 5288 8 (by kernel_check_true)

private theorem tile_rows4_5296 : Holds (rowTest 4) 5296 5304 := @tile (rowTest 4) 5296 8 (by kernel_check_true)

private theorem tile_rows4_5304 : Holds (rowTest 4) 5304 5312 := @tile (rowTest 4) 5304 8 (by kernel_check_true)

private theorem tile_rows4_5312 : Holds (rowTest 4) 5312 5320 := @tile (rowTest 4) 5312 8 (by kernel_check_true)

private theorem tile_rows4_5320 : Holds (rowTest 4) 5320 5328 := @tile (rowTest 4) 5320 8 (by kernel_check_true)

private theorem tile_rows4_5328 : Holds (rowTest 4) 5328 5336 := @tile (rowTest 4) 5328 8 (by kernel_check_true)

private theorem tile_rows4_5336 : Holds (rowTest 4) 5336 5344 := @tile (rowTest 4) 5336 8 (by kernel_check_true)

private theorem tile_rows4_5344 : Holds (rowTest 4) 5344 5352 := @tile (rowTest 4) 5344 8 (by kernel_check_true)

private theorem tile_rows4_5352 : Holds (rowTest 4) 5352 5360 := @tile (rowTest 4) 5352 8 (by kernel_check_true)

private theorem tile_rows4_5360 : Holds (rowTest 4) 5360 5368 := @tile (rowTest 4) 5360 8 (by kernel_check_true)

private theorem tile_rows4_5368 : Holds (rowTest 4) 5368 5376 := @tile (rowTest 4) 5368 8 (by kernel_check_true)

private theorem tile_rows4_5376 : Holds (rowTest 4) 5376 5384 := @tile (rowTest 4) 5376 8 (by kernel_check_true)

private theorem tile_rows4_5384 : Holds (rowTest 4) 5384 5392 := @tile (rowTest 4) 5384 8 (by kernel_check_true)

private theorem tile_rows4_5392 : Holds (rowTest 4) 5392 5400 := @tile (rowTest 4) 5392 8 (by kernel_check_true)

private theorem tile_rows4_5400 : Holds (rowTest 4) 5400 5408 := @tile (rowTest 4) 5400 8 (by kernel_check_true)

private theorem tile_rows4_5408 : Holds (rowTest 4) 5408 5416 := @tile (rowTest 4) 5408 8 (by kernel_check_true)

private theorem tile_rows4_5416 : Holds (rowTest 4) 5416 5424 := @tile (rowTest 4) 5416 8 (by kernel_check_true)

private theorem tile_rows4_5424 : Holds (rowTest 4) 5424 5432 := @tile (rowTest 4) 5424 8 (by kernel_check_true)

private theorem tile_rows4_5432 : Holds (rowTest 4) 5432 5440 := @tile (rowTest 4) 5432 8 (by kernel_check_true)

theorem rows4_5120 : Holds (rowTest 4) 5120 5440 :=
  (join (join (join (join (join tile_rows4_5120 tile_rows4_5128) (join tile_rows4_5136 (join tile_rows4_5144 tile_rows4_5152))) (join (join tile_rows4_5160 tile_rows4_5168) (join tile_rows4_5176 (join tile_rows4_5184 tile_rows4_5192)))) (join (join (join tile_rows4_5200 tile_rows4_5208) (join tile_rows4_5216 (join tile_rows4_5224 tile_rows4_5232))) (join (join tile_rows4_5240 tile_rows4_5248) (join tile_rows4_5256 (join tile_rows4_5264 tile_rows4_5272))))) (join (join (join (join tile_rows4_5280 tile_rows4_5288) (join tile_rows4_5296 (join tile_rows4_5304 tile_rows4_5312))) (join (join tile_rows4_5320 tile_rows4_5328) (join tile_rows4_5336 (join tile_rows4_5344 tile_rows4_5352)))) (join (join (join tile_rows4_5360 tile_rows4_5368) (join tile_rows4_5376 (join tile_rows4_5384 tile_rows4_5392))) (join (join tile_rows4_5400 tile_rows4_5408) (join tile_rows4_5416 (join tile_rows4_5424 tile_rows4_5432))))))

private theorem tile_rows4_5440 : Holds (rowTest 4) 5440 5448 := @tile (rowTest 4) 5440 8 (by kernel_check_true)

private theorem tile_rows4_5448 : Holds (rowTest 4) 5448 5456 := @tile (rowTest 4) 5448 8 (by kernel_check_true)

private theorem tile_rows4_5456 : Holds (rowTest 4) 5456 5464 := @tile (rowTest 4) 5456 8 (by kernel_check_true)

private theorem tile_rows4_5464 : Holds (rowTest 4) 5464 5472 := @tile (rowTest 4) 5464 8 (by kernel_check_true)

private theorem tile_rows4_5472 : Holds (rowTest 4) 5472 5480 := @tile (rowTest 4) 5472 8 (by kernel_check_true)

private theorem tile_rows4_5480 : Holds (rowTest 4) 5480 5488 := @tile (rowTest 4) 5480 8 (by kernel_check_true)

private theorem tile_rows4_5488 : Holds (rowTest 4) 5488 5496 := @tile (rowTest 4) 5488 8 (by kernel_check_true)

private theorem tile_rows4_5496 : Holds (rowTest 4) 5496 5504 := @tile (rowTest 4) 5496 8 (by kernel_check_true)

private theorem tile_rows4_5504 : Holds (rowTest 4) 5504 5512 := @tile (rowTest 4) 5504 8 (by kernel_check_true)

private theorem tile_rows4_5512 : Holds (rowTest 4) 5512 5520 := @tile (rowTest 4) 5512 8 (by kernel_check_true)

private theorem tile_rows4_5520 : Holds (rowTest 4) 5520 5528 := @tile (rowTest 4) 5520 8 (by kernel_check_true)

private theorem tile_rows4_5528 : Holds (rowTest 4) 5528 5536 := @tile (rowTest 4) 5528 8 (by kernel_check_true)

private theorem tile_rows4_5536 : Holds (rowTest 4) 5536 5544 := @tile (rowTest 4) 5536 8 (by kernel_check_true)

private theorem tile_rows4_5544 : Holds (rowTest 4) 5544 5552 := @tile (rowTest 4) 5544 8 (by kernel_check_true)

private theorem tile_rows4_5552 : Holds (rowTest 4) 5552 5560 := @tile (rowTest 4) 5552 8 (by kernel_check_true)

private theorem tile_rows4_5560 : Holds (rowTest 4) 5560 5568 := @tile (rowTest 4) 5560 8 (by kernel_check_true)

private theorem tile_rows4_5568 : Holds (rowTest 4) 5568 5576 := @tile (rowTest 4) 5568 8 (by kernel_check_true)

private theorem tile_rows4_5576 : Holds (rowTest 4) 5576 5584 := @tile (rowTest 4) 5576 8 (by kernel_check_true)

private theorem tile_rows4_5584 : Holds (rowTest 4) 5584 5592 := @tile (rowTest 4) 5584 8 (by kernel_check_true)

private theorem tile_rows4_5592 : Holds (rowTest 4) 5592 5600 := @tile (rowTest 4) 5592 8 (by kernel_check_true)

private theorem tile_rows4_5600 : Holds (rowTest 4) 5600 5608 := @tile (rowTest 4) 5600 8 (by kernel_check_true)

private theorem tile_rows4_5608 : Holds (rowTest 4) 5608 5616 := @tile (rowTest 4) 5608 8 (by kernel_check_true)

private theorem tile_rows4_5616 : Holds (rowTest 4) 5616 5624 := @tile (rowTest 4) 5616 8 (by kernel_check_true)

private theorem tile_rows4_5624 : Holds (rowTest 4) 5624 5632 := @tile (rowTest 4) 5624 8 (by kernel_check_true)

private theorem tile_rows4_5632 : Holds (rowTest 4) 5632 5640 := @tile (rowTest 4) 5632 8 (by kernel_check_true)

private theorem tile_rows4_5640 : Holds (rowTest 4) 5640 5648 := @tile (rowTest 4) 5640 8 (by kernel_check_true)

private theorem tile_rows4_5648 : Holds (rowTest 4) 5648 5656 := @tile (rowTest 4) 5648 8 (by kernel_check_true)

private theorem tile_rows4_5656 : Holds (rowTest 4) 5656 5664 := @tile (rowTest 4) 5656 8 (by kernel_check_true)

private theorem tile_rows4_5664 : Holds (rowTest 4) 5664 5672 := @tile (rowTest 4) 5664 8 (by kernel_check_true)

private theorem tile_rows4_5672 : Holds (rowTest 4) 5672 5680 := @tile (rowTest 4) 5672 8 (by kernel_check_true)

private theorem tile_rows4_5680 : Holds (rowTest 4) 5680 5688 := @tile (rowTest 4) 5680 8 (by kernel_check_true)

private theorem tile_rows4_5688 : Holds (rowTest 4) 5688 5696 := @tile (rowTest 4) 5688 8 (by kernel_check_true)

private theorem tile_rows4_5696 : Holds (rowTest 4) 5696 5704 := @tile (rowTest 4) 5696 8 (by kernel_check_true)

private theorem tile_rows4_5704 : Holds (rowTest 4) 5704 5712 := @tile (rowTest 4) 5704 8 (by kernel_check_true)

private theorem tile_rows4_5712 : Holds (rowTest 4) 5712 5720 := @tile (rowTest 4) 5712 8 (by kernel_check_true)

private theorem tile_rows4_5720 : Holds (rowTest 4) 5720 5728 := @tile (rowTest 4) 5720 8 (by kernel_check_true)

private theorem tile_rows4_5728 : Holds (rowTest 4) 5728 5736 := @tile (rowTest 4) 5728 8 (by kernel_check_true)

private theorem tile_rows4_5736 : Holds (rowTest 4) 5736 5744 := @tile (rowTest 4) 5736 8 (by kernel_check_true)

private theorem tile_rows4_5744 : Holds (rowTest 4) 5744 5752 := @tile (rowTest 4) 5744 8 (by kernel_check_true)

private theorem tile_rows4_5752 : Holds (rowTest 4) 5752 5760 := @tile (rowTest 4) 5752 8 (by kernel_check_true)

theorem rows4_5440 : Holds (rowTest 4) 5440 5760 :=
  (join (join (join (join (join tile_rows4_5440 tile_rows4_5448) (join tile_rows4_5456 (join tile_rows4_5464 tile_rows4_5472))) (join (join tile_rows4_5480 tile_rows4_5488) (join tile_rows4_5496 (join tile_rows4_5504 tile_rows4_5512)))) (join (join (join tile_rows4_5520 tile_rows4_5528) (join tile_rows4_5536 (join tile_rows4_5544 tile_rows4_5552))) (join (join tile_rows4_5560 tile_rows4_5568) (join tile_rows4_5576 (join tile_rows4_5584 tile_rows4_5592))))) (join (join (join (join tile_rows4_5600 tile_rows4_5608) (join tile_rows4_5616 (join tile_rows4_5624 tile_rows4_5632))) (join (join tile_rows4_5640 tile_rows4_5648) (join tile_rows4_5656 (join tile_rows4_5664 tile_rows4_5672)))) (join (join (join tile_rows4_5680 tile_rows4_5688) (join tile_rows4_5696 (join tile_rows4_5704 tile_rows4_5712))) (join (join tile_rows4_5720 tile_rows4_5728) (join tile_rows4_5736 (join tile_rows4_5744 tile_rows4_5752))))))

end Levine.SpaceCensus.Archive
