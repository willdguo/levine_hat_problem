import Levine.FiveHatOldBlocks.Group04

namespace Levine.FiveHats.Joint.Old

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem raw_checked_5 : raw_checked_at 5 := raw_of_compact 5 (by decide +kernel)

theorem rawHashes_5 : rawHashes 5 := by decide +kernel

theorem compactCandidates_5 : compactCandidates 5 := by decide +kernel

theorem positions_checked_5 : positions_checked_at 5 := by decide +kernel

theorem directions_checked_5 : directions_checked_at 5 := by decide +kernel

end Levine.FiveHats.Joint.Old
