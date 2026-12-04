import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced052
import Levine.RankFiveSigned.Priced053
import Levine.RankFiveSigned.Priced054
import Levine.RankFiveSigned.Priced055
import Levine.RankFiveSigned.Priced056

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [13859, 2049, 24974, 684, 1360, 22608] diagram525 [] 0x543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [20059, 20485, 6626, 1284, 8232, 16, 8832] diagram526 [] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [20059, 20481, 6630, 1284, 8232, 16, 8832] diagram527 [] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [18851, 20481, 7694, 84, 8232, 1360, 8832] diagram528 [] 0x6543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [12763, 2065, 26214, 4, 680, 1280, 22528] diagram529 [] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [12763, 2049, 26214, 4, 680, 16, 1280, 22528] diagram530 [] 0x76543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [12763, 2049, 26214, 20, 680, 1280, 22528] diagram531 [] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [12763, 2049, 26214, 1284, 680, 16, 22528] diagram532 [] 0x6543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [20545, 19995, 6630, 4, 8248, 8832, 1280] diagram533 [] 0x6543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [20545, 19995, 6630, 4, 8232, 16, 8832, 1280] diagram534 [] 0x76543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [20545, 18915, 7710, 4, 8248, 8832, 1280] diagram535 [] 0x6543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [20545, 18915, 7710, 4, 8232, 16, 8832, 1280] diagram536 [] 0x76543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [20545, 2065, 26214, 14746, 4, 680, 1280] diagram537 [] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [20545, 2065, 24990, 15970, 4, 680, 1280] diagram538 [] 0x6543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [13863, 2049, 24974, 680, 80, 1360, 22528] diagram539 [] 0x6543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [20485, 19995, 6626, 4, 8232, 16, 64, 8832, 1280] diagram540 [] 0x876543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [20485, 19995, 6626, 20, 8232, 64, 8832, 1280] diagram541 [] 0x76543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [20485, 19995, 6626, 68, 8232, 16, 8832, 1280] diagram542 [] 0x76543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [20485, 19995, 6626, 1284, 8296, 16, 8832] diagram543 [] 0x6543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [20485, 19995, 6626, 1284, 8248, 64, 8832] diagram544 [] 0x6543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [20485, 19995, 6626, 1284, 8232, 16, 64, 8832] diagram545 [] 0x76543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [20485, 19995, 6626, 1284, 8232, 16, 8896] diagram546 [] 0x6543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [20485, 19995, 6626, 1284, 8232, 8848, 64] diagram547 [] 0x6543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [20485, 19995, 6626, 8236, 16, 64, 8832, 1280] diagram548 [] 0x76543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [20485, 19995, 6626, 8836, 8232, 16, 64, 1280] diagram549 [] 0x76543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [20485, 2117, 26210, 14746, 680, 16, 1280] diagram550 [] 0x6543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [20485, 2117, 24986, 15970, 680, 16, 1280] diagram551 [] 0x6543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [20485, 2117, 25394, 15562, 680, 16, 1280] diagram552 [] 0x6543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [20485, 2117, 25802, 15154, 680, 16, 1280] diagram553 [] 0x6543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [20485, 2053, 26210, 14746, 744, 16, 1280] diagram554 [] 0x6543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [20485, 2053, 26210, 14746, 696, 64, 1280] diagram555 [] 0x6543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [20485, 2053, 26210, 14746, 680, 16, 64, 1280] diagram556 [] 0x76543210 (by kernel_check_true)

def leaves28 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
