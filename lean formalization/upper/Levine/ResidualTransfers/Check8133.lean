import Levine.BookPriceWindows.Row8133Part000
import Levine.BookPriceWindows.Row8133Part001
import Levine.BookPriceWindows.Row8133Part002
import Levine.BookPriceWindows.Row8133Part003
import Levine.BookPriceWindows.Row8133Part004
import Levine.BookPriceWindows.Row8133Part005
import Levine.BookPriceWindows.Row8133Part006
import Levine.BookPriceWindows.Row8133Part007
import Levine.BookPriceWindows.Row8133Part008
import Levine.BookPriceWindows.Row8133Part009
import Levine.BookPriceWindows.Row8133Part010
import Levine.BookPriceWindows.Row8133Part011
import Levine.BookPriceWindows.Row8133Part012
import Levine.BookPriceWindows.Row8133Part013
import Levine.BookPriceWindows.Row8133Part014
import Levine.BookPriceWindows.Row8133Part015
import Levine.BookPriceWindows.Row8133Part016
import Levine.BookPriceWindows.Row8133Part017
import Levine.BookPriceWindows.Row8133Part018
import Levine.BookPriceWindows.Row8133Part019
import Levine.BookPriceWindows.Row8133Part020
import Levine.BookPriceWindows.Row8133Part021
import Levine.BookPriceWindows.Row8133Part022
import Levine.ResidualTransfers.Tree8133
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row8133

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 94,097 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 10 1 base ledger 16 0 5882 = true :=
  (Projected.append_batch (Projected.append_batch (Projected.append_batch (Projected.append_batch batch8133Part000 batch8133Part001) (Projected.append_batch batch8133Part002 (Projected.append_batch batch8133Part003 batch8133Part004))) (Projected.append_batch (Projected.append_batch batch8133Part005 (Projected.append_batch batch8133Part006 batch8133Part007)) (Projected.append_batch batch8133Part008 (Projected.append_batch batch8133Part009 batch8133Part010)))) (Projected.append_batch (Projected.append_batch (Projected.append_batch batch8133Part011 (Projected.append_batch batch8133Part012 batch8133Part013)) (Projected.append_batch batch8133Part014 (Projected.append_batch batch8133Part015 batch8133Part016))) (Projected.append_batch (Projected.append_batch batch8133Part017 (Projected.append_batch batch8133Part018 batch8133Part019)) (Projected.append_batch batch8133Part020 (Projected.append_batch batch8133Part021 batch8133Part022)))))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row8133
