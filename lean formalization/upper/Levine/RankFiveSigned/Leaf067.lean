import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced091
import Levine.RankFiveSigned.Priced092

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [4, 21765, 12835, 2274, 1944, 26712] diagram841 [] 0x543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [4, 21765, 8995, 2274, 30744, 1752] diagram841 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [4, 21765, 8755, 6306, 1992, 26712] diagram842 [] 0x543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [4, 21765, 8755, 2466, 30792, 1752] diagram842 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [4, 21525, 13059, 2466, 1768, 26712] diagram843 [] 0x543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [4, 21525, 12835, 2498, 1944, 26728] diagram844 [] 0x543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [4, 21525, 8995, 6338, 1992, 26680] diagram845 [] 0x543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [4, 21525, 8995, 2498, 30760, 1752] diagram844 [0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0] 0x253410 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [4, 21525, 8979, 2274, 30792, 1960] diagram843 [0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0] 0x253410 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [4, 21525, 8755, 6530, 1992, 26728] diagram845 [0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0] 0x243510 (by kernel_check_true)

def leaves67 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9]

end Levine.RankFiveSigned
