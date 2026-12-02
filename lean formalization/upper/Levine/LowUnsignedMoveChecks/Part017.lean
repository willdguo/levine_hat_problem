import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom8704 : Covers moveAt 8704 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8736 : Covers moveAt 8736 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8768 : Covers moveAt 8768 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8800 : Covers moveAt 8800 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8832 : Covers moveAt 8832 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8864 : Covers moveAt 8864 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8896 : Covers moveAt 8896 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8928 : Covers moveAt 8928 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8960 : Covers moveAt 8960 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom8992 : Covers moveAt 8992 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom9024 : Covers moveAt 9024 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom9056 : Covers moveAt 9056 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom9088 : Covers moveAt 9088 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom9120 : Covers moveAt 9120 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom9152 : Covers moveAt 9152 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom9184 : Covers moveAt 9184 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart017 : Covers moveAt 8704 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom8704 moveAtFrom8736) (covers_join moveAtFrom8768 moveAtFrom8800)) (covers_join (covers_join moveAtFrom8832 moveAtFrom8864) (covers_join moveAtFrom8896 moveAtFrom8928))) (covers_join (covers_join (covers_join moveAtFrom8960 moveAtFrom8992) (covers_join moveAtFrom9024 moveAtFrom9056)) (covers_join (covers_join moveAtFrom9088 moveAtFrom9120) (covers_join moveAtFrom9152 moveAtFrom9184))))

end Levine.LowUnsigned
