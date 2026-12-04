import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile63488 : Holds moveTest 63488 63520 :=
  @tile moveTest 63488 32 (by kernel_check_true)

private theorem tile63520 : Holds moveTest 63520 63552 :=
  @tile moveTest 63520 32 (by kernel_check_true)

private theorem tile63552 : Holds moveTest 63552 63584 :=
  @tile moveTest 63552 32 (by kernel_check_true)

private theorem tile63584 : Holds moveTest 63584 63616 :=
  @tile moveTest 63584 32 (by kernel_check_true)

private theorem tile63616 : Holds moveTest 63616 63648 :=
  @tile moveTest 63616 32 (by kernel_check_true)

private theorem tile63648 : Holds moveTest 63648 63680 :=
  @tile moveTest 63648 32 (by kernel_check_true)

private theorem tile63680 : Holds moveTest 63680 63712 :=
  @tile moveTest 63680 32 (by kernel_check_true)

private theorem tile63712 : Holds moveTest 63712 63744 :=
  @tile moveTest 63712 32 (by kernel_check_true)

private theorem tile63744 : Holds moveTest 63744 63776 :=
  @tile moveTest 63744 32 (by kernel_check_true)

private theorem tile63776 : Holds moveTest 63776 63808 :=
  @tile moveTest 63776 32 (by kernel_check_true)

private theorem tile63808 : Holds moveTest 63808 63840 :=
  @tile moveTest 63808 32 (by kernel_check_true)

private theorem tile63840 : Holds moveTest 63840 63872 :=
  @tile moveTest 63840 32 (by kernel_check_true)

private theorem tile63872 : Holds moveTest 63872 63904 :=
  @tile moveTest 63872 32 (by kernel_check_true)

private theorem tile63904 : Holds moveTest 63904 63936 :=
  @tile moveTest 63904 32 (by kernel_check_true)

private theorem tile63936 : Holds moveTest 63936 63968 :=
  @tile moveTest 63936 32 (by kernel_check_true)

private theorem tile63968 : Holds moveTest 63968 64000 :=
  @tile moveTest 63968 32 (by kernel_check_true)

private theorem tile64000 : Holds moveTest 64000 64032 :=
  @tile moveTest 64000 32 (by kernel_check_true)

private theorem tile64032 : Holds moveTest 64032 64064 :=
  @tile moveTest 64032 32 (by kernel_check_true)

private theorem tile64064 : Holds moveTest 64064 64096 :=
  @tile moveTest 64064 32 (by kernel_check_true)

private theorem tile64096 : Holds moveTest 64096 64128 :=
  @tile moveTest 64096 32 (by kernel_check_true)

private theorem tile64128 : Holds moveTest 64128 64160 :=
  @tile moveTest 64128 32 (by kernel_check_true)

private theorem tile64160 : Holds moveTest 64160 64192 :=
  @tile moveTest 64160 32 (by kernel_check_true)

private theorem tile64192 : Holds moveTest 64192 64224 :=
  @tile moveTest 64192 32 (by kernel_check_true)

private theorem tile64224 : Holds moveTest 64224 64256 :=
  @tile moveTest 64224 32 (by kernel_check_true)

private theorem tile64256 : Holds moveTest 64256 64288 :=
  @tile moveTest 64256 32 (by kernel_check_true)

private theorem tile64288 : Holds moveTest 64288 64320 :=
  @tile moveTest 64288 32 (by kernel_check_true)

private theorem tile64320 : Holds moveTest 64320 64352 :=
  @tile moveTest 64320 32 (by kernel_check_true)

private theorem tile64352 : Holds moveTest 64352 64384 :=
  @tile moveTest 64352 32 (by kernel_check_true)

private theorem tile64384 : Holds moveTest 64384 64416 :=
  @tile moveTest 64384 32 (by kernel_check_true)

private theorem tile64416 : Holds moveTest 64416 64448 :=
  @tile moveTest 64416 32 (by kernel_check_true)

private theorem tile64448 : Holds moveTest 64448 64480 :=
  @tile moveTest 64448 32 (by kernel_check_true)

private theorem tile64480 : Holds moveTest 64480 64512 :=
  @tile moveTest 64480 32 (by kernel_check_true)

private theorem tile64512 : Holds moveTest 64512 64544 :=
  @tile moveTest 64512 32 (by kernel_check_true)

private theorem tile64544 : Holds moveTest 64544 64576 :=
  @tile moveTest 64544 32 (by kernel_check_true)

private theorem tile64576 : Holds moveTest 64576 64608 :=
  @tile moveTest 64576 32 (by kernel_check_true)

private theorem tile64608 : Holds moveTest 64608 64640 :=
  @tile moveTest 64608 32 (by kernel_check_true)

private theorem tile64640 : Holds moveTest 64640 64672 :=
  @tile moveTest 64640 32 (by kernel_check_true)

private theorem tile64672 : Holds moveTest 64672 64704 :=
  @tile moveTest 64672 32 (by kernel_check_true)

private theorem tile64704 : Holds moveTest 64704 64736 :=
  @tile moveTest 64704 32 (by kernel_check_true)

private theorem tile64736 : Holds moveTest 64736 64768 :=
  @tile moveTest 64736 32 (by kernel_check_true)

private theorem tile64768 : Holds moveTest 64768 64800 :=
  @tile moveTest 64768 32 (by kernel_check_true)

private theorem tile64800 : Holds moveTest 64800 64832 :=
  @tile moveTest 64800 32 (by kernel_check_true)

private theorem tile64832 : Holds moveTest 64832 64864 :=
  @tile moveTest 64832 32 (by kernel_check_true)

private theorem tile64864 : Holds moveTest 64864 64896 :=
  @tile moveTest 64864 32 (by kernel_check_true)

private theorem tile64896 : Holds moveTest 64896 64928 :=
  @tile moveTest 64896 32 (by kernel_check_true)

private theorem tile64928 : Holds moveTest 64928 64960 :=
  @tile moveTest 64928 32 (by kernel_check_true)

private theorem tile64960 : Holds moveTest 64960 64992 :=
  @tile moveTest 64960 32 (by kernel_check_true)

private theorem tile64992 : Holds moveTest 64992 65024 :=
  @tile moveTest 64992 32 (by kernel_check_true)

private theorem tile65024 : Holds moveTest 65024 65056 :=
  @tile moveTest 65024 32 (by kernel_check_true)

private theorem tile65056 : Holds moveTest 65056 65088 :=
  @tile moveTest 65056 32 (by kernel_check_true)

private theorem tile65088 : Holds moveTest 65088 65120 :=
  @tile moveTest 65088 32 (by kernel_check_true)

private theorem tile65120 : Holds moveTest 65120 65152 :=
  @tile moveTest 65120 32 (by kernel_check_true)

private theorem tile65152 : Holds moveTest 65152 65184 :=
  @tile moveTest 65152 32 (by kernel_check_true)

private theorem tile65184 : Holds moveTest 65184 65216 :=
  @tile moveTest 65184 32 (by kernel_check_true)

private theorem tile65216 : Holds moveTest 65216 65248 :=
  @tile moveTest 65216 32 (by kernel_check_true)

private theorem tile65248 : Holds moveTest 65248 65280 :=
  @tile moveTest 65248 32 (by kernel_check_true)

private theorem tile65280 : Holds moveTest 65280 65312 :=
  @tile moveTest 65280 32 (by kernel_check_true)

private theorem tile65312 : Holds moveTest 65312 65344 :=
  @tile moveTest 65312 32 (by kernel_check_true)

private theorem tile65344 : Holds moveTest 65344 65376 :=
  @tile moveTest 65344 32 (by kernel_check_true)

private theorem tile65376 : Holds moveTest 65376 65408 :=
  @tile moveTest 65376 32 (by kernel_check_true)

private theorem tile65408 : Holds moveTest 65408 65440 :=
  @tile moveTest 65408 32 (by kernel_check_true)

private theorem tile65440 : Holds moveTest 65440 65472 :=
  @tile moveTest 65440 32 (by kernel_check_true)

private theorem tile65472 : Holds moveTest 65472 65504 :=
  @tile moveTest 65472 32 (by kernel_check_true)

private theorem tile65504 : Holds moveTest 65504 65536 :=
  @tile moveTest 65504 32 (by kernel_check_true)

theorem rows63488 : Holds moveTest 63488 65536 :=
  (join (join (join (join (join (join tile63488 tile63520) (join tile63552 tile63584)) (join (join tile63616 tile63648) (join tile63680 tile63712))) (join (join (join tile63744 tile63776) (join tile63808 tile63840)) (join (join tile63872 tile63904) (join tile63936 tile63968)))) (join (join (join (join tile64000 tile64032) (join tile64064 tile64096)) (join (join tile64128 tile64160) (join tile64192 tile64224))) (join (join (join tile64256 tile64288) (join tile64320 tile64352)) (join (join tile64384 tile64416) (join tile64448 tile64480))))) (join (join (join (join (join tile64512 tile64544) (join tile64576 tile64608)) (join (join tile64640 tile64672) (join tile64704 tile64736))) (join (join (join tile64768 tile64800) (join tile64832 tile64864)) (join (join tile64896 tile64928) (join tile64960 tile64992)))) (join (join (join (join tile65024 tile65056) (join tile65088 tile65120)) (join (join tile65152 tile65184) (join tile65216 tile65248))) (join (join (join tile65280 tile65312) (join tile65344 tile65376)) (join (join tile65408 tile65440) (join tile65472 tile65504))))))

end Levine.RankThreeLowData
