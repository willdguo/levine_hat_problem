import Levine.FiveHatOldBlocks.Group09

/-! Complete coverage of the old basis, hat-permutation, and signed-arrow tests. -/

namespace Levine.FiveHats.Joint.Old

theorem rank_checked (a : Fin 5) : rank_checked_at a := by
  fin_cases a
  · exact rank_checked_0
  · exact rank_checked_1
  · exact rank_checked_2
  · exact rank_checked_3
  · exact rank_checked_4

theorem raw_checked (c : Base) : raw_checked_at c := by
  fin_cases c
  · exact raw_checked_0
  · exact raw_checked_1
  · exact raw_checked_2
  · exact raw_checked_3
  · exact raw_checked_4
  · exact raw_checked_5
  · exact raw_checked_6
  · exact raw_checked_7
  · exact raw_checked_8
  · exact raw_checked_9

private theorem all_hashes (c : Base) : rawHashes c := by
  fin_cases c
  · exact rawHashes_0
  · exact rawHashes_1
  · exact rawHashes_2
  · exact rawHashes_3
  · exact rawHashes_4
  · exact rawHashes_5
  · exact rawHashes_6
  · exact rawHashes_7
  · exact rawHashes_8
  · exact rawHashes_9

theorem candidates_checked (b : Base) : candidates_checked_at b := by
  apply candidates_of_compact all_hashes
  fin_cases b
  · exact compactCandidates_0
  · exact compactCandidates_1
  · exact compactCandidates_2
  · exact compactCandidates_3
  · exact compactCandidates_4
  · exact compactCandidates_5
  · exact compactCandidates_6
  · exact compactCandidates_7
  · exact compactCandidates_8
  · exact compactCandidates_9

theorem positions_checked (b : Base) : positions_checked_at b := by
  fin_cases b
  · exact positions_checked_0
  · exact positions_checked_1
  · exact positions_checked_2
  · exact positions_checked_3
  · exact positions_checked_4
  · exact positions_checked_5
  · exact positions_checked_6
  · exact positions_checked_7
  · exact positions_checked_8
  · exact positions_checked_9

theorem directions_checked (b : Base) : directions_checked_at b := by
  fin_cases b
  · exact directions_checked_0
  · exact directions_checked_1
  · exact directions_checked_2
  · exact directions_checked_3
  · exact directions_checked_4
  · exact directions_checked_5
  · exact directions_checked_6
  · exact directions_checked_7
  · exact directions_checked_8
  · exact directions_checked_9

end Levine.FiveHats.Joint.Old
