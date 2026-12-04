import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced073
import Levine.RankFiveSigned.Priced074
import Levine.RankFiveSigned.Terminals07
import Levine.RankFiveSigned.Terminals08

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [20485, 10241, 6566, 26138, 120, 704, 1280] diagram700 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [20485, 10241, 6566, 26138, 40, 80, 64, 1920] diagram701 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [20485, 10241, 6566, 26122, 40, 1360, 720] diagram46 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [20485, 10241, 25054, 7778, 40, 16, 640, 1280] diagram698 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [20485, 10241, 26146, 6558, 120, 1344, 640] diagram702 [0, 1, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [20485, 10241, 6562, 26142, 120, 1344, 640] diagram702 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [20485, 10241, 25398, 7370, 40, 16, 64, 640, 1280] diagram47 [] 0x876543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [20485, 10241, 25398, 7370, 40, 16, 704, 1280] diagram48 [] 0x76543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [20485, 10241, 25398, 7370, 40, 656, 64, 1280] diagram49 [] 0x76543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [20485, 10241, 25398, 7370, 1320, 16, 64, 640] diagram50 [0, 1, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [20485, 10241, 6990, 25778, 40, 16, 64, 640, 1280] diagram47 [0, 1, 3, 1, 0] 0x875643210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [20485, 10241, 6990, 25778, 40, 16, 704, 1280] diagram49 [0, 1, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [20485, 10241, 6990, 25778, 40, 656, 64, 1280] diagram48 [0, 1, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [20485, 10241, 6990, 25778, 1320, 16, 64, 640] diagram50 [] 0x76543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [20485, 10241, 7350, 25418, 40, 16, 64, 640, 1280] diagram47 [0, 2, 1, 3, 1, 0, 2] 0x876543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [20485, 10241, 7350, 25418, 40, 16, 704, 1280] diagram48 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [20485, 10241, 7350, 25418, 40, 656, 64, 1280] diagram49 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [20485, 10241, 7350, 25418, 1320, 16, 64, 640] diagram50 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [20485, 10241, 25806, 6962, 40, 16, 64, 640, 1280] diagram47 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x875643210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [20485, 10241, 25806, 6962, 40, 16, 704, 1280] diagram49 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [20485, 10241, 25806, 6962, 40, 656, 64, 1280] diagram48 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [20485, 10241, 25806, 6962, 1320, 16, 64, 640] diagram50 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [20481, 10241, 26214, 6558, 680, 16, 64, 1280] diagram53 [0, 1, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [20481, 10241, 26214, 6558, 40, 16, 64, 640, 1280] diagram703 [] 0x876543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [20481, 10241, 26214, 6558, 40, 16, 1344, 640] diagram51 [] 0x76543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [20481, 10241, 26214, 6558, 40, 16, 704, 1280] diagram51 [2, 1, 3, 1, 2] 0x76543201 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [20481, 10241, 26214, 6558, 40, 1296, 64, 640] diagram52 [] 0x76543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [20481, 10241, 26214, 6558, 40, 656, 64, 1280] diagram52 [2, 1, 3, 1, 2] 0x76543201 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [20481, 10241, 26214, 6558, 1320, 16, 64, 640] diagram53 [0, 1, 3, 1, 0, 2, 1, 3, 1, 2] 0x75643201 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [20481, 10241, 26214, 6554, 4, 40, 16, 64, 1920] diagram704 [] 0x876543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [20481, 10241, 26214, 6554, 20, 40, 64, 1920] diagram705 [] 0x76543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [20481, 10241, 26214, 6554, 68, 40, 16, 1920] diagram706 [] 0x76543210 (by kernel_check_true)

def leaves42 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
