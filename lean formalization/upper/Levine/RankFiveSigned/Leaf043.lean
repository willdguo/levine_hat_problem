import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced074
import Levine.RankFiveSigned.Priced075
import Levine.RankFiveSigned.Terminals08

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [20481, 10241, 26214, 6554, 1924, 40, 16, 64] diagram707 [] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [20481, 10241, 26214, 6554, 44, 16, 64, 1920] diagram708 [] 0x76543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [20481, 10241, 26214, 6542, 40, 1296, 720] diagram709 [] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [20481, 10241, 26214, 6542, 40, 1360, 656] diagram709 [2, 1, 3, 1, 2] 0x5643201 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [20481, 10241, 26214, 6622, 40, 16, 640, 1280] diagram710 [] 0x76543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [20481, 10241, 7710, 25062, 680, 16, 64, 1280] diagram53 [] 0x76543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [20481, 10241, 7710, 25062, 40, 16, 64, 640, 1280] diagram703 [0, 1, 3, 1, 0] 0x875643210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [20481, 10241, 7710, 25062, 40, 16, 1344, 640] diagram52 [0, 1, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [20481, 10241, 7710, 25062, 40, 16, 704, 1280] diagram52 [0, 1, 3, 1, 0, 2, 1, 3, 1, 2] 0x75643201 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [20481, 10241, 7710, 25062, 40, 1296, 64, 640] diagram51 [0, 1, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [20481, 10241, 7710, 25062, 40, 656, 64, 1280] diagram51 [0, 1, 3, 1, 0, 2, 1, 3, 1, 2] 0x75643201 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [20481, 10241, 7710, 25062, 1320, 16, 64, 640] diagram53 [2, 1, 3, 1, 2] 0x76543201 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [20481, 10241, 7710, 25058, 4, 40, 16, 64, 1920] diagram704 [0, 1, 3, 1, 0] 0x867543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [20481, 10241, 7710, 25058, 20, 40, 64, 1920] diagram706 [0, 1, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [20481, 10241, 7710, 25058, 68, 40, 16, 1920] diagram705 [0, 1, 3, 1, 0, 2, 1, 3, 1, 2] 0x76543201 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [20481, 10241, 7710, 25058, 1924, 40, 16, 64] diagram707 [0, 1, 3, 1, 0] 0x67543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [20481, 10241, 7710, 25058, 44, 16, 64, 1920] diagram708 [0, 1, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [20481, 10241, 7710, 25078, 40, 64, 640, 1280] diagram710 [0, 1, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [20481, 10241, 7710, 24998, 40, 1360, 704] diagram709 [0, 1, 3, 1, 0, 2, 1, 3, 1, 2] 0x5643201 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [20481, 10241, 7710, 24998, 40, 720, 1344] diagram709 [0, 1, 3, 1, 0] 0x5643210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [20481, 10241, 6630, 26142, 680, 16, 64, 1280] diagram53 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [20481, 10241, 6630, 26142, 40, 16, 64, 640, 1280] diagram703 [0, 2, 1, 3, 1, 0, 2] 0x876543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [20481, 10241, 6630, 26142, 40, 16, 1344, 640] diagram51 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [20481, 10241, 6630, 26142, 40, 16, 704, 1280] diagram51 [2, 3, 0, 1, 3, 1, 0, 2, 3] 0x76543201 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [20481, 10241, 6630, 26142, 40, 1296, 64, 640] diagram52 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [20481, 10241, 6630, 26142, 40, 656, 64, 1280] diagram52 [2, 3, 0, 1, 3, 1, 0, 2, 3] 0x76543201 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [20481, 10241, 6630, 26142, 1320, 16, 64, 640] diagram53 [0, 1, 2, 3, 1, 2, 3, 0, 1, 0, 3, 1, 2] 0x75643201 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [20481, 10241, 6630, 26138, 4, 40, 16, 64, 1920] diagram704 [2, 3, 0, 1, 3, 1, 0, 2, 3] 0x876543201 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [20481, 10241, 6630, 26138, 20, 40, 64, 1920] diagram705 [2, 3, 0, 1, 3, 1, 0, 2, 3] 0x76543201 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [20481, 10241, 6630, 26138, 68, 40, 16, 1920] diagram706 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [20481, 10241, 6630, 26138, 1924, 40, 16, 64] diagram707 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [20481, 10241, 6630, 26138, 44, 16, 64, 1920] diagram708 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

def leaves43 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
