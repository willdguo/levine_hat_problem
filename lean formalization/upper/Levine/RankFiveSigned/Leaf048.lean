import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced077

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [21845, 10891, 24674, 4, 424, 16, 7680] diagram728 [] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [21845, 10891, 24610, 4, 488, 16, 7680] diagram728 [0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2] 0x6325410 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [21845, 10891, 482, 4, 24616, 16, 7680] diagram728 [0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [21845, 10891, 418, 4, 24680, 16, 7680] diagram728 [1] 0x6325410 (by kernel_check_true)

def leaves48 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3]

end Levine.RankFiveSigned
