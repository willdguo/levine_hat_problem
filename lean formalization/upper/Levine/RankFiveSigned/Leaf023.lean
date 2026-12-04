import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced032
import Levine.RankFiveSigned.Priced033
import Levine.RankFiveSigned.Priced034
import Levine.RankFiveSigned.Priced035
import Levine.RankFiveSigned.Priced036

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [13107, 2053, 25802, 748, 16, 1280, 22528] diagram367 [] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [13107, 2053, 25802, 700, 64, 1280, 22528] diagram368 [] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [13107, 2053, 25802, 684, 16, 64, 1280, 22528] diagram369 [] 0x76543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [13107, 2049, 25758, 4, 680, 64, 1344, 22528] diagram370 [] 0x76543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [13107, 2049, 25758, 4, 680, 1344, 22592] diagram371 [] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [13107, 2049, 25758, 68, 680, 1344, 22528] diagram372 [] 0x6543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [13107, 2049, 25758, 1348, 680, 64, 22528] diagram373 [] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [13107, 2049, 25742, 4, 680, 80, 22592, 1280] diagram374 [] 0x76543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [13107, 2049, 25742, 20, 680, 1344, 22592] diagram375 [] 0x6543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [13107, 2049, 25742, 68, 680, 16, 1344, 22528] diagram376 [] 0x76543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [13107, 2049, 25742, 68, 680, 80, 1280, 22528] diagram377 [] 0x76543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [13107, 2049, 25742, 684, 80, 22592, 1280] diagram378 [] 0x6543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [13107, 2049, 25822, 4, 680, 64, 1280, 22528] diagram379 [] 0x76543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [13107, 2049, 25822, 68, 680, 1280, 22528] diagram380 [] 0x6543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [13107, 2049, 25822, 1284, 680, 64, 22528] diagram381 [] 0x6543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [13107, 2049, 25806, 4, 744, 16, 1280, 22528] diagram382 [] 0x76543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [13107, 2049, 25806, 4, 696, 64, 1280, 22528] diagram383 [] 0x76543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [13107, 2049, 25806, 4, 680, 16, 64, 1280, 22528] diagram384 [] 0x876543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [13107, 2049, 25806, 4, 680, 16, 22592, 1280] diagram385 [] 0x76543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [13107, 2049, 25806, 4, 680, 22544, 64, 1280] diagram386 [] 0x76543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [13107, 2049, 25806, 20, 744, 1280, 22528] diagram387 [] 0x6543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [13107, 2049, 25806, 20, 680, 64, 1280, 22528] diagram388 [] 0x76543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [13107, 2049, 25806, 68, 696, 1280, 22528] diagram389 [] 0x6543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [13107, 2049, 25806, 68, 680, 16, 1280, 22528] diagram390 [] 0x76543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [13107, 2049, 25806, 1284, 744, 16, 22528] diagram391 [] 0x6543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [13107, 2049, 25806, 1284, 696, 64, 22528] diagram392 [] 0x6543210 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [13107, 2049, 25806, 1284, 680, 16, 64, 22528] diagram393 [] 0x76543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [13107, 2049, 25806, 684, 16, 64, 1280, 22528] diagram394 [] 0x76543210 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [13107, 2049, 25802, 4, 22532, 680, 16, 64, 1280] diagram395 [] 0x876543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [13107, 2049, 25802, 20, 22532, 744, 1280] diagram396 [] 0x6543210 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [13107, 2049, 25802, 20, 22532, 680, 64, 1280] diagram397 [] 0x76543210 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [13107, 2049, 25802, 20, 22596, 680, 1280] diagram398 [] 0x6543210 (by kernel_check_true)

def leaves23 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
