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
  closeLeaf [4, 21829, 10897, 24714, 6434, 1656] diagram274 [] 0x543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [4, 21829, 10897, 24602, 6434, 1768] diagram275 [] 0x543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [4, 21829, 10881, 24730, 6242, 1848] diagram274 [0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0] 0x542310 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [4, 21829, 10881, 24602, 6434, 1784] diagram276 [] 0x543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [4, 21829, 10833, 6306, 24602, 1960] diagram277 [] 0x543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [4, 21829, 10817, 6306, 24602, 1976] diagram278 [] 0x543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [4, 21829, 10769, 24730, 6242, 1960] diagram275 [0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0] 0x542310 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [4, 21829, 10769, 24714, 6242, 1976] diagram276 [0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0] 0x542310 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [4, 21829, 10769, 6306, 24858, 1768] diagram277 [0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0] 0x523410 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [4, 21829, 10769, 6306, 24842, 1784] diagram278 [0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0] 0x523410 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [4, 21765, 10945, 6242, 24858, 1720] diagram279 [] 0x543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [4, 21765, 10897, 24602, 6498, 1768] diagram279 [0, 1, 3, 1, 0] 0x543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [4, 21765, 10833, 6370, 24714, 1848] diagram6 [] 0x543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [4, 21765, 10833, 24730, 6306, 1896] diagram6 [0, 1, 3, 1, 0] 0x543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [4, 21765, 10833, 24714, 6242, 1976] diagram280 [] 0x543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [4, 21765, 10833, 6306, 24602, 2024] diagram280 [0, 1, 3, 1, 0] 0x543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [4, 21765, 10817, 6562, 24730, 1656] diagram281 [] 0x543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [4, 21765, 10817, 6370, 24602, 1976] diagram282 [] 0x543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [4, 21765, 10817, 6370, 24858, 1720] diagram283 [] 0x543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [4, 21765, 10769, 24970, 6370, 1656] diagram281 [0, 1, 3, 1, 0] 0x543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [4, 21765, 10769, 24730, 6242, 2024] diagram282 [0, 1, 3, 1, 0] 0x543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [4, 21765, 10769, 24730, 6498, 1768] diagram283 [0, 1, 3, 1, 0] 0x543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [21829, 10901, 24714, 6242, 1592, 256] diagram276 [0, 1, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 0] 0x134205 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [21829, 10901, 6306, 24602, 1640, 256] diagram278 [0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2] 0x132405 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [21829, 10901, 6242, 24842, 1592, 128] diagram278 [1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 0, 3, 0] 0x23415 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [21829, 10901, 24602, 6434, 1640, 128] diagram276 [2, 3, 1, 0, 3, 1, 2, 3, 1, 0, 3, 0] 0x24315 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [21829, 10885, 24730, 6242, 1592, 256] diagram275 [0, 1, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 0] 0x134205 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [21829, 10885, 6306, 24602, 1656, 256] diagram277 [0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2] 0x132405 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [21829, 10885, 6242, 24858, 1592, 128] diagram282 [1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 0, 3, 0] 0x23415 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [21829, 10885, 24602, 6434, 1656, 128] diagram280 [1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 0, 3, 0] 0x23415 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [21829, 24606, 10945, 6306, 1592, 256] diagram277 [0, 1, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 0] 0x243105 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [21829, 24606, 10945, 6434, 1592, 128] diagram280 [3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3] 0x43125 (by kernel_check_true)

def leaves10 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
