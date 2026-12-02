import Levine.Quotient.Archive.Checks.rows5_0
import Levine.Quotient.Archive.Checks.rows5_640
import Levine.Quotient.Archive.Checks.rows5_1280
import Levine.Quotient.Archive.Checks.rows5_1920
import Levine.Quotient.Archive.Checks.rows5_2560
import Levine.Quotient.Archive.Checks.rows5_3200
import Levine.Quotient.Archive.Checks.rows5_3840

namespace Levine.SpaceCensus.Archive

open CensusTable

theorem checked5 : Holds (rowTest 5) 0 (count 5) :=
  (join (join (join rows5_0 (join rows5_320 rows5_640)) (join (join rows5_960 rows5_1280) (join rows5_1600 rows5_1920))) (join (join rows5_2240 (join rows5_2560 rows5_2880)) (join (join rows5_3200 rows5_3520) (join rows5_3840 rows5_4160))))

end Levine.SpaceCensus.Archive
