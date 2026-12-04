import Levine.BookPriceWindows.Row8226Part000
import Levine.BookPriceWindows.Row8226Part001
import Levine.BookPriceWindows.Row8226Part002
import Levine.BookPriceWindows.Row8226Part003
import Levine.BookPriceWindows.Row8226Part004
import Levine.BookPriceWindows.Row8226Part005
import Levine.BookPriceWindows.Row8226Part006
import Levine.BookPriceWindows.Row8226Part007
import Levine.BookPriceWindows.Row8226Part008
import Levine.BookPriceWindows.Row8226Part009
import Levine.BookPriceWindows.Row8226Part010
import Levine.BookPriceWindows.Row8226Part011
import Levine.BookPriceWindows.Row8226Part012
import Levine.BookPriceWindows.Row8226Part013
import Levine.BookPriceWindows.Row8226Part014
import Levine.BookPriceWindows.Row8226Part015
import Levine.BookPriceWindows.Row8226Part016
import Levine.BookPriceWindows.Row8226Part017
import Levine.BookPriceWindows.Row8226Part018
import Levine.BookPriceWindows.Row8226Part019
import Levine.BookPriceWindows.Row8226Part020
import Levine.BookPriceWindows.Row8226Part021
import Levine.BookPriceWindows.Row8226Part022
import Levine.BookPriceWindows.Row8226Part023
import Levine.BookPriceWindows.Row8226Part024
import Levine.BookPriceWindows.Row8226Part025
import Levine.BookPairClassNumbers.Part073
import Levine.BookPairPriceData.Part073
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem residualBatch8226 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 1069 = true :=
  (Projected.append_batch (Projected.append_batch (Projected.append_batch (Projected.append_batch batch8226Part000 (Projected.append_batch batch8226Part001 batch8226Part002)) (Projected.append_batch batch8226Part003 (Projected.append_batch batch8226Part004 batch8226Part005))) (Projected.append_batch (Projected.append_batch batch8226Part006 (Projected.append_batch batch8226Part007 batch8226Part008)) (Projected.append_batch (Projected.append_batch batch8226Part009 batch8226Part010) (Projected.append_batch batch8226Part011 batch8226Part012)))) (Projected.append_batch (Projected.append_batch (Projected.append_batch batch8226Part013 (Projected.append_batch batch8226Part014 batch8226Part015)) (Projected.append_batch batch8226Part016 (Projected.append_batch batch8226Part017 batch8226Part018))) (Projected.append_batch (Projected.append_batch batch8226Part019 (Projected.append_batch batch8226Part020 batch8226Part021)) (Projected.append_batch (Projected.append_batch batch8226Part022 batch8226Part023) (Projected.append_batch batch8226Part024 batch8226Part025)))))

end Levine.BookPair.IntegerChecks
