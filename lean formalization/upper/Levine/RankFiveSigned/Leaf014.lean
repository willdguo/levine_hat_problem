import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced022
import Levine.RankFiveSigned.Terminals01

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [288, 19051, 1, 13470, 4, 16, 64, 10880, 21760] diagram286 [] 0x876543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [288, 21536, 19275, 1, 13470, 4, 16, 64, 10880] diagram7 [] 0x876543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [288, 21536, 13515, 1, 19230, 4, 16, 64, 10880] diagram8 [] 0x876543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [288, 21536, 7755, 1, 24990, 4, 16, 64, 10880] diagram7 [0, 2, 1, 3, 1, 2, 3, 0] 0x867325410 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [288, 21536, 25035, 1, 7710, 4, 16, 64, 10880] diagram8 [0, 2, 1, 3, 1, 2, 3, 0] 0x867325410 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [288, 19006, 13515, 1, 4, 16, 64, 10880, 21760] diagram287 [] 0x876543210 (by kernel_check_true)

def leaves14 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5]

end Levine.RankFiveSigned
