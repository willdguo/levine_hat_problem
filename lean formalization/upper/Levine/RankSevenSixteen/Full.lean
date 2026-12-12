import Levine.RankSevenSixteen.FullFirst
import Levine.RankSevenSixteen.Full1
import Levine.RankSevenSixteen.Full5
import Levine.RankSevenSixteen.Full9
import Levine.RankSevenSixteen.Full13

namespace Levine.RankSeven.Sixteen
open ChartWalsh LiftBatch

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem directions : choices 66 =
    [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] := by
  decide +kernel

theorem full : covered (prices true) 66 = true := by
  apply covered_of_slices
  intro d hd
  rw [directions] at hd
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hd
  rcases hd with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact first
  · exact full1
  · exact full2
  · exact full3
  · exact full4
  · exact full5
  · exact full6
  · exact full7
  · exact full8
  · exact full9
  · exact full10
  · exact full11
  · exact full12
  · exact full13
  · exact full14
  · exact full15

end Levine.RankSeven.Sixteen
