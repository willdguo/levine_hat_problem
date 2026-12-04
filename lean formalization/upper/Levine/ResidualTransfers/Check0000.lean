import Levine.BookPriceWindows.Row0000Part000
import Levine.BookPriceWindows.Row0000Part001
import Levine.BookPriceWindows.Row0000Part002
import Levine.BookPriceWindows.Row0000Part003
import Levine.BookPriceWindows.Row0000Part004
import Levine.BookPriceWindows.Row0000Part005
import Levine.BookPriceWindows.Row0000Part006
import Levine.BookPriceWindows.Row0000Part007
import Levine.BookPriceWindows.Row0000Part008
import Levine.BookPriceWindows.Row0000Part009
import Levine.BookPriceWindows.Row0000Part010
import Levine.BookPriceWindows.Row0000Part011
import Levine.BookPriceWindows.Row0000Part012
import Levine.BookPriceWindows.Row0000Part013
import Levine.BookPriceWindows.Row0000Part014
import Levine.BookPriceWindows.Row0000Part015
import Levine.BookPriceWindows.Row0000Part016
import Levine.BookPriceWindows.Row0000Part017
import Levine.BookPriceWindows.Row0000Part018
import Levine.BookPriceWindows.Row0000Part019
import Levine.BookPriceWindows.Row0000Part020
import Levine.BookPriceWindows.Row0000Part021
import Levine.BookPriceWindows.Row0000Part022
import Levine.BookPriceWindows.Row0000Part023
import Levine.ResidualTransfers.Tree0000
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0000

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 94,871 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 9 0 base ledger 16 0 5930 = true :=
  (Projected.append_batch (Projected.append_batch (Projected.append_batch (Projected.append_batch batch0000Part000 (Projected.append_batch batch0000Part001 batch0000Part002)) (Projected.append_batch batch0000Part003 (Projected.append_batch batch0000Part004 batch0000Part005))) (Projected.append_batch (Projected.append_batch batch0000Part006 (Projected.append_batch batch0000Part007 batch0000Part008)) (Projected.append_batch batch0000Part009 (Projected.append_batch batch0000Part010 batch0000Part011)))) (Projected.append_batch (Projected.append_batch (Projected.append_batch batch0000Part012 (Projected.append_batch batch0000Part013 batch0000Part014)) (Projected.append_batch batch0000Part015 (Projected.append_batch batch0000Part016 batch0000Part017))) (Projected.append_batch (Projected.append_batch batch0000Part018 (Projected.append_batch batch0000Part019 batch0000Part020)) (Projected.append_batch batch0000Part021 (Projected.append_batch batch0000Part022 batch0000Part023)))))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0000
