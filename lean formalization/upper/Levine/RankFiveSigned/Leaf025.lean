import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced040
import Levine.RankFiveSigned.Priced041
import Levine.RankFiveSigned.Priced042
import Levine.RankFiveSigned.Priced043
import Levine.RankFiveSigned.Priced044
import Levine.RankFiveSigned.Terminals02

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [19275, 20481, 7350, 4, 8232, 16, 64, 8832, 1280] diagram13 [] 0x876543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [19275, 20481, 7350, 4, 8232, 16, 8896, 1280] diagram431 [] 0x76543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [19275, 20481, 7350, 4, 8232, 8848, 64, 1280] diagram432 [] 0x76543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [19275, 20481, 7350, 20, 8296, 8832, 1280] diagram433 [] 0x6543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [19275, 20481, 7350, 20, 8232, 64, 8832, 1280] diagram14 [] 0x76543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [19275, 20481, 7350, 20, 8232, 8896, 1280] diagram434 [] 0x6543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [19275, 20481, 7350, 68, 8248, 8832, 1280] diagram435 [] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [19275, 20481, 7350, 68, 8232, 16, 8832, 1280] diagram436 [] 0x76543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [19275, 20481, 7350, 68, 8232, 8848, 1280] diagram437 [] 0x6543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [19275, 20481, 7350, 1284, 8296, 16, 8832] diagram438 [] 0x6543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [19275, 20481, 7350, 1284, 8248, 64, 8832] diagram439 [] 0x6543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [19275, 20481, 7350, 1284, 8232, 16, 64, 8832] diagram440 [] 0x76543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [19275, 20481, 7350, 1284, 8232, 16, 8896] diagram441 [] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [19275, 20481, 7350, 1284, 8232, 8848, 64] diagram442 [] 0x6543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [19275, 20481, 7350, 8236, 16, 64, 8832, 1280] diagram443 [] 0x76543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [19275, 20481, 7350, 8836, 8232, 16, 64, 1280] diagram444 [] 0x76543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [13111, 2053, 25802, 744, 16, 1280, 22528] diagram445 [] 0x6543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [13111, 2053, 25802, 696, 64, 1280, 22528] diagram446 [] 0x6543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [13111, 2053, 25802, 680, 16, 64, 1280, 22528] diagram447 [] 0x76543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [13111, 2049, 25806, 680, 16, 64, 1280, 22528] diagram448 [] 0x76543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [19279, 20481, 7350, 8232, 16, 64, 8832, 1280] diagram449 [] 0x76543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [13091, 2129, 25758, 1348, 680, 22528] diagram450 [] 0x543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [13091, 2129, 25742, 4, 680, 1360, 22528] diagram451 [] 0x6543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [13091, 2129, 25742, 1364, 680, 22528] diagram452 [] 0x543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [13091, 2129, 25742, 684, 1360, 22528] diagram453 [] 0x543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [13091, 2113, 25742, 4, 680, 16, 1360, 22528] diagram454 [] 0x76543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [13091, 2113, 25742, 20, 680, 1360, 22528] diagram455 [] 0x6543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [13091, 2113, 25742, 1364, 680, 16, 22528] diagram456 [] 0x6543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [13091, 2065, 25742, 4, 680, 1360, 64, 22528] diagram457 [] 0x76543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [13091, 2065, 25742, 68, 680, 1360, 22528] diagram458 [] 0x6543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [13091, 2065, 25742, 1364, 680, 64, 22528] diagram459 [] 0x6543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [13091, 2065, 25806, 1300, 680, 64, 22528] diagram460 [] 0x6543210 (by kernel_check_true)

def leaves25 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
