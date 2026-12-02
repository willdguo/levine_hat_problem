import Levine.LowUnsignedMoveChecks.Part000
import Levine.LowUnsignedMoveChecks.Part001
import Levine.LowUnsignedMoveChecks.Part002
import Levine.LowUnsignedMoveChecks.Part003
import Levine.LowUnsignedMoveChecks.Part004
import Levine.LowUnsignedMoveChecks.Part005
import Levine.LowUnsignedMoveChecks.Part006
import Levine.LowUnsignedMoveChecks.Part007
import Levine.LowUnsignedMoveChecks.Part008
import Levine.LowUnsignedMoveChecks.Part009
import Levine.LowUnsignedMoveChecks.Part010
import Levine.LowUnsignedMoveChecks.Part011
import Levine.LowUnsignedMoveChecks.Part012
import Levine.LowUnsignedMoveChecks.Part013
import Levine.LowUnsignedMoveChecks.Part014
import Levine.LowUnsignedMoveChecks.Part015
import Levine.LowUnsignedMoveChecks.Part016
import Levine.LowUnsignedMoveChecks.Part017
import Levine.LowUnsignedMoveTail.Part000
import Levine.LowUnsignedMoveTail.Part001
import Levine.LowUnsignedMoveTail.Part002
import Levine.LowUnsignedMoveTail.Part003

namespace Levine.LowUnsigned
theorem moveAt_all : Covers moveAt 0 16973 :=
  (covers_join (covers_join (covers_join (covers_join moveAtPart000 moveAtPart001) (covers_join moveAtPart002 (covers_join moveAtPart003 moveAtPart004))) (covers_join (covers_join moveAtPart005 (covers_join moveAtPart006 moveAtPart007)) (covers_join moveAtPart008 (covers_join moveAtPart009 moveAtPart010)))) (covers_join (covers_join (covers_join moveAtPart011 moveAtPart012) (covers_join moveAtPart013 (covers_join moveAtPart014 moveAtPart015))) (covers_join (covers_join moveAtPart016 (covers_join moveAtPart017 groupedMoves000)) (covers_join groupedMoves001 (covers_join groupedMoves002 groupedMoves003)))))
end Levine.LowUnsigned
