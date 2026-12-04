import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced088
import Levine.RankFiveSigned.Priced089
import Levine.RankFiveSigned.Terminals16

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26214, 6585, 2625, 10, 4, 5136, 8320, 16640] diagram99 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [26214, 6585, 2625, 8330, 4, 16, 21760] diagram817 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [26210, 6589, 81, 14, 8320, 16640, 2560, 5120] diagram818 [] 0x76543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [26210, 6589, 69, 26, 8320, 16640, 2560, 5120] diagram818 [3, 0, 1, 0, 3] 0x75642310 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [26210, 6589, 65, 10, 20, 8320, 16640, 2560, 5120] diagram819 [] 0x876543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [26210, 6589, 65, 10, 2564, 16656, 8320, 5120] diagram818 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x26734510 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [26210, 6589, 65, 10, 5124, 8336, 16640, 2560] diagram818 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 1, 3] 0x26734510 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [26210, 6589, 65, 10, 16644, 2576, 8320, 5120] diagram818 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x27634510 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [26210, 6589, 65, 10, 8324, 5136, 16640, 2560] diagram818 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x27634510 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [26210, 6585, 8385, 14, 20, 16640, 2560, 5120] diagram820 [] 0x76543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [26210, 6585, 8385, 10, 4, 20, 16640, 2560, 5120] diagram821 [] 0x876543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [26210, 6585, 8385, 10, 4, 16660, 2560, 5120] diagram822 [] 0x76543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [26210, 6585, 8385, 10, 20, 5124, 16640, 2560] diagram820 [3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3] 0x37645210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [26210, 6585, 16705, 14, 20, 8320, 2560, 5120] diagram820 [2, 1, 3, 1, 2] 0x67543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [26210, 6585, 16705, 10, 4, 20, 8320, 2560, 5120] diagram821 [2, 1, 3, 1, 2] 0x786543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [26210, 6585, 16705, 10, 4, 8340, 2560, 5120] diagram822 [3, 1, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x37546210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [26210, 6585, 16705, 10, 20, 2564, 8320, 5120] diagram820 [3, 1, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x37645210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [26210, 6585, 5185, 14, 20, 8320, 16640, 2560] diagram820 [1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1] 0x56743210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [26210, 6585, 5185, 10, 4, 20, 8320, 16640, 2560] diagram821 [1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1] 0x678543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [26210, 6585, 5185, 10, 4, 2580, 8320, 16640] diagram822 [3, 1, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x37546210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [26210, 6585, 5185, 10, 20, 8324, 16640, 2560] diagram820 [3, 1, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x36745210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [26210, 6585, 85, 10, 4, 24960, 2560, 5120] diagram822 [3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3] 0x73246510 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [26210, 6585, 85, 10, 4, 8320, 16640, 2560, 5120] diagram823 [] 0x876543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [26210, 6585, 85, 10, 4, 8320, 16640, 7680] diagram822 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3] 0x63245710 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [26210, 6585, 69, 5130, 20, 8320, 16640, 2560] diagram820 [2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3] 0x57642310 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [26210, 6585, 69, 2570, 20, 8320, 16640, 5120] diagram820 [3, 0, 1, 0, 2, 1, 3, 1, 2, 3] 0x67542310 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [26210, 6585, 69, 10, 20, 8320, 16640, 2560, 5120] diagram824 [] 0x876543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [26210, 6585, 69, 8330, 20, 16640, 2560, 5120] diagram820 [3, 0, 1, 0, 3] 0x75642310 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [26210, 6585, 69, 16650, 20, 8320, 2560, 5120] diagram820 [2, 1, 3, 1, 2, 3, 0, 1, 0, 3] 0x65742310 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [26210, 6585, 65, 5130, 4, 20, 8320, 16640, 2560] diagram821 [2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3] 0x687542310 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [26210, 6585, 65, 5130, 4, 16660, 8320, 2560] diagram822 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x27546310 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [26210, 6585, 65, 5130, 20, 8324, 16640, 2560] diagram820 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x27645310 (by kernel_check_true)

def leaves63 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
