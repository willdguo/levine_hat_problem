import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced069
import Levine.RankFiveSigned.Priced070
import Levine.RankFiveSigned.Priced071
import Levine.RankFiveSigned.Terminals05
import Levine.RankFiveSigned.Terminals06

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [20545, 10241, 6630, 26138, 4, 40, 16, 1920] diagram666 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [20545, 10241, 6630, 26138, 20, 40, 1920] diagram667 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [20545, 10241, 6630, 26138, 44, 16, 1920] diagram668 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [20545, 10241, 24990, 7782, 680, 16, 1280] diagram32 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [20545, 10241, 24990, 7782, 40, 16, 640, 1280] diagram669 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [20545, 10241, 24990, 7782, 40, 1296, 640] diagram670 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [20545, 10241, 24990, 7782, 1320, 16, 640] diagram671 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [20545, 10241, 24990, 7778, 4, 40, 16, 1920] diagram672 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [20545, 10241, 24990, 7778, 20, 40, 1920] diagram673 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [20545, 10241, 24990, 7778, 44, 16, 1920] diagram674 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [20545, 10241, 26210, 6558, 44, 16, 1920] diagram675 [] 0x6543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [20545, 10241, 7706, 25062, 44, 16, 1920] diagram676 [] 0x6543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [20545, 10241, 6626, 26142, 44, 16, 1920] diagram675 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [20545, 10241, 24986, 7782, 44, 16, 1920] diagram676 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [20485, 10361, 26210, 6542, 16, 640, 1280] diagram677 [] 0x6543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [20485, 10361, 7706, 24998, 64, 640, 1280] diagram677 [0, 1, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [20485, 10361, 6626, 26126, 16, 640, 1280] diagram677 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [20485, 10361, 24986, 7718, 64, 640, 1280] diagram677 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [20485, 10245, 26210, 6554, 680, 16, 64, 1280] diagram678 [] 0x76543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [20485, 10245, 26210, 6554, 104, 1296, 640] diagram33 [] 0x6543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [20485, 10245, 26210, 6554, 104, 656, 1280] diagram33 [2, 1, 3, 1, 2] 0x6543201 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [20485, 10245, 26210, 6554, 56, 1344, 640] diagram34 [] 0x6543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [20485, 10245, 26210, 6554, 56, 704, 1280] diagram34 [2, 1, 3, 1, 2] 0x6543201 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [20485, 10245, 26210, 6554, 40, 16, 64, 1920] diagram35 [] 0x76543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [20485, 10245, 26210, 6554, 40, 16, 1984] diagram679 [] 0x6543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [20485, 10245, 26210, 6554, 40, 1936, 64] diagram680 [] 0x6543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [20485, 10245, 26210, 6554, 1320, 16, 64, 640] diagram678 [2, 1, 3, 1, 2] 0x76543201 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [20485, 10245, 26210, 6538, 40, 1296, 720] diagram36 [0, 1, 3, 1, 0, 2, 1, 3, 1, 2] 0x5643201 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [20485, 10245, 26210, 6538, 40, 1360, 656] diagram36 [0, 1, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [20485, 10245, 26210, 6618, 40, 16, 1920] diagram681 [] 0x6543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [20485, 10245, 7706, 25058, 680, 16, 64, 1280] diagram678 [0, 1, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [20485, 10245, 7706, 25058, 104, 1296, 640] diagram34 [0, 1, 3, 1, 0] 0x6543210 (by kernel_check_true)

def leaves36 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
