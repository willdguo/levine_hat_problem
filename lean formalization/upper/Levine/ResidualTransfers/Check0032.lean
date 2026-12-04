import Levine.BookPriceWindows.Row0032Part000
import Levine.BookPriceWindows.Row0032Part001
import Levine.BookPriceWindows.Row0032Part002
import Levine.BookPriceWindows.Row0032Part003
import Levine.BookPriceWindows.Row0032Part004
import Levine.BookPriceWindows.Row0032Part005
import Levine.BookPriceWindows.Row0032Part006
import Levine.BookPriceWindows.Row0032Part007
import Levine.BookPriceWindows.Row0032Part008
import Levine.BookPriceWindows.Row0032Part009
import Levine.BookPriceWindows.Row0032Part010
import Levine.BookPriceWindows.Row0032Part011
import Levine.ResidualTransfers.Tree0032
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0032

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 46,371 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 10 0 base ledger 16 0 2899 = true :=
  (Projected.append_batch (Projected.append_batch (Projected.append_batch batch0032Part000 (Projected.append_batch batch0032Part001 batch0032Part002)) (Projected.append_batch batch0032Part003 (Projected.append_batch batch0032Part004 batch0032Part005))) (Projected.append_batch (Projected.append_batch batch0032Part006 (Projected.append_batch batch0032Part007 batch0032Part008)) (Projected.append_batch batch0032Part009 (Projected.append_batch batch0032Part010 batch0032Part011))))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0032
