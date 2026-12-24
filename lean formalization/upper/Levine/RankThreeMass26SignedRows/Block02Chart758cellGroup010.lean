import Levine.RankThreeMass26SignedRows.Block02Chart758Data

namespace Levine.RankThreeMass26Signed.Split758

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 8192

theorem cellGroup010_ok : cellGroup010.all (cellPart receipt) = true := by kernel_check_true

end Levine.RankThreeMass26Signed.Split758
