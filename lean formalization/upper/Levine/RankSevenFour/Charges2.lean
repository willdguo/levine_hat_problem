import Levine.RankSevenFour.FastCharge

namespace Levine.RankSeven.Fourth

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem group0 : fastCharge 2 0 128 = true := by kernel_check_true
private theorem group1 : fastCharge 2 128 128 = true := by kernel_check_true
private theorem group2 : fastCharge 2 256 128 = true := by kernel_check_true
private theorem group3 : fastCharge 2 384 128 = true := by kernel_check_true
private theorem group4 : fastCharge 2 512 128 = true := by kernel_check_true
private theorem group5 : fastCharge 2 640 128 = true := by kernel_check_true
private theorem group6 : fastCharge 2 768 128 = true := by kernel_check_true
private theorem group7 : fastCharge 2 896 128 = true := by kernel_check_true
private theorem group8 : fastCharge 2 1024 128 = true := by kernel_check_true
private theorem group9 : fastCharge 2 1152 128 = true := by kernel_check_true
private theorem group10 : fastCharge 2 1280 128 = true := by kernel_check_true
private theorem group11 : fastCharge 2 1408 128 = true := by kernel_check_true
private theorem group12 : fastCharge 2 1536 128 = true := by kernel_check_true
private theorem group13 : fastCharge 2 1664 128 = true := by kernel_check_true
private theorem group14 : fastCharge 2 1792 128 = true := by kernel_check_true
private theorem group15 : fastCharge 2 1920 128 = true := by kernel_check_true

theorem bounds2 : Accurate 2 := by
  apply all_of_fast
  intro b
  fin_cases b
  · exact group0
  · exact group1
  · exact group2
  · exact group3
  · exact group4
  · exact group5
  · exact group6
  · exact group7
  · exact group8
  · exact group9
  · exact group10
  · exact group11
  · exact group12
  · exact group13
  · exact group14
  · exact group15

end Levine.RankSeven.Fourth
