import Levine.FiveHatOldHashes

namespace Levine.FiveHats.Joint.Old

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem rank_checked_0 : rank_checked_at 0 := rank_of_compact 0 (by decide +kernel)

theorem raw_checked_0 : raw_checked_at 0 := raw_of_compact 0 (by decide +kernel)

theorem rawHashes_0 : rawHashes 0 := by decide +kernel

theorem compactCandidates_0 : compactCandidates 0 := by decide +kernel

theorem positions_checked_0 : positions_checked_at 0 := by decide +kernel

theorem directions_checked_0 : directions_checked_at 0 := by decide +kernel

end Levine.FiveHats.Joint.Old
