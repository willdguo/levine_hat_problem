import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced009
import Levine.RankFiveSigned.Priced010

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [21509, 25158, 10505, 6370, 1976, 16] diagram183 [] 0x543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [21509, 25110, 11561, 6626, 648, 16, 64] diagram184 [] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [21509, 25366, 11561, 6370, 712, 16] diagram185 [] 0x543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [21509, 25366, 11305, 6626, 712, 16] diagram186 [] 0x543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [21509, 25366, 11305, 6626, 664, 64] diagram187 [] 0x543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [21509, 25366, 11305, 6626, 648, 16, 64] diagram188 [] 0x6543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [25158, 10253, 21841, 6562, 1704, 16] diagram189 [] 0x543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [25158, 10253, 21825, 6562, 1720, 16] diagram190 [] 0x543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [25158, 10253, 21777, 6626, 1704, 16] diagram191 [] 0x543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [25158, 10253, 21761, 6626, 1720, 16] diagram192 [] 0x543210 (by kernel_check_true)

def leaves5 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9]

end Levine.RankFiveSigned
