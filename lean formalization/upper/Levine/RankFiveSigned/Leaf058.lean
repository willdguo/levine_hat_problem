import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced087
import Levine.RankFiveSigned.Terminals15
import Levine.RankFiveSigned.Terminals16

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [4256, 11873, 16385, 24990, 2050, 4, 840, 16, 5120] diagram805 [] 0x876543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [4256, 11873, 16385, 24990, 2050, 5124, 536, 320] diagram95 [1, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 1] 0x42573610 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [4256, 11873, 16385, 24990, 2050, 5124, 520, 16, 320] diagram96 [] 0x876543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [4256, 11873, 16385, 24990, 2050, 5124, 520, 336] diagram95 [0, 3, 0, 1, 0, 3, 0] 0x24563710 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [4256, 11873, 16385, 24990, 2066, 5124, 520, 320] diagram95 [2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3] 0x67523410 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [4256, 11873, 18435, 24990, 4, 520, 16, 320, 5120] diagram805 [0, 3, 0, 1, 0, 3, 0] 0x862453710 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [4260, 11873, 16401, 24990, 2050, 520, 320, 5120] diagram806 [] 0x76543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [4260, 11873, 16385, 24990, 2050, 536, 320, 5120] diagram806 [1, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 1] 0x74263510 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [4260, 11873, 16385, 24990, 2050, 520, 16, 320, 5120] diagram807 [] 0x876543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [4260, 11873, 16385, 24990, 2050, 520, 336, 5120] diagram806 [0, 3, 0, 1, 0, 3, 0] 0x72453610 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [4260, 11873, 16385, 24990, 2066, 520, 320, 5120] diagram806 [2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3] 0x75623410 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [4272, 11873, 16385, 24990, 2050, 5124, 520, 320] diagram97 [] 0x76543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [14945, 1204, 21505, 24990, 2050, 520, 320] diagram808 [] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [14945, 1204, 16385, 24990, 2050, 5640, 320] diagram808 [1, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 1] 0x4263510 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [14945, 1204, 16385, 24990, 2050, 520, 320, 5120] diagram809 [] 0x76543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [14945, 1204, 16385, 24990, 2050, 520, 5440] diagram808 [0, 3, 0, 1, 0, 3, 0] 0x2453610 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [14945, 1204, 16385, 24990, 7170, 520, 320] diagram808 [2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3] 0x5623410 (by kernel_check_true)

def leaves58 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16]

end Levine.RankFiveSigned
