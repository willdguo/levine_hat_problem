import Levine.RankSevenThirteen.FullFirst

namespace Levine.RankSeven.Thirteen
open ChartWalsh LiftBatch

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem directions : choices 66 =
    [0, 43690, 52428, 26214, 61680, 23130, 15420, 38550, 65280, 21930, 13260, 39270, 4080, 42330, 49980, 27030] := by
  decide +kernel

private theorem full1 : slice prices 66 43690 = true := by kernel_check_true

private theorem full2 : slice prices 66 52428 = true := by kernel_check_true

private theorem full3 : slice prices 66 26214 = true := by kernel_check_true

private theorem full4 : slice prices 66 61680 = true := by kernel_check_true

private theorem full5 : slice prices 66 23130 = true := by kernel_check_true

private theorem full6 : slice prices 66 15420 = true := by kernel_check_true

private theorem full7 : slice prices 66 38550 = true := by kernel_check_true

private theorem full8 : slice prices 66 65280 = true := by kernel_check_true

private theorem full9 : slice prices 66 21930 = true := by kernel_check_true

private theorem full10 : slice prices 66 13260 = true := by kernel_check_true

private theorem full11 : slice prices 66 39270 = true := by kernel_check_true

private theorem full12 : slice prices 66 4080 = true := by kernel_check_true

private theorem full13 : slice prices 66 42330 = true := by kernel_check_true

private theorem full14 : slice prices 66 49980 = true := by kernel_check_true

private theorem full15 : slice prices 66 27030 = true := by kernel_check_true

theorem full : covered prices 66 = true := by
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

end Levine.RankSeven.Thirteen
