import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced092

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [13107, 20481, 19598, 4, 40, 80, 10304, 640, 1280] diagram846 [] 0x876543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [20481, 7715, 24990, 4, 40, 80, 10304, 640, 1280] diagram847 [] 0x876543210 (by kernel_check_true)

def leaves68 : Array Leaf := #[leaf0, leaf1]

end Levine.RankFiveSigned
