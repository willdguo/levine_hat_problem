import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced076
import Levine.RankFiveSigned.Priced077
import Levine.RankFiveSigned.Terminals09

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26214, 6626, 10249, 21, 648, 16, 21760] diagram715 [] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [26214, 6626, 649, 21, 10248, 16, 21760] diagram715 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [26214, 6626, 21, 1, 664, 10248, 21760] diagram716 [] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [26214, 6626, 21, 1, 648, 10264, 21760] diagram716 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x6453210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [26214, 6578, 10253, 649, 16, 64, 21760] diagram717 [] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [26214, 6578, 10249, 653, 16, 64, 21760] diagram717 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x6542310 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [26214, 6579, 21761, 4, 712, 10248, 16] diagram718 [] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [26214, 6579, 21761, 4, 664, 10248, 64] diagram719 [] 0x6543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [26214, 6579, 21761, 4, 648, 10312, 16] diagram718 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x6453210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [26214, 6579, 21761, 4, 648, 10264, 64] diagram719 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x6453210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [26214, 6579, 21761, 4, 648, 10248, 16, 64] diagram720 [] 0x76543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [26214, 6579, 21761, 652, 10248, 16, 64] diagram721 [] 0x6543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [26214, 6579, 21761, 10252, 648, 16, 64] diagram721 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [26214, 6579, 10249, 4, 648, 16, 64, 21760] diagram57 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x76543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [26214, 6579, 10249, 4, 648, 16, 21824] diagram722 [] 0x6543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [26214, 6579, 10249, 4, 648, 21776, 64] diagram719 [1, 0, 2, 1, 3, 1, 2, 3, 0, 1] 0x3426510 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [26214, 6579, 10249, 21764, 648, 16, 64] diagram723 [] 0x6543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [26214, 6579, 649, 4, 10248, 16, 64, 21760] diagram57 [] 0x76543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [26214, 6579, 649, 4, 10248, 16, 21824] diagram722 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x6543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [26214, 6579, 649, 4, 10248, 21776, 64] diagram719 [1, 0, 3, 0, 1] 0x3426510 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [26214, 6579, 649, 21764, 10248, 16, 64] diagram723 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x6543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [26214, 6579, 1, 4, 712, 10248, 16, 21760] diagram59 [1, 0, 2, 1, 3, 1, 2, 3, 0, 1] 0x73254610 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [26214, 6579, 1, 4, 712, 10248, 21776] diagram721 [1, 0, 3, 0, 1] 0x3254610 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [26214, 6579, 1, 4, 664, 10248, 64, 21760] diagram57 [1, 0, 3, 0, 1] 0x73256410 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [26214, 6579, 1, 4, 664, 10248, 21824] diagram723 [1, 0, 2, 1, 3, 1, 2, 3, 0, 1] 0x3256410 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [26214, 6579, 1, 4, 648, 10312, 16, 21760] diagram59 [1, 0, 3, 0, 1] 0x73245610 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [26214, 6579, 1, 4, 648, 10312, 21776] diagram721 [1, 0, 2, 1, 3, 1, 2, 3, 0, 1] 0x3245610 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [26214, 6579, 1, 4, 648, 10264, 64, 21760] diagram57 [1, 0, 2, 1, 3, 1, 2, 3, 0, 1] 0x73246510 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [26214, 6579, 1, 4, 648, 10264, 21824] diagram723 [1, 0, 3, 0, 1] 0x3246510 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [26214, 6579, 1, 4, 648, 10248, 16, 64, 21760] diagram58 [] 0x876543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [26214, 6579, 1, 4, 648, 10248, 16, 21824] diagram724 [] 0x76543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [26214, 6579, 1, 4, 648, 10248, 21776, 64] diagram720 [1, 0, 2, 1, 3, 1, 2, 3, 0, 1] 0x32457610 (by kernel_check_true)

def leaves46 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
