import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced087
import Levine.RankFiveSigned.Priced088

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26214, 6569, 8385, 26, 20, 16640, 2560, 5120] diagram810 [] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [26214, 6569, 8385, 10, 20, 16, 16640, 2560, 5120] diagram811 [] 0x876543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [26214, 6569, 8385, 10, 20, 5136, 16640, 2560] diagram810 [3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3] 0x37645210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [26214, 6569, 16705, 26, 20, 8320, 2560, 5120] diagram810 [2, 1, 3, 1, 2] 0x67543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [26214, 6569, 16705, 10, 20, 16, 8320, 2560, 5120] diagram811 [2, 1, 3, 1, 2] 0x786543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [26214, 6569, 16705, 10, 20, 2576, 8320, 5120] diagram810 [3, 1, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x37645210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [26214, 6569, 5185, 26, 20, 8320, 16640, 2560] diagram810 [1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1] 0x56743210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [26214, 6569, 5185, 10, 20, 16, 8320, 16640, 2560] diagram811 [1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1] 0x678543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [26214, 6569, 5185, 10, 20, 8336, 16640, 2560] diagram810 [3, 1, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x36745210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [26214, 6569, 85, 10, 16, 8320, 16640, 2560, 5120] diagram812 [] 0x876543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [26214, 6569, 81, 5130, 20, 8320, 16640, 2560] diagram810 [2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3] 0x57642310 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [26214, 6569, 81, 2570, 20, 8320, 16640, 5120] diagram810 [3, 0, 1, 0, 2, 1, 3, 1, 2, 3] 0x67542310 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [26214, 6569, 81, 14, 16, 8320, 16640, 2560, 5120] diagram813 [] 0x876543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [26214, 6569, 81, 14, 2576, 8320, 16640, 5120] diagram814 [] 0x76543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [26214, 6569, 81, 14, 5136, 8320, 16640, 2560] diagram814 [2, 1, 3, 1, 2] 0x75643210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [26214, 6569, 81, 14, 16656, 8320, 2560, 5120] diagram814 [1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1] 0x56743210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [26214, 6569, 81, 14, 8336, 16640, 2560, 5120] diagram814 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x57643210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [26214, 6569, 81, 10, 20, 8320, 16640, 2560, 5120] diagram815 [] 0x876543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [26214, 6569, 81, 10, 2564, 16656, 8320, 5120] diagram814 [2, 3, 1, 0, 2, 3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3] 0x63724510 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [26214, 6569, 81, 10, 5124, 8336, 16640, 2560] diagram814 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 1, 3] 0x63724510 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [26214, 6569, 81, 10, 16644, 2576, 8320, 5120] diagram814 [2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3] 0x73624510 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [26214, 6569, 81, 10, 8324, 5136, 16640, 2560] diagram814 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3] 0x73624510 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [26214, 6569, 81, 8330, 20, 16640, 2560, 5120] diagram810 [3, 0, 1, 0, 3] 0x75642310 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [26214, 6569, 81, 16650, 20, 8320, 2560, 5120] diagram810 [2, 1, 3, 1, 2, 3, 0, 1, 0, 3] 0x65742310 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [26214, 6569, 69, 26, 16, 8320, 16640, 2560, 5120] diagram813 [2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3] 0x576842310 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [26214, 6569, 69, 26, 2576, 8320, 16640, 5120] diagram814 [2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3] 0x56742310 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [26214, 6569, 69, 26, 5136, 8320, 16640, 2560] diagram814 [3, 0, 1, 0, 2, 1, 3, 1, 2, 3] 0x65742310 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [26214, 6569, 69, 26, 16656, 8320, 2560, 5120] diagram814 [3, 0, 1, 0, 3] 0x76542310 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [26214, 6569, 69, 26, 8336, 16640, 2560, 5120] diagram814 [2, 1, 3, 1, 2, 3, 0, 1, 0, 3] 0x67542310 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [26214, 6569, 65, 5130, 20, 16, 8320, 16640, 2560] diagram811 [2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3] 0x687542310 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [26214, 6569, 65, 5130, 20, 8336, 16640, 2560] diagram810 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x27645310 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [26214, 6569, 65, 2570, 20, 16, 8320, 16640, 5120] diagram811 [3, 0, 1, 0, 2, 1, 3, 1, 2, 3] 0x786542310 (by kernel_check_true)

def leaves59 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
