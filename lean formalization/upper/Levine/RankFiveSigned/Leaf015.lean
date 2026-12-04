import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced022
import Levine.RankFiveSigned.Priced023
import Levine.RankFiveSigned.Terminals01

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [21841, 10881, 24766, 4386, 3596, 64] diagram288 [] 0x543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [21829, 12819, 26730, 4, 1688, 2464] diagram289 [] 0x543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [21829, 12803, 26746, 4, 1688, 2464] diagram290 [] 0x543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [10945, 21777, 24766, 4386, 3596, 64] diagram291 [] 0x543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [10945, 21557, 24974, 4386, 3608, 64] diagram292 [] 0x543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [21621, 8721, 24974, 7690, 2464, 64] diagram293 [] 0x543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [21605, 8721, 7706, 24974, 2464, 64] diagram294 [] 0x543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [21605, 8721, 24974, 6274, 3896, 64] diagram9 [] 0x543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [21553, 8789, 24974, 7690, 2464, 64] diagram295 [] 0x543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [21553, 8773, 7706, 24974, 2464, 64] diagram296 [] 0x543210 (by kernel_check_true)

def leaves15 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9]

end Levine.RankFiveSigned
