import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem moveAtFrom6656 : Covers moveAt 6656 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6688 : Covers moveAt 6688 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6720 : Covers moveAt 6720 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6752 : Covers moveAt 6752 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6784 : Covers moveAt 6784 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6816 : Covers moveAt 6816 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6848 : Covers moveAt 6848 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6880 : Covers moveAt 6880 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6912 : Covers moveAt 6912 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6944 : Covers moveAt 6944 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom6976 : Covers moveAt 6976 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7008 : Covers moveAt 7008 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7040 : Covers moveAt 7040 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7072 : Covers moveAt 7072 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7104 : Covers moveAt 7104 32 :=
  covers_checked (by decide +kernel)

private theorem moveAtFrom7136 : Covers moveAt 7136 32 :=
  covers_checked (by decide +kernel)

theorem moveAtPart013 : Covers moveAt 6656 512 :=
  (covers_join (covers_join (covers_join (covers_join moveAtFrom6656 moveAtFrom6688) (covers_join moveAtFrom6720 moveAtFrom6752)) (covers_join (covers_join moveAtFrom6784 moveAtFrom6816) (covers_join moveAtFrom6848 moveAtFrom6880))) (covers_join (covers_join (covers_join moveAtFrom6912 moveAtFrom6944) (covers_join moveAtFrom6976 moveAtFrom7008)) (covers_join (covers_join moveAtFrom7040 moveAtFrom7072) (covers_join moveAtFrom7104 moveAtFrom7136))))

end Levine.LowUnsigned
