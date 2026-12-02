import Levine.FiveHatOldBlocks.Group03

namespace Levine.FiveHats.Joint.Old

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem rank_checked_4 : rank_checked_at 4 := rank_of_compact 4 (by decide +kernel)

theorem raw_checked_4 : raw_checked_at 4 := raw_of_compact 4 (by decide +kernel)

theorem rawHashes_4 : rawHashes 4 := by decide +kernel

theorem compactCandidates_4 : compactCandidates 4 := by decide +kernel

theorem positions_checked_4 : positions_checked_at 4 := by decide +kernel

theorem directions_checked_4 : directions_checked_at 4 := by decide +kernel

end Levine.FiveHats.Joint.Old
