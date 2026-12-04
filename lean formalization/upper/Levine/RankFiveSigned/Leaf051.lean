import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Terminals10
import Levine.RankFiveSigned.Terminals11
import Levine.RankFiveSigned.Terminals12

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [21845, 10923, 24578, 4, 392, 16, 96, 1536, 6144] diagram63 [] 0x876543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [21845, 10923, 24578, 4, 392, 6160, 96, 1536] diagram64 [] 0x76543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [21845, 10923, 24578, 20, 392, 96, 1536, 6144] diagram65 [] 0x76543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [21845, 10923, 24578, 6148, 392, 16, 96, 1536] diagram64 [0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2] 0x76325410 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [21845, 10923, 24578, 6164, 392, 96, 1536] diagram66 [] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [21845, 10923, 386, 4, 24584, 16, 96, 1536, 6144] diagram63 [1] 0x786325410 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [21845, 10923, 386, 4, 24584, 1552, 96, 6144] diagram64 [0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [21845, 10923, 386, 20, 24584, 96, 1536, 6144] diagram65 [1] 0x67523410 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [21845, 10923, 386, 1540, 24584, 16, 96, 6144] diagram64 [1] 0x76325410 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [21845, 10923, 386, 1556, 24584, 96, 6144] diagram66 [0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0] 0x6543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [21845, 10923, 10, 4, 16, 96, 24960, 1536, 6144] diagram67 [] 0x876543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [13107, 19661, 24578, 4, 392, 16, 96, 1536, 6144] diagram68 [] 0x876543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [13107, 19661, 24578, 4, 392, 6160, 96, 1536] diagram69 [] 0x76543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [13107, 19661, 24578, 20, 392, 96, 1536, 6144] diagram70 [] 0x76543210 (by kernel_check_true)

private def leaf14 : Leaf :=
  closeLeaf [13107, 19661, 24578, 6148, 392, 16, 96, 1536] diagram71 [] 0x76543210 (by kernel_check_true)

private def leaf15 : Leaf :=
  closeLeaf [13107, 19661, 24578, 6164, 392, 96, 1536] diagram72 [] 0x6543210 (by kernel_check_true)

private def leaf16 : Leaf :=
  closeLeaf [13107, 19661, 386, 4, 24584, 16, 96, 1536, 6144] diagram68 [3, 0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0, 3] 0x786543210 (by kernel_check_true)

private def leaf17 : Leaf :=
  closeLeaf [13107, 19661, 386, 4, 24584, 1552, 96, 6144] diagram69 [3, 0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0, 3] 0x76543210 (by kernel_check_true)

private def leaf18 : Leaf :=
  closeLeaf [13107, 19661, 386, 20, 24584, 96, 1536, 6144] diagram70 [3, 0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0, 3] 0x67543210 (by kernel_check_true)

private def leaf19 : Leaf :=
  closeLeaf [13107, 19661, 386, 1540, 24584, 16, 96, 6144] diagram71 [3, 0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0, 3] 0x76543210 (by kernel_check_true)

private def leaf20 : Leaf :=
  closeLeaf [13107, 19661, 386, 1556, 24584, 96, 6144] diagram72 [3, 0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0, 3] 0x6543210 (by kernel_check_true)

private def leaf21 : Leaf :=
  closeLeaf [13107, 19661, 10, 4, 16, 96, 24960, 1536, 6144] diagram73 [] 0x876543210 (by kernel_check_true)

private def leaf22 : Leaf :=
  closeLeaf [19275, 13493, 24578, 4, 392, 16, 96, 1536, 6144] diagram74 [] 0x876543210 (by kernel_check_true)

private def leaf23 : Leaf :=
  closeLeaf [19275, 13493, 24578, 4, 392, 6160, 96, 1536] diagram75 [] 0x76543210 (by kernel_check_true)

private def leaf24 : Leaf :=
  closeLeaf [19275, 13493, 24578, 20, 392, 96, 1536, 6144] diagram76 [] 0x76543210 (by kernel_check_true)

private def leaf25 : Leaf :=
  closeLeaf [19275, 13493, 24578, 6148, 392, 16, 96, 1536] diagram75 [0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2] 0x76325410 (by kernel_check_true)

private def leaf26 : Leaf :=
  closeLeaf [19275, 13493, 24578, 6164, 392, 96, 1536] diagram77 [] 0x6543210 (by kernel_check_true)

private def leaf27 : Leaf :=
  closeLeaf [19275, 13493, 386, 4, 24584, 16, 96, 1536, 6144] diagram74 [1] 0x786325410 (by kernel_check_true)

private def leaf28 : Leaf :=
  closeLeaf [19275, 13493, 386, 4, 24584, 1552, 96, 6144] diagram75 [0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0] 0x76543210 (by kernel_check_true)

private def leaf29 : Leaf :=
  closeLeaf [19275, 13493, 386, 20, 24584, 96, 1536, 6144] diagram76 [1] 0x67523410 (by kernel_check_true)

private def leaf30 : Leaf :=
  closeLeaf [19275, 13493, 386, 1540, 24584, 16, 96, 6144] diagram75 [1] 0x76325410 (by kernel_check_true)

private def leaf31 : Leaf :=
  closeLeaf [19275, 13493, 386, 1556, 24584, 96, 6144] diagram77 [1] 0x6523410 (by kernel_check_true)

def leaves51 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13, leaf14, leaf15, leaf16, leaf17, leaf18, leaf19, leaf20, leaf21, leaf22, leaf23, leaf24, leaf25, leaf26, leaf27, leaf28, leaf29, leaf30, leaf31]

end Levine.RankFiveSigned
