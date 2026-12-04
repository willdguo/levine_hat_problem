import Levine.RankFiveSigned.Leaf
import Levine.RankFiveSigned.Priced026

namespace Levine.RankFiveSigned

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768

private def leaf0 : Leaf :=
  closeLeaf [19275, 21761, 13462, 4, 680, 16, 10272, 64] diagram317 [] 0x76543210 (by kernel_check_true)

private def leaf1 : Leaf :=
  closeLeaf [21761, 7747, 24990, 4, 680, 16, 10272, 64] diagram318 [] 0x76543210 (by kernel_check_true)

private def leaf2 : Leaf :=
  closeLeaf [19995, 20481, 12742, 1284, 680, 16, 10272, 64] diagram319 [] 0x76543210 (by kernel_check_true)

private def leaf3 : Leaf :=
  closeLeaf [20481, 6931, 25806, 1284, 680, 16, 10272, 64] diagram320 [] 0x76543210 (by kernel_check_true)

def leaves20 : Array Leaf := #[leaf0, leaf1, leaf2, leaf3]

end Levine.RankFiveSigned
