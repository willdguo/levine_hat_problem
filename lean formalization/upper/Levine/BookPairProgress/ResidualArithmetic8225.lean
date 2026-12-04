import Levine.BookPriceWindows.Row8225Part000
import Levine.BookPriceWindows.Row8225Part001
import Levine.BookPriceWindows.Row8225Part002
import Levine.BookPriceWindows.Row8225Part003
import Levine.BookPriceWindows.Row8225Part004
import Levine.BookPriceWindows.Row8225Part005
import Levine.BookPriceWindows.Row8225Part006
import Levine.BookPriceWindows.Row8225Part007
import Levine.BookPriceWindows.Row8225Part008
import Levine.BookPriceWindows.Row8225Part009
import Levine.BookPriceWindows.Row8225Part010
import Levine.BookPriceWindows.Row8225Part011
import Levine.BookPriceWindows.Row8225Part012
import Levine.BookPriceWindows.Row8225Part013
import Levine.BookPriceWindows.Row8225Part014
import Levine.BookPriceWindows.Row8225Part015
import Levine.BookPriceWindows.Row8225Part016
import Levine.BookPriceWindows.Row8225Part017
import Levine.BookPriceWindows.Row8225Part018
import Levine.BookPriceWindows.Row8225Part019
import Levine.BookPriceWindows.Row8225Part020
import Levine.BookPriceWindows.Row8225Part021
import Levine.BookPriceWindows.Row8225Part022
import Levine.BookPriceWindows.Row8225Part023
import Levine.BookPriceWindows.Row8225Part024
import Levine.BookPairClassNumbers.Part072
import Levine.BookPairPriceData.Part072
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch8225 : Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 0 1020 = true :=
  (Projected.append_batch (Projected.append_batch (Projected.append_batch (Projected.append_batch batch8225Part000 (Projected.append_batch batch8225Part001 batch8225Part002)) (Projected.append_batch batch8225Part003 (Projected.append_batch batch8225Part004 batch8225Part005))) (Projected.append_batch (Projected.append_batch batch8225Part006 (Projected.append_batch batch8225Part007 batch8225Part008)) (Projected.append_batch batch8225Part009 (Projected.append_batch batch8225Part010 batch8225Part011)))) (Projected.append_batch (Projected.append_batch (Projected.append_batch batch8225Part012 (Projected.append_batch batch8225Part013 batch8225Part014)) (Projected.append_batch batch8225Part015 (Projected.append_batch batch8225Part016 batch8225Part017))) (Projected.append_batch (Projected.append_batch batch8225Part018 (Projected.append_batch batch8225Part019 batch8225Part020)) (Projected.append_batch (Projected.append_batch batch8225Part021 batch8225Part022) (Projected.append_batch batch8225Part023 batch8225Part024)))))

end Levine.BookPair.IntegerChecks
