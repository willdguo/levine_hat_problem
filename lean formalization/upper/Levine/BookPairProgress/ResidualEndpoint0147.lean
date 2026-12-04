import Levine.BookPairPriceData.Part023
import Levine.BookPairPriceRankData.Part023
import Levine.BookPairPriceSlotChecks
import Levine.Quotient.CensusBoolean

namespace Levine.BookPair.PriceChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open PriceData

private theorem slot0 : (ledger0147.sortedSlot ranks0147 0 && ledger0147.coveredSlot ranks0147 0) = true := by kernel_check_true

private theorem slot1 : (ledger0147.sortedSlot ranks0147 1 && ledger0147.coveredSlot ranks0147 1) = true := by kernel_check_true

private theorem slot2 : (ledger0147.sortedSlot ranks0147 2 && ledger0147.coveredSlot ranks0147 2) = true := by kernel_check_true

private theorem slot3 : (ledger0147.sortedSlot ranks0147 3 && ledger0147.coveredSlot ranks0147 3) = true := by kernel_check_true

private theorem slot4 : (ledger0147.sortedSlot ranks0147 4 && ledger0147.coveredSlot ranks0147 4) = true := by kernel_check_true

private theorem slot5 : (ledger0147.sortedSlot ranks0147 5 && ledger0147.coveredSlot ranks0147 5) = true := by kernel_check_true

private theorem slot6 : (ledger0147.sortedSlot ranks0147 6 && ledger0147.coveredSlot ranks0147 6) = true := by kernel_check_true

private theorem slot7 : (ledger0147.sortedSlot ranks0147 7 && ledger0147.coveredSlot ranks0147 7) = true := by kernel_check_true

private theorem pair0 : ((List.finRange 8).all (ledger0147.rawTestPair ranks0147 0)) = true := by kernel_check_true

private theorem pair1 : ((List.finRange 8).all (ledger0147.rawTestPair ranks0147 1)) = true := by kernel_check_true

private theorem pair2 : ((List.finRange 8).all (ledger0147.rawTestPair ranks0147 2)) = true := by kernel_check_true

private theorem pair3 : ((List.finRange 8).all (ledger0147.rawTestPair ranks0147 3)) = true := by kernel_check_true

private theorem pair4 : ((List.finRange 8).all (ledger0147.rawTestPair ranks0147 4)) = true := by kernel_check_true

private theorem pair5 : ((List.finRange 8).all (ledger0147.rawTestPair ranks0147 5)) = true := by kernel_check_true

private theorem pair6 : ((List.finRange 8).all (ledger0147.rawTestPair ranks0147 6)) = true := by kernel_check_true

private theorem pair7 : ((List.finRange 8).all (ledger0147.rawTestPair ranks0147 7)) = true := by kernel_check_true

private theorem tail0 : (ledger0147.tailWindow 0) = true := by kernel_check_true

private theorem tail1 : (ledger0147.tailWindow 1) = true := by kernel_check_true

private theorem tail2 : (ledger0147.tailWindow 2) = true := by kernel_check_true

private theorem tail3 : (ledger0147.tailWindow 3) = true := by kernel_check_true

private theorem tail4 : (ledger0147.tailWindow 4) = true := by kernel_check_true

private theorem tail5 : (ledger0147.tailWindow 5) = true := by kernel_check_true

private theorem tail6 : (ledger0147.tailWindow 6) = true := by kernel_check_true

private theorem tail7 : (ledger0147.tailWindow 7) = true := by kernel_check_true

private theorem tail8 : (ledger0147.tailWindow 8) = true := by kernel_check_true

private theorem tail9 : (ledger0147.tailWindow 9) = true := by kernel_check_true

private theorem tail10 : (ledger0147.tailWindow 10) = true := by kernel_check_true

private theorem tail11 : (ledger0147.tailWindow 11) = true := by kernel_check_true

private theorem tail12 : (ledger0147.tailWindow 12) = true := by kernel_check_true

private theorem tail13 : (ledger0147.tailWindow 13) = true := by kernel_check_true

private theorem tail14 : (ledger0147.tailWindow 14) = true := by kernel_check_true

private theorem tail15 : (ledger0147.tailWindow 15) = true := by kernel_check_true

private theorem header : ledger0147.searchHeader ranks0147 = true :=
  ledger0147.header_of_parts ranks0147
    (PriceSearch.PriceLedger.eight (p := fun u => ledger0147.sortedSlot ranks0147 u && ledger0147.coveredSlot ranks0147 u) slot0 slot1 slot2 slot3 slot4 slot5 slot6 slot7)
    (PriceSearch.PriceLedger.eight (p := fun u => (List.finRange 8).all (ledger0147.rawTestPair ranks0147 u)) pair0 pair1 pair2 pair3 pair4 pair5 pair6 pair7)
    (PriceSearch.PriceLedger.sixteen (p := ledger0147.tailWindow) tail0 tail1 tail2 tail3 tail4 tail5 tail6 tail7 tail8 tail9 tail10 tail11 tail12 tail13 tail14 tail15)

private theorem rootChecked : ledger0147.rawCheck ranks0147 8 ledger0147.count [] (List.finRange 8) 0 = true := by
  kernel_check_true

theorem covered0147 : ledger0147.Certificate :=
  ledger0147.certificate_search ranks0147 header rootChecked

end Levine.BookPair.PriceChecks
