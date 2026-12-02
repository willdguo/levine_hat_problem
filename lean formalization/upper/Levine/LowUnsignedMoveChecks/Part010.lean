import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom5120 : Covers moveAt 5120 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5152 : Covers moveAt 5152 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5184 : Covers moveAt 5184 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5216 : Covers moveAt 5216 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5248 : Covers moveAt 5248 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5280 : Covers moveAt 5280 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5312 : Covers moveAt 5312 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5344 : Covers moveAt 5344 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5376 : Covers moveAt 5376 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5408 : Covers moveAt 5408 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5440 : Covers moveAt 5440 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5472 : Covers moveAt 5472 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5504 : Covers moveAt 5504 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5536 : Covers moveAt 5536 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5568 : Covers moveAt 5568 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom5600 : Covers moveAt 5600 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart010 : Covers moveAt 5120 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom5120 moveAtFrom5152) (covers_join moveAtFrom5184 moveAtFrom5216)) (covers_join (covers_join moveAtFrom5248 moveAtFrom5280) (covers_join moveAtFrom5312 moveAtFrom5344))) (covers_join (covers_join (covers_join moveAtFrom5376 moveAtFrom5408) (covers_join moveAtFrom5440 moveAtFrom5472)) (covers_join (covers_join moveAtFrom5504 moveAtFrom5536) (covers_join moveAtFrom5568 moveAtFrom5600))))

end Levine.LowUnsigned
