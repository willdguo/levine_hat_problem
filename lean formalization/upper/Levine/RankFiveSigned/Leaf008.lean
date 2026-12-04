import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced017
import Levine.RankFiveSigned.Priced018
import Levine.RankFiveSigned.Priced019
import Levine.RankFiveSigned.Priced020
import Levine.RankFiveSigned.Terminals00

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [21641, 10845, 6566, 24578, 16, 1632, 256] diagram248 [0, 1, 0, 3, 0, 1, 0] 0x6345210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [6190, 152, 10961, 21825, 26150, 256] diagram249 [] 0x543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [6190, 136, 21841, 10961, 24582, 1568, 256] diagram250 [] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [6190, 136, 21841, 10949, 26146, 272] diagram251 [] 0x543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [6190, 136, 21841, 10945, 26150, 272] diagram252 [] 0x543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [6190, 136, 21841, 10901, 24578, 1632, 256] diagram253 [] 0x6543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [6190, 136, 21841, 10901, 24834, 1632] diagram4 [] 0x543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [6190, 136, 21841, 10897, 24582, 1632, 256] diagram254 [] 0x6543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [6190, 136, 21841, 10897, 24582, 1888] diagram255 [] 0x543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [6190, 136, 21841, 10897, 24838, 1632] diagram5 [] 0x543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [6190, 136, 10961, 21781, 24578, 1632, 256] diagram256 [] 0x6543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [6190, 136, 10961, 21781, 24834, 1632] diagram257 [] 0x543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [6190, 136, 10961, 21777, 24582, 1632, 256] diagram258 [] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [6190, 136, 10961, 21777, 24838, 1632] diagram259 [] 0x543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [6186, 136, 21845, 10961, 24582, 1568, 256] diagram260 [] 0x6543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [6186, 136, 21845, 10901, 24578, 1632, 256] diagram260 [0, 1, 0, 3, 0, 1, 0] 0x6453210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [6186, 136, 10965, 21841, 24582, 1568, 256] diagram261 [] 0x6543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [6186, 136, 10965, 21781, 24578, 1632, 256] diagram261 [0, 1, 0, 3, 0, 1, 0] 0x6453210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [11085, 136, 21841, 6306, 24582, 16, 1568] diagram262 [] 0x6543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [11085, 136, 21781, 6306, 24578, 16, 1632] diagram262 [0, 1, 0, 3, 0, 1, 0] 0x4563210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [11085, 136, 21521, 6626, 24582, 16, 1568] diagram263 [] 0x6543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [11085, 136, 21521, 6566, 24578, 16, 1632] diagram263 [0, 1, 0, 3, 0, 1, 0] 0x4563210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [21709, 10777, 6630, 24578, 16, 1568, 256] diagram264 [] 0x6543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [21709, 10777, 6626, 24582, 16, 1568, 256] diagram265 [] 0x6543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [21709, 10777, 6566, 24578, 16, 1632, 256] diagram265 [0, 1, 0, 3, 0, 1, 0] 0x6345210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [6254, 136, 21841, 10897, 24582, 1568, 256] diagram266 [] 0x6543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [6254, 136, 21841, 10897, 24582, 1824] diagram267 [] 0x543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [6254, 136, 10961, 21777, 24582, 1568, 256] diagram268 [] 0x6543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [6254, 136, 10961, 21777, 24582, 1824] diagram269 [] 0x543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [6254, 136, 10961, 21777, 24838, 1568] diagram270 [] 0x543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [6254, 136, 21781, 10897, 24578, 1632, 256] diagram266 [0, 1, 0, 3, 0, 1, 0] 0x6453210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [6254, 136, 21781, 10897, 24834, 1632] diagram267 [0, 1, 0, 3, 0, 1, 0] 0x453210 (by kernel_check_true)

def leaves8 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
