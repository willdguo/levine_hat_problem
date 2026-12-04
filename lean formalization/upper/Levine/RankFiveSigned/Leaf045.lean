import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced075
import Levine.RankFiveSigned.Terminals09

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [20481, 10241, 26150, 6558, 40, 1360, 704] diagram713 [0, 1, 3, 1, 0, 2, 1, 3, 1, 2] 0x5643201 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [20481, 10241, 26150, 6558, 40, 720, 1344] diagram713 [0, 1, 3, 1, 0] 0x5643210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [20481, 10241, 26150, 6542, 120, 1360, 640] diagram714 [0, 1, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [20481, 10241, 26150, 6542, 120, 720, 1280] diagram714 [0, 1, 3, 1, 0, 2, 1, 3, 1, 2] 0x6543201 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [20481, 10241, 7774, 25062, 40, 16, 640, 1280] diagram712 [0, 1, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [20481, 10241, 6566, 26142, 40, 1360, 704] diagram713 [0, 1, 2, 3, 1, 2, 3, 0, 1, 0, 3, 1, 2] 0x5643201 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [20481, 10241, 6566, 26142, 40, 720, 1344] diagram713 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x5643210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [20481, 10241, 6566, 26126, 120, 1360, 640] diagram714 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [20481, 10241, 6566, 26126, 120, 720, 1280] diagram714 [0, 1, 2, 3, 1, 2, 3, 0, 1, 0, 3, 1, 2] 0x6543201 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [20481, 10241, 25054, 7782, 40, 16, 640, 1280] diagram712 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [20481, 10241, 25398, 7374, 680, 16, 64, 1280] diagram54 [0, 1, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [20481, 10241, 25398, 7374, 40, 1296, 704] diagram56 [0, 1, 3, 1, 0] 0x5643210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [20481, 10241, 25398, 7374, 40, 656, 1344] diagram55 [0, 1, 3, 1, 0] 0x5643210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [20481, 10241, 25398, 7374, 1320, 16, 64, 640] diagram54 [2, 1, 3, 1, 2] 0x76542301 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [20481, 10241, 6990, 25782, 680, 16, 64, 1280] diagram54 [] 0x76543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [20481, 10241, 6990, 25782, 40, 1296, 704] diagram55 [] 0x6543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [20481, 10241, 6990, 25782, 40, 656, 1344] diagram56 [] 0x6543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [20481, 10241, 6990, 25782, 1320, 16, 64, 640] diagram54 [0, 1, 3, 1, 0, 2, 1, 3, 1, 2] 0x75642301 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [20481, 10241, 7350, 25422, 680, 16, 64, 1280] diagram54 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [20481, 10241, 7350, 25422, 40, 1296, 704] diagram56 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x5643210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [20481, 10241, 7350, 25422, 40, 656, 1344] diagram55 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x5643210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [20481, 10241, 7350, 25422, 1320, 16, 64, 640] diagram54 [2, 3, 0, 1, 3, 1, 0, 2, 3] 0x76542301 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [20481, 10241, 25806, 6966, 680, 16, 64, 1280] diagram54 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [20481, 10241, 25806, 6966, 40, 1296, 704] diagram55 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [20481, 10241, 25806, 6966, 40, 656, 1344] diagram56 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [20481, 10241, 25806, 6966, 1320, 16, 64, 640] diagram54 [0, 1, 2, 3, 1, 2, 3, 0, 1, 0, 3, 1, 2] 0x75642301 (by kernel_check_true)

def leaves45 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25]

end Levine.RankFiveSigned
