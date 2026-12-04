import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced005

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [11565, 20485, 6866, 24578, 1224, 16, 32, 768] diagram149 [] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [11805, 20485, 6626, 24578, 1224, 16, 32, 768] diagram150 [] 0x76543210 (by kernel_check_true)

def leaves3 : Array Leaf := #[leaf0, leaf1]

end Levine.RankFiveSigned
