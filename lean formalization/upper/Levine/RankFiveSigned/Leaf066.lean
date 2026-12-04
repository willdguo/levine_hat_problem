import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced090
import Levine.RankFiveSigned.Priced091

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [27750, 5049, 65, 8330, 4, 16, 16640, 2560, 5120] diagram831 [2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3] 0x768542310 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [27750, 5049, 65, 8330, 2564, 16, 16640, 5120] diagram832 [2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3] 0x67542310 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [27746, 5049, 65, 10, 4, 16660, 8320, 2560, 5120] diagram840 [] 0x876543210 (by kernel_check_true)

def leaves66 : Array Leaf := #[leaf0, leaf1, leaf2]

end Levine.RankFiveSigned
