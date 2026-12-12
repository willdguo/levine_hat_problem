import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0421
import Levine.RankThreeLowCharts.Replay0422
import Levine.RankThreeLowCharts.Replay0423
import Levine.RankThreeLowCharts.Replay0424
import Levine.RankThreeLowCharts.Replay0427
import Levine.RankThreeLowCharts.Replay0428
import Levine.RankThreeLowCharts.Replay0429
import Levine.RankThreeLowCharts.Replay0430
import Levine.RankThreeLowCharts.Replay0431
import Levine.RankThreeLowCharts.Replay0433
import Levine.RankThreeLowCharts.Replay0434
import Levine.RankThreeLowCharts.Replay0435

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result421 : Row 421 :=
  of_replay 421 (by decide) row421 none (by kernel_check_true) tags421 replay421

private theorem result422 : Row 422 :=
  of_replay 422 (by decide) row422 none (by kernel_check_true) tags422 replay422

private theorem result423 : Row 423 :=
  of_replay 423 (by decide) row423 none (by kernel_check_true) tags423 replay423

private theorem result424 : Row 424 :=
  of_replay 424 (by decide) row424 (some index424) (by kernel_check_true) tags424 replay424

private theorem result427 : Row 427 :=
  of_replay 427 (by decide) row427 none (by kernel_check_true) tags427 replay427

private theorem result428 : Row 428 :=
  of_replay 428 (by decide) row428 (some index428) (by kernel_check_true) tags428 replay428

private theorem result429 : Row 429 :=
  of_replay 429 (by decide) row429 (some index429) (by kernel_check_true) tags429 replay429

private theorem result430 : Row 430 :=
  of_replay 430 (by decide) row430 none (by kernel_check_true) tags430 replay430

private theorem result431 : Row 431 :=
  of_replay 431 (by decide) row431 (some index431) (by kernel_check_true) tags431 replay431

private theorem result433 : Row 433 :=
  of_replay 433 (by decide) row433 (some index433) (by kernel_check_true) tags433 replay433

private theorem result434 : Row 434 :=
  of_replay 434 (by decide) row434 (some index434) (by kernel_check_true) tags434 replay434

private theorem result435 : Row 435 :=
  of_replay 435 (by decide) row435 (some index435) (by kernel_check_true) tags435 replay435

def keys25 : List ℕ := [421, 422, 423, 424, 427, 428, 429, 430, 431, 433, 434, 435]

theorem rows25 : Rows keys25 :=
  (cons result421 (cons result422 (cons result423 (cons result424 (cons result427 (cons result428 (cons result429 (cons result430 (cons result431 (cons result433 (cons result434 (cons result435 empty))))))))))))

end Levine.RankThreeLowCharts
