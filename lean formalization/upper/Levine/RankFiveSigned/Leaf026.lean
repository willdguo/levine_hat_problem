import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced044
import Levine.RankFiveSigned.Priced045
import Levine.RankFiveSigned.Priced046
import Levine.RankFiveSigned.Priced047
import Levine.RankFiveSigned.Priced048

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [13091, 2049, 25742, 4, 680, 16, 1360, 64, 22528] diagram461 [] 0x876543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [13091, 2049, 25742, 4, 680, 80, 1360, 22528] diagram462 [] 0x76543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [13091, 2049, 25742, 4, 680, 1360, 22608] diagram463 [] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [13091, 2049, 25742, 84, 680, 1360, 22528] diagram464 [] 0x6543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [13091, 2049, 25742, 1364, 680, 80, 22528] diagram465 [] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [13091, 2049, 25742, 1364, 680, 22608] diagram466 [] 0x543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [13091, 2049, 25742, 684, 80, 1360, 22528] diagram467 [] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [13091, 2049, 25742, 684, 1360, 22608] diagram468 [] 0x543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [13091, 2049, 25806, 20, 680, 80, 1280, 22528] diagram469 [] 0x76543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [19291, 20485, 7346, 1284, 8232, 64, 8832] diagram470 [] 0x6543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [19291, 20481, 7350, 1284, 8232, 64, 8832] diagram471 [] 0x6543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [19619, 20481, 6926, 84, 8232, 1360, 8832] diagram472 [] 0x6543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [13531, 2113, 25398, 4, 680, 1280, 22528] diagram473 [] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [13531, 2049, 25398, 4, 680, 64, 1280, 22528] diagram474 [] 0x76543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [13531, 2049, 25398, 68, 680, 1280, 22528] diagram475 [] 0x6543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [13531, 2049, 25398, 1284, 680, 64, 22528] diagram476 [] 0x6543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [13095, 2049, 25742, 680, 80, 1360, 22528] diagram477 [] 0x6543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [13155, 2065, 25806, 4, 680, 1296, 22528] diagram478 [] 0x6543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [13155, 2049, 25806, 4, 680, 16, 1296, 22528] diagram479 [] 0x76543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [13155, 2049, 25806, 4, 680, 1296, 22544] diagram480 [] 0x6543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [13155, 2049, 25806, 20, 680, 1296, 22528] diagram481 [] 0x6543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [13155, 2049, 25806, 1300, 680, 16, 22528] diagram482 [] 0x6543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [21761, 19995, 6630, 4, 8296, 16, 8832] diagram483 [] 0x6543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [21761, 19995, 6630, 4, 8248, 64, 8832] diagram484 [] 0x6543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [21761, 19995, 6630, 4, 8232, 16, 64, 8832] diagram485 [] 0x76543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [13875, 2129, 24974, 1348, 680, 22528] diagram486 [] 0x543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [13875, 2113, 24990, 4, 680, 1344, 22528] diagram487 [] 0x6543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [13875, 2049, 24990, 4, 680, 64, 1344, 22528] diagram488 [] 0x76543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [13875, 2049, 24990, 4, 680, 1344, 22592] diagram489 [] 0x6543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [13875, 2049, 24990, 68, 680, 1344, 22528] diagram490 [] 0x6543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [13875, 2049, 24990, 1348, 680, 64, 22528] diagram491 [] 0x6543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [20043, 20485, 6626, 1300, 8232, 8848] diagram492 [] 0x543210 (by kernel_check_true)

def leaves26 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
