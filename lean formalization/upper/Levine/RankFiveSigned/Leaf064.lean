import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced089

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26210, 6585, 65, 2570, 4, 20, 8320, 16640, 5120] diagram821 [3, 0, 1, 0, 2, 1, 3, 1, 2, 3] 0x786542310 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [26210, 6585, 65, 2570, 4, 8340, 16640, 5120] diagram822 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x27546310 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [26210, 6585, 65, 2570, 20, 16644, 8320, 5120] diagram820 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x27645310 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [26210, 6585, 65, 30, 4, 10880, 16640, 5120] diagram822 [2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3] 0x72346510 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [26210, 6585, 65, 30, 4, 8320, 16640, 2560, 5120] diagram823 [2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3] 0x576842310 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [26210, 6585, 65, 30, 4, 8320, 21760, 2560] diagram822 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3] 0x72345610 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [26210, 6585, 65, 14, 20, 8320, 16640, 2560, 5120] diagram824 [2, 1, 3, 1, 2, 3, 0, 1, 0, 3] 0x758642310 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 4, 20, 24960, 2560, 5120] diagram821 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 3] 0x732548610 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 4, 20, 10880, 16640, 5120] diagram821 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 1, 3] 0x723548610 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 4, 20, 8320, 16640, 2560, 5120] diagram825 [] 0x9876543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 4, 20, 8320, 16640, 7680] diagram821 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3] 0x732546810 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 4, 20, 8320, 21760, 2560] diagram821 [2, 3, 1, 0, 2, 3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3] 0x623548710 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 4, 2580, 8320, 16640, 5120] diagram823 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x286347510 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 4, 5140, 8320, 16640, 2560] diagram823 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x287346510 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 4, 16660, 8320, 2560, 5120] diagram823 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x268347510 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 4, 8340, 16640, 2560, 5120] diagram823 [3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3] 0x376248510 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 20, 2564, 24960, 5120] diagram820 [3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3] 0x73245610 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 20, 2564, 8320, 16640, 5120] diagram824 [3, 1, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x368247510 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 20, 2564, 8320, 21760] diagram820 [2, 3, 1, 0, 2, 3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3] 0x62345710 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 20, 5124, 24960, 2560] diagram820 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 3] 0x73245610 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 20, 5124, 10880, 16640] diagram820 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 1, 3] 0x72345610 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 20, 5124, 8320, 16640, 2560] diagram824 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3] 0x823746510 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 20, 16644, 10880, 5120] diagram820 [2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3] 0x72345610 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 20, 16644, 8320, 2560, 5120] diagram824 [2, 3, 1, 0, 2, 3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3] 0x623847510 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 20, 16644, 8320, 7680] diagram820 [2, 3, 1, 2, 3, 0, 1, 3, 0, 1, 2, 3, 0, 1, 2, 3] 0x63245710 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 20, 8324, 16640, 2560, 5120] diagram824 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 1, 3] 0x623748510 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 20, 8324, 16640, 7680] diagram820 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3] 0x63245710 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [26210, 6585, 65, 10, 20, 8324, 21760, 2560] diagram820 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3] 0x72345610 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [26210, 6585, 65, 8330, 4, 20, 16640, 2560, 5120] diagram821 [3, 0, 1, 0, 3] 0x867542310 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [26210, 6585, 65, 8330, 4, 2580, 16640, 5120] diagram822 [3, 0, 1, 0, 3] 0x76542310 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [26210, 6585, 65, 8330, 20, 5124, 16640, 2560] diagram820 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 1, 3] 0x26745310 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [26210, 6585, 65, 16650, 4, 20, 8320, 2560, 5120] diagram821 [2, 1, 3, 1, 2, 3, 0, 1, 0, 3] 0x768542310 (by kernel_check_true)

def leaves64 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
