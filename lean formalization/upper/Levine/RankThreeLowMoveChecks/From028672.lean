import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile28672 : Holds moveTest 28672 28704 :=
  @tile moveTest 28672 32 (by kernel_check_true)

private theorem tile28704 : Holds moveTest 28704 28736 :=
  @tile moveTest 28704 32 (by kernel_check_true)

private theorem tile28736 : Holds moveTest 28736 28768 :=
  @tile moveTest 28736 32 (by kernel_check_true)

private theorem tile28768 : Holds moveTest 28768 28800 :=
  @tile moveTest 28768 32 (by kernel_check_true)

private theorem tile28800 : Holds moveTest 28800 28832 :=
  @tile moveTest 28800 32 (by kernel_check_true)

private theorem tile28832 : Holds moveTest 28832 28864 :=
  @tile moveTest 28832 32 (by kernel_check_true)

private theorem tile28864 : Holds moveTest 28864 28896 :=
  @tile moveTest 28864 32 (by kernel_check_true)

private theorem tile28896 : Holds moveTest 28896 28928 :=
  @tile moveTest 28896 32 (by kernel_check_true)

private theorem tile28928 : Holds moveTest 28928 28960 :=
  @tile moveTest 28928 32 (by kernel_check_true)

private theorem tile28960 : Holds moveTest 28960 28992 :=
  @tile moveTest 28960 32 (by kernel_check_true)

private theorem tile28992 : Holds moveTest 28992 29024 :=
  @tile moveTest 28992 32 (by kernel_check_true)

private theorem tile29024 : Holds moveTest 29024 29056 :=
  @tile moveTest 29024 32 (by kernel_check_true)

private theorem tile29056 : Holds moveTest 29056 29088 :=
  @tile moveTest 29056 32 (by kernel_check_true)

private theorem tile29088 : Holds moveTest 29088 29120 :=
  @tile moveTest 29088 32 (by kernel_check_true)

private theorem tile29120 : Holds moveTest 29120 29152 :=
  @tile moveTest 29120 32 (by kernel_check_true)

private theorem tile29152 : Holds moveTest 29152 29184 :=
  @tile moveTest 29152 32 (by kernel_check_true)

private theorem tile29184 : Holds moveTest 29184 29216 :=
  @tile moveTest 29184 32 (by kernel_check_true)

private theorem tile29216 : Holds moveTest 29216 29248 :=
  @tile moveTest 29216 32 (by kernel_check_true)

private theorem tile29248 : Holds moveTest 29248 29280 :=
  @tile moveTest 29248 32 (by kernel_check_true)

private theorem tile29280 : Holds moveTest 29280 29312 :=
  @tile moveTest 29280 32 (by kernel_check_true)

private theorem tile29312 : Holds moveTest 29312 29344 :=
  @tile moveTest 29312 32 (by kernel_check_true)

private theorem tile29344 : Holds moveTest 29344 29376 :=
  @tile moveTest 29344 32 (by kernel_check_true)

private theorem tile29376 : Holds moveTest 29376 29408 :=
  @tile moveTest 29376 32 (by kernel_check_true)

private theorem tile29408 : Holds moveTest 29408 29440 :=
  @tile moveTest 29408 32 (by kernel_check_true)

private theorem tile29440 : Holds moveTest 29440 29472 :=
  @tile moveTest 29440 32 (by kernel_check_true)

private theorem tile29472 : Holds moveTest 29472 29504 :=
  @tile moveTest 29472 32 (by kernel_check_true)

private theorem tile29504 : Holds moveTest 29504 29536 :=
  @tile moveTest 29504 32 (by kernel_check_true)

private theorem tile29536 : Holds moveTest 29536 29568 :=
  @tile moveTest 29536 32 (by kernel_check_true)

private theorem tile29568 : Holds moveTest 29568 29600 :=
  @tile moveTest 29568 32 (by kernel_check_true)

private theorem tile29600 : Holds moveTest 29600 29632 :=
  @tile moveTest 29600 32 (by kernel_check_true)

private theorem tile29632 : Holds moveTest 29632 29664 :=
  @tile moveTest 29632 32 (by kernel_check_true)

private theorem tile29664 : Holds moveTest 29664 29696 :=
  @tile moveTest 29664 32 (by kernel_check_true)

private theorem tile29696 : Holds moveTest 29696 29728 :=
  @tile moveTest 29696 32 (by kernel_check_true)

private theorem tile29728 : Holds moveTest 29728 29760 :=
  @tile moveTest 29728 32 (by kernel_check_true)

private theorem tile29760 : Holds moveTest 29760 29792 :=
  @tile moveTest 29760 32 (by kernel_check_true)

private theorem tile29792 : Holds moveTest 29792 29824 :=
  @tile moveTest 29792 32 (by kernel_check_true)

private theorem tile29824 : Holds moveTest 29824 29856 :=
  @tile moveTest 29824 32 (by kernel_check_true)

private theorem tile29856 : Holds moveTest 29856 29888 :=
  @tile moveTest 29856 32 (by kernel_check_true)

private theorem tile29888 : Holds moveTest 29888 29920 :=
  @tile moveTest 29888 32 (by kernel_check_true)

private theorem tile29920 : Holds moveTest 29920 29952 :=
  @tile moveTest 29920 32 (by kernel_check_true)

private theorem tile29952 : Holds moveTest 29952 29984 :=
  @tile moveTest 29952 32 (by kernel_check_true)

private theorem tile29984 : Holds moveTest 29984 30016 :=
  @tile moveTest 29984 32 (by kernel_check_true)

private theorem tile30016 : Holds moveTest 30016 30048 :=
  @tile moveTest 30016 32 (by kernel_check_true)

private theorem tile30048 : Holds moveTest 30048 30080 :=
  @tile moveTest 30048 32 (by kernel_check_true)

private theorem tile30080 : Holds moveTest 30080 30112 :=
  @tile moveTest 30080 32 (by kernel_check_true)

private theorem tile30112 : Holds moveTest 30112 30144 :=
  @tile moveTest 30112 32 (by kernel_check_true)

private theorem tile30144 : Holds moveTest 30144 30176 :=
  @tile moveTest 30144 32 (by kernel_check_true)

private theorem tile30176 : Holds moveTest 30176 30208 :=
  @tile moveTest 30176 32 (by kernel_check_true)

private theorem tile30208 : Holds moveTest 30208 30240 :=
  @tile moveTest 30208 32 (by kernel_check_true)

private theorem tile30240 : Holds moveTest 30240 30272 :=
  @tile moveTest 30240 32 (by kernel_check_true)

private theorem tile30272 : Holds moveTest 30272 30304 :=
  @tile moveTest 30272 32 (by kernel_check_true)

private theorem tile30304 : Holds moveTest 30304 30336 :=
  @tile moveTest 30304 32 (by kernel_check_true)

private theorem tile30336 : Holds moveTest 30336 30368 :=
  @tile moveTest 30336 32 (by kernel_check_true)

private theorem tile30368 : Holds moveTest 30368 30400 :=
  @tile moveTest 30368 32 (by kernel_check_true)

private theorem tile30400 : Holds moveTest 30400 30432 :=
  @tile moveTest 30400 32 (by kernel_check_true)

private theorem tile30432 : Holds moveTest 30432 30464 :=
  @tile moveTest 30432 32 (by kernel_check_true)

private theorem tile30464 : Holds moveTest 30464 30496 :=
  @tile moveTest 30464 32 (by kernel_check_true)

private theorem tile30496 : Holds moveTest 30496 30528 :=
  @tile moveTest 30496 32 (by kernel_check_true)

private theorem tile30528 : Holds moveTest 30528 30560 :=
  @tile moveTest 30528 32 (by kernel_check_true)

private theorem tile30560 : Holds moveTest 30560 30592 :=
  @tile moveTest 30560 32 (by kernel_check_true)

private theorem tile30592 : Holds moveTest 30592 30624 :=
  @tile moveTest 30592 32 (by kernel_check_true)

private theorem tile30624 : Holds moveTest 30624 30656 :=
  @tile moveTest 30624 32 (by kernel_check_true)

private theorem tile30656 : Holds moveTest 30656 30688 :=
  @tile moveTest 30656 32 (by kernel_check_true)

private theorem tile30688 : Holds moveTest 30688 30720 :=
  @tile moveTest 30688 32 (by kernel_check_true)

theorem rows28672 : Holds moveTest 28672 30720 :=
  (join (join (join (join (join (join tile28672 tile28704) (join tile28736 tile28768)) (join (join tile28800 tile28832) (join tile28864 tile28896))) (join (join (join tile28928 tile28960) (join tile28992 tile29024)) (join (join tile29056 tile29088) (join tile29120 tile29152)))) (join (join (join (join tile29184 tile29216) (join tile29248 tile29280)) (join (join tile29312 tile29344) (join tile29376 tile29408))) (join (join (join tile29440 tile29472) (join tile29504 tile29536)) (join (join tile29568 tile29600) (join tile29632 tile29664))))) (join (join (join (join (join tile29696 tile29728) (join tile29760 tile29792)) (join (join tile29824 tile29856) (join tile29888 tile29920))) (join (join (join tile29952 tile29984) (join tile30016 tile30048)) (join (join tile30080 tile30112) (join tile30144 tile30176)))) (join (join (join (join tile30208 tile30240) (join tile30272 tile30304)) (join (join tile30336 tile30368) (join tile30400 tile30432))) (join (join (join tile30464 tile30496) (join tile30528 tile30560)) (join (join tile30592 tile30624) (join tile30656 tile30688))))))

end Levine.RankThreeLowData
