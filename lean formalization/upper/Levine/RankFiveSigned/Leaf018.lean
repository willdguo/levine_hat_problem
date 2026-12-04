import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced025

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [4, 18478, 12291, 1, 1224, 16, 816, 64, 10880, 21760] diagram314 [] 0x9876543210 (by kernel_check_true)

def leaves18 : Array Leaf := #[leaf0]

end Levine.RankFiveSigned
