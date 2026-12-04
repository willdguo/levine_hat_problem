import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced010
import Levine.RankFiveSigned.Priced011
import Levine.RankFiveSigned.Priced012
import Levine.RankFiveSigned.Priced013
import Levine.RankFiveSigned.Priced014

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [2024, 6250, 10901, 21521, 24582, 256] diagram193 [] 0x543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [24970, 6202, 10901, 21573, 1632, 256] diagram194 [] 0x543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [24970, 6190, 10961, 21525, 1632, 256] diagram195 [] 0x543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [24970, 6266, 10901, 21509, 1632, 256] diagram196 [] 0x543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [1768, 11021, 21585, 6562, 24582, 16] diagram197 [] 0x543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [1768, 11081, 21525, 6562, 24582, 16] diagram198 [] 0x543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [1768, 6250, 21781, 10897, 24582, 256] diagram199 [] 0x543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [1768, 6250, 10901, 21777, 24582, 256] diagram200 [] 0x543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [24714, 11017, 21781, 6374, 16, 1632] diagram201 [] 0x543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [24714, 11017, 21589, 6566, 16, 1632] diagram202 [] 0x543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [24714, 11017, 21589, 6310, 272, 1632] diagram203 [] 0x543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [24714, 6190, 21841, 10901, 1632, 256] diagram204 [] 0x543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [24714, 6190, 10961, 21781, 1632, 256] diagram205 [] 0x543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [24714, 11081, 21781, 6310, 16, 1632] diagram206 [] 0x543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [24714, 11081, 21525, 6566, 16, 1632] diagram207 [] 0x543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [24714, 6254, 21781, 10897, 1632, 256] diagram208 [] 0x543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [24714, 6254, 10901, 21777, 1632, 256] diagram209 [] 0x543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [11021, 21705, 6386, 24582, 16, 1568, 256] diagram210 [] 0x6543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [11021, 392, 21525, 6370, 24594, 1632] diagram211 [] 0x543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [11021, 21721, 6310, 24578, 272, 1632] diagram212 [] 0x543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [11021, 152, 21569, 6626, 24582, 16, 1568] diagram213 [] 0x6543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [11021, 152, 21569, 6626, 24582, 1584] diagram214 [] 0x543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [11021, 152, 21569, 6566, 24578, 16, 1632] diagram215 [] 0x6543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [11021, 152, 21569, 6566, 24578, 1648] diagram216 [] 0x543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [11021, 152, 21569, 6562, 24582, 16, 1632] diagram217 [] 0x6543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [11021, 152, 21569, 6562, 24582, 1648] diagram218 [] 0x543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [11021, 152, 21569, 6562, 24598, 1632] diagram219 [] 0x543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [11021, 152, 21569, 6582, 24578, 1632] diagram220 [] 0x543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [11021, 136, 21841, 6370, 24582, 16, 1568] diagram221 [] 0x6543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [11021, 136, 21841, 6370, 24582, 1584] diagram222 [] 0x543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [11021, 136, 21781, 6370, 24578, 16, 1632] diagram223 [] 0x6543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [11021, 136, 21777, 6370, 24582, 16, 1632] diagram224 [] 0x6543210 (by kernel_check_true)

def leaves6 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
