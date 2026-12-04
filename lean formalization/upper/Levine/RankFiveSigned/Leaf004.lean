import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced005
import Levine.RankFiveSigned.Priced006
import Levine.RankFiveSigned.Priced007
import Levine.RankFiveSigned.Priced008
import Levine.RankFiveSigned.Priced009

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [26214, 21509, 10265, 6626, 648, 16, 256] diagram151 [] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [21781, 6374, 11305, 25154, 904, 16] diagram152 [] 0x543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [21781, 6310, 11305, 25154, 968, 16] diagram153 [] 0x543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [21781, 6310, 10505, 26210, 712, 16] diagram154 [] 0x543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [21781, 25158, 11305, 6562, 712, 16] diagram155 [] 0x543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [21781, 25094, 11561, 6370, 712, 16] diagram156 [] 0x543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [21781, 25094, 11305, 6626, 712, 16] diagram157 [] 0x543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [21781, 10253, 6626, 25154, 1704, 16] diagram158 [] 0x543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [21781, 10253, 6562, 25154, 1768, 16] diagram159 [] 0x543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [26150, 21509, 10329, 6626, 904, 16] diagram160 [] 0x543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [26150, 21509, 10329, 6626, 664, 256] diagram161 [] 0x543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [26150, 21509, 10329, 6626, 648, 16, 256] diagram162 [] 0x6543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [26150, 10253, 21841, 6370, 904, 16] diagram163 [] 0x543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [26150, 10253, 21585, 6626, 904, 16] diagram164 [] 0x543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [26150, 10253, 21585, 6562, 968, 16] diagram165 [] 0x543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [6566, 21573, 10505, 26146, 728, 16] diagram166 [] 0x543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [6566, 21525, 11305, 25154, 968, 16] diagram167 [] 0x543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [6566, 21525, 10505, 26210, 712, 16] diagram168 [] 0x543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [6566, 21509, 10505, 26210, 728, 16] diagram169 [] 0x543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [6566, 21509, 10329, 26210, 904, 16] diagram170 [] 0x543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [6566, 25158, 21761, 11305, 728, 16] diagram171 [] 0x543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [6566, 25094, 21841, 11305, 712, 16] diagram172 [] 0x543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [6566, 25094, 21825, 11305, 728, 16] diagram173 [] 0x543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [6566, 10253, 21841, 25154, 1704, 16] diagram174 [] 0x543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [6566, 10253, 21585, 26210, 904, 16] diagram175 [] 0x543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [21765, 6310, 11305, 25154, 984, 16] diagram176 [] 0x543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [21765, 10253, 6626, 25154, 1720, 16] diagram177 [] 0x543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [21765, 10253, 6562, 25154, 1784, 16] diagram178 [] 0x543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [21525, 25158, 11561, 6370, 904, 16] diagram179 [] 0x543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [21525, 25158, 10505, 6370, 1960, 16] diagram180 [] 0x543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [6310, 25158, 11561, 21585, 904, 16] diagram181 [] 0x543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [21509, 25158, 11561, 6370, 920, 16] diagram182 [] 0x543210 (by kernel_check_true)

def leaves4 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
