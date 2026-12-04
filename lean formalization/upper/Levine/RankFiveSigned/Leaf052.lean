import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced078
import Levine.RankFiveSigned.Terminals13

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [19275, 13493, 10, 4, 16, 96, 24960, 1536, 6144] diagram78 [] 0x876543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [21813, 10955, 10, 4, 16, 96, 24960, 1536, 6144] diagram79 [] 0x876543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [13139, 19629, 10, 4, 16, 96, 24960, 1536, 6144] diagram80 [] 0x876543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [19243, 13525, 10, 4, 16, 96, 24960, 1536, 6144] diagram81 [] 0x876543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [21333, 11435, 386, 4, 24584, 16, 96, 1536, 6144] diagram734 [] 0x876543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [13619, 19149, 386, 4, 24584, 16, 96, 1536, 6144] diagram82 [] 0x876543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [19787, 12981, 386, 4, 24584, 16, 96, 1536, 6144] diagram83 [] 0x876543210 (by kernel_check_true)

def leaves52 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6]

end Levine.RankFiveSigned
