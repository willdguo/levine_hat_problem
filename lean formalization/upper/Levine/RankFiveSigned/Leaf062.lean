import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced088
import Levine.RankFiveSigned.Terminals16
import Levine.RankFiveSigned.Terminals17

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26214, 6585, 69, 10, 16, 8320, 16640, 2560, 5120] diagram102 [] 0x876543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [26214, 6585, 65, 5130, 4, 16, 8320, 16640, 2560] diagram98 [2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3] 0x687542310 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [26214, 6585, 65, 5130, 4, 16656, 8320, 2560] diagram99 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x27546310 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [26214, 6585, 65, 2570, 4, 16, 8320, 16640, 5120] diagram98 [3, 0, 1, 0, 2, 1, 3, 1, 2, 3] 0x786542310 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [26214, 6585, 65, 2570, 4, 8336, 16640, 5120] diagram99 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x27546310 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [26214, 6585, 65, 26, 4, 10880, 16640, 5120] diagram99 [2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3] 0x72346510 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [26214, 6585, 65, 26, 4, 8320, 16640, 2560, 5120] diagram101 [2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3] 0x576842310 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [26214, 6585, 65, 26, 4, 8320, 21760, 2560] diagram99 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3] 0x72345610 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [26214, 6585, 65, 14, 16, 8320, 16640, 2560, 5120] diagram102 [2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3] 0x576842310 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 4, 16, 24960, 2560, 5120] diagram98 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 3] 0x732548610 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 4, 16, 10880, 16640, 5120] diagram98 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 1, 3] 0x723548610 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 4, 16, 8320, 16640, 2560, 5120] diagram103 [] 0x9876543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 4, 16, 8320, 16640, 7680] diagram98 [3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3] 0x732546810 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 4, 16, 8320, 21760, 2560] diagram98 [2, 3, 1, 0, 2, 3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3] 0x623548710 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 4, 2576, 8320, 16640, 5120] diagram101 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x286347510 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 4, 5136, 8320, 16640, 2560] diagram101 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x287346510 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 4, 16656, 8320, 2560, 5120] diagram101 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x268347510 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 4, 8336, 16640, 2560, 5120] diagram101 [3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3] 0x376248510 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 2564, 16, 8320, 16640, 5120] diagram102 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x286357410 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 2564, 16656, 8320, 5120] diagram100 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x26734510 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 5124, 16, 8320, 16640, 2560] diagram102 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x287356410 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 5124, 8336, 16640, 2560] diagram100 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 1, 3] 0x26734510 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 16644, 16, 8320, 2560, 5120] diagram102 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x268357410 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 16644, 2576, 8320, 5120] diagram100 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x27634510 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 8324, 16, 16640, 2560, 5120] diagram102 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 1, 3] 0x267358410 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [26214, 6585, 65, 10, 8324, 5136, 16640, 2560] diagram100 [3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3] 0x27634510 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [26214, 6585, 65, 8330, 4, 16, 16640, 2560, 5120] diagram98 [3, 0, 1, 0, 3] 0x867542310 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [26214, 6585, 65, 8330, 4, 2576, 16640, 5120] diagram99 [3, 0, 1, 0, 3] 0x76542310 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [26214, 6585, 65, 16650, 4, 16, 8320, 2560, 5120] diagram98 [2, 1, 3, 1, 2, 3, 0, 1, 0, 3] 0x768542310 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [26214, 6585, 65, 16650, 4, 5136, 8320, 2560] diagram99 [3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3] 0x26547310 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [26214, 6585, 2625, 5130, 4, 16, 24960] diagram817 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 3] 0x2543610 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [26214, 6585, 2625, 10, 4, 16, 8320, 16640, 5120] diagram98 [1, 0, 2, 1, 3, 1, 0, 2, 1] 0x768543210 (by kernel_check_true)

def leaves62 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
