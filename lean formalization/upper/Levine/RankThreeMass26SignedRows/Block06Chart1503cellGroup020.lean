import Levine.RankThreeMass26SignedRows.Block06Chart1503Data

namespace Levine.RankThreeMass26Signed.Split1503

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 8192

theorem cellGroup020_ok : cellGroup020.all (cellPart receipt) = true := by kernel_check_true

end Levine.RankThreeMass26Signed.Split1503
