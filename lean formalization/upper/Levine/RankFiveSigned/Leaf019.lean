import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced026
import Levine.RankFiveSigned.Terminals01
import Levine.RankFiveSigned.Terminals02

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [13107, 20481, 19662, 4, 680, 16, 10304, 1280] diagram10 [] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [13875, 641, 18894, 4, 20520, 1296, 64, 10240] diagram315 [] 0x76543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [13923, 20481, 18846, 4, 680, 10256, 64, 1280] diagram316 [] 0x76543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [20481, 7779, 24990, 4, 680, 16, 10304, 1280] diagram11 [] 0x76543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [20481, 7779, 24990, 20, 680, 10304, 1280] diagram12 [] 0x6543210 (by kernel_check_true)

def leaves19 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4]

end Levine.RankFiveSigned
