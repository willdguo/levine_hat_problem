import Levine.MarkedCutChecks.Range0
import Levine.MarkedCutChecks.Range8192
import Levine.MarkedCutChecks.Range16384
import Levine.MarkedCutChecks.Range24576

namespace Levine.MarkedCutTable
open SpaceCensus.CensusTable

theorem all_words : Holds verifiedTest 0 32768 := (join (join range0 range8192) (join range16384 range24576))

end Levine.MarkedCutTable
