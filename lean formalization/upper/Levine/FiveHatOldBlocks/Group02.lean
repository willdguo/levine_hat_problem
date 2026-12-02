import Levine.FiveHatOldBlocks.Group01

namespace Levine.FiveHats.Joint.Old

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem rank_checked_2 : rank_checked_at 2 := rank_of_compact 2 (by decide +kernel)

theorem raw_checked_2 : raw_checked_at 2 := raw_of_compact 2 (by decide +kernel)

theorem rawHashes_2 : rawHashes 2 := by decide +kernel

theorem compactCandidates_2 : compactCandidates 2 := by decide +kernel

theorem positions_checked_2 : positions_checked_at 2 := by decide +kernel

theorem directions_checked_2 : directions_checked_at 2 := by decide +kernel

end Levine.FiveHats.Joint.Old
