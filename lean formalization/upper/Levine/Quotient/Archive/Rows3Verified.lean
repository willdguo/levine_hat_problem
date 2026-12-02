import Levine.Quotient.Archive.Checks.rows3_0
import Levine.Quotient.Archive.Checks.rows3_320
import Levine.Quotient.Archive.Checks.rows3_640
import Levine.Quotient.Archive.Checks.rows3_960
import Levine.Quotient.Archive.Checks.rows3_1280

namespace Levine.SpaceCensus.Archive

open CensusTable

theorem checked3 : Holds (rowTest 3) 0 (count 3) :=
  (join (join rows3_0 rows3_320) (join rows3_640 (join rows3_960 rows3_1280)))

end Levine.SpaceCensus.Archive
