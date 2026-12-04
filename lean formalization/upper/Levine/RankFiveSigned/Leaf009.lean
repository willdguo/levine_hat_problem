import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced020

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [6254, 136, 10901, 21777, 24578, 1632, 256] diagram268 [0, 1, 0, 3, 0, 1, 0] 0x6453210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [6254, 136, 10901, 21777, 24578, 1888] diagram270 [0, 1, 0, 3, 0, 1, 0] 0x453210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [6254, 136, 10901, 21777, 24834, 1632] diagram269 [0, 1, 0, 3, 0, 1, 0] 0x453210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [392, 10845, 21777, 6370, 24582, 1568] diagram271 [] 0x543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [392, 10845, 21777, 6310, 24578, 1632] diagram271 [0, 1, 0, 3, 0, 1, 0] 0x453210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [392, 10845, 21569, 6566, 26146, 16] diagram272 [] 0x543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [392, 10845, 21509, 6626, 26146, 16] diagram272 [0, 1, 0, 3, 0, 1, 0] 0x543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [10781, 136, 21585, 6562, 24582, 1888] diagram273 [] 0x543210 (by kernel_check_true)

def leaves9 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7]

end Levine.RankFiveSigned
