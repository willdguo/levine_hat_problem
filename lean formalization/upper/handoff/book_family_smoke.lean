import Levine.BookPairEndpointLedger
import Levine.ResidualTransfers.Data0000

/-! A shared prefix and 91 nonconsecutive ticket indices in ledger 0.
The checker reads every offer directly from this ledger. -/
namespace Levine.BookPair.ResidualTransfers.Row0000
open PriceSearch.EndpointFamily
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def commonTerms : List Projected.Edge := [(3, 0, 9), (1, 0, 10)]
def choices : Clause := .family commonTerms 2 2 [
  3763, 3865, 3930, 3983, 4036, 4089, 4142, 4216, 4243, 4761,
  6054, 7421, 8672, 9853, 11016, 12179, 13342, 14625, 15553, 16049,
  16209, 16349, 16444, 16539, 16634, 16729, 16824, 16852, 16941, 17101,
  17241, 17336, 17431, 17526, 17621, 17716, 17744, 17825, 17984, 18112,
  18198, 18292, 18367, 18441, 18535, 18563, 18644, 18803, 18931, 19017,
  19111, 19186, 19260, 19354, 19382, 19463, 19622, 19750, 19836, 19910,
  19984, 20078, 20173, 20201, 20282, 20441, 20569, 20655, 20729, 20803,
  20897, 20992, 21020, 21109, 21274, 21449, 21544, 21639, 21734, 21829,
  21924, 22019, 22048, 22085, 22128, 22149, 22170, 22191, 22212, 22233,
  22254]
theorem sample : Certified 9 0 base ledger (indexMask choices.indices) :=
  Certified.of_clause (c := choices) (by kernel_check_true)
#print axioms Certified.paid
#print axioms sample
end Levine.BookPair.ResidualTransfers.Row0000
