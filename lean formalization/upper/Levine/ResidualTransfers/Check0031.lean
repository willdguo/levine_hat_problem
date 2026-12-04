import Levine.BookPriceWindows.Row0031Part000
import Levine.BookPriceWindows.Row0031Part001
import Levine.BookPriceWindows.Row0031Part002
import Levine.BookPriceWindows.Row0031Part003
import Levine.BookPriceWindows.Row0031Part004
import Levine.BookPriceWindows.Row0031Part005
import Levine.BookPriceWindows.Row0031Part006
import Levine.BookPriceWindows.Row0031Part007
import Levine.BookPriceWindows.Row0031Part008
import Levine.BookPriceWindows.Row0031Part009
import Levine.BookPriceWindows.Row0031Part010
import Levine.BookPriceWindows.Row0031Part011
import Levine.ResidualTransfers.Tree0031
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0031

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 46,529 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 10 0 base ledger 16 0 2909 = true :=
  (Projected.append_batch (Projected.append_batch (Projected.append_batch batch0031Part000 (Projected.append_batch batch0031Part001 batch0031Part002)) (Projected.append_batch batch0031Part003 (Projected.append_batch batch0031Part004 batch0031Part005))) (Projected.append_batch (Projected.append_batch batch0031Part006 (Projected.append_batch batch0031Part007 batch0031Part008)) (Projected.append_batch batch0031Part009 (Projected.append_batch batch0031Part010 batch0031Part011))))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0031
