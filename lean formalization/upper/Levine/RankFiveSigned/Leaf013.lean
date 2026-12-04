import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced022

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [11561, 20485, 26214, 6290, 904, 16, 64] diagram284 [] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [11561, 20485, 6630, 25106, 1672, 16, 64] diagram284 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [11561, 20485, 6342, 25394, 1672, 16, 64] diagram285 [] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [11561, 20485, 25158, 7346, 904, 16, 64] diagram285 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

def leaves13 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3]

end Levine.RankFiveSigned
