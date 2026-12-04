import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced077
import Levine.RankFiveSigned.Priced078
import Levine.RankFiveSigned.Terminals10

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26214, 6427, 21761, 4, 168, 16, 64, 10880] diagram729 [] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [26214, 6427, 1, 4, 168, 16, 64, 10880, 21760] diagram730 [] 0x876543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [26214, 6427, 1, 4, 168, 16, 21824, 10880] diagram731 [] 0x76543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [26214, 6427, 1, 4, 168, 21776, 64, 10880] diagram729 [1, 0, 3, 0, 1] 0x73246510 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [26214, 6427, 1, 21764, 168, 16, 64, 10880] diagram731 [1, 0, 3, 0, 1] 0x73246510 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [24886, 7755, 1, 4, 168, 16, 64, 10880, 21760] diagram62 [] 0x876543210 (by kernel_check_true)

def leaves49 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5]

end Levine.RankFiveSigned
