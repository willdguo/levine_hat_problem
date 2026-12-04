import Levine.MiddleRankTest
import Levine.Quotient.CensusBoolean

namespace Levine.MiddleRankCosts
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rows5_0 : List (ℕ × Receipt) := [
  ⟨144, ⟨108, [0, 16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 256, 288, 320, 392, 424, 456], 16, 32, [⟨7, 16, WeightedStarData.ticket 0x20430c20820420c2082001201⟩]⟩⟩,
  ⟨152, ⟨108, [0, 16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 256, 272, 288, 369, 392, 408, 456, 497], 16, 32, [⟨7, 16, WeightedStarData.ticket 0x40c10440820c40840c00c3302⟩]⟩⟩,
  ⟨1809, ⟨108, [0, 16, 32, 48, 64, 80, 96, 112, 128, 160, 192, 236, 256, 272, 288, 304, 320, 336, 369, 384, 420, 451, 490, 506], 16, 32, [⟨7, 16, WeightedStarData.ticket 0x2042082042082042082042201⟩]⟩⟩]

theorem rows5_0_checked : rows5_0.all (fun w => test 5 w.1 w.2) = true := by
  kernel_check_true

end Levine.MiddleRankCosts
