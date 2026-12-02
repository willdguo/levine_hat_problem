import Levine.FiveHatOldBlocks.Group07

namespace Levine.FiveHats.Joint.Old

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem raw_checked_8 : raw_checked_at 8 := raw_of_compact 8 (by decide +kernel)

theorem rawHashes_8 : rawHashes 8 := by decide +kernel

theorem compactCandidates_8 : compactCandidates 8 := by decide +kernel

theorem positions_checked_8 : positions_checked_at 8 := by decide +kernel

theorem directions_checked_8 : directions_checked_at 8 := by decide +kernel

end Levine.FiveHats.Joint.Old
