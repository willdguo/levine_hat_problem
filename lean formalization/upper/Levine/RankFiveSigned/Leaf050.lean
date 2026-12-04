import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced078

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [14439, 16449, 10, 4, 1976, 16, 24960, 7680] diagram732 [] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [16449, 9831, 10, 4, 6584, 16, 24960, 7680] diagram733 [] 0x76543210 (by kernel_check_true)

def leaves50 : Array Leaf := #[leaf0, leaf1]

end Levine.RankFiveSigned
