import Levine.FiveHatOldBlocks.Group08

namespace Levine.FiveHats.Joint.Old

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem raw_checked_9 : raw_checked_at 9 := raw_of_compact 9 (by decide +kernel)

theorem rawHashes_9 : rawHashes 9 := by decide +kernel

theorem compactCandidates_9 : compactCandidates 9 := by decide +kernel

theorem positions_checked_9 : positions_checked_at 9 := by decide +kernel

theorem directions_checked_9 : directions_checked_at 9 := by decide +kernel

end Levine.FiveHats.Joint.Old
