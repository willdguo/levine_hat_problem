import Levine.MiddleRankTest
import Levine.Quotient.CensusBoolean

namespace Levine.MiddleRankCosts
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rows4_6 : List (ℕ × Receipt) := [
  ⟨5085, ⟨54, [0, 16, 32, 48, 64, 106, 124, 160, 190, 194, 212], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2041042041042081081040181⟩]⟩⟩,
  ⟨5179, ⟨54, [0, 16, 32, 48, 64, 112, 146, 162, 188, 217, 229], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2040082041042081081041181⟩]⟩⟩,
  ⟨5207, ⟨54, [0, 16, 32, 48, 64, 86, 124, 128, 144, 160, 194], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1082042041082001041040181⟩]⟩⟩,
  ⟨5355, ⟨54, [], 0, 0, [⟨7, 16, WeightedStarData.ticket 0x11030c30c51050c4144145402⟩, ⟨8, 32, WeightedStarData.ticket 0x410410420c2042082082180⟩]⟩⟩,
  ⟨5383, ⟨54, [], 0, 0, [⟨7, 16, WeightedStarData.ticket 0x20421040c30431420c2102302⟩, ⟨8, 32, WeightedStarData.ticket 0x2042000041041042042002100⟩]⟩⟩,
  ⟨5459, ⟨54, [0, 16, 32, 48, 64, 89, 101, 128, 177, 224, 254], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2041081041042081041081181⟩]⟩⟩,
  ⟨5513, ⟨54, [], 0, 0, [⟨7, 16, WeightedStarData.ticket 0x30830c30c01451440c40c2382⟩, ⟨8, 32, WeightedStarData.ticket 0x1041041042042042041100⟩]⟩⟩,
  ⟨5546, ⟨54, [0, 16, 32, 64, 86, 108, 128, 144, 188, 192, 243], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x420810c2041040042042181⟩]⟩⟩,
  ⟨5585, ⟨54, [0, 16, 64, 106, 124, 130, 160, 177, 194, 232], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x41042042082002042081181⟩]⟩⟩,
  ⟨5698, ⟨54, [0, 16, 32, 64, 81, 98, 124, 128, 179, 200, 209, 226], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1081042041041082080042181⟩]⟩⟩,
  ⟨5838, ⟨54, [0, 16, 32, 64, 86, 124, 144, 160, 201, 210, 232], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1081082082082082082042201⟩]⟩⟩]

theorem rows4_6_checked : rows4_6.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

end Levine.MiddleRankCosts
