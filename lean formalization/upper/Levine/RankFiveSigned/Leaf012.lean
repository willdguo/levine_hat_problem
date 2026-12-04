import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced020
import Levine.RankFiveSigned.Priced021
import Levine.RankFiveSigned.Priced022
import Levine.RankFiveSigned.Terminals01

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [21765, 6246, 10945, 24842, 1720, 16] diagram279 [3, 1, 0, 3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3] 0x123045 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [21765, 6246, 10897, 24858, 1704, 64] diagram283 [1, 3, 0, 1, 2, 3, 0, 1, 2, 3, 1, 0, 3, 0] 0x302415 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [21765, 6246, 10881, 24858, 1768, 16] diagram283 [1, 3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3] 0x104235 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [21765, 6246, 10881, 24858, 1720, 64] diagram279 [1, 3, 0, 1, 2, 3, 0, 1, 2, 3, 1, 0, 3, 0] 0x302415 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [21765, 6246, 10881, 24842, 1784, 16] diagram275 [1, 3, 1, 0, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3] 0x123045 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [21765, 6246, 10817, 24986, 1592, 128] diagram274 [1, 3, 0, 1, 0, 2, 3, 1, 2, 3] 0x42135 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [21765, 6246, 10817, 24602, 1976, 128] diagram275 [0, 1, 3, 1, 0, 3, 1, 0, 2, 1, 3] 0x32145 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [21765, 6246, 10817, 24858, 1720, 128] diagram279 [3, 0, 1, 3, 0, 1, 2, 3, 1, 0, 3, 1, 0, 3] 0x32145 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [21765, 24590, 10961, 6498, 1704, 16] diagram275 [1, 2, 1, 3, 1, 2] 0x341025 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [21765, 24590, 10897, 6498, 1768, 16] diagram279 [0, 1, 0, 3, 1, 0, 2, 1, 3, 1, 2] 0x341025 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [21765, 24590, 10881, 6498, 1784, 16] diagram274 [1, 3, 1, 0, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3] 0x321045 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [21765, 24590, 10833, 6626, 1704, 16] diagram282 [0, 1, 3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 1, 0, 3, 0, 1] 0x340125 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [21765, 24590, 10833, 6562, 1768, 16] diagram283 [0, 1, 3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 1, 0, 3, 0, 1] 0x340125 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [21765, 24590, 10833, 6370, 1848, 128] diagram281 [1, 3, 1, 0, 2, 1, 3, 0, 1, 3, 1, 0] 0x42135 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [21765, 24590, 10833, 6242, 1976, 128] diagram277 [1, 3, 1, 0, 3, 1, 2, 3, 1, 3, 0, 1, 3, 1] 0x31245 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [21765, 10757, 6626, 24730, 1640, 16] diagram280 [0, 1, 3, 0, 1, 3, 0, 1, 2, 3, 1, 3, 0, 1, 2, 3] 0x214035 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [21765, 10757, 6626, 24730, 1592, 64] diagram277 [1, 0, 3, 0, 1, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3, 1, 0] 0x314025 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [21765, 10757, 24986, 6370, 1640, 16] diagram277 [3, 1, 0, 3, 1, 0, 2, 3, 0, 1, 3, 0, 1, 2, 3, 1, 3] 0x314025 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [21765, 10757, 24986, 6370, 1592, 64] diagram280 [1, 0, 3, 0, 1, 2, 3, 1, 3, 0, 1, 2, 3] 0x214035 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [21765, 10757, 24970, 6370, 1656, 16] diagram6 [3, 1, 0, 2, 1, 3, 1] 0x310245 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [21765, 10757, 6562, 24730, 1656, 64] diagram6 [0, 1, 3, 1, 0, 3, 1, 0, 2, 1, 3, 1] 0x310245 (by kernel_check_true)

def leaves12 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20]

end Levine.RankFiveSigned
