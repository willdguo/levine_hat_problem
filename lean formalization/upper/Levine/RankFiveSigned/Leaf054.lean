import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced082
import Levine.RankFiveSigned.Priced083
import Levine.RankFiveSigned.Priced084
import Levine.RankFiveSigned.Priced085
import Levine.RankFiveSigned.Terminals14

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [19275, 11429, 24594, 100, 4120, 4480, 1536] diagram766 [] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [19635, 11085, 24578, 4, 4104, 16, 96, 4480, 1536] diagram767 [] 0x876543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [19635, 11085, 24578, 20, 4104, 96, 4480, 1536] diagram768 [] 0x76543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [19635, 11085, 24578, 100, 4104, 16, 4480, 1536] diagram769 [] 0x76543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [19635, 11085, 24578, 1540, 4104, 16, 96, 4480] diagram85 [] 0x76543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [19635, 11085, 24578, 4108, 16, 96, 4480, 1536] diagram770 [] 0x76543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [19635, 11085, 24578, 4484, 4104, 16, 96, 1536] diagram771 [] 0x76543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [19635, 11085, 24594, 4, 4104, 96, 4480, 1536] diagram772 [] 0x76543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [19635, 11085, 24594, 1540, 4104, 96, 4480] diagram773 [] 0x6543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [19635, 11081, 24582, 4, 4104, 16, 96, 4480, 1536] diagram774 [] 0x876543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [19635, 11081, 24582, 20, 4104, 96, 4480, 1536] diagram775 [] 0x76543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [19635, 11081, 24582, 100, 4104, 16, 4480, 1536] diagram776 [] 0x76543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [19635, 11081, 24582, 1540, 4104, 16, 96, 4480] diagram777 [] 0x76543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [19635, 11101, 24578, 4, 4104, 96, 4480, 1536] diagram778 [] 0x76543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [19635, 11101, 24578, 4484, 4104, 96, 1536] diagram779 [] 0x6543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [19635, 11097, 24582, 4, 4104, 96, 4480, 1536] diagram780 [] 0x76543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [19635, 11097, 24582, 1540, 4104, 96, 4480] diagram781 [] 0x6543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [19635, 15189, 24578, 4, 392, 4104, 96, 1536] diagram782 [] 0x76543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [11561, 19155, 24582, 4, 4104, 16, 96, 4480, 1536] diagram783 [] 0x876543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [11561, 19155, 24582, 100, 4104, 16, 4480, 1536] diagram784 [] 0x76543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [11561, 19155, 24582, 1540, 4104, 16, 96, 4480] diagram785 [] 0x76543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [10961, 19755, 24582, 4, 4104, 16, 96, 4480, 1536] diagram786 [] 0x876543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [10961, 19755, 24582, 100, 4104, 16, 4480, 1536] diagram787 [] 0x76543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [10961, 19755, 24582, 1540, 4104, 16, 96, 4480] diagram788 [] 0x76543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [10961, 19771, 24582, 4, 4104, 96, 4480, 1536] diagram789 [] 0x76543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [10961, 19771, 24582, 1540, 4104, 96, 4480] diagram790 [] 0x6543210 (by kernel_check_true)

def leaves54 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25]

end Levine.RankFiveSigned
