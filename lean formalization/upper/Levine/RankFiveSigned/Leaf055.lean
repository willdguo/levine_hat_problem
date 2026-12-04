import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced085

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26214, 2570, 14737, 16401, 4, 168, 320, 5120] diagram791 [] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [26214, 2570, 14737, 16385, 324, 168, 16, 5120] diagram792 [] 0x76543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [29986, 2570, 10965, 16401, 4, 168, 320, 5120] diagram793 [] 0x76543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [29986, 2570, 10965, 16385, 324, 168, 16, 5120] diagram793 [0, 3, 0, 1, 0, 3, 0, 1] 0x73564210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [8311, 2570, 16401, 4, 168, 320, 32640, 5120] diagram794 [] 0x76543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [8311, 2570, 16385, 324, 168, 16, 32640, 5120] diagram794 [0, 3, 0, 1, 0, 3, 0, 1] 0x76245310 (by kernel_check_true)

def leaves55 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5]

end Levine.RankFiveSigned
