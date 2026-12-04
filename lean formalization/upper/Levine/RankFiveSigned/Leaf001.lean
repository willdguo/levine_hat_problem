import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced003
import Levine.RankFiveSigned.Priced004
import Levine.RankFiveSigned.Priced005

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26210, 6562, 20485, 10333, 648, 16, 1280] diagram133 [] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [26210, 6534, 20485, 10361, 648, 16, 1280] diagram134 [] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [26210, 6530, 20485, 10365, 648, 16, 1280] diagram135 [] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [26178, 6562, 21781, 10253, 744, 16] diagram136 [] 0x543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [26178, 6562, 21765, 10253, 760, 16] diagram137 [] 0x543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [26178, 6562, 21765, 10333, 680, 16] diagram138 [] 0x543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [26178, 6562, 20485, 10333, 1960, 16] diagram139 [] 0x543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [26178, 6562, 20485, 10333, 680, 16, 1280] diagram140 [] 0x6543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [26178, 6578, 11533, 20485, 680, 16, 64] diagram141 [] 0x6543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [26150, 6562, 11529, 20565, 712, 16] diagram142 [] 0x543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [26150, 6562, 11529, 20549, 728, 16] diagram143 [] 0x543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [26150, 6562, 20561, 10253, 1992, 16] diagram144 [] 0x543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [26146, 6550, 20485, 10361, 648, 1344] diagram145 [] 0x543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [25442, 7318, 11561, 20485, 648, 16, 64] diagram146 [] 0x6543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [25442, 7318, 11533, 20481, 680, 16, 64] diagram147 [] 0x6543210 (by kernel_check_true)

def leaves1 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14]

end Levine.RankFiveSigned
