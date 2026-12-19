import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p2439 : Holds shared 2439 2443 := @tile shared 2439 4 (by kernel_check_true)
private theorem p2443 : Holds shared 2443 2445 := @tile shared 2443 2 (by kernel_check_true)
private theorem p2445 : Holds shared 2445 2447 := @tile shared 2445 2 (by kernel_check_true)
private theorem p2447 : Holds shared 2447 2512 := @tile shared 2447 65 (by kernel_check_true)
private theorem p2512 : Holds shared 2512 2517 := @tile shared 2512 5 (by kernel_check_true)
private theorem p2517 : Holds shared 2517 2549 := @tile shared 2517 32 (by kernel_check_true)
private theorem p2549 : Holds shared 2549 2550 := @tile shared 2549 1 (by kernel_check_true)
private theorem p2550 : Holds shared 2550 2602 := @tile shared 2550 52 (by kernel_check_true)
private theorem p2602 : Holds shared 2602 2641 := @tile shared 2602 39 (by kernel_check_true)
private theorem p2641 : Holds shared 2641 2678 := @tile shared 2641 37 (by kernel_check_true)
private theorem p2678 : Holds shared 2678 2700 := @tile shared 2678 22 (by kernel_check_true)
private theorem p2700 : Holds shared 2700 2704 := @tile shared 2700 4 (by kernel_check_true)
private theorem p2704 : Holds shared 2704 2708 := @tile shared 2704 4 (by kernel_check_true)
private theorem p2708 : Holds shared 2708 2735 := @tile shared 2708 27 (by kernel_check_true)
private theorem p2735 : Holds shared 2735 2742 := @tile shared 2735 7 (by kernel_check_true)

theorem rows120 : Holds accept 2439 2742 := by
  rw [← shared_eq]
  exact (join (join (join p2439 (join p2443 p2445)) (join (join p2447 p2512) (join p2517 p2549))) (join (join (join p2550 p2602) (join p2641 p2678)) (join (join p2700 p2704) (join p2708 p2735))))

end Levine.RankFiveDoubleMarked
