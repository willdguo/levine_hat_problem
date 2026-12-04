import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile67584 : Holds moveTest 67584 67616 :=
  @tile moveTest 67584 32 (by kernel_check_true)

private theorem tile67616 : Holds moveTest 67616 67648 :=
  @tile moveTest 67616 32 (by kernel_check_true)

private theorem tile67648 : Holds moveTest 67648 67680 :=
  @tile moveTest 67648 32 (by kernel_check_true)

private theorem tile67680 : Holds moveTest 67680 67712 :=
  @tile moveTest 67680 32 (by kernel_check_true)

private theorem tile67712 : Holds moveTest 67712 67744 :=
  @tile moveTest 67712 32 (by kernel_check_true)

private theorem tile67744 : Holds moveTest 67744 67776 :=
  @tile moveTest 67744 32 (by kernel_check_true)

private theorem tile67776 : Holds moveTest 67776 67808 :=
  @tile moveTest 67776 32 (by kernel_check_true)

private theorem tile67808 : Holds moveTest 67808 67840 :=
  @tile moveTest 67808 32 (by kernel_check_true)

private theorem tile67840 : Holds moveTest 67840 67872 :=
  @tile moveTest 67840 32 (by kernel_check_true)

private theorem tile67872 : Holds moveTest 67872 67904 :=
  @tile moveTest 67872 32 (by kernel_check_true)

private theorem tile67904 : Holds moveTest 67904 67936 :=
  @tile moveTest 67904 32 (by kernel_check_true)

private theorem tile67936 : Holds moveTest 67936 67968 :=
  @tile moveTest 67936 32 (by kernel_check_true)

private theorem tile67968 : Holds moveTest 67968 68000 :=
  @tile moveTest 67968 32 (by kernel_check_true)

private theorem tile68000 : Holds moveTest 68000 68032 :=
  @tile moveTest 68000 32 (by kernel_check_true)

private theorem tile68032 : Holds moveTest 68032 68064 :=
  @tile moveTest 68032 32 (by kernel_check_true)

private theorem tile68064 : Holds moveTest 68064 68096 :=
  @tile moveTest 68064 32 (by kernel_check_true)

private theorem tile68096 : Holds moveTest 68096 68128 :=
  @tile moveTest 68096 32 (by kernel_check_true)

private theorem tile68128 : Holds moveTest 68128 68160 :=
  @tile moveTest 68128 32 (by kernel_check_true)

private theorem tile68160 : Holds moveTest 68160 68192 :=
  @tile moveTest 68160 32 (by kernel_check_true)

private theorem tile68192 : Holds moveTest 68192 68224 :=
  @tile moveTest 68192 32 (by kernel_check_true)

private theorem tile68224 : Holds moveTest 68224 68256 :=
  @tile moveTest 68224 32 (by kernel_check_true)

private theorem tile68256 : Holds moveTest 68256 68288 :=
  @tile moveTest 68256 32 (by kernel_check_true)

private theorem tile68288 : Holds moveTest 68288 68320 :=
  @tile moveTest 68288 32 (by kernel_check_true)

private theorem tile68320 : Holds moveTest 68320 68352 :=
  @tile moveTest 68320 32 (by kernel_check_true)

private theorem tile68352 : Holds moveTest 68352 68384 :=
  @tile moveTest 68352 32 (by kernel_check_true)

private theorem tile68384 : Holds moveTest 68384 68416 :=
  @tile moveTest 68384 32 (by kernel_check_true)

private theorem tile68416 : Holds moveTest 68416 68448 :=
  @tile moveTest 68416 32 (by kernel_check_true)

private theorem tile68448 : Holds moveTest 68448 68480 :=
  @tile moveTest 68448 32 (by kernel_check_true)

private theorem tile68480 : Holds moveTest 68480 68512 :=
  @tile moveTest 68480 32 (by kernel_check_true)

private theorem tile68512 : Holds moveTest 68512 68544 :=
  @tile moveTest 68512 32 (by kernel_check_true)

private theorem tile68544 : Holds moveTest 68544 68576 :=
  @tile moveTest 68544 32 (by kernel_check_true)

private theorem tile68576 : Holds moveTest 68576 68608 :=
  @tile moveTest 68576 32 (by kernel_check_true)

private theorem tile68608 : Holds moveTest 68608 68640 :=
  @tile moveTest 68608 32 (by kernel_check_true)

private theorem tile68640 : Holds moveTest 68640 68672 :=
  @tile moveTest 68640 32 (by kernel_check_true)

private theorem tile68672 : Holds moveTest 68672 68704 :=
  @tile moveTest 68672 32 (by kernel_check_true)

private theorem tile68704 : Holds moveTest 68704 68736 :=
  @tile moveTest 68704 32 (by kernel_check_true)

private theorem tile68736 : Holds moveTest 68736 68768 :=
  @tile moveTest 68736 32 (by kernel_check_true)

private theorem tile68768 : Holds moveTest 68768 68800 :=
  @tile moveTest 68768 32 (by kernel_check_true)

private theorem tile68800 : Holds moveTest 68800 68832 :=
  @tile moveTest 68800 32 (by kernel_check_true)

private theorem tile68832 : Holds moveTest 68832 68864 :=
  @tile moveTest 68832 32 (by kernel_check_true)

private theorem tile68864 : Holds moveTest 68864 68896 :=
  @tile moveTest 68864 32 (by kernel_check_true)

private theorem tile68896 : Holds moveTest 68896 68928 :=
  @tile moveTest 68896 32 (by kernel_check_true)

private theorem tile68928 : Holds moveTest 68928 68960 :=
  @tile moveTest 68928 32 (by kernel_check_true)

private theorem tile68960 : Holds moveTest 68960 68992 :=
  @tile moveTest 68960 32 (by kernel_check_true)

private theorem tile68992 : Holds moveTest 68992 69024 :=
  @tile moveTest 68992 32 (by kernel_check_true)

private theorem tile69024 : Holds moveTest 69024 69056 :=
  @tile moveTest 69024 32 (by kernel_check_true)

private theorem tile69056 : Holds moveTest 69056 69088 :=
  @tile moveTest 69056 32 (by kernel_check_true)

private theorem tile69088 : Holds moveTest 69088 69120 :=
  @tile moveTest 69088 32 (by kernel_check_true)

private theorem tile69120 : Holds moveTest 69120 69152 :=
  @tile moveTest 69120 32 (by kernel_check_true)

private theorem tile69152 : Holds moveTest 69152 69184 :=
  @tile moveTest 69152 32 (by kernel_check_true)

private theorem tile69184 : Holds moveTest 69184 69216 :=
  @tile moveTest 69184 32 (by kernel_check_true)

private theorem tile69216 : Holds moveTest 69216 69248 :=
  @tile moveTest 69216 32 (by kernel_check_true)

private theorem tile69248 : Holds moveTest 69248 69280 :=
  @tile moveTest 69248 32 (by kernel_check_true)

private theorem tile69280 : Holds moveTest 69280 69312 :=
  @tile moveTest 69280 32 (by kernel_check_true)

private theorem tile69312 : Holds moveTest 69312 69344 :=
  @tile moveTest 69312 32 (by kernel_check_true)

private theorem tile69344 : Holds moveTest 69344 69376 :=
  @tile moveTest 69344 32 (by kernel_check_true)

private theorem tile69376 : Holds moveTest 69376 69408 :=
  @tile moveTest 69376 32 (by kernel_check_true)

private theorem tile69408 : Holds moveTest 69408 69440 :=
  @tile moveTest 69408 32 (by kernel_check_true)

private theorem tile69440 : Holds moveTest 69440 69472 :=
  @tile moveTest 69440 32 (by kernel_check_true)

private theorem tile69472 : Holds moveTest 69472 69504 :=
  @tile moveTest 69472 32 (by kernel_check_true)

private theorem tile69504 : Holds moveTest 69504 69536 :=
  @tile moveTest 69504 32 (by kernel_check_true)

private theorem tile69536 : Holds moveTest 69536 69568 :=
  @tile moveTest 69536 32 (by kernel_check_true)

private theorem tile69568 : Holds moveTest 69568 69600 :=
  @tile moveTest 69568 32 (by kernel_check_true)

private theorem tile69600 : Holds moveTest 69600 69632 :=
  @tile moveTest 69600 32 (by kernel_check_true)

theorem rows67584 : Holds moveTest 67584 69632 :=
  (join (join (join (join (join (join tile67584 tile67616) (join tile67648 tile67680)) (join (join tile67712 tile67744) (join tile67776 tile67808))) (join (join (join tile67840 tile67872) (join tile67904 tile67936)) (join (join tile67968 tile68000) (join tile68032 tile68064)))) (join (join (join (join tile68096 tile68128) (join tile68160 tile68192)) (join (join tile68224 tile68256) (join tile68288 tile68320))) (join (join (join tile68352 tile68384) (join tile68416 tile68448)) (join (join tile68480 tile68512) (join tile68544 tile68576))))) (join (join (join (join (join tile68608 tile68640) (join tile68672 tile68704)) (join (join tile68736 tile68768) (join tile68800 tile68832))) (join (join (join tile68864 tile68896) (join tile68928 tile68960)) (join (join tile68992 tile69024) (join tile69056 tile69088)))) (join (join (join (join tile69120 tile69152) (join tile69184 tile69216)) (join (join tile69248 tile69280) (join tile69312 tile69344))) (join (join (join tile69376 tile69408) (join tile69440 tile69472)) (join (join tile69504 tile69536) (join tile69568 tile69600))))))

end Levine.RankThreeLowData
