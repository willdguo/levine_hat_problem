import Levine.FiveHatOldBlocks.Group05

namespace Levine.FiveHats.Joint.Old

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem raw_checked_6 : raw_checked_at 6 := raw_of_compact 6 (by decide +kernel)

theorem rawHashes_6 : rawHashes 6 := by decide +kernel

theorem compactCandidates_6 : compactCandidates 6 := by decide +kernel

theorem positions_checked_6 : positions_checked_at 6 := by decide +kernel

theorem directions_checked_6 : directions_checked_at 6 := by decide +kernel

end Levine.FiveHats.Joint.Old
