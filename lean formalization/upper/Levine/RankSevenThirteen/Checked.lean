import Levine.RankSevenLiftBatch.Exterior
import Levine.RankSevenThirteen.Digits
import Levine.RankSevenThirteen.Models
import Levine.RankSevenThirteen.Cache0
import Levine.RankSevenThirteen.Cache1
import Levine.RankSevenThirteen.Images
import Levine.RankSevenThirteen.Full

namespace Levine.RankSeven.Thirteen

private theorem cache (j : Fin 7) : ChartWalsh.cacheOK 7 (gain j) (lower j) = true := by
  by_cases z : j = 0
  · subst j
    exact Cache0.verified
  · have g : gain j = gain 1 := by simp [gain, model, z]
    have l : lower j = lower 1 := by funext i; simp [lower, lane, z]
    rw [g, l]
    exact Cache1.verified

theorem checked : PhysicalChartRanks.Checked (SpaceCensus.Archive.basis 7 13) := by
  apply LiftBatch.exterior 13 (by decide) prices model lower reads cache columns valid
  intro p
  by_cases h : p.val < 66
  · exact proper p h
  · have bound : p.val < 67 := p.isLt
    have eq : p = 66 := Fin.ext (by change p.val = 66; omega)
    rw [eq]
    exact full

end Levine.RankSeven.Thirteen
