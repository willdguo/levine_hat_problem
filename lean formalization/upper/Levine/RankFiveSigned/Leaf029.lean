import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced055
import Levine.RankFiveSigned.Priced056
import Levine.RankFiveSigned.Priced057
import Levine.RankFiveSigned.Priced058

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [20485, 2053, 26210, 14810, 680, 16, 1280] diagram557 [] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [20485, 2053, 24986, 15970, 744, 16, 1280] diagram555 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [20485, 2053, 24986, 15970, 696, 64, 1280] diagram554 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [20485, 2053, 24986, 15970, 680, 16, 64, 1280] diagram556 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [20485, 2053, 24986, 15986, 680, 64, 1280] diagram557 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [20485, 2053, 26226, 14746, 680, 64, 1280] diagram558 [] 0x6543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [20485, 2053, 25050, 15970, 680, 16, 1280] diagram558 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [20485, 2053, 25458, 15562, 680, 16, 1280] diagram559 [] 0x6543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [20485, 2053, 25818, 15154, 680, 64, 1280] diagram559 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [20485, 2053, 25394, 15578, 680, 64, 1280] diagram560 [] 0x6543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [20485, 2053, 25394, 15562, 744, 16, 1280] diagram561 [] 0x6543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [20485, 2053, 25394, 15562, 696, 64, 1280] diagram562 [] 0x6543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [20485, 2053, 25394, 15562, 680, 16, 64, 1280] diagram563 [] 0x76543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [20485, 2053, 25802, 15218, 680, 16, 1280] diagram560 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [20485, 2053, 25802, 15154, 744, 16, 1280] diagram562 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [20485, 2053, 25802, 15154, 696, 64, 1280] diagram561 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [20485, 2053, 25802, 15154, 680, 16, 64, 1280] diagram563 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [20485, 2049, 26210, 14746, 4, 680, 16, 64, 1280] diagram564 [] 0x876543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [20485, 2049, 24986, 15970, 4, 680, 16, 64, 1280] diagram564 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x867543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [20485, 2049, 25394, 15562, 4, 680, 16, 64, 1280] diagram565 [] 0x876543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [20485, 2049, 25802, 15154, 4, 680, 16, 64, 1280] diagram565 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x867543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [13923, 3329, 24990, 4, 680, 16, 64, 22528] diagram566 [] 0x76543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [13923, 2129, 24974, 4, 680, 22544, 1280] diagram567 [] 0x6543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [13923, 2117, 24986, 20, 680, 1280, 22528] diagram568 [] 0x6543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [13923, 2117, 24986, 1284, 680, 16, 22528] diagram569 [] 0x6543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [13923, 2113, 24990, 4, 696, 1280, 22528] diagram570 [] 0x6543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [13923, 2113, 24990, 4, 680, 16, 1280, 22528] diagram571 [] 0x76543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [13923, 2113, 24990, 684, 16, 1280, 22528] diagram572 [] 0x6543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [13923, 2069, 24986, 68, 680, 1280, 22528] diagram573 [] 0x6543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [13923, 2069, 24986, 1284, 680, 64, 22528] diagram574 [] 0x6543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [13923, 2065, 24990, 4, 744, 1280, 22528] diagram575 [] 0x6543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [13923, 2065, 24990, 4, 680, 64, 1280, 22528] diagram576 [] 0x76543210 (by kernel_check_true)

def leaves29 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
