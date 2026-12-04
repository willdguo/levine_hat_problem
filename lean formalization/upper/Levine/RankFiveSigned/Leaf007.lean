import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced014
import Levine.RankFiveSigned.Priced015
import Levine.RankFiveSigned.Priced016
import Levine.RankFiveSigned.Priced017
import Levine.RankFiveSigned.Terminals00

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [11021, 136, 21777, 6370, 24582, 1648] diagram225 [] 0x543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [11021, 136, 21777, 6370, 24598, 1632] diagram226 [] 0x543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [11021, 136, 21585, 6626, 24582, 16, 1568] diagram1 [] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [11021, 136, 21585, 6626, 24582, 1584] diagram227 [] 0x543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [11021, 136, 21585, 6566, 24578, 16, 1632] diagram228 [] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [11021, 136, 21585, 6566, 24578, 1648] diagram229 [] 0x543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [11021, 136, 21585, 6562, 24582, 16, 1632] diagram230 [] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [11021, 136, 21585, 6562, 24582, 1648] diagram231 [] 0x543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [11021, 136, 21585, 6562, 24598, 1632] diagram232 [] 0x543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [21645, 6250, 10961, 24582, 272, 1568, 256] diagram233 [] 0x6543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [21645, 6250, 10961, 24582, 1840, 256] diagram234 [] 0x543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [21645, 6250, 10901, 24578, 272, 1632, 256] diagram235 [] 0x6543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [21645, 6250, 10901, 24578, 272, 1888] diagram236 [] 0x543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [21645, 6250, 11157, 24578, 272, 1632] diagram237 [] 0x543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [21645, 10841, 6626, 24582, 16, 1568, 256] diagram238 [] 0x6543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [21645, 10841, 6626, 24582, 16, 1824] diagram239 [] 0x543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [21645, 10841, 6566, 24578, 16, 1632, 256] diagram240 [] 0x6543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [21645, 10841, 6562, 24582, 16, 1632, 256] diagram241 [] 0x6543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [21645, 10841, 6562, 24582, 16, 1888] diagram242 [] 0x543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [21645, 10841, 6562, 24582, 1648, 256] diagram243 [] 0x543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [11017, 392, 21585, 6374, 24582, 1584] diagram244 [] 0x543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [11017, 392, 21525, 6374, 24594, 1632] diagram244 [0, 1, 0, 3, 0, 1, 0] 0x453210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [11017, 136, 21841, 6374, 24582, 16, 1568] diagram245 [] 0x6543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [11017, 136, 21841, 6374, 24582, 1584] diagram2 [] 0x543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [11017, 136, 21781, 6374, 24578, 16, 1632] diagram245 [0, 1, 0, 3, 0, 1, 0] 0x4563210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [11017, 136, 21781, 6374, 24594, 1632] diagram2 [0, 1, 0, 3, 0, 1, 0] 0x453210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [11017, 136, 21589, 6626, 24582, 16, 1568] diagram3 [] 0x6543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [11017, 136, 21589, 6626, 24582, 1584] diagram246 [] 0x543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [11017, 136, 21589, 6566, 24578, 16, 1632] diagram3 [0, 1, 0, 3, 0, 1, 0] 0x4563210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [11017, 136, 21589, 6566, 24594, 1632] diagram246 [0, 1, 0, 3, 0, 1, 0] 0x453210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [21641, 10845, 6630, 24578, 16, 1568, 256] diagram247 [] 0x6543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [21641, 10845, 6626, 24582, 16, 1568, 256] diagram248 [] 0x6543210 (by kernel_check_true)

def leaves7 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
