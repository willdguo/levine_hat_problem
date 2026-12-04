import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Terminals17

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26214, 6555, 65, 20, 680, 1280, 10240, 20480] diagram104 [] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [26214, 6555, 65, 20, 20520, 640, 1280, 10240] diagram104 [1, 0, 2, 3, 0, 1, 2, 3, 1, 2] 0x76542310 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [26214, 6555, 65, 20, 10280, 640, 1280, 20480] diagram104 [1, 0, 2, 1, 3, 1, 2, 3, 0, 1] 0x75642310 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [26214, 6555, 65, 20, 40, 640, 1280, 10240, 20480] diagram105 [] 0x876543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [26214, 6555, 65, 20, 1320, 640, 10240, 20480] diagram104 [1, 2, 1, 3, 1, 0, 2, 3, 0, 1] 0x57642310 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [26214, 6555, 17, 68, 40, 640, 1280, 10240, 20480] diagram106 [] 0x876543210 (by kernel_check_true)

def leaves69 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5]

end Levine.RankFiveSigned
