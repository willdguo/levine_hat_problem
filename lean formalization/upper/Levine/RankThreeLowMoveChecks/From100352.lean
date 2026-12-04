import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile100352 : Holds moveTest 100352 100384 :=
  @tile moveTest 100352 32 (by kernel_check_true)

private theorem tile100384 : Holds moveTest 100384 100416 :=
  @tile moveTest 100384 32 (by kernel_check_true)

private theorem tile100416 : Holds moveTest 100416 100448 :=
  @tile moveTest 100416 32 (by kernel_check_true)

private theorem tile100448 : Holds moveTest 100448 100480 :=
  @tile moveTest 100448 32 (by kernel_check_true)

private theorem tile100480 : Holds moveTest 100480 100512 :=
  @tile moveTest 100480 32 (by kernel_check_true)

private theorem tile100512 : Holds moveTest 100512 100544 :=
  @tile moveTest 100512 32 (by kernel_check_true)

private theorem tile100544 : Holds moveTest 100544 100576 :=
  @tile moveTest 100544 32 (by kernel_check_true)

private theorem tile100576 : Holds moveTest 100576 100608 :=
  @tile moveTest 100576 32 (by kernel_check_true)

private theorem tile100608 : Holds moveTest 100608 100640 :=
  @tile moveTest 100608 32 (by kernel_check_true)

private theorem tile100640 : Holds moveTest 100640 100672 :=
  @tile moveTest 100640 32 (by kernel_check_true)

private theorem tile100672 : Holds moveTest 100672 100704 :=
  @tile moveTest 100672 32 (by kernel_check_true)

private theorem tile100704 : Holds moveTest 100704 100736 :=
  @tile moveTest 100704 32 (by kernel_check_true)

private theorem tile100736 : Holds moveTest 100736 100768 :=
  @tile moveTest 100736 32 (by kernel_check_true)

private theorem tile100768 : Holds moveTest 100768 100800 :=
  @tile moveTest 100768 32 (by kernel_check_true)

private theorem tile100800 : Holds moveTest 100800 100832 :=
  @tile moveTest 100800 32 (by kernel_check_true)

private theorem tile100832 : Holds moveTest 100832 100864 :=
  @tile moveTest 100832 32 (by kernel_check_true)

private theorem tile100864 : Holds moveTest 100864 100896 :=
  @tile moveTest 100864 32 (by kernel_check_true)

private theorem tile100896 : Holds moveTest 100896 100928 :=
  @tile moveTest 100896 32 (by kernel_check_true)

private theorem tile100928 : Holds moveTest 100928 100960 :=
  @tile moveTest 100928 32 (by kernel_check_true)

private theorem tile100960 : Holds moveTest 100960 100992 :=
  @tile moveTest 100960 32 (by kernel_check_true)

private theorem tile100992 : Holds moveTest 100992 101024 :=
  @tile moveTest 100992 32 (by kernel_check_true)

private theorem tile101024 : Holds moveTest 101024 101056 :=
  @tile moveTest 101024 32 (by kernel_check_true)

private theorem tile101056 : Holds moveTest 101056 101088 :=
  @tile moveTest 101056 32 (by kernel_check_true)

private theorem tile101088 : Holds moveTest 101088 101120 :=
  @tile moveTest 101088 32 (by kernel_check_true)

private theorem tile101120 : Holds moveTest 101120 101152 :=
  @tile moveTest 101120 32 (by kernel_check_true)

private theorem tile101152 : Holds moveTest 101152 101184 :=
  @tile moveTest 101152 32 (by kernel_check_true)

private theorem tile101184 : Holds moveTest 101184 101216 :=
  @tile moveTest 101184 32 (by kernel_check_true)

private theorem tile101216 : Holds moveTest 101216 101248 :=
  @tile moveTest 101216 32 (by kernel_check_true)

private theorem tile101248 : Holds moveTest 101248 101280 :=
  @tile moveTest 101248 32 (by kernel_check_true)

private theorem tile101280 : Holds moveTest 101280 101312 :=
  @tile moveTest 101280 32 (by kernel_check_true)

private theorem tile101312 : Holds moveTest 101312 101344 :=
  @tile moveTest 101312 32 (by kernel_check_true)

private theorem tile101344 : Holds moveTest 101344 101376 :=
  @tile moveTest 101344 32 (by kernel_check_true)

private theorem tile101376 : Holds moveTest 101376 101408 :=
  @tile moveTest 101376 32 (by kernel_check_true)

private theorem tile101408 : Holds moveTest 101408 101440 :=
  @tile moveTest 101408 32 (by kernel_check_true)

private theorem tile101440 : Holds moveTest 101440 101472 :=
  @tile moveTest 101440 32 (by kernel_check_true)

private theorem tile101472 : Holds moveTest 101472 101504 :=
  @tile moveTest 101472 32 (by kernel_check_true)

private theorem tile101504 : Holds moveTest 101504 101536 :=
  @tile moveTest 101504 32 (by kernel_check_true)

private theorem tile101536 : Holds moveTest 101536 101568 :=
  @tile moveTest 101536 32 (by kernel_check_true)

private theorem tile101568 : Holds moveTest 101568 101600 :=
  @tile moveTest 101568 32 (by kernel_check_true)

private theorem tile101600 : Holds moveTest 101600 101632 :=
  @tile moveTest 101600 32 (by kernel_check_true)

private theorem tile101632 : Holds moveTest 101632 101664 :=
  @tile moveTest 101632 32 (by kernel_check_true)

private theorem tile101664 : Holds moveTest 101664 101696 :=
  @tile moveTest 101664 32 (by kernel_check_true)

private theorem tile101696 : Holds moveTest 101696 101728 :=
  @tile moveTest 101696 32 (by kernel_check_true)

private theorem tile101728 : Holds moveTest 101728 101760 :=
  @tile moveTest 101728 32 (by kernel_check_true)

private theorem tile101760 : Holds moveTest 101760 101792 :=
  @tile moveTest 101760 32 (by kernel_check_true)

private theorem tile101792 : Holds moveTest 101792 101824 :=
  @tile moveTest 101792 32 (by kernel_check_true)

private theorem tile101824 : Holds moveTest 101824 101856 :=
  @tile moveTest 101824 32 (by kernel_check_true)

private theorem tile101856 : Holds moveTest 101856 101888 :=
  @tile moveTest 101856 32 (by kernel_check_true)

private theorem tile101888 : Holds moveTest 101888 101920 :=
  @tile moveTest 101888 32 (by kernel_check_true)

private theorem tile101920 : Holds moveTest 101920 101952 :=
  @tile moveTest 101920 32 (by kernel_check_true)

private theorem tile101952 : Holds moveTest 101952 101984 :=
  @tile moveTest 101952 32 (by kernel_check_true)

private theorem tile101984 : Holds moveTest 101984 102016 :=
  @tile moveTest 101984 32 (by kernel_check_true)

private theorem tile102016 : Holds moveTest 102016 102048 :=
  @tile moveTest 102016 32 (by kernel_check_true)

private theorem tile102048 : Holds moveTest 102048 102080 :=
  @tile moveTest 102048 32 (by kernel_check_true)

private theorem tile102080 : Holds moveTest 102080 102112 :=
  @tile moveTest 102080 32 (by kernel_check_true)

private theorem tile102112 : Holds moveTest 102112 102144 :=
  @tile moveTest 102112 32 (by kernel_check_true)

private theorem tile102144 : Holds moveTest 102144 102176 :=
  @tile moveTest 102144 32 (by kernel_check_true)

private theorem tile102176 : Holds moveTest 102176 102208 :=
  @tile moveTest 102176 32 (by kernel_check_true)

private theorem tile102208 : Holds moveTest 102208 102240 :=
  @tile moveTest 102208 32 (by kernel_check_true)

private theorem tile102240 : Holds moveTest 102240 102272 :=
  @tile moveTest 102240 32 (by kernel_check_true)

private theorem tile102272 : Holds moveTest 102272 102304 :=
  @tile moveTest 102272 32 (by kernel_check_true)

private theorem tile102304 : Holds moveTest 102304 102336 :=
  @tile moveTest 102304 32 (by kernel_check_true)

private theorem tile102336 : Holds moveTest 102336 102368 :=
  @tile moveTest 102336 32 (by kernel_check_true)

private theorem tile102368 : Holds moveTest 102368 102400 :=
  @tile moveTest 102368 32 (by kernel_check_true)

theorem rows100352 : Holds moveTest 100352 102400 :=
  (join (join (join (join (join (join tile100352 tile100384) (join tile100416 tile100448)) (join (join tile100480 tile100512) (join tile100544 tile100576))) (join (join (join tile100608 tile100640) (join tile100672 tile100704)) (join (join tile100736 tile100768) (join tile100800 tile100832)))) (join (join (join (join tile100864 tile100896) (join tile100928 tile100960)) (join (join tile100992 tile101024) (join tile101056 tile101088))) (join (join (join tile101120 tile101152) (join tile101184 tile101216)) (join (join tile101248 tile101280) (join tile101312 tile101344))))) (join (join (join (join (join tile101376 tile101408) (join tile101440 tile101472)) (join (join tile101504 tile101536) (join tile101568 tile101600))) (join (join (join tile101632 tile101664) (join tile101696 tile101728)) (join (join tile101760 tile101792) (join tile101824 tile101856)))) (join (join (join (join tile101888 tile101920) (join tile101952 tile101984)) (join (join tile102016 tile102048) (join tile102080 tile102112))) (join (join (join tile102144 tile102176) (join tile102208 tile102240)) (join (join tile102272 tile102304) (join tile102336 tile102368))))))

end Levine.RankThreeLowData
