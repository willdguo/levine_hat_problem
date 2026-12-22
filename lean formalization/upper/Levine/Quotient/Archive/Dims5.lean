import Levine.Quotient.Archive.Dims5Tiles.Block00
import Levine.Quotient.Archive.Dims5Tiles.Block01
import Levine.Quotient.Archive.Dims5Tiles.Block02
import Levine.Quotient.Archive.Dims5Tiles.Block03
import Levine.Quotient.Archive.Dims5Tiles.Block04
import Levine.Quotient.Archive.Dims5Tiles.Block05
import Levine.Quotient.Archive.Dims5Tiles.Block06
import Levine.Quotient.Archive.Dims5Tiles.Block07
import Levine.Quotient.Archive.Dims5Tiles.Block08
import Levine.Quotient.Archive.Dims5Tiles.Block09
import Levine.Quotient.Archive.Dims5Tiles.Block10
import Levine.Quotient.Archive.Dims5Tiles.Block11
import Levine.Quotient.Archive.Dims5Tiles.Block12
import Levine.Quotient.Archive.Dims5Tiles.Block13
import Levine.Quotient.Archive.Dims5Tiles.Block14
import Levine.Quotient.Archive.Dims5Tiles.Block15
import Levine.Quotient.Archive.Dims5Tiles.Block16

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dims5 : Holds (rankTest 5) 0 (count 5) :=
  (join (join (join (join (join (join dimTile0 dimTile64) (join dimTile128 dimTile192)) (join (join dimTile256 dimTile320) (join dimTile384 dimTile448))) (join (join (join dimTile512 dimTile576) (join dimTile640 dimTile704)) (join (join dimTile768 dimTile832) (join dimTile896 (join dimTile960 dimTile1024))))) (join (join (join (join dimTile1088 dimTile1152) (join dimTile1216 dimTile1280)) (join (join dimTile1344 dimTile1408) (join dimTile1472 dimTile1536))) (join (join (join dimTile1600 dimTile1664) (join dimTile1728 dimTile1792)) (join (join dimTile1856 dimTile1920) (join dimTile1984 (join dimTile2048 dimTile2112)))))) (join (join (join (join (join dimTile2176 dimTile2240) (join dimTile2304 dimTile2368)) (join (join dimTile2432 dimTile2496) (join dimTile2560 dimTile2624))) (join (join (join dimTile2688 dimTile2752) (join dimTile2816 dimTile2880)) (join (join dimTile2944 dimTile3008) (join dimTile3072 (join dimTile3136 dimTile3200))))) (join (join (join (join dimTile3264 dimTile3328) (join dimTile3392 dimTile3456)) (join (join dimTile3520 dimTile3584) (join dimTile3648 dimTile3712))) (join (join (join dimTile3776 dimTile3840) (join dimTile3904 dimTile3968)) (join (join dimTile4032 dimTile4096) (join dimTile4160 (join dimTile4224 dimTile4288)))))))

end Levine.SpaceCensus.Archive
