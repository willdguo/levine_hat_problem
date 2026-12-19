import Levine.ResidualTransfers.OrbitPrices8133
import Levine.ResidualTransfers.OrbitSearch8133

namespace Levine.BookPair.ResidualTransfers.Row8133
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem slot0 : (cutLedger.sortedSlot ranks 0 && cutLedger.coveredSlot ranks 0) = true := by kernel_check_true
private theorem slot1 : (cutLedger.sortedSlot ranks 1 && cutLedger.coveredSlot ranks 1) = true := by kernel_check_true
private theorem slot2 : (cutLedger.sortedSlot ranks 2 && cutLedger.coveredSlot ranks 2) = true := by kernel_check_true
private theorem slot3 : (cutLedger.sortedSlot ranks 3 && cutLedger.coveredSlot ranks 3) = true := by kernel_check_true
private theorem slot4 : (cutLedger.sortedSlot ranks 4 && cutLedger.coveredSlot ranks 4) = true := by kernel_check_true
private theorem slot5 : (cutLedger.sortedSlot ranks 5 && cutLedger.coveredSlot ranks 5) = true := by kernel_check_true
private theorem slot6 : (cutLedger.sortedSlot ranks 6 && cutLedger.coveredSlot ranks 6) = true := by kernel_check_true
private theorem slot7 : (cutLedger.sortedSlot ranks 7 && cutLedger.coveredSlot ranks 7) = true := by kernel_check_true

private theorem pair0 : (List.finRange 8).all (cutLedger.rawTestPair ranks 0) = true := by kernel_check_true
private theorem pair1 : (List.finRange 8).all (cutLedger.rawTestPair ranks 1) = true := by kernel_check_true
private theorem pair2 : (List.finRange 8).all (cutLedger.rawTestPair ranks 2) = true := by kernel_check_true
private theorem pair3 : (List.finRange 8).all (cutLedger.rawTestPair ranks 3) = true := by kernel_check_true
private theorem pair4 : (List.finRange 8).all (cutLedger.rawTestPair ranks 4) = true := by kernel_check_true
private theorem pair5 : (List.finRange 8).all (cutLedger.rawTestPair ranks 5) = true := by kernel_check_true
private theorem pair6 : (List.finRange 8).all (cutLedger.rawTestPair ranks 6) = true := by kernel_check_true
private theorem pair7 : (List.finRange 8).all (cutLedger.rawTestPair ranks 7) = true := by kernel_check_true

private theorem tail0 : cutLedger.tailWindow 0 = true := by kernel_check_true
private theorem tail1 : cutLedger.tailWindow 1 = true := by kernel_check_true
private theorem tail2 : cutLedger.tailWindow 2 = true := by kernel_check_true
private theorem tail3 : cutLedger.tailWindow 3 = true := by kernel_check_true
private theorem tail4 : cutLedger.tailWindow 4 = true := by kernel_check_true
private theorem tail5 : cutLedger.tailWindow 5 = true := by kernel_check_true
private theorem tail6 : cutLedger.tailWindow 6 = true := by kernel_check_true
private theorem tail7 : cutLedger.tailWindow 7 = true := by kernel_check_true
private theorem tail8 : cutLedger.tailWindow 8 = true := by kernel_check_true
private theorem tail9 : cutLedger.tailWindow 9 = true := by kernel_check_true
private theorem tail10 : cutLedger.tailWindow 10 = true := by kernel_check_true
private theorem tail11 : cutLedger.tailWindow 11 = true := by kernel_check_true
private theorem tail12 : cutLedger.tailWindow 12 = true := by kernel_check_true
private theorem tail13 : cutLedger.tailWindow 13 = true := by kernel_check_true
private theorem tail14 : cutLedger.tailWindow 14 = true := by kernel_check_true
private theorem tail15 : cutLedger.tailWindow 15 = true := by kernel_check_true

private theorem readyHeader : cutLedger.searchHeader ranks = true :=
  PriceLedger.header_of_parts cutLedger ranks
    (PriceLedger.eight (p := fun u => cutLedger.sortedSlot ranks u && cutLedger.coveredSlot ranks u)
      slot0 slot1 slot2 slot3 slot4 slot5 slot6 slot7)
    (PriceLedger.eight (p := fun u => (List.finRange 8).all (cutLedger.rawTestPair ranks u))
      pair0 pair1 pair2 pair3 pair4 pair5 pair6 pair7)
    (PriceLedger.sixteen (p := cutLedger.tailWindow)
      tail0 tail1 tail2 tail3 tail4 tail5 tail6 tail7 tail8 tail9 tail10 tail11 tail12 tail13 tail14 tail15)

theorem priced : (catalogue 8133).Priced :=
  Receipt.root (completeSearch verifiedPrices) (Ready.make (by decide +kernel) readyHeader verifiedPrices)

#print axioms priced
end Levine.BookPair.ResidualTransfers.Row8133
