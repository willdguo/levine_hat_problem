import Levine.RankSevenLiftBatch.Pruned
import Levine.RankSevenTwo.Quick
import Levine.RankSevenTwo.Page66

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def pricePath := Exceptions.pruned (prices true) 66 (page66.exceptional 66) 3

def graphPath := Exceptions.residual 66 (page66.exceptional 66)
  (atLeaf 66 (page66.quick 7)) 3

theorem merge (test : List ℕ → Bool) (n : ℕ) (path : List ℕ)
    (h0 : blocks 66 test n (0 :: path) = true)
    (h1 : blocks 66 test n (43690 :: path) = true)
    (h2 : blocks 66 test n (52428 :: path) = true)
    (h3 : blocks 66 test n (26214 :: path) = true)
    (h4 : blocks 66 test n (61680 :: path) = true)
    (h5 : blocks 66 test n (23130 :: path) = true)
    (h6 : blocks 66 test n (15420 :: path) = true)
    (h7 : blocks 66 test n (38550 :: path) = true)
    (h8 : blocks 66 test n (65280 :: path) = true)
    (h9 : blocks 66 test n (21930 :: path) = true)
    (h10 : blocks 66 test n (13260 :: path) = true)
    (h11 : blocks 66 test n (39270 :: path) = true)
    (h12 : blocks 66 test n (4080 :: path) = true)
    (h13 : blocks 66 test n (42330 :: path) = true)
    (h14 : blocks 66 test n (49980 :: path) = true)
    (h15 : blocks 66 test n (27030 :: path) = true) :
    blocks 66 test (n+1) path = true := by
  rw [blocks, show choices 66 = [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] by decide +kernel]
  simp only [List.all_cons, Bool.and_eq_true]
  exact ⟨h0, ⟨h1, ⟨h2, ⟨h3, ⟨h4, ⟨h5, ⟨h6, ⟨h7, ⟨h8, ⟨h9, ⟨h10, ⟨h11, ⟨h12, ⟨h13, ⟨h14, ⟨h15, rfl⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩

theorem combine
    (lower : blocks 66 pricePath 4 [] = true)
    (extra : blocks 66 graphPath 4 [] = true) :
    hybrid (prices true) 66 (page66.check 7) = true :=
  split_pruned (prices true) 66 (page66.exceptional 66) (atLeaf 66 (page66.check 7))
    3 4 [] lower (Page.from_blocks page66 66 7 4 extra)

end Levine.RankSeven.Two.Full
