import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced000
import Levine.RankFiveSigned.Priced001
import Levine.RankFiveSigned.Priced002
import Levine.RankFiveSigned.Priced003
import Levine.RankFiveSigned.Terminals00

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26214, 6626, 10249, 20485, 648, 16, 1296] diagram107 [] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [26214, 6626, 10265, 20485, 648, 16, 1280] diagram108 [] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [26210, 6626, 10269, 20485, 648, 16, 1280] diagram109 [] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [26210, 6598, 21777, 10253, 680, 16] diagram110 [] 0x543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [26210, 6598, 21761, 10253, 696, 16] diagram111 [] 0x543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [26210, 6598, 21761, 10269, 680, 16] diagram0 [] 0x543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [26210, 6598, 10281, 20501, 1928, 16] diagram111 [2, 1, 3, 0, 1, 0, 2, 3, 0, 1, 0, 3, 1, 2] 0x532401 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [26210, 6598, 10281, 20485, 1944, 16] diagram110 [2, 1, 3, 0, 1, 0, 2, 3, 0, 1, 0, 3, 1, 2] 0x532401 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [26210, 6598, 10297, 20485, 1928, 16] diagram0 [2, 1, 3, 0, 1, 0, 2, 3, 0, 1, 0, 3, 1, 2] 0x532401 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [26210, 6598, 10297, 20485, 664, 1280] diagram112 [] 0x543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [26210, 6598, 10297, 20485, 648, 16, 1280] diagram113 [] 0x6543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [26210, 6598, 10269, 20497, 680, 1280] diagram112 [2, 1, 3, 0, 1, 0, 2, 3, 0, 1, 0, 3, 1, 2] 0x534201 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [26210, 6598, 10269, 20481, 680, 16, 1280] diagram113 [2, 1, 3, 0, 1, 0, 2, 3, 0, 1, 0, 3, 1, 2] 0x6534201 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [26210, 6594, 21781, 10253, 680, 16] diagram114 [] 0x543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [26210, 6594, 21765, 10253, 696, 16] diagram115 [] 0x543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [26210, 6594, 21765, 10269, 680, 16] diagram116 [] 0x543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [26210, 6594, 10285, 20501, 1928, 16] diagram117 [] 0x543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [26210, 6594, 10285, 20501, 648, 1296] diagram118 [] 0x543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [26210, 6594, 10285, 20485, 1944, 16] diagram119 [] 0x543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [26210, 6594, 10285, 20485, 648, 16, 1296] diagram120 [] 0x6543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [26210, 6594, 10301, 20485, 1928, 16] diagram121 [] 0x543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [26210, 6594, 10301, 20485, 664, 1280] diagram122 [] 0x543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [26210, 6594, 10301, 20485, 648, 16, 1280] diagram123 [] 0x6543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [26210, 6594, 10269, 20501, 680, 1280] diagram124 [] 0x543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [26210, 6594, 10269, 20485, 680, 16, 1280] diagram125 [] 0x6543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [26210, 6566, 20561, 10253, 1928, 16] diagram126 [] 0x543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [26210, 6566, 20485, 10329, 1928, 16] diagram127 [] 0x543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [26210, 6566, 20485, 10329, 664, 1280] diagram128 [] 0x543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [26210, 6566, 20485, 10329, 648, 16, 1280] diagram129 [] 0x6543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [26210, 6562, 20565, 10253, 1928, 16] diagram130 [] 0x543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [26210, 6562, 20485, 10333, 1928, 16] diagram131 [] 0x543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [26210, 6562, 20485, 10333, 664, 1280] diagram132 [] 0x543210 (by kernel_check_true)

def leaves0 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
