import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced065
import Levine.RankFiveSigned.Priced066
import Levine.RankFiveSigned.Terminals02

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [21829, 10245, 7706, 25010, 680, 64] diagram17 [] 0x543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [21829, 10245, 24986, 7730, 680, 64] diagram17 [0, 2, 1, 3, 1, 0, 2] 0x543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [13091, 19595, 84, 1284, 120, 640, 30720] diagram633 [] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [13091, 19595, 84, 644, 120, 1280, 30720] diagram633 [2, 3, 0, 1, 3, 1, 0, 2, 3] 0x6543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [21765, 10309, 7706, 25010, 680, 64] diagram634 [] 0x543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [21765, 10309, 24986, 7730, 680, 64] diagram634 [0, 2, 1, 3, 1, 0, 2] 0x543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [21765, 10245, 26210, 6602, 696, 16] diagram635 [] 0x543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [21765, 10245, 7706, 25010, 744, 64] diagram635 [0, 1, 3, 1, 0] 0x543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [21765, 10245, 6626, 26186, 696, 16] diagram635 [0, 2, 1, 3, 1, 0, 2] 0x543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [21765, 10245, 24986, 7730, 744, 64] diagram635 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [21761, 10321, 7694, 25014, 680, 64] diagram636 [] 0x543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [21761, 10321, 24974, 7734, 680, 64] diagram636 [0, 2, 1, 3, 1, 0, 2] 0x543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [21761, 10321, 26150, 6606, 680, 16] diagram636 [0, 1, 3, 1, 0] 0x543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [21761, 10321, 6566, 26190, 680, 16] diagram636 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [10285, 20549, 7706, 25010, 64, 1920] diagram637 [] 0x543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [10285, 20549, 24986, 7730, 64, 1920] diagram637 [0, 2, 1, 3, 1, 0, 2] 0x543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [10285, 20485, 26210, 6618, 16, 1920] diagram638 [] 0x543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [10285, 20485, 26210, 6602, 16, 1936] diagram639 [] 0x543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [10285, 20485, 7706, 25074, 64, 1920] diagram638 [0, 1, 3, 1, 0] 0x543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [10285, 20485, 7706, 25010, 64, 1984] diagram639 [0, 1, 3, 1, 0] 0x543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [10285, 20485, 6626, 26202, 16, 1920] diagram638 [0, 2, 1, 3, 1, 0, 2] 0x543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [10285, 20485, 6626, 26186, 16, 1936] diagram639 [0, 2, 1, 3, 1, 0, 2] 0x543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [10285, 20485, 24986, 7794, 64, 1920] diagram638 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [10285, 20485, 24986, 7730, 64, 1984] diagram639 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [10285, 20485, 26226, 6602, 16, 1920] diagram640 [] 0x543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [10285, 20485, 6642, 26186, 16, 1920] diagram640 [0, 2, 1, 3, 1, 0, 2] 0x543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [10285, 20485, 7770, 25010, 64, 1920] diagram640 [0, 1, 3, 1, 0] 0x543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [10285, 20485, 25050, 7730, 64, 1920] diagram640 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [10285, 20481, 26214, 6554, 16, 64, 1920] diagram641 [] 0x6543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [10285, 20481, 7710, 25058, 16, 64, 1920] diagram641 [0, 1, 3, 1, 0] 0x6453210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [10285, 20481, 6630, 26138, 16, 64, 1920] diagram641 [0, 2, 1, 3, 1, 0, 2] 0x6543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [10285, 20481, 24990, 7778, 16, 64, 1920] diagram641 [0, 1, 2, 1, 3, 1, 2, 3, 1, 0] 0x6453210 (by kernel_check_true)

def leaves32 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
