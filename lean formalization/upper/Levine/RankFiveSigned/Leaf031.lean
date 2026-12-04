import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced062
import Levine.RankFiveSigned.Priced063
import Levine.RankFiveSigned.Priced064
import Levine.RankFiveSigned.Priced065
import Levine.RankFiveSigned.Terminals02

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [19995, 20481, 6630, 4, 8248, 64, 8832, 1280] diagram609 [] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [19995, 20481, 6630, 4, 8232, 16, 64, 8832, 1280] diagram15 [] 0x876543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [19995, 20481, 6630, 4, 8232, 16, 8896, 1280] diagram610 [] 0x76543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [19995, 20481, 6630, 4, 8232, 8848, 64, 1280] diagram611 [] 0x76543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [19995, 20481, 6630, 20, 8296, 8832, 1280] diagram612 [] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [19995, 20481, 6630, 20, 8232, 64, 8832, 1280] diagram16 [] 0x76543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [19995, 20481, 6630, 20, 8232, 8896, 1280] diagram613 [] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [19995, 20481, 6630, 68, 8248, 8832, 1280] diagram614 [] 0x6543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [19995, 20481, 6630, 68, 8232, 16, 8832, 1280] diagram615 [] 0x76543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [19995, 20481, 6630, 68, 8232, 8848, 1280] diagram616 [] 0x6543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [19995, 20481, 6630, 1284, 8296, 16, 8832] diagram617 [] 0x6543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [19995, 20481, 6630, 1284, 8248, 64, 8832] diagram618 [] 0x6543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [19995, 20481, 6630, 1284, 8232, 16, 64, 8832] diagram619 [] 0x76543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [19995, 20481, 6630, 1284, 8232, 16, 8896] diagram620 [] 0x6543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [19995, 20481, 6630, 1284, 8232, 8848, 64] diagram621 [] 0x6543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [19995, 20481, 6630, 8236, 16, 64, 8832, 1280] diagram622 [] 0x76543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [19995, 20481, 6630, 8836, 8232, 16, 64, 1280] diagram623 [] 0x76543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [19995, 20481, 6646, 1284, 8232, 64, 8832] diagram624 [] 0x6543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [20481, 19999, 6630, 8232, 16, 64, 8832, 1280] diagram625 [] 0x76543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [20481, 2053, 26210, 14750, 680, 16, 64, 1280] diagram626 [] 0x76543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [20481, 2053, 24986, 15974, 680, 16, 64, 1280] diagram626 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [20481, 2049, 26214, 14750, 680, 16, 64, 1280] diagram627 [] 0x76543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [20481, 2049, 26214, 14746, 4, 680, 16, 64, 1280] diagram628 [] 0x876543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [20481, 2049, 24990, 15974, 680, 16, 64, 1280] diagram627 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [20481, 2049, 24990, 15970, 4, 680, 16, 64, 1280] diagram628 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x867543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [20481, 2049, 25398, 15566, 680, 16, 64, 1280] diagram629 [] 0x76543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [20481, 2049, 25398, 15562, 4, 680, 16, 64, 1280] diagram630 [] 0x876543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [20481, 2049, 25806, 15158, 680, 16, 64, 1280] diagram629 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [20481, 2049, 25806, 15154, 4, 680, 16, 64, 1280] diagram630 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x867543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [13927, 2053, 24986, 680, 16, 64, 1280, 22528] diagram631 [] 0x76543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [13927, 2049, 24990, 680, 16, 64, 1280, 22528] diagram632 [] 0x76543210 (by kernel_check_true)

def leaves31 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30]

end Levine.RankFiveSigned
