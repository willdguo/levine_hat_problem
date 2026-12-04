import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced036
import Levine.RankFiveSigned.Priced037
import Levine.RankFiveSigned.Priced038
import Levine.RankFiveSigned.Priced039
import Levine.RankFiveSigned.Priced040

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [13107, 2049, 25802, 68, 22532, 696, 1280] diagram399 [] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [13107, 2049, 25802, 68, 22532, 680, 16, 1280] diagram400 [] 0x76543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [13107, 2049, 25802, 68, 22548, 680, 1280] diagram401 [] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [19275, 21761, 7350, 4, 8296, 16, 8832] diagram402 [] 0x6543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [19275, 21761, 7350, 4, 8248, 64, 8832] diagram403 [] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [19275, 21761, 7350, 4, 8232, 16, 64, 8832] diagram404 [] 0x76543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [19275, 20549, 7346, 1284, 8232, 16, 8832] diagram405 [] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [19275, 20545, 7350, 4, 8248, 8832, 1280] diagram406 [] 0x6543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [19275, 20545, 7350, 4, 8232, 16, 8832, 1280] diagram407 [] 0x76543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [19275, 20501, 7346, 1284, 8232, 64, 8832] diagram408 [] 0x6543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [19275, 20497, 7350, 4, 8296, 8832, 1280] diagram409 [] 0x6543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [19275, 20497, 7350, 4, 8232, 64, 8832, 1280] diagram410 [] 0x76543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [19275, 20485, 7394, 4, 8232, 1296, 8848] diagram411 [] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [19275, 20485, 7410, 4, 8248, 8832, 1280] diagram412 [] 0x6543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [19275, 20485, 7346, 4, 8296, 16, 8832, 1280] diagram413 [] 0x76543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [19275, 20485, 7346, 4, 8248, 64, 8832, 1280] diagram414 [] 0x76543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [19275, 20485, 7346, 4, 8232, 16, 64, 8832, 1280] diagram415 [] 0x876543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [19275, 20485, 7346, 20, 8296, 8832, 1280] diagram416 [] 0x6543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [19275, 20485, 7346, 20, 8232, 64, 8832, 1280] diagram417 [] 0x76543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [19275, 20485, 7346, 20, 8232, 8896, 1280] diagram418 [] 0x6543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [19275, 20485, 7346, 68, 8248, 8832, 1280] diagram419 [] 0x6543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [19275, 20485, 7346, 68, 8232, 16, 8832, 1280] diagram420 [] 0x76543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [19275, 20485, 7346, 68, 8232, 8848, 1280] diagram421 [] 0x6543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [19275, 20485, 7346, 1284, 8296, 16, 8832] diagram422 [] 0x6543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [19275, 20485, 7346, 1284, 8248, 64, 8832] diagram423 [] 0x6543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [19275, 20485, 7346, 1284, 8232, 16, 64, 8832] diagram424 [] 0x76543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [19275, 20485, 7346, 1284, 8232, 16, 8896] diagram425 [] 0x6543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [19275, 20485, 7346, 1284, 8232, 8848, 64] diagram426 [] 0x6543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [19275, 20481, 7398, 4, 8248, 1296, 8832] diagram427 [] 0x6543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [19275, 20481, 7414, 1284, 8232, 16, 8832] diagram428 [] 0x6543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [19275, 20481, 7350, 4, 8296, 16, 8832, 1280] diagram429 [] 0x76543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [19275, 20481, 7350, 4, 8248, 64, 8832, 1280] diagram430 [] 0x76543210 (by kernel_check_true)

def leaves24 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
