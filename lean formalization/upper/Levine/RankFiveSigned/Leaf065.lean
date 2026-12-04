import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced089
import Levine.RankFiveSigned.Priced090
import Levine.RankFiveSigned.Priced091

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26210, 6585, 65, 16650, 4, 5140, 8320, 2560] diagram822 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x26547310 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [26210, 6585, 65, 16650, 20, 2564, 8320, 5120] diagram820 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x26745310 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [26210, 6585, 2625, 14, 20, 8320, 16640, 5120] diagram820 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x65743210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [26210, 6585, 2625, 10, 4, 20, 8320, 16640, 5120] diagram821 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x768543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [26210, 6585, 2625, 10, 4, 5140, 8320, 16640] diagram822 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x76543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [26210, 6585, 2625, 10, 20, 16644, 8320, 5120] diagram820 [3, 1, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x36745210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [13111, 19688, 81, 14, 8320, 16640, 2560, 5120] diagram826 [] 0x76543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [13111, 19688, 69, 26, 8320, 16640, 2560, 5120] diagram826 [1, 3, 0, 1, 0, 3, 1] 0x75642310 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [13111, 19688, 65, 10, 20, 8320, 16640, 2560, 5120] diagram827 [] 0x876543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [13111, 19688, 65, 10, 2564, 16656, 8320, 5120] diagram826 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x26734510 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [13111, 19688, 65, 10, 5124, 8336, 16640, 2560] diagram826 [3, 1, 0, 2, 3, 0, 1, 2, 3, 0, 1, 3, 0, 1, 3, 1] 0x26734510 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [13111, 19688, 65, 10, 16644, 2576, 8320, 5120] diagram826 [0, 3, 0, 1, 3, 0, 1, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x36724510 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [13111, 19688, 65, 10, 8324, 5136, 16640, 2560] diagram826 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x27634510 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [26226, 6573, 65, 10, 4, 16, 8320, 16640, 2560, 5120] diagram828 [] 0x9876543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [27750, 5033, 65, 10, 16660, 16, 8320, 2560, 5120] diagram829 [] 0x876543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [27750, 5049, 8385, 10, 4, 16656, 2560, 5120] diagram830 [] 0x76543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [27750, 5049, 5185, 10, 4, 16, 8320, 16640, 2560] diagram831 [] 0x876543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [27750, 5049, 5185, 10, 2564, 16, 8320, 16640] diagram832 [] 0x76543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [27750, 5049, 81, 10, 4, 8320, 16640, 2560, 5120] diagram833 [] 0x876543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [27750, 5049, 69, 10, 16, 8320, 16640, 2560, 5120] diagram834 [] 0x876543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [27750, 5049, 65, 5130, 4, 16656, 8320, 2560] diagram830 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x27546310 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [27750, 5049, 65, 26, 4, 8320, 16640, 2560, 5120] diagram833 [2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3] 0x576842310 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [27750, 5049, 65, 14, 16, 8320, 16640, 2560, 5120] diagram834 [2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3] 0x576842310 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [27750, 5049, 65, 10, 4, 16, 8320, 16640, 2560, 5120] diagram835 [] 0x9876543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [27750, 5049, 65, 10, 4, 5136, 8320, 16640, 2560] diagram833 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x287346510 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [27750, 5049, 65, 10, 4, 16656, 8320, 2560, 5120] diagram836 [] 0x876543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [27750, 5049, 65, 10, 4, 8336, 16640, 2560, 5120] diagram833 [3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3] 0x376248510 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [27750, 5049, 65, 10, 2564, 16656, 8320, 5120] diagram837 [] 0x76543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [27750, 5049, 65, 10, 5124, 16, 8320, 16640, 2560] diagram834 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x287356410 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [27750, 5049, 65, 10, 16644, 16, 8320, 2560, 5120] diagram838 [] 0x876543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [27750, 5049, 65, 10, 16644, 2576, 8320, 5120] diagram839 [] 0x76543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [27750, 5049, 65, 10, 8324, 16, 16640, 2560, 5120] diagram834 [3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3] 0x376258410 (by kernel_check_true)

def leaves65 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
