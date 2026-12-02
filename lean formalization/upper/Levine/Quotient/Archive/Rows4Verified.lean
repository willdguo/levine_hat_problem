import Levine.Quotient.Archive.Checks.rows4_0
import Levine.Quotient.Archive.Checks.rows4_640
import Levine.Quotient.Archive.Checks.rows4_1280
import Levine.Quotient.Archive.Checks.rows4_1920
import Levine.Quotient.Archive.Checks.rows4_2560
import Levine.Quotient.Archive.Checks.rows4_3200
import Levine.Quotient.Archive.Checks.rows4_3840
import Levine.Quotient.Archive.Checks.rows4_4480
import Levine.Quotient.Archive.Checks.rows4_5120
import Levine.Quotient.Archive.Checks.rows4_5760

namespace Levine.SpaceCensus.Archive

open CensusTable

theorem checked4 : Holds (rowTest 4) 0 (count 4) :=
  (join (join (join (join rows4_0 rows4_320) (join rows4_640 rows4_960)) (join (join rows4_1280 rows4_1600) (join rows4_1920 (join rows4_2240 rows4_2560)))) (join (join (join rows4_2880 rows4_3200) (join rows4_3520 (join rows4_3840 rows4_4160))) (join (join rows4_4480 rows4_4800) (join rows4_5120 (join rows4_5440 rows4_5760)))))

end Levine.SpaceCensus.Archive
