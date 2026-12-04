import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced048
import Levine.RankFiveSigned.Priced049
import Levine.RankFiveSigned.Priced050
import Levine.RankFiveSigned.Priced051
import Levine.RankFiveSigned.Priced052

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [20043, 20481, 6630, 4, 8248, 1296, 8832] diagram493 [] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [20549, 19995, 6626, 1284, 8232, 16, 8832] diagram494 [] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [20549, 18915, 7706, 1284, 8232, 16, 8832] diagram495 [] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [20549, 2053, 26210, 14746, 680, 16, 1280] diagram496 [] 0x6543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [20549, 2053, 24986, 15970, 680, 16, 1280] diagram497 [] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [20549, 2053, 25394, 15562, 680, 16, 1280] diagram498 [] 0x6543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [20549, 2053, 25802, 15154, 680, 16, 1280] diagram499 [] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [13859, 2129, 24990, 68, 680, 1280, 22528] diagram500 [] 0x6543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [13859, 2129, 24974, 4, 680, 1360, 22528] diagram501 [] 0x6543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [13859, 2129, 24974, 1364, 680, 22528] diagram502 [] 0x543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [13859, 2129, 24974, 684, 1360, 22528] diagram503 [] 0x543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [13859, 2113, 24990, 4, 680, 16, 1344, 22528] diagram504 [] 0x76543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [13859, 2113, 24990, 1348, 680, 16, 22528] diagram505 [] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [13859, 2113, 24990, 684, 16, 1344, 22528] diagram506 [] 0x6543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [13859, 2113, 24974, 4, 680, 16, 1360, 22528] diagram507 [] 0x76543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [13859, 2113, 24974, 20, 680, 1360, 22528] diagram508 [] 0x6543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [13859, 2113, 24974, 1364, 680, 16, 22528] diagram509 [] 0x6543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [13859, 2065, 24974, 4, 680, 1360, 64, 22528] diagram510 [] 0x76543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [13859, 2065, 24974, 68, 680, 1360, 22528] diagram511 [] 0x6543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [13859, 2065, 24974, 1364, 680, 64, 22528] diagram512 [] 0x6543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [13859, 2049, 24990, 4, 680, 80, 22592, 1280] diagram513 [] 0x76543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [13859, 2049, 24990, 20, 680, 1344, 22592] diagram514 [] 0x6543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [13859, 2049, 24990, 68, 680, 16, 1344, 22528] diagram515 [] 0x76543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [13859, 2049, 24990, 68, 680, 80, 1280, 22528] diagram516 [] 0x76543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [13859, 2049, 24990, 684, 80, 22592, 1280] diagram517 [] 0x6543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [13859, 2049, 24974, 4, 680, 16, 1360, 64, 22528] diagram518 [] 0x876543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [13859, 2049, 24974, 4, 680, 80, 1360, 22528] diagram519 [] 0x76543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [13859, 2049, 24974, 4, 680, 1360, 22608] diagram520 [] 0x6543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [13859, 2049, 24974, 84, 680, 1360, 22528] diagram521 [] 0x6543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [13859, 2049, 24974, 1364, 680, 80, 22528] diagram522 [] 0x6543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [13859, 2049, 24974, 1364, 680, 22608] diagram523 [] 0x543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [13859, 2049, 24974, 684, 80, 1360, 22528] diagram524 [] 0x6543210 (by kernel_check_true)

def leaves27 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
