import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced028
import Levine.RankFiveSigned.Priced029
import Levine.RankFiveSigned.Priced030
import Levine.RankFiveSigned.Priced031
import Levine.RankFiveSigned.Priced032

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [13107, 3393, 25742, 68, 680, 16, 22528] diagram335 [] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [13107, 3329, 25806, 4, 680, 16, 64, 22528] diagram336 [] 0x76543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [13107, 2129, 25742, 4, 680, 22592, 1280] diagram337 [] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [13107, 2129, 25742, 68, 680, 1280, 22528] diagram338 [] 0x6543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [13107, 2117, 25802, 4, 680, 16, 1280, 22528] diagram339 [] 0x76543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [13107, 2117, 25802, 20, 680, 1280, 22528] diagram340 [] 0x6543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [13107, 2117, 25802, 1284, 680, 16, 22528] diagram341 [] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [13107, 2113, 25758, 4, 680, 1344, 22528] diagram342 [] 0x6543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [13107, 2113, 25742, 4, 680, 16, 1344, 22528] diagram343 [] 0x76543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [13107, 2113, 25742, 1348, 680, 16, 22528] diagram344 [] 0x6543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [13107, 2113, 25742, 684, 16, 1344, 22528] diagram345 [] 0x6543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [13107, 2113, 25806, 4, 680, 16, 1280, 22528] diagram346 [] 0x76543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [13107, 2113, 25806, 684, 16, 1280, 22528] diagram347 [] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [13107, 2069, 25802, 4, 680, 64, 1280, 22528] diagram348 [] 0x76543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [13107, 2069, 25802, 68, 680, 1280, 22528] diagram349 [] 0x6543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [13107, 2069, 25802, 1284, 680, 64, 22528] diagram350 [] 0x6543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [13107, 2065, 25806, 4, 680, 64, 1280, 22528] diagram351 [] 0x76543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [13107, 2065, 25806, 684, 64, 1280, 22528] diagram352 [] 0x6543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [13107, 2053, 25802, 4, 744, 16, 1280, 22528] diagram353 [] 0x76543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [13107, 2053, 25802, 4, 696, 64, 1280, 22528] diagram354 [] 0x76543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [13107, 2053, 25802, 4, 680, 16, 64, 1280, 22528] diagram355 [] 0x876543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [13107, 2053, 25802, 20, 1960, 64, 22528] diagram356 [] 0x6543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [13107, 2053, 25802, 20, 744, 1280, 22528] diagram357 [] 0x6543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [13107, 2053, 25802, 20, 680, 64, 1280, 22528] diagram358 [] 0x76543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [13107, 2053, 25802, 68, 1960, 16, 22528] diagram359 [] 0x6543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [13107, 2053, 25802, 68, 696, 1280, 22528] diagram360 [] 0x6543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [13107, 2053, 25802, 68, 680, 16, 1280, 22528] diagram361 [] 0x76543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [13107, 2053, 25802, 1284, 744, 16, 22528] diagram362 [] 0x6543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [13107, 2053, 25802, 1284, 696, 64, 22528] diagram363 [] 0x6543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [13107, 2053, 25802, 1284, 680, 16, 64, 22528] diagram364 [] 0x76543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [13107, 2053, 25802, 1284, 680, 16, 22592] diagram365 [] 0x6543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [13107, 2053, 25802, 1284, 680, 22544, 64] diagram366 [] 0x6543210 (by kernel_check_true)

def leaves22 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
