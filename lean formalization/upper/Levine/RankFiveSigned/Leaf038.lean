import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced071
import Levine.RankFiveSigned.Terminals06
import Levine.RankFiveSigned.Terminals07

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [20485, 10245, 24986, 7714, 40, 1360, 704] diagram36 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [20485, 10245, 24986, 7714, 40, 720, 1344] diagram36 [2, 3, 0, 1, 3, 1, 0, 2, 3] 0x6543201 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [20485, 10245, 26226, 6554, 40, 64, 1920] diagram682 [] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [20485, 10245, 7690, 25058, 40, 1296, 720] diagram37 [2, 1, 3, 1, 2] 0x5643201 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [20485, 10245, 7690, 25058, 40, 1360, 656] diagram37 [] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [20485, 10245, 6642, 26138, 40, 64, 1920] diagram682 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [20485, 10245, 24970, 7778, 40, 1296, 720] diagram37 [2, 3, 0, 1, 3, 1, 0, 2, 3] 0x5643201 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [20485, 10245, 24970, 7778, 40, 1360, 656] diagram37 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [20485, 10245, 26146, 6554, 40, 1360, 704] diagram37 [0, 1, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [20485, 10245, 26146, 6554, 40, 720, 1344] diagram37 [0, 1, 3, 1, 0, 2, 1, 3, 1, 2] 0x6543201 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [20485, 10245, 7770, 25058, 40, 16, 1920] diagram682 [0, 1, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [20485, 10245, 6562, 26138, 40, 1360, 704] diagram37 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [20485, 10245, 6562, 26138, 40, 720, 1344] diagram37 [0, 1, 2, 3, 1, 2, 3, 0, 1, 0, 3, 1, 2] 0x6543201 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [20485, 10245, 25050, 7778, 40, 16, 1920] diagram682 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [20485, 10245, 25394, 7370, 680, 16, 64, 1280] diagram38 [0, 1, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [20485, 10245, 25394, 7370, 40, 1296, 704] diagram40 [0, 1, 3, 1, 0] 0x5643210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [20485, 10245, 25394, 7370, 40, 656, 1344] diagram39 [0, 1, 3, 1, 0] 0x5643210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [20485, 10245, 25394, 7370, 1320, 16, 64, 640] diagram38 [2, 1, 3, 1, 2] 0x76542301 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [20485, 10245, 6986, 25778, 680, 16, 64, 1280] diagram38 [] 0x76543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [20485, 10245, 6986, 25778, 40, 1296, 704] diagram39 [] 0x6543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [20485, 10245, 6986, 25778, 40, 656, 1344] diagram40 [] 0x6543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [20485, 10245, 6986, 25778, 1320, 16, 64, 640] diagram38 [0, 1, 3, 1, 0, 2, 1, 3, 1, 2] 0x75642301 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [20485, 10245, 7346, 25418, 680, 16, 64, 1280] diagram38 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x75643210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [20485, 10245, 7346, 25418, 40, 1296, 704] diagram40 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x5643210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [20485, 10245, 7346, 25418, 40, 656, 1344] diagram39 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x5643210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [20485, 10245, 7346, 25418, 1320, 16, 64, 640] diagram38 [2, 3, 0, 1, 3, 1, 0, 2, 3] 0x76542301 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [20485, 10245, 25802, 6962, 680, 16, 64, 1280] diagram38 [0, 2, 1, 3, 1, 0, 2] 0x76543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [20485, 10245, 25802, 6962, 40, 1296, 704] diagram39 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [20485, 10245, 25802, 6962, 40, 656, 1344] diagram40 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [20485, 10245, 25802, 6962, 1320, 16, 64, 640] diagram38 [0, 1, 2, 3, 1, 2, 3, 0, 1, 0, 3, 1, 2] 0x75642301 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [20485, 10241, 26214, 6554, 104, 16, 640, 1280] diagram41 [] 0x76543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [20485, 10241, 26214, 6554, 56, 64, 640, 1280] diagram42 [] 0x76543210 (by kernel_check_true)

def leaves38 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
