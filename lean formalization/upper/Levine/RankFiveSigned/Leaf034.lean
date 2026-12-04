import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced067
import Levine.RankFiveSigned.Priced068
import Levine.RankFiveSigned.Terminals03
import Levine.RankFiveSigned.Terminals04

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [20549, 10241, 6630, 26138, 56, 640, 1280] diagram20 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [20549, 10241, 6630, 26138, 40, 16, 1920] diagram21 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [20549, 10241, 6630, 26138, 40, 16, 640, 1280] diagram648 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [20549, 10241, 24990, 7778, 56, 640, 1280] diagram22 [] 0x6543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [20549, 10241, 24990, 7778, 40, 16, 1920] diagram23 [] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [20549, 10241, 24990, 7778, 40, 16, 640, 1280] diagram24 [] 0x76543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [20549, 10241, 26210, 6558, 40, 16, 1920] diagram649 [] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [20549, 10241, 7706, 25062, 40, 16, 1920] diagram650 [] 0x6543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [20549, 10241, 7706, 24998, 40, 80, 1920] diagram651 [] 0x6543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [20549, 10241, 6626, 26142, 40, 16, 1920] diagram649 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [20549, 10241, 24986, 7782, 40, 16, 1920] diagram650 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [20549, 10241, 24986, 7718, 40, 80, 1920] diagram651 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [20549, 10241, 26150, 6554, 40, 80, 1920] diagram652 [] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [20549, 10241, 6566, 26138, 40, 80, 1920] diagram652 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [10301, 20485, 26210, 6602, 16, 1920] diagram25 [] 0x543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [10301, 20485, 26210, 6602, 16, 640, 1280] diagram653 [] 0x6543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [10301, 20485, 6626, 26186, 16, 1920] diagram25 [0, 2, 1, 3, 1, 0, 2] 0x543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [10301, 20485, 6626, 26186, 16, 640, 1280] diagram653 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [20545, 10245, 26214, 6554, 56, 640, 1280] diagram654 [] 0x6543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [20545, 10245, 26214, 6554, 40, 16, 1920] diagram27 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [20545, 10245, 26214, 6554, 40, 16, 640, 1280] diagram655 [] 0x76543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [20545, 10245, 7710, 25058, 56, 640, 1280] diagram656 [] 0x6543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [20545, 10245, 7710, 25058, 40, 16, 1920] diagram26 [] 0x6543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [20545, 10245, 7710, 25058, 40, 16, 640, 1280] diagram657 [] 0x76543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [20545, 10245, 6630, 26138, 56, 640, 1280] diagram654 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [20545, 10245, 6630, 26138, 40, 16, 1920] diagram27 [] 0x6543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [20545, 10245, 6630, 26138, 40, 16, 640, 1280] diagram655 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [20545, 10245, 24990, 7778, 56, 640, 1280] diagram656 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [20545, 10245, 24990, 7778, 40, 16, 1920] diagram26 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [20545, 10245, 24990, 7778, 40, 16, 640, 1280] diagram657 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [20545, 10245, 26210, 6558, 56, 640, 1280] diagram658 [] 0x6543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [20545, 10245, 26210, 6558, 40, 16, 1920] diagram28 [] 0x6543210 (by kernel_check_true)

def leaves34 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
