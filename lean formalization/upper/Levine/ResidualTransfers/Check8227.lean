import Levine.BookPriceWindows.Row8227Part000
import Levine.BookPriceWindows.Row8227Part001
import Levine.BookPriceWindows.Row8227Part002
import Levine.BookPriceWindows.Row8227Part003
import Levine.BookPriceWindows.Row8227Part004
import Levine.BookPriceWindows.Row8227Part005
import Levine.BookPriceWindows.Row8227Part006
import Levine.BookPriceWindows.Row8227Part007
import Levine.BookPriceWindows.Row8227Part008
import Levine.BookPriceWindows.Row8227Part009
import Levine.BookPriceWindows.Row8227Part010
import Levine.BookPriceWindows.Row8227Part011
import Levine.BookPriceWindows.Row8227Part012
import Levine.BookPriceWindows.Row8227Part013
import Levine.BookPriceWindows.Row8227Part014
import Levine.BookPriceWindows.Row8227Part015
import Levine.BookPriceWindows.Row8227Part016
import Levine.BookPriceWindows.Row8227Part017
import Levine.BookPriceWindows.Row8227Part018
import Levine.BookPriceWindows.Row8227Part019
import Levine.BookPriceWindows.Row8227Part020
import Levine.BookPriceWindows.Row8227Part021
import Levine.BookPriceWindows.Row8227Part022
import Levine.BookPriceWindows.Row8227Part023
import Levine.BookPriceWindows.Row8227Part024
import Levine.ResidualTransfers.Tree8227
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row8227

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 100,916 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 10 2 base ledger 16 0 6308 = true :=
  (Projected.append_batch (Projected.append_batch (Projected.append_batch (Projected.append_batch batch8227Part000 (Projected.append_batch batch8227Part001 batch8227Part002)) (Projected.append_batch batch8227Part003 (Projected.append_batch batch8227Part004 batch8227Part005))) (Projected.append_batch (Projected.append_batch batch8227Part006 (Projected.append_batch batch8227Part007 batch8227Part008)) (Projected.append_batch batch8227Part009 (Projected.append_batch batch8227Part010 batch8227Part011)))) (Projected.append_batch (Projected.append_batch (Projected.append_batch batch8227Part012 (Projected.append_batch batch8227Part013 batch8227Part014)) (Projected.append_batch batch8227Part015 (Projected.append_batch batch8227Part016 batch8227Part017))) (Projected.append_batch (Projected.append_batch batch8227Part018 (Projected.append_batch batch8227Part019 batch8227Part020)) (Projected.append_batch (Projected.append_batch batch8227Part021 batch8227Part022) (Projected.append_batch batch8227Part023 batch8227Part024)))))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row8227
