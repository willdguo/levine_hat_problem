import Levine.BookPriceWindows.Row8131Part000
import Levine.BookPriceWindows.Row8131Part001
import Levine.BookPriceWindows.Row8131Part002
import Levine.BookPriceWindows.Row8131Part003
import Levine.BookPriceWindows.Row8131Part004
import Levine.BookPriceWindows.Row8131Part005
import Levine.BookPriceWindows.Row8131Part006
import Levine.BookPriceWindows.Row8131Part007
import Levine.BookPriceWindows.Row8131Part008
import Levine.BookPriceWindows.Row8131Part009
import Levine.BookPriceWindows.Row8131Part010
import Levine.BookPriceWindows.Row8131Part011
import Levine.BookPriceWindows.Row8131Part012
import Levine.BookPriceWindows.Row8131Part013
import Levine.BookPriceWindows.Row8131Part014
import Levine.BookPriceWindows.Row8131Part015
import Levine.BookPriceWindows.Row8131Part016
import Levine.BookPriceWindows.Row8131Part017
import Levine.BookPriceWindows.Row8131Part018
import Levine.BookPriceWindows.Row8131Part019
import Levine.BookPriceWindows.Row8131Part020
import Levine.BookPriceWindows.Row8131Part021
import Levine.BookPriceWindows.Row8131Part022
import Levine.BookPriceWindows.Row8131Part023
import Levine.ResidualTransfers.Tree8131
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row8131

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 94,642 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 9 1 base ledger 16 0 5916 = true :=
  (Projected.append_batch (Projected.append_batch (Projected.append_batch (Projected.append_batch batch8131Part000 (Projected.append_batch batch8131Part001 batch8131Part002)) (Projected.append_batch batch8131Part003 (Projected.append_batch batch8131Part004 batch8131Part005))) (Projected.append_batch (Projected.append_batch batch8131Part006 (Projected.append_batch batch8131Part007 batch8131Part008)) (Projected.append_batch batch8131Part009 (Projected.append_batch batch8131Part010 batch8131Part011)))) (Projected.append_batch (Projected.append_batch (Projected.append_batch batch8131Part012 (Projected.append_batch batch8131Part013 batch8131Part014)) (Projected.append_batch batch8131Part015 (Projected.append_batch batch8131Part016 batch8131Part017))) (Projected.append_batch (Projected.append_batch batch8131Part018 (Projected.append_batch batch8131Part019 batch8131Part020)) (Projected.append_batch batch8131Part021 (Projected.append_batch batch8131Part022 batch8131Part023)))))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row8131
