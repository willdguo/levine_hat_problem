import Levine.AnchorPricePhysical
import Levine.AnchorPrices.Row00
import Levine.AnchorPrices.Row01
import Levine.AnchorPrices.Row02
import Levine.AnchorPrices.Row03
import Levine.AnchorPrices.Row05
import Levine.AnchorPrices.Row06
import Levine.AnchorPrices.Row07
import Levine.AnchorPrices.Row08

namespace Levine.AnchorPrice

open Anchor CutSpace FiniteGame GraphRelabel Terminal

/-- The eight signed records with a nonlinear competing anchor, in the
order of the published certificate packet. -/
def signatures : List Signature := [
  ⟨183,[13107,20481,19662,4,680,80,1280,10240]⟩,
  ⟨0,[26214,6585,8385,10,4,16656,2560,5120]⟩,
  ⟨474,[20481,7779,24990,4,680,80,1280,10240]⟩,
  ⟨0,[26214,6585,8385,10,4,16,16640,2560,5120]⟩,
  ⟨768,[1,6555,26214,20,40,64,640,1280,10240,20480]⟩,
  ⟨394,[1281,13107,19662,4,40,16,64,640,10240,20480]⟩,
  ⟨138,[1281,6555,26214,4,40,16,64,640,10240,20480]⟩,
  ⟨768,[1,6555,26214,4,40,16,64,640,1280,10240,20480]⟩]

def records : List AnchorPrice.Verified := [Data.row0,Data.row1,Data.row2,Data.row3,
  Data.row5,Data.row6,Data.row7,Data.row8]

theorem records_match : records.map AnchorPrice.Verified.signature=signatures := by rfl

/-- A physical high strategy cannot produce any of these eight signed
graphs at an exterior above 16/5. The exposing change of basis, gauge,
and global reversal are arbitrary. -/
theorem excludes_of_mem {s : Signature} (hs : s∈signatures) {n : ℕ} (hn : 0<n)
    (g : Strategy n) (high : 2/5<bestValue hn g) (T : Three →ₗ[Bit] Observations n)
    (hT : Maximizes (halfRange hn g) T) (y : Observations n) (c : GraphRelabel.Change)
    (occurs : let i := OrderedChart.head hn g (extend T y)
              let j := OrderedChart.tail hn g (extend T y)
              s.Realizes (c.head i j) (c.head j i)) : exterior (halfRange hn g) T y≤16/5 := by
  rw [← records_match] at hs
  obtain ⟨V,_,rfl⟩ := List.mem_map.mp hs
  exact V.physical_excludes hn g high T hT y c occurs

end Levine.AnchorPrice
