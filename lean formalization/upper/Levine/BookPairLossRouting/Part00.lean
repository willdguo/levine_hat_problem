import Levine.BookPairLossRouting.Common
import Levine.BookPairLossChecks.Part000
import Levine.BookPairLossChecks.Part001
import Levine.BookPairLossChecks.Part002
import Levine.BookPairLossChecks.Part003
import Levine.BookPairLossChecks.Part004
import Levine.BookPairLossChecks.Part005
import Levine.BookPairLossChecks.Part006
import Levine.BookPairLossChecks.Part007
import Levine.BookPairLossChecks.Part008
import Levine.BookPairLossChecks.Part009

namespace Levine.BookPair.Disposition
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

theorem neg000 (j : Fin 8371) (h : j∈negatives 0) : (catalogue j).Low :=
  low_of_rows LossChecks.Part000.rows LossChecks.Part000.checked (by decide +kernel) j h

theorem neg001 (j : Fin 8371) (h : j∈negatives 1) : (catalogue j).Low :=
  low_of_rows LossChecks.Part001.rows LossChecks.Part001.checked (by decide +kernel) j h

theorem neg002 (j : Fin 8371) (h : j∈negatives 2) : (catalogue j).Low :=
  low_of_rows LossChecks.Part002.rows LossChecks.Part002.checked (by decide +kernel) j h

theorem neg003 (j : Fin 8371) (h : j∈negatives 3) : (catalogue j).Low :=
  low_of_rows LossChecks.Part003.rows LossChecks.Part003.checked (by decide +kernel) j h

theorem neg004 (j : Fin 8371) (h : j∈negatives 4) : (catalogue j).Low :=
  low_of_rows LossChecks.Part004.rows LossChecks.Part004.checked (by decide +kernel) j h

theorem neg005 (j : Fin 8371) (h : j∈negatives 5) : (catalogue j).Low :=
  low_of_rows LossChecks.Part005.rows LossChecks.Part005.checked (by decide +kernel) j h

theorem neg006 (j : Fin 8371) (h : j∈negatives 6) : (catalogue j).Low :=
  low_of_rows LossChecks.Part006.rows LossChecks.Part006.checked (by decide +kernel) j h

theorem neg007 (j : Fin 8371) (h : j∈negatives 7) : (catalogue j).Low :=
  low_of_rows LossChecks.Part007.rows LossChecks.Part007.checked (by decide +kernel) j h

theorem neg008 (j : Fin 8371) (h : j∈negatives 8) : (catalogue j).Low :=
  low_of_rows LossChecks.Part008.rows LossChecks.Part008.checked (by decide +kernel) j h

theorem neg009 (j : Fin 8371) (h : j∈negatives 9) : (catalogue j).Low :=
  low_of_rows LossChecks.Part009.rows LossChecks.Part009.checked (by decide +kernel) j h

end Levine.BookPair.Disposition
