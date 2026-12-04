import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced005

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26214, 1704, 16705, 14617, 6274, 4, 16] diagram148 [] 0x6543210 (by kernel_check_true)

def leaves2 : Array Leaf := #[leaf0]

end Levine.RankFiveSigned
