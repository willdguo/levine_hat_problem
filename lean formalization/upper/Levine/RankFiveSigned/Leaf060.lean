import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced087
import Levine.RankFiveSigned.Priced088

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26214, 6569, 65, 2570, 20, 16656, 8320, 5120] diagram810 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x27645310 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [26214, 6569, 65, 30, 16, 8320, 16640, 2560, 5120] diagram812 [2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3] 0x576842310 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [26214, 6569, 65, 26, 20, 8320, 16640, 2560, 5120] diagram815 [3, 0, 1, 0, 3] 0x867542310 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [26214, 6569, 65, 26, 2564, 16656, 8320, 5120] diagram814 [3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3] 0x72634510 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [26214, 6569, 65, 26, 5124, 8336, 16640, 2560] diagram814 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 3] 0x72634510 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [26214, 6569, 65, 26, 16644, 2576, 8320, 5120] diagram814 [2, 3, 1, 2, 3, 0, 1, 3, 0, 1, 2, 3, 0, 1, 2, 3] 0x62734510 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [26214, 6569, 65, 26, 8324, 5136, 16640, 2560] diagram814 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3] 0x62734510 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 16, 24960, 2560, 5120] diagram811 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 3] 0x732548610 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 16, 10880, 16640, 5120] diagram811 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 1, 3] 0x723548610 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 16, 8320, 16640, 2560, 5120] diagram816 [] 0x9876543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 16, 8320, 16640, 7680] diagram811 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3] 0x732546810 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 16, 8320, 21760, 2560] diagram811 [2, 3, 1, 0, 2, 3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3] 0x623548710 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 2576, 24960, 5120] diagram810 [3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3] 0x73245610 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 2576, 8320, 16640, 5120] diagram815 [2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3] 0x823647510 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 2576, 8320, 21760] diagram810 [2, 3, 1, 0, 2, 3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3] 0x62345710 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 5136, 24960, 2560] diagram810 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 3] 0x73245610 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 5136, 10880, 16640] diagram810 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 1, 3] 0x72345610 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 5136, 8320, 16640, 2560] diagram815 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3] 0x732846510 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 16656, 10880, 5120] diagram810 [2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3] 0x72345610 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 16656, 8320, 2560, 5120] diagram815 [3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3] 0x832647510 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 16656, 8320, 7680] diagram810 [2, 3, 1, 2, 3, 0, 1, 3, 0, 1, 2, 3, 0, 1, 2, 3] 0x63245710 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 8336, 16640, 2560, 5120] diagram815 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 3] 0x732648510 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 8336, 16640, 7680] diagram810 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3] 0x63245710 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 20, 8336, 21760, 2560] diagram810 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3] 0x72345610 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 2564, 16, 16656, 8320, 5120] diagram813 [3, 1, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x387254610 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 2564, 5136, 16656, 8320] diagram814 [3, 1, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x37254610 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 2564, 16656, 8336, 5120] diagram814 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x27364510 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 2580, 16, 8320, 16640, 5120] diagram812 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x286357410 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 5124, 16, 8336, 16640, 2560] diagram813 [3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3] 0x387254610 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 5124, 2576, 8336, 16640] diagram814 [3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3] 0x37254610 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 5124, 16656, 8336, 2560] diagram814 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 1, 3] 0x27354610 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 5140, 16, 8320, 16640, 2560] diagram812 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x287356410 (by kernel_check_true)

def leaves60 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
