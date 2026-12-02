import Levine.FiveHatOldBlocks.Group06

namespace Levine.FiveHats.Joint.Old

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem raw_checked_7 : raw_checked_at 7 := raw_of_compact 7 (by decide +kernel)

theorem rawHashes_7 : rawHashes 7 := by decide +kernel

theorem compactCandidates_7 : compactCandidates 7 := by decide +kernel

theorem positions_checked_7 : positions_checked_at 7 := by decide +kernel

theorem directions_checked_7 : directions_checked_at 7 := by decide +kernel

end Levine.FiveHats.Joint.Old
