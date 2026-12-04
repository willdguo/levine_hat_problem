import Levine.MiddleRankTest
import Levine.Quotient.CensusBoolean

namespace Levine.MiddleRankCosts
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def rows4_2 : List (ℕ × Receipt) := [
  ⟨1375, ⟨54, [0, 16, 32, 48, 64, 80, 108, 145, 214, 232], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x50c11021430c11050c4083382⟩]⟩⟩,
  ⟨1386, ⟨54, [0, 16, 32, 48, 128, 144, 185, 192, 224], 0, 16, [⟨7, 16, WeightedStarData.ticket 0xc20820820420c2082002201⟩]⟩⟩,
  ⟨1415, ⟨54, [0, 16, 32, 48, 64, 80, 96, 128, 213], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20410830c2082082002042201⟩]⟩⟩,
  ⟨1425, ⟨54, [0, 16, 32, 48, 64, 80, 96, 128, 178], 0, 16, [⟨7, 16, WeightedStarData.ticket 0xc2084082042042082080201⟩]⟩⟩,
  ⟨1491, ⟨54, [0, 16, 32, 48, 64, 122, 128, 233, 249], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10c30c4041082082002041201⟩]⟩⟩,
  ⟨1499, ⟨54, [0, 16, 32, 48, 64, 122, 128, 144, 177, 213], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x820420820c30c1082002201⟩]⟩⟩,
  ⟨1515, ⟨54, [0, 16, 32, 48, 64, 122, 128, 177, 214, 224], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10020820810820c2082082201⟩]⟩⟩,
  ⟨1541, ⟨54, [0, 16, 32, 48, 64, 80, 121, 145, 214], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x420820810820c2002083201⟩]⟩⟩,
  ⟨1546, ⟨54, [0, 16, 32, 48, 64, 80, 121, 128, 213], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10c2082081042082082002201⟩]⟩⟩,
  ⟨1629, ⟨54, [0, 16, 32, 48, 64, 80, 121, 128, 218, 250], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2082080041081041042041181⟩]⟩⟩,
  ⟨1632, ⟨54, [0, 16, 32, 48, 64, 80, 121, 128, 213, 228], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1041082041041081042081181⟩]⟩⟩,
  ⟨1640, ⟨54, [0, 16, 32, 48, 64, 80, 121, 146, 178, 213], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2081041081081041042041181⟩]⟩⟩,
  ⟨1688, ⟨54, [], 0, 0, [⟨7, 16, WeightedStarData.ticket 0x31850c50c50840c4104102402⟩, ⟨8, 32, WeightedStarData.ticket 0x1041041042002002080001100⟩]⟩⟩,
  ⟨1693, ⟨54, [], 0, 0, [⟨7, 16, WeightedStarData.ticket 0x51830c70c5004044184084402⟩, ⟨8, 32, WeightedStarData.ticket 0x1080041041042042040001100⟩]⟩⟩,
  ⟨1734, ⟨54, [], 0, 0, [⟨7, 16, WeightedStarData.ticket 0x31450c31431440c40c4142402⟩, ⟨8, 32, WeightedStarData.ticket 0x2041001041042042040001100⟩]⟩⟩,
  ⟨1737, ⟨54, [], 0, 0, [⟨7, 16, WeightedStarData.ticket 0x11c8208108106106106107603⟩, ⟨8, 32, WeightedStarData.ticket 0x1042081041042002000001100⟩]⟩⟩,
  ⟨1797, ⟨54, [], 0, 0, [⟨7, 16, WeightedStarData.ticket 0x50c10440c40c41021020c6382⟩, ⟨8, 32, WeightedStarData.ticket 0x2040001042042041040002100⟩]⟩⟩,
  ⟨1844, ⟨54, [0, 16, 32, 48, 64, 80, 122, 178, 192, 249], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20820410c10830c2042081201⟩]⟩⟩,
  ⟨1877, ⟨54, [0, 16, 32, 48, 64, 122, 172, 214, 226, 242], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20c10c1043083042042042201⟩]⟩⟩,
  ⟨1991, ⟨54, [0, 16, 32, 48, 64, 128, 150, 252], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x4006104106106082102082403⟩]⟩⟩,
  ⟨2134, ⟨54, [0, 16, 32, 48, 64, 80, 128, 252], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x820420c20820820420c0201⟩]⟩⟩,
  ⟨2141, ⟨54, [0, 16, 32, 48, 64, 80, 128, 150, 252], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x41041082081081041081181⟩]⟩⟩,
  ⟨2152, ⟨54, [0, 16, 32, 48, 64, 80, 128, 162, 192], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10420830c2082082002080201⟩]⟩⟩,
  ⟨2174, ⟨54, [0, 16, 32, 48, 64, 80, 136, 150, 200], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1042082081081081080181⟩]⟩⟩]

theorem rows4_2_checked : rows4_2.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

end Levine.MiddleRankCosts
