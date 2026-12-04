import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced026
import Levine.RankFiveSigned.Priced027
import Levine.RankFiveSigned.Priced028

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [19635, 20481, 12638, 1284, 680, 64, 10752] diagram321 [] 0x6543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [19635, 20481, 12622, 1284, 744, 16, 10752] diagram322 [] 0x6543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [19635, 20481, 12622, 1284, 696, 64, 10752] diagram323 [] 0x6543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [19635, 20481, 12622, 1284, 680, 16, 64, 10752] diagram324 [] 0x76543210 (by kernel_check_true)

private def leaf4 : Leaf :=
  closeLeaf [19635, 20481, 12622, 1284, 680, 16, 10816] diagram325 [] 0x6543210 (by kernel_check_true)

private def leaf5 : Leaf :=
  closeLeaf [19635, 20481, 12622, 1284, 680, 10768, 64] diagram326 [] 0x6543210 (by kernel_check_true)

private def leaf6 : Leaf :=
  closeLeaf [13531, 20481, 18742, 1284, 680, 64, 10752] diagram327 [] 0x6543210 (by kernel_check_true)

private def leaf7 : Leaf :=
  closeLeaf [20481, 25691, 6630, 1284, 680, 16, 10752] diagram328 [] 0x6543210 (by kernel_check_true)

private def leaf8 : Leaf :=
  closeLeaf [20481, 7267, 24990, 1284, 744, 16, 10752] diagram329 [] 0x6543210 (by kernel_check_true)

private def leaf9 : Leaf :=
  closeLeaf [20481, 7267, 24990, 1284, 696, 64, 10752] diagram330 [] 0x6543210 (by kernel_check_true)

private def leaf10 : Leaf :=
  closeLeaf [20481, 7267, 24990, 1284, 680, 16, 64, 10752] diagram331 [] 0x76543210 (by kernel_check_true)

private def leaf11 : Leaf :=
  closeLeaf [20481, 7267, 24990, 1284, 680, 16, 10816] diagram332 [] 0x6543210 (by kernel_check_true)

private def leaf12 : Leaf :=
  closeLeaf [20481, 7267, 24990, 1284, 680, 10768, 64] diagram333 [] 0x6543210 (by kernel_check_true)

private def leaf13 : Leaf :=
  closeLeaf [20481, 7267, 25054, 1284, 680, 16, 10752] diagram334 [] 0x6543210 (by kernel_check_true)

def leaves21 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3, leaf4, leaf5, leaf6, leaf7, leaf8, leaf9, leaf10, leaf11, leaf12, leaf13]

end Levine.RankFiveSigned
