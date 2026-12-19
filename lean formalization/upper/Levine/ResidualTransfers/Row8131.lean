import Levine.ResidualTransfers.OrbitPrices8131
import Levine.ResidualTransfers.OrbitSearch8131

namespace Levine.BookPair.ResidualTransfers.Row8131
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem slot0 : (ledger.sortedSlot ranks 0 && ledger.coveredSlot ranks 0) = true := by kernel_check_true
private theorem slot1 : (ledger.sortedSlot ranks 1 && ledger.coveredSlot ranks 1) = true := by kernel_check_true
private theorem slot2 : (ledger.sortedSlot ranks 2 && ledger.coveredSlot ranks 2) = true := by kernel_check_true
private theorem slot3 : (ledger.sortedSlot ranks 3 && ledger.coveredSlot ranks 3) = true := by kernel_check_true
private theorem slot4 : (ledger.sortedSlot ranks 4 && ledger.coveredSlot ranks 4) = true := by kernel_check_true
private theorem slot5 : (ledger.sortedSlot ranks 5 && ledger.coveredSlot ranks 5) = true := by kernel_check_true
private theorem slot6 : (ledger.sortedSlot ranks 6 && ledger.coveredSlot ranks 6) = true := by kernel_check_true
private theorem slot7 : (ledger.sortedSlot ranks 7 && ledger.coveredSlot ranks 7) = true := by kernel_check_true

private theorem pair0 : (List.finRange 8).all (ledger.rawTestPair ranks 0) = true := by kernel_check_true
private theorem pair1 : (List.finRange 8).all (ledger.rawTestPair ranks 1) = true := by kernel_check_true
private theorem pair2 : (List.finRange 8).all (ledger.rawTestPair ranks 2) = true := by kernel_check_true
private theorem pair3 : (List.finRange 8).all (ledger.rawTestPair ranks 3) = true := by kernel_check_true
private theorem pair4 : (List.finRange 8).all (ledger.rawTestPair ranks 4) = true := by kernel_check_true
private theorem pair5 : (List.finRange 8).all (ledger.rawTestPair ranks 5) = true := by kernel_check_true
private theorem pair6 : (List.finRange 8).all (ledger.rawTestPair ranks 6) = true := by kernel_check_true
private theorem pair7 : (List.finRange 8).all (ledger.rawTestPair ranks 7) = true := by kernel_check_true

private theorem tail0 : ledger.tailWindow 0 = true := by kernel_check_true
private theorem tail1 : ledger.tailWindow 1 = true := by kernel_check_true
private theorem tail2 : ledger.tailWindow 2 = true := by kernel_check_true
private theorem tail3 : ledger.tailWindow 3 = true := by kernel_check_true
private theorem tail4 : ledger.tailWindow 4 = true := by kernel_check_true
private theorem tail5 : ledger.tailWindow 5 = true := by kernel_check_true
private theorem tail6 : ledger.tailWindow 6 = true := by kernel_check_true
private theorem tail7 : ledger.tailWindow 7 = true := by kernel_check_true
private theorem tail8 : ledger.tailWindow 8 = true := by kernel_check_true
private theorem tail9 : ledger.tailWindow 9 = true := by kernel_check_true
private theorem tail10 : ledger.tailWindow 10 = true := by kernel_check_true
private theorem tail11 : ledger.tailWindow 11 = true := by kernel_check_true
private theorem tail12 : ledger.tailWindow 12 = true := by kernel_check_true
private theorem tail13 : ledger.tailWindow 13 = true := by kernel_check_true
private theorem tail14 : ledger.tailWindow 14 = true := by kernel_check_true
private theorem tail15 : ledger.tailWindow 15 = true := by kernel_check_true

private theorem readyHeader : ledger.searchHeader ranks = true :=
  PriceLedger.header_of_parts ledger ranks
    (PriceLedger.eight (p := fun u => ledger.sortedSlot ranks u && ledger.coveredSlot ranks u)
      slot0 slot1 slot2 slot3 slot4 slot5 slot6 slot7)
    (PriceLedger.eight (p := fun u => (List.finRange 8).all (ledger.rawTestPair ranks u))
      pair0 pair1 pair2 pair3 pair4 pair5 pair6 pair7)
    (PriceLedger.sixteen (p := ledger.tailWindow)
      tail0 tail1 tail2 tail3 tail4 tail5 tail6 tail7 tail8 tail9 tail10 tail11 tail12 tail13 tail14 tail15)

theorem priced : (catalogue 8131).Priced :=
  Receipt.root completeSearch (Ready.make (by decide +kernel) readyHeader verifiedPrices)

#print axioms priced
end Levine.BookPair.ResidualTransfers.Row8131
