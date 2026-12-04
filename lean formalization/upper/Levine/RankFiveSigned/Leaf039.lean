import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced072
import Levine.RankFiveSigned.Terminals06
import Levine.RankFiveSigned.Terminals07

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [20485, 10241, 26214, 6554, 40, 16, 64, 1920] diagram43 [] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [20485, 10241, 26214, 6554, 40, 16, 64, 640, 1280] diagram44 [] 0x876543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [20485, 10241, 26214, 6538, 120, 16, 640, 1280] diagram683 [] 0x76543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [20485, 10241, 26214, 6538, 120, 656, 1280] diagram684 [] 0x6543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [20485, 10241, 26214, 6538, 40, 16, 80, 1920] diagram685 [] 0x76543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [20485, 10241, 26214, 6618, 40, 16, 640, 1280] diagram686 [] 0x76543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [20485, 10241, 7710, 25058, 104, 16, 640, 1280] diagram42 [0, 1, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [20485, 10241, 7710, 25058, 56, 64, 640, 1280] diagram41 [0, 1, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [20485, 10241, 7710, 25058, 40, 16, 64, 1920] diagram43 [0, 1, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [20485, 10241, 7710, 25058, 40, 16, 64, 640, 1280] diagram44 [0, 1, 3, 1, 0] 0x875643210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [20485, 10241, 7710, 25074, 40, 64, 640, 1280] diagram686 [0, 1, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [20485, 10241, 7710, 24994, 120, 64, 640, 1280] diagram683 [0, 1, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [20485, 10241, 7710, 24994, 120, 704, 1280] diagram684 [0, 1, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [20485, 10241, 7710, 24994, 40, 80, 64, 1920] diagram685 [0, 1, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [20485, 10241, 6630, 26138, 104, 16, 640, 1280] diagram41 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [20485, 10241, 6630, 26138, 56, 64, 640, 1280] diagram42 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [20485, 10241, 6630, 26138, 40, 16, 64, 1920] diagram43 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [20485, 10241, 6630, 26138, 40, 16, 64, 640, 1280] diagram44 [0, 2, 1, 3, 1, 0, 2] 0x876543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [20485, 10241, 6630, 26122, 120, 16, 640, 1280] diagram683 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [20485, 10241, 6630, 26122, 120, 656, 1280] diagram684 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [20485, 10241, 6630, 26122, 40, 16, 80, 1920] diagram685 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [20485, 10241, 6630, 26202, 40, 16, 640, 1280] diagram686 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [20485, 10241, 24990, 7778, 104, 16, 640, 1280] diagram42 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [20485, 10241, 24990, 7778, 56, 64, 640, 1280] diagram41 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [20485, 10241, 24990, 7778, 40, 16, 64, 1920] diagram43 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [20485, 10241, 24990, 7778, 40, 16, 64, 640, 1280] diagram44 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x875643210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [20485, 10241, 24990, 7794, 40, 64, 640, 1280] diagram686 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [20485, 10241, 24990, 7714, 120, 64, 640, 1280] diagram683 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [20485, 10241, 24990, 7714, 120, 704, 1280] diagram684 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [20485, 10241, 24990, 7714, 40, 80, 64, 1920] diagram685 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [20485, 10241, 26210, 6558, 1960, 16, 64] diagram687 [] 0x6543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [20485, 10241, 26210, 6558, 104, 16, 640, 1280] diagram688 [] 0x76543210 (by kernel_check_true)

def leaves39 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
