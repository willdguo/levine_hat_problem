import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced076
import Levine.RankFiveSigned.Priced077
import Levine.RankFiveSigned.Terminals09
import Levine.RankFiveSigned.Terminals10

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26214, 6579, 1, 652, 10248, 16, 64, 21760] diagram59 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [26214, 6579, 1, 652, 10248, 16, 21824] diagram725 [] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [26214, 6579, 1, 652, 10248, 21776, 64] diagram718 [1, 0, 3, 0, 1] 0x2436510 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [26214, 6579, 1, 10252, 648, 16, 64, 21760] diagram59 [] 0x76543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [26214, 6579, 1, 10252, 648, 16, 21824] diagram725 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [26214, 6579, 1, 10252, 648, 21776, 64] diagram718 [1, 0, 2, 1, 3, 1, 2, 3, 0, 1] 0x2436510 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [26214, 6579, 1, 21764, 712, 10248, 16] diagram725 [1, 0, 3, 0, 1] 0x3254610 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [26214, 6579, 1, 21764, 664, 10248, 64] diagram722 [1, 0, 2, 1, 3, 1, 2, 3, 0, 1] 0x3256410 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [26214, 6579, 1, 21764, 648, 10312, 16] diagram725 [1, 0, 2, 1, 3, 1, 2, 3, 0, 1] 0x3245610 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [26214, 6579, 1, 21764, 648, 10264, 64] diagram722 [1, 0, 3, 0, 1] 0x3246510 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [26214, 6579, 1, 21764, 648, 10248, 16, 64] diagram724 [1, 0, 2, 1, 3, 1, 2, 3, 0, 1] 0x32457610 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [26214, 6583, 1, 648, 10248, 16, 64, 21760] diagram60 [] 0x76543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [26210, 6578, 10253, 653, 16, 64, 21760] diagram726 [] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [26210, 6579, 10253, 652, 16, 64, 21760] diagram727 [] 0x6543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [26210, 6579, 653, 10252, 16, 64, 21760] diagram727 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x6543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [13111, 19686, 1, 648, 10248, 16, 64, 21760] diagram61 [] 0x76543210 (by kernel_check_true)

def leaves47 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15]

end Levine.RankFiveSigned
