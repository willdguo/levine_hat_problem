import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced066
import Levine.RankFiveSigned.Priced067
import Levine.RankFiveSigned.Terminals03
import Levine.RankFiveSigned.Terminals04

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [10285, 20481, 26210, 6558, 16, 64, 1920] diagram642 [] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [10285, 20481, 7706, 25062, 16, 64, 1920] diagram642 [0, 1, 3, 1, 0] 0x6453210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [10285, 20481, 6626, 26142, 16, 64, 1920] diagram642 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [10285, 20481, 24986, 7782, 16, 64, 1920] diagram642 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6453210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [20561, 10309, 7706, 24998, 40, 1920] diagram643 [] 0x543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [20561, 10309, 24986, 7718, 40, 1920] diagram643 [0, 2, 1, 3, 1, 0, 2] 0x543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [10281, 20485, 26214, 6554, 16, 64, 1920] diagram644 [] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [10281, 20485, 7710, 25058, 16, 64, 1920] diagram644 [0, 1, 3, 1, 0] 0x6453210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [10281, 20485, 6630, 26138, 16, 64, 1920] diagram644 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [10281, 20485, 24990, 7778, 16, 64, 1920] diagram644 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6453210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [10281, 20485, 26210, 6558, 16, 64, 1920] diagram645 [] 0x6543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [10281, 20485, 7706, 25062, 16, 64, 1920] diagram645 [0, 1, 3, 1, 0] 0x6453210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [10281, 20485, 6626, 26142, 16, 64, 1920] diagram645 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [10281, 20485, 24986, 7782, 16, 64, 1920] diagram645 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6453210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [10281, 20481, 26214, 6554, 20, 64, 1920] diagram646 [] 0x6543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [10281, 20481, 26214, 6554, 68, 16, 1920] diagram647 [] 0x6543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [10281, 20481, 7710, 25058, 20, 64, 1920] diagram647 [0, 1, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [10281, 20481, 7710, 25058, 68, 16, 1920] diagram646 [0, 1, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [10281, 20481, 6630, 26138, 20, 64, 1920] diagram646 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [10281, 20481, 6630, 26138, 68, 16, 1920] diagram647 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [10281, 20481, 24990, 7778, 20, 64, 1920] diagram647 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [10281, 20481, 24990, 7778, 68, 16, 1920] diagram646 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [20549, 10245, 26210, 6554, 40, 16, 1920] diagram18 [] 0x6543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [20549, 10245, 7706, 25058, 40, 16, 1920] diagram19 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [20549, 10245, 6626, 26138, 40, 16, 1920] diagram18 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [20549, 10245, 24986, 7778, 40, 16, 1920] diagram19 [] 0x6543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [20549, 10241, 26214, 6554, 56, 640, 1280] diagram20 [] 0x6543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [20549, 10241, 26214, 6554, 40, 16, 1920] diagram21 [] 0x6543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [20549, 10241, 26214, 6554, 40, 16, 640, 1280] diagram648 [] 0x76543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [20549, 10241, 7710, 25058, 56, 640, 1280] diagram22 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [20549, 10241, 7710, 25058, 40, 16, 1920] diagram23 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [20549, 10241, 7710, 25058, 40, 16, 640, 1280] diagram24 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

def leaves33 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
