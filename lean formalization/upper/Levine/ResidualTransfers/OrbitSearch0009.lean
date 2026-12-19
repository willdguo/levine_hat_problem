import Levine.ResidualTransfers.OrbitData0009
import Levine.BookPairSymmetryNotebook

namespace Levine.BookPair.ResidualTransfers.Row0009
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def entry0 : SearchPosition :=
  ⟨7, 13, [(1,0,4)], [0, 2, 3, 4, 5, 6, 7], 212017152⟩

private def earlier0 : Notebook (catalogue 9) ledger ranks :=
  Notebook.empty (catalogue 9) ledger ranks

private theorem solved0 : Receipt (catalogue 9) ledger ranks entry0.count entry0.edges :=
  earlier0.check entry0 (by kernel_check_true) (by kernel_check_true)

private def entry1 : SearchPosition :=
  ⟨7, 13, [(1,0,5)], [0, 2, 3, 4, 5, 6, 7], 200343552⟩

private def earlier1 : Notebook (catalogue 9) ledger ranks :=
  Notebook.empty (catalogue 9) ledger ranks

private theorem solved1 : Receipt (catalogue 9) ledger ranks entry1.count entry1.edges :=
  earlier1.check entry1 (by kernel_check_true) (by kernel_check_true)

private theorem moved0 : Receipt (catalogue 9) ledger ranks 13 [(1,0,3)] :=
  Receipt.move (orbitPlan.actions[32]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved0

private theorem moved1 : Receipt (catalogue 9) ledger ranks 13 [(1,0,2)] :=
  Receipt.move (orbitPlan.actions[130]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved0

private theorem moved2 : Receipt (catalogue 9) ledger ranks 13 [(1,0,12)] :=
  Receipt.move (orbitPlan.actions[31]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private theorem moved3 : Receipt (catalogue 9) ledger ranks 13 [(1,0,11)] :=
  Receipt.move (orbitPlan.actions[26]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private theorem moved4 : Receipt (catalogue 9) ledger ranks 13 [(1,0,10)] :=
  Receipt.move (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private theorem moved5 : Receipt (catalogue 9) ledger ranks 13 [(1,0,9)] :=
  Receipt.move (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private theorem moved6 : Receipt (catalogue 9) ledger ranks 13 [(1,0,8)] :=
  Receipt.move (orbitPlan.actions[15]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private theorem moved7 : Receipt (catalogue 9) ledger ranks 13 [(1,0,7)] :=
  Receipt.move (orbitPlan.actions[10]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private theorem moved8 : Receipt (catalogue 9) ledger ranks 13 [(1,0,6)] :=
  Receipt.move (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private def entry2 : SearchPosition :=
  ⟨8, 13, [], [0, 1, 2, 3, 4, 5, 6, 7], 0⟩

private def earlier2 : Notebook (catalogue 9) ledger ranks :=
  (((((((((((Notebook.empty (catalogue 9) ledger ranks).add solved0).add solved1).add moved0).add moved1).add moved2).add moved3).add moved4).add moved5).add moved6).add moved7).add moved8

private theorem solved2 : Receipt (catalogue 9) ledger ranks entry2.count entry2.edges :=
  earlier2.check entry2 (by kernel_check_true) (by kernel_check_true)

theorem completeSearch : Receipt (catalogue 9) ledger ranks (catalogue 9).count [] :=
  solved2

#print axioms completeSearch
end Levine.BookPair.ResidualTransfers.Row0009
