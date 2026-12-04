import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced023
import Levine.RankFiveSigned.Priced024

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [4, 1964, 12339, 18507, 16, 64, 10880, 21760] diagram297 [] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [4, 1196, 13107, 18507, 16, 64, 10880, 21760] diagram298 [] 0x76543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [4, 1196, 19275, 12339, 16, 64, 10880, 21760] diagram298 [0, 1, 3, 1, 0] 0x76453210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [4, 13158, 18507, 1, 1208, 16, 10880, 21760] diagram299 [] 0x76543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [4, 13158, 18443, 1, 1272, 16, 10880, 21760] diagram299 [3, 1, 0, 2, 1, 3, 1, 2, 3, 0, 1, 3] 0x76325410 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [4, 12390, 19211, 21761, 1272, 16, 10880] diagram300 [] 0x6543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [4, 12390, 19211, 10881, 1272, 16, 21760] diagram300 [2, 3, 0, 1, 3, 1, 0, 2, 3] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [4, 12390, 19211, 1, 1272, 16, 10880, 21760] diagram301 [] 0x76543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [4, 12390, 19211, 1, 1272, 21776, 10880] diagram302 [] 0x6543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [4, 12390, 19211, 1, 1272, 10896, 21760] diagram302 [2, 3, 0, 1, 3, 1, 0, 2, 3] 0x6543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [4, 12390, 21761, 18507, 1976, 16, 10880] diagram302 [3, 1, 0, 2, 1, 3, 1, 2, 3, 0, 1, 3] 0x6235410 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [4, 12390, 10881, 18507, 1976, 16, 21760] diagram302 [2, 3, 0, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3] 0x6235410 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [4, 12390, 18507, 1, 1976, 16, 10880, 21760] diagram301 [3, 1, 0, 2, 1, 3, 1, 2, 3, 0, 1, 3] 0x76325410 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [4, 12390, 18507, 1, 1976, 21776, 10880] diagram300 [3, 1, 0, 2, 1, 3, 1, 2, 3, 0, 1, 3] 0x6325410 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [4, 12390, 18507, 1, 1976, 10896, 21760] diagram300 [2, 3, 0, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3] 0x6325410 (by kernel_check_true)

def leaves16 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14]

end Levine.RankFiveSigned
