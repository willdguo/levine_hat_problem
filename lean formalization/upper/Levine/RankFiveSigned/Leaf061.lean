import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced087
import Levine.RankFiveSigned.Priced088
import Levine.RankFiveSigned.Terminals16

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 16644, 16, 2576, 8320, 5120] diagram813 [3, 1, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x378254610 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 16644, 2576, 5136, 8320] diagram814 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x27364510 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 16644, 2576, 8336, 5120] diagram814 [3, 1, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x37264510 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 16660, 16, 8320, 2560, 5120] diagram812 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x268357410 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 8324, 16, 5136, 16640, 2560] diagram813 [3, 1, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x378254610 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 8324, 2576, 5136, 16640] diagram814 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x27354610 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 8324, 5136, 16656, 2560] diagram814 [3, 1, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x37264510 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [26214, 6569, 65, 10, 8340, 16, 16640, 2560, 5120] diagram812 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 1, 3] 0x267358410 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [26214, 6569, 65, 8330, 20, 16, 16640, 2560, 5120] diagram811 [3, 0, 1, 0, 3] 0x867542310 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [26214, 6569, 65, 8330, 20, 5136, 16640, 2560] diagram810 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 1, 3] 0x26745310 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [26214, 6569, 65, 16650, 20, 16, 8320, 2560, 5120] diagram811 [2, 1, 3, 1, 2, 3, 0, 1, 0, 3] 0x768542310 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [26214, 6569, 65, 16650, 20, 2576, 8320, 5120] diagram810 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x26745310 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [26214, 6569, 2625, 26, 20, 8320, 16640, 5120] diagram810 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x65743210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [26214, 6569, 2625, 10, 20, 16, 8320, 16640, 5120] diagram811 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x768543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [26214, 6569, 2625, 10, 20, 16656, 8320, 5120] diagram810 [3, 1, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x36745210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [26214, 6585, 8385, 2570, 4, 16, 21760] diagram817 [] 0x6543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [26214, 6585, 8385, 10, 4, 16, 16640, 2560, 5120] diagram98 [] 0x876543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [26214, 6585, 8385, 10, 4, 16656, 2560, 5120] diagram99 [] 0x76543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [26214, 6585, 8385, 16650, 4, 16, 7680] diagram817 [2, 1, 3, 1, 2, 3, 0, 1, 0, 3] 0x6542310 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [26214, 6585, 16705, 5130, 4, 16, 10880] diagram817 [2, 1, 3, 1, 2] 0x6543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [26214, 6585, 16705, 10, 4, 16, 8320, 2560, 5120] diagram98 [2, 1, 3, 1, 2] 0x786543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [26214, 6585, 16705, 10, 4, 8336, 2560, 5120] diagram99 [3, 1, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x37546210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [26214, 6585, 16705, 8330, 4, 16, 7680] diagram817 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3] 0x2543610 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [26214, 6585, 5185, 2570, 4, 16, 24960] diagram817 [3, 0, 1, 0, 2, 1, 3, 1, 2, 3] 0x6542310 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [26214, 6585, 5185, 10, 4, 16, 8320, 16640, 2560] diagram98 [1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1] 0x678543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [26214, 6585, 5185, 10, 4, 2576, 8320, 16640] diagram99 [3, 1, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x37546210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [26214, 6585, 5185, 16650, 4, 16, 10880] diagram817 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 1, 3] 0x3542610 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [26214, 6585, 81, 14, 8320, 16640, 2560, 5120] diagram100 [] 0x76543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [26214, 6585, 81, 10, 4, 24960, 2560, 5120] diagram99 [3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3] 0x73246510 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [26214, 6585, 81, 10, 4, 8320, 16640, 2560, 5120] diagram101 [] 0x876543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [26214, 6585, 81, 10, 4, 8320, 16640, 7680] diagram99 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3] 0x63245710 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [26214, 6585, 69, 26, 8320, 16640, 2560, 5120] diagram100 [3, 0, 1, 0, 3] 0x75642310 (by kernel_check_true)

def leaves61 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
