import Levine.FiveHatOldBlocks.Group00

namespace Levine.FiveHats.Joint.Old

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem rank_checked_1 : rank_checked_at 1 := rank_of_compact 1 (by decide +kernel)

theorem raw_checked_1 : raw_checked_at 1 := raw_of_compact 1 (by decide +kernel)

theorem rawHashes_1 : rawHashes 1 := by decide +kernel

theorem compactCandidates_1 : compactCandidates 1 := by decide +kernel

theorem positions_checked_1 : positions_checked_at 1 := by decide +kernel

theorem directions_checked_1 : directions_checked_at 1 := by decide +kernel

end Levine.FiveHats.Joint.Old
