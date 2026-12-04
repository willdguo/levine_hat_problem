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
  closeLeaf [21829, 24606, 10897, 6434, 1704, 64] diagram274 [0, 1, 0, 3, 0, 1, 0] 0x134205 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [21829, 24606, 10769, 6242, 1960, 128] diagram282 [1, 3, 1, 0, 3, 1, 2, 3, 1, 3, 0, 1, 3, 1] 0x31245 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [21829, 24590, 10961, 6306, 1592, 256] diagram278 [0, 1, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 0] 0x243105 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [21829, 24590, 10961, 6434, 1592, 128] diagram276 [2, 3, 1, 0, 2, 3, 1, 0, 2, 3, 0, 1, 3, 1] 0x41325 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [21829, 24590, 10769, 6242, 1976, 128] diagram278 [1, 3, 1, 0, 3, 1, 2, 3, 1, 3, 0, 1, 3, 1] 0x31245 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [21829, 6182, 10961, 24602, 1704, 256] diagram276 [0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2] 0x213405 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [21829, 6182, 10961, 24602, 1832, 128] diagram278 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3] 0x14325 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [21829, 6182, 10945, 24602, 1720, 256] diagram275 [0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2] 0x213405 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [21829, 6182, 10945, 24602, 1848, 128] diagram282 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3] 0x14325 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [21829, 6182, 10881, 24858, 1720, 64] diagram274 [0, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 1, 0] 0x312405 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [21829, 6182, 10833, 24714, 1720, 256] diagram274 [0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2] 0x213405 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [21829, 6182, 10833, 24602, 1960, 128] diagram280 [1, 3, 1, 0, 3, 1, 2, 3, 1, 3, 0, 1, 3, 1] 0x31245 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [21829, 6182, 10817, 24602, 1976, 128] diagram276 [0, 1, 3, 1, 0, 3, 1, 0, 2, 1, 3] 0x32145 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [21829, 6182, 10769, 24986, 1704, 64] diagram276 [0, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 1, 0] 0x312405 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [21829, 6182, 10769, 24986, 1640, 128] diagram278 [3, 0, 1, 3, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 3, 1] 0x14235 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [21829, 6182, 10769, 24970, 1720, 64] diagram275 [0, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 1, 0] 0x312405 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [21829, 6182, 10769, 24970, 1656, 128] diagram282 [3, 0, 1, 3, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 3, 1] 0x14235 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [21829, 6182, 10769, 24858, 1768, 128] diagram280 [3, 1, 0, 2, 1, 3, 0, 1, 3, 1, 0] 0x21345 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [21829, 6182, 10769, 24842, 1784, 128] diagram276 [3, 0, 1, 3, 0, 1, 2, 3, 1, 0, 3, 1, 0, 3] 0x23145 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [21765, 24718, 10897, 6434, 1656, 64] diagram283 [0, 1, 3, 1, 0, 3, 1, 0, 2, 1, 3, 1] 0x120345 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [21765, 24718, 10833, 6370, 1592, 256] diagram281 [0, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1] 0x231405 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [21765, 24718, 10833, 6370, 1832, 16] diagram6 [0, 1, 3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 1, 0, 3, 0, 1] 0x340125 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [21765, 24718, 10833, 6306, 1848, 64] diagram281 [2, 3, 1, 0, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0, 3, 1] 0x104325 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [21765, 24718, 10833, 6242, 1848, 128] diagram6 [1, 0, 3, 0, 1, 2, 3, 1, 0, 2, 3, 1, 0, 3] 0x32415 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [21765, 24718, 10817, 6370, 1848, 16] diagram281 [1, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3] 0x310245 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [21765, 24718, 10769, 6370, 1848, 64] diagram6 [1, 0, 3, 0, 1, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3, 1, 0] 0x124035 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [21765, 6246, 10961, 24842, 1704, 16] diagram274 [1, 2, 1, 3, 1, 2] 0x143025 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [21765, 6246, 10945, 24730, 1592, 256] diagram283 [0, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1] 0x213405 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [21765, 6246, 10945, 24602, 1720, 256] diagram279 [0, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1] 0x213405 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [21765, 6246, 10945, 24602, 1848, 128] diagram283 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3] 0x14325 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [21765, 6246, 10945, 24858, 1704, 16] diagram279 [1, 3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3] 0x104235 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [21765, 6246, 10945, 24858, 1592, 128] diagram279 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3] 0x14325 (by kernel_check_true)

def leaves11 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
