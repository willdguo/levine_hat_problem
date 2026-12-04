import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced072
import Levine.RankFiveSigned.Priced073
import Levine.RankFiveSigned.Priced074
import Levine.RankFiveSigned.Terminals07

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [20485, 10241, 6626, 26142, 1320, 16, 64, 640] diagram696 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [20485, 10241, 6626, 26126, 120, 1296, 640] diagram697 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [20485, 10241, 24986, 7782, 1960, 16, 64] diagram687 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x5643210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [20485, 10241, 24986, 7782, 104, 16, 640, 1280] diagram690 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [20485, 10241, 24986, 7782, 104, 656, 1280] diagram691 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [20485, 10241, 24986, 7782, 56, 64, 640, 1280] diagram688 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [20485, 10241, 24986, 7782, 56, 704, 1280] diagram689 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [20485, 10241, 24986, 7782, 40, 16, 64, 1920] diagram45 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [20485, 10241, 24986, 7782, 40, 16, 1984] diagram693 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x5643210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [20485, 10241, 24986, 7782, 40, 1936, 64] diagram692 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x5643210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [20485, 10241, 24986, 7782, 1384, 16, 640] diagram695 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [20485, 10241, 24986, 7782, 1336, 64, 640] diagram694 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [20485, 10241, 24986, 7782, 1320, 16, 64, 640] diagram696 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [20485, 10241, 24986, 7718, 120, 1344, 640] diagram697 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [20485, 10241, 26230, 6554, 40, 64, 640, 1280] diagram698 [] 0x76543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [20485, 10241, 7694, 25058, 120, 16, 640, 1280] diagram699 [] 0x76543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [20485, 10241, 7694, 25058, 120, 656, 1280] diagram700 [] 0x6543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [20485, 10241, 7694, 25058, 40, 16, 80, 1920] diagram701 [] 0x76543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [20485, 10241, 7694, 24994, 40, 1360, 720] diagram46 [] 0x6543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [20485, 10241, 6646, 26138, 40, 64, 640, 1280] diagram698 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [20485, 10241, 24974, 7778, 120, 16, 640, 1280] diagram699 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [20485, 10241, 24974, 7778, 120, 656, 1280] diagram700 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [20485, 10241, 24974, 7778, 40, 16, 80, 1920] diagram701 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [20485, 10241, 24974, 7714, 40, 1360, 720] diagram46 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [20485, 10241, 7690, 25062, 120, 1296, 640] diagram702 [] 0x6543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [20485, 10241, 24970, 7782, 120, 1296, 640] diagram702 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [20485, 10241, 26150, 6554, 120, 64, 640, 1280] diagram699 [0, 1, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [20485, 10241, 26150, 6554, 120, 704, 1280] diagram700 [0, 1, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [20485, 10241, 26150, 6554, 40, 80, 64, 1920] diagram701 [0, 1, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [20485, 10241, 26150, 6538, 40, 1360, 720] diagram46 [0, 1, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [20485, 10241, 7774, 25058, 40, 16, 640, 1280] diagram698 [0, 1, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [20485, 10241, 6566, 26138, 120, 64, 640, 1280] diagram699 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x76543210 (by kernel_check_true)

def leaves41 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
