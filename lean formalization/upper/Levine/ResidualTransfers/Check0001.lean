import Levine.BookPriceWindows.Row0001Part000
import Levine.BookPriceWindows.Row0001Part001
import Levine.BookPriceWindows.Row0001Part002
import Levine.BookPriceWindows.Row0001Part003
import Levine.BookPriceWindows.Row0001Part004
import Levine.BookPriceWindows.Row0001Part005
import Levine.BookPriceWindows.Row0001Part006
import Levine.BookPriceWindows.Row0001Part007
import Levine.BookPriceWindows.Row0001Part008
import Levine.BookPriceWindows.Row0001Part009
import Levine.BookPriceWindows.Row0001Part010
import Levine.BookPriceWindows.Row0001Part011
import Levine.BookPriceWindows.Row0001Part012
import Levine.BookPriceWindows.Row0001Part013
import Levine.BookPriceWindows.Row0001Part014
import Levine.BookPriceWindows.Row0001Part015
import Levine.BookPriceWindows.Row0001Part016
import Levine.BookPriceWindows.Row0001Part017
import Levine.BookPriceWindows.Row0001Part018
import Levine.BookPriceWindows.Row0001Part019
import Levine.BookPriceWindows.Row0001Part020
import Levine.BookPriceWindows.Row0001Part021
import Levine.BookPriceWindows.Row0001Part022
import Levine.BookPriceWindows.Row0001Part023
import Levine.BookPriceWindows.Row0001Part024
import Levine.BookPriceWindows.Row0001Part025
import Levine.BookPriceWindows.Row0001Part026
import Levine.BookPriceWindows.Row0001Part027
import Levine.BookPriceWindows.Row0001Part028
import Levine.BookPriceWindows.Row0001Part029
import Levine.BookPriceWindows.Row0001Part030
import Levine.BookPriceWindows.Row0001Part031
import Levine.BookPriceWindows.Row0001Part032
import Levine.BookPriceWindows.Row0001Part033
import Levine.BookPriceWindows.Row0001Part034
import Levine.BookPriceWindows.Row0001Part035
import Levine.BookPriceWindows.Row0001Part036
import Levine.BookPriceWindows.Row0001Part037
import Levine.BookPriceWindows.Row0001Part038
import Levine.BookPriceWindows.Row0001Part039
import Levine.BookPriceWindows.Row0001Part040
import Levine.BookPriceWindows.Row0001Part041
import Levine.BookPriceWindows.Row0001Part042
import Levine.BookPriceWindows.Row0001Part043
import Levine.BookPriceWindows.Row0001Part044
import Levine.BookPriceWindows.Row0001Part045
import Levine.BookPriceWindows.Row0001Part046
import Levine.BookPriceWindows.Row0001Part047
import Levine.BookPriceWindows.Row0001Part048
import Levine.ResidualTransfers.Tree0001
import Levine.BookPairProgress.EndpointChecks

namespace Levine.BookPair.ResidualTransfers.Row0001

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Each of the 200,597 numerical tickets is checked in a bounded window.
theorem arithmetic : Projected.batch 10 0 base ledger 16 0 12538 = true :=
  (Projected.append_batch (Projected.append_batch (Projected.append_batch (Projected.append_batch (Projected.append_batch batch0001Part000 (Projected.append_batch batch0001Part001 batch0001Part002)) (Projected.append_batch batch0001Part003 (Projected.append_batch batch0001Part004 batch0001Part005))) (Projected.append_batch (Projected.append_batch batch0001Part006 (Projected.append_batch batch0001Part007 batch0001Part008)) (Projected.append_batch batch0001Part009 (Projected.append_batch batch0001Part010 batch0001Part011)))) (Projected.append_batch (Projected.append_batch (Projected.append_batch batch0001Part012 (Projected.append_batch batch0001Part013 batch0001Part014)) (Projected.append_batch batch0001Part015 (Projected.append_batch batch0001Part016 batch0001Part017))) (Projected.append_batch (Projected.append_batch batch0001Part018 (Projected.append_batch batch0001Part019 batch0001Part020)) (Projected.append_batch batch0001Part021 (Projected.append_batch batch0001Part022 batch0001Part023))))) (Projected.append_batch (Projected.append_batch (Projected.append_batch (Projected.append_batch batch0001Part024 (Projected.append_batch batch0001Part025 batch0001Part026)) (Projected.append_batch batch0001Part027 (Projected.append_batch batch0001Part028 batch0001Part029))) (Projected.append_batch (Projected.append_batch batch0001Part030 (Projected.append_batch batch0001Part031 batch0001Part032)) (Projected.append_batch batch0001Part033 (Projected.append_batch batch0001Part034 batch0001Part035)))) (Projected.append_batch (Projected.append_batch (Projected.append_batch batch0001Part036 (Projected.append_batch batch0001Part037 batch0001Part038)) (Projected.append_batch batch0001Part039 (Projected.append_batch batch0001Part040 batch0001Part041))) (Projected.append_batch (Projected.append_batch batch0001Part042 (Projected.append_batch batch0001Part043 batch0001Part044)) (Projected.append_batch (Projected.append_batch batch0001Part045 batch0001Part046) (Projected.append_batch batch0001Part047 batch0001Part048))))))

-- Sorted singleton caps prune the pair and eight-arrow searches.
check_book_search_with coverage (ledger, ranks, rootChecked)

end Levine.BookPair.ResidualTransfers.Row0001
