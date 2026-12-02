import Levine.FiveHatOldBlocks.Group02

namespace Levine.FiveHats.Joint.Old

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem rank_checked_3 : rank_checked_at 3 := rank_of_compact 3 (by decide +kernel)

theorem raw_checked_3 : raw_checked_at 3 := raw_of_compact 3 (by decide +kernel)

theorem rawHashes_3 : rawHashes 3 := by decide +kernel

theorem compactCandidates_3 : compactCandidates 3 := by decide +kernel

theorem positions_checked_3 : positions_checked_at 3 := by decide +kernel

theorem directions_checked_3 : directions_checked_at 3 := by decide +kernel

end Levine.FiveHats.Joint.Old
