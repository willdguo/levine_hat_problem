import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced024
import Levine.RankFiveSigned.Priced025

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [11565, 20485, 6866, 24642, 1160, 16, 800] diagram303 [] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [11565, 20485, 6866, 24578, 1160, 16, 800, 64] diagram304 [] 0x76543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [11565, 20485, 6866, 24594, 1160, 800, 64] diagram303 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x4653210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [11565, 20481, 6866, 24582, 1160, 16, 800, 64] diagram305 [] 0x76543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [10965, 20485, 7466, 24578, 1160, 16, 800, 64] diagram306 [] 0x76543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [10965, 20481, 7466, 24582, 1160, 16, 800, 64] diagram307 [] 0x76543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [11561, 20485, 6870, 24578, 1176, 800, 64] diagram308 [] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [11561, 20485, 6870, 24578, 1160, 16, 864] diagram308 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x5463210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [10961, 20485, 7470, 24578, 1176, 800, 64] diagram309 [] 0x6543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [10961, 20485, 7470, 24578, 1160, 16, 864] diagram309 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x5463210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [11805, 20485, 6626, 24578, 1176, 800, 64] diagram310 [] 0x6543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [11805, 20485, 6626, 24578, 1160, 16, 864] diagram311 [] 0x6543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [11801, 20485, 6630, 24578, 1160, 16, 800, 64] diagram312 [] 0x76543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [11801, 20481, 6630, 24582, 1160, 16, 800, 64] diagram313 [] 0x76543210 (by kernel_check_true)

def leaves17 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13]

end Levine.RankFiveSigned
