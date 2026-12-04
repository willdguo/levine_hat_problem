import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced086

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [6630, 9849, 16385, 10, 4, 2576, 24960, 5120] diagram795 [] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [6630, 9849, 16385, 10, 2564, 16, 24960, 5120] diagram796 [] 0x76543210 (by kernel_check_true)

def leaves56 : Array Leaf := #[leaf0, leaf1]

end Levine.RankFiveSigned
