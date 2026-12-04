import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced086
import Levine.RankFiveSigned.Priced087
import Levine.RankFiveSigned.Terminals14
import Levine.RankFiveSigned.Terminals15

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26214, 4256, 16705, 10653, 2050, 520, 16, 5120] diagram86 [] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [26214, 4256, 16401, 10653, 2050, 520, 320, 5120] diagram797 [] 0x76543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [26214, 4256, 16401, 10649, 2050, 5124, 520, 320] diagram87 [] 0x76543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [26214, 4256, 16385, 10637, 2370, 520, 16, 5136] diagram798 [] 0x76543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [26214, 4256, 16385, 10653, 2570, 16, 320, 5120] diagram86 [3, 0, 1, 0, 3] 0x75263410 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [26214, 4256, 16385, 10653, 2050, 536, 320, 5120] diagram797 [3, 0, 1, 0, 3] 0x74263510 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [26214, 4256, 16385, 10653, 2050, 520, 16, 320, 5120] diagram88 [] 0x876543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [26214, 4256, 16385, 10653, 2050, 520, 336, 5120] diagram797 [3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3] 0x72453610 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [26214, 4256, 16385, 10653, 2066, 520, 320, 5120] diagram797 [2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3] 0x75623410 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [26214, 4256, 16385, 10653, 2370, 520, 16, 5120] diagram89 [] 0x76543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [26214, 4256, 16385, 10649, 2050, 4, 840, 16, 5120] diagram799 [] 0x876543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [26214, 4256, 16385, 10649, 2050, 5124, 536, 320] diagram87 [3, 0, 1, 0, 3] 0x42573610 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [26214, 4256, 16385, 10649, 2050, 5124, 520, 16, 320] diagram90 [] 0x876543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [26214, 4256, 16385, 10649, 2050, 5124, 520, 336] diagram87 [3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3] 0x24563710 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [26214, 4256, 16385, 10649, 2066, 5124, 520, 320] diagram87 [2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3] 0x67523410 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [26214, 4256, 16905, 10637, 2050, 16, 5136, 320] diagram798 [2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3] 0x65723410 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [26214, 4256, 16905, 10653, 2050, 16, 320, 5120] diagram89 [2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3] 0x75623410 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [26214, 4256, 18435, 10649, 4, 520, 16, 320, 5120] diagram799 [3, 0, 1, 0, 3] 0x862473510 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [26214, 4260, 16385, 10649, 2050, 520, 16, 320, 5120] diagram91 [] 0x876543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [26214, 4272, 16385, 10649, 2050, 5124, 520, 320] diagram800 [] 0x76543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [13111, 1184, 16385, 2050, 26844, 520, 320, 5120] diagram801 [] 0x76543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [13111, 1184, 16385, 2050, 26828, 520, 5136, 320] diagram802 [] 0x76543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [10039, 4256, 16385, 2050, 26844, 520, 320, 5120] diagram803 [] 0x76543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [14965, 1184, 16385, 24990, 2050, 520, 320, 5120] diagram804 [] 0x76543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [4256, 11877, 16705, 24990, 2050, 520, 16, 5120] diagram92 [] 0x76543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [4256, 11877, 16401, 24990, 2050, 520, 320, 5120] diagram93 [] 0x76543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [4256, 11877, 16385, 24990, 2570, 16, 320, 5120] diagram92 [1, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 1] 0x75263410 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [4256, 11877, 16385, 24990, 2050, 536, 320, 5120] diagram93 [1, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 1] 0x74263510 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [4256, 11877, 16385, 24990, 2050, 520, 16, 320, 5120] diagram94 [] 0x876543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [4256, 11877, 16385, 24990, 2050, 520, 336, 5120] diagram93 [0, 3, 0, 1, 0, 3, 0] 0x72453610 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [4256, 11877, 16385, 24990, 2066, 520, 320, 5120] diagram93 [2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3] 0x75623410 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [4256, 11873, 16401, 24990, 2050, 5124, 520, 320] diagram95 [] 0x76543210 (by kernel_check_true)

def leaves57 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
