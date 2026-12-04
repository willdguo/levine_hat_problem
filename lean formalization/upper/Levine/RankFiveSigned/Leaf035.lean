import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced068
import Levine.RankFiveSigned.Priced069
import Levine.RankFiveSigned.Priced070
import Levine.RankFiveSigned.Terminals04
import Levine.RankFiveSigned.Terminals05

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [20545, 10245, 26210, 6558, 40, 1936] diagram659 [] 0x543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [20545, 10245, 7706, 25062, 56, 640, 1280] diagram29 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [20545, 10245, 7706, 25062, 40, 16, 1920] diagram30 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [20545, 10245, 7706, 25062, 40, 1936] diagram660 [] 0x543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [20545, 10245, 6626, 26142, 56, 640, 1280] diagram658 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [20545, 10245, 6626, 26142, 40, 16, 1920] diagram28 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [20545, 10245, 6626, 26142, 40, 1936] diagram659 [0, 2, 1, 3, 1, 0, 2] 0x543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [20545, 10245, 24986, 7782, 56, 640, 1280] diagram29 [] 0x6543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [20545, 10245, 24986, 7782, 40, 16, 1920] diagram30 [] 0x6543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [20545, 10245, 24986, 7782, 40, 1936] diagram660 [0, 2, 1, 3, 1, 0, 2] 0x543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [20545, 10245, 25394, 7374, 680, 16, 1280] diagram31 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [20545, 10245, 6986, 25782, 680, 16, 1280] diagram661 [] 0x6543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [20545, 10245, 7346, 25422, 680, 16, 1280] diagram31 [] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [20545, 10245, 25802, 6966, 680, 16, 1280] diagram661 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [20545, 10241, 26214, 6558, 680, 16, 1280] diagram662 [] 0x6543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [20545, 10241, 26214, 6558, 40, 16, 640, 1280] diagram663 [] 0x76543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [20545, 10241, 26214, 6558, 40, 1296, 640] diagram664 [] 0x6543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [20545, 10241, 26214, 6558, 1320, 16, 640] diagram665 [] 0x6543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [20545, 10241, 26214, 6554, 4, 40, 16, 1920] diagram666 [] 0x76543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [20545, 10241, 26214, 6554, 20, 40, 1920] diagram667 [] 0x6543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [20545, 10241, 26214, 6554, 44, 16, 1920] diagram668 [] 0x6543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [20545, 10241, 7710, 25062, 680, 16, 1280] diagram32 [] 0x6543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [20545, 10241, 7710, 25062, 40, 16, 640, 1280] diagram669 [] 0x76543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [20545, 10241, 7710, 25062, 40, 1296, 640] diagram670 [] 0x6543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [20545, 10241, 7710, 25062, 1320, 16, 640] diagram671 [] 0x6543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [20545, 10241, 7710, 25058, 4, 40, 16, 1920] diagram672 [] 0x76543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [20545, 10241, 7710, 25058, 20, 40, 1920] diagram673 [] 0x6543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [20545, 10241, 7710, 25058, 44, 16, 1920] diagram674 [] 0x6543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [20545, 10241, 6630, 26142, 680, 16, 1280] diagram662 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [20545, 10241, 6630, 26142, 40, 16, 640, 1280] diagram663 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [20545, 10241, 6630, 26142, 40, 1296, 640] diagram664 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [20545, 10241, 6630, 26142, 1320, 16, 640] diagram665 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

def leaves35 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
