import Levine.RankSixSigned.Envelope0
import Levine.RankSixSigned.Envelope1
import Levine.RankSixSigned.Envelope2
import Levine.RankSixSigned.Envelope3
import Levine.RankSixSigned.Envelope4
import Levine.RankSixSigned.Envelope5
import Levine.RankSixSigned.Envelope6
import Levine.RankSixSigned.Envelope7
import Levine.RankSixSigned.PageKeys

namespace Levine.RankSixSigned.Envelopes

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 4096
set_option Elab.async false

def sheets : Sheets := fun x =>
  let j := x.val % 128
  match x.val / 128 with
  | 0 => part0 j
  | 1 => part1 j
  | 2 => part2 j
  | 3 => part3 j
  | 4 => part4 j
  | 5 => part5 j
  | 6 => part6 j
  | _ => part7 j

theorem correct : labels sheets = true := by kernel_check_true

end Levine.RankSixSigned.Envelopes
