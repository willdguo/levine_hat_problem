import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced058
import Levine.RankFiveSigned.Priced059
import Levine.RankFiveSigned.Priced060
import Levine.RankFiveSigned.Priced061
import Levine.RankFiveSigned.Priced062

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [13923, 2065, 24990, 684, 64, 1280, 22528] diagram577 [] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [13923, 2065, 24974, 1300, 680, 64, 22528] diagram578 [] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [13923, 2065, 25038, 4, 680, 1296, 22528] diagram579 [] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [13923, 2053, 24986, 4, 680, 16, 64, 1280, 22528] diagram580 [] 0x876543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [13923, 2053, 24986, 20, 680, 64, 1280, 22528] diagram581 [] 0x76543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [13923, 2053, 24986, 68, 680, 16, 1280, 22528] diagram582 [] 0x76543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [13923, 2053, 24986, 1284, 680, 16, 64, 22528] diagram583 [] 0x76543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [13923, 2049, 24990, 4, 744, 16, 1280, 22528] diagram584 [] 0x76543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [13923, 2049, 24990, 4, 696, 64, 1280, 22528] diagram585 [] 0x76543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [13923, 2049, 24990, 4, 680, 16, 64, 1280, 22528] diagram586 [] 0x876543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [13923, 2049, 24990, 4, 680, 16, 22592, 1280] diagram587 [] 0x76543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [13923, 2049, 24990, 4, 680, 22544, 64, 1280] diagram588 [] 0x76543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [13923, 2049, 24990, 20, 744, 1280, 22528] diagram589 [] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [13923, 2049, 24990, 20, 680, 64, 1280, 22528] diagram590 [] 0x76543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [13923, 2049, 24990, 68, 696, 1280, 22528] diagram591 [] 0x6543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [13923, 2049, 24990, 68, 680, 16, 1280, 22528] diagram592 [] 0x76543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [13923, 2049, 24990, 1284, 744, 16, 22528] diagram593 [] 0x6543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [13923, 2049, 24990, 1284, 696, 64, 22528] diagram594 [] 0x6543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [13923, 2049, 24990, 1284, 680, 16, 64, 22528] diagram595 [] 0x76543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [13923, 2049, 24990, 684, 16, 64, 1280, 22528] diagram596 [] 0x76543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [13923, 2049, 24986, 4, 22532, 680, 16, 64, 1280] diagram597 [] 0x876543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [13923, 2049, 24986, 20, 22596, 680, 1280] diagram598 [] 0x6543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [13923, 2049, 24986, 68, 22548, 680, 1280] diagram599 [] 0x6543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [13923, 2049, 24974, 20, 680, 80, 1280, 22528] diagram600 [] 0x76543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [13923, 2049, 25054, 4, 680, 16, 1280, 22528] diagram601 [] 0x76543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [13923, 2049, 25054, 20, 680, 1280, 22528] diagram602 [] 0x6543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [13923, 2049, 25054, 1284, 680, 16, 22528] diagram603 [] 0x6543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [13923, 2049, 25038, 4, 680, 16, 1296, 22528] diagram604 [] 0x76543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [13923, 2049, 25038, 4, 680, 1296, 22544] diagram605 [] 0x6543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [13923, 2049, 25038, 20, 680, 1296, 22528] diagram606 [] 0x6543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [13923, 2049, 25038, 1300, 680, 16, 22528] diagram607 [] 0x6543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [19995, 20481, 6630, 4, 8296, 16, 8832, 1280] diagram608 [] 0x76543210 (by kernel_check_true)

def leaves30 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
