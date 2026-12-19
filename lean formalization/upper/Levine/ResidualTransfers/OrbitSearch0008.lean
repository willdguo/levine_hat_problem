import Levine.ResidualTransfers.OrbitData0008
import Levine.BookPairSymmetryNotebook

namespace Levine.BookPair.ResidualTransfers.Row0008
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def entry0 : SearchPosition :=
  ⟨4, 12, [(3,0,1),(1,0,2),(2,1,2),(4,1,3)], [0, 5, 6, 7], 895893504⟩

private def earlier0 : Notebook (catalogue 8) ledger ranks :=
  Notebook.empty (catalogue 8) ledger ranks

private theorem solved0 : Receipt (catalogue 8) ledger ranks entry0.count entry0.edges :=
  earlier0.check entry0 (by kernel_check_true) (by kernel_check_true)

private def entry1 : SearchPosition :=
  ⟨6, 12, [(3,0,1),(1,0,2)], [0, 2, 4, 5, 6, 7], 463552512⟩

private def earlier1 : Notebook (catalogue 8) ledger ranks :=
  (Notebook.empty (catalogue 8) ledger ranks).add solved0

private theorem solved1 : Receipt (catalogue 8) ledger ranks entry1.count entry1.edges :=
  earlier1.check entry1 (by kernel_check_true) (by kernel_check_true)

private def entry2 : SearchPosition :=
  ⟨6, 12, [(3,0,1),(1,0,4)], [0, 2, 4, 5, 6, 7], 421773312⟩

private def earlier2 : Notebook (catalogue 8) ledger ranks :=
  Notebook.empty (catalogue 8) ledger ranks

private theorem solved2 : Receipt (catalogue 8) ledger ranks entry2.count entry2.edges :=
  earlier2.check entry2 (by kernel_check_true) (by kernel_check_true)

private def entry3 : SearchPosition :=
  ⟨6, 12, [(3,0,1),(1,0,6)], [0, 2, 4, 5, 6, 7], 412680192⟩

private def earlier3 : Notebook (catalogue 8) ledger ranks :=
  Notebook.empty (catalogue 8) ledger ranks

private theorem solved3 : Receipt (catalogue 8) ledger ranks entry3.count entry3.edges :=
  earlier3.check entry3 (by kernel_check_true) (by kernel_check_true)

private def entry4 : SearchPosition :=
  ⟨6, 12, [(3,0,1),(1,0,7)], [0, 2, 4, 5, 6, 7], 411942912⟩

private def earlier4 : Notebook (catalogue 8) ledger ranks :=
  Notebook.empty (catalogue 8) ledger ranks

private theorem solved4 : Receipt (catalogue 8) ledger ranks entry4.count entry4.edges :=
  earlier4.check entry4 (by kernel_check_true) (by kernel_check_true)

private theorem moved0 : Receipt (catalogue 8) ledger ranks 12 [(3,0,1),(1,0,3)] :=
  Receipt.move (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved2

private theorem moved1 : Receipt (catalogue 8) ledger ranks 12 [(3,0,1),(1,0,9)] :=
  Receipt.move (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved3

private theorem moved2 : Receipt (catalogue 8) ledger ranks 12 [(3,0,1),(1,0,11)] :=
  Receipt.move (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved4

private theorem moved3 : Receipt (catalogue 8) ledger ranks 12 [(3,0,1),(1,0,10)] :=
  Receipt.move (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved4

private theorem moved4 : Receipt (catalogue 8) ledger ranks 12 [(3,0,1),(1,0,8)] :=
  Receipt.move (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved4

private def entry5 : SearchPosition :=
  ⟨7, 12, [(3,0,1)], [0, 1, 2, 4, 5, 6, 7], 242122752⟩

private def earlier5 : Notebook (catalogue 8) ledger ranks :=
  (((((((((Notebook.empty (catalogue 8) ledger ranks).add solved1).add solved2).add solved3).add solved4).add moved0).add moved1).add moved2).add moved3).add moved4

private theorem solved5 : Receipt (catalogue 8) ledger ranks entry5.count entry5.edges :=
  earlier5.check entry5 (by kernel_check_true) (by kernel_check_true)

private def entry6 : SearchPosition :=
  ⟨7, 12, [(3,0,2)], [0, 1, 2, 4, 5, 6, 7], 214843392⟩

private def earlier6 : Notebook (catalogue 8) ledger ranks :=
  Notebook.empty (catalogue 8) ledger ranks

private theorem solved6 : Receipt (catalogue 8) ledger ranks entry6.count entry6.edges :=
  earlier6.check entry6 (by kernel_check_true) (by kernel_check_true)

private def entry7 : SearchPosition :=
  ⟨7, 12, [(3,0,7)], [0, 1, 2, 4, 5, 6, 7], 203538432⟩

private def earlier7 : Notebook (catalogue 8) ledger ranks :=
  Notebook.empty (catalogue 8) ledger ranks

private theorem solved7 : Receipt (catalogue 8) ledger ranks entry7.count entry7.edges :=
  earlier7.check entry7 (by kernel_check_true) (by kernel_check_true)

private theorem moved5 : Receipt (catalogue 8) ledger ranks 12 [(3,0,4)] :=
  Receipt.move (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved6

private theorem moved6 : Receipt (catalogue 8) ledger ranks 12 [(3,0,3)] :=
  Receipt.move (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved6

private theorem moved7 : Receipt (catalogue 8) ledger ranks 12 [(3,0,11)] :=
  Receipt.move (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved7

private theorem moved8 : Receipt (catalogue 8) ledger ranks 12 [(3,0,10)] :=
  Receipt.move (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved7

private theorem moved9 : Receipt (catalogue 8) ledger ranks 12 [(3,0,9)] :=
  Receipt.move (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved7

private theorem moved10 : Receipt (catalogue 8) ledger ranks 12 [(3,0,8)] :=
  Receipt.move (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved7

private theorem moved11 : Receipt (catalogue 8) ledger ranks 12 [(3,0,6)] :=
  Receipt.move (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved7

private def entry8 : SearchPosition :=
  ⟨8, 12, [], [0, 1, 2, 3, 4, 5, 6, 7], 0⟩

private def earlier8 : Notebook (catalogue 8) ledger ranks :=
  ((((((((((Notebook.empty (catalogue 8) ledger ranks).add solved5).add solved6).add solved7).add moved5).add moved6).add moved7).add moved8).add moved9).add moved10).add moved11

private theorem solved8 : Receipt (catalogue 8) ledger ranks entry8.count entry8.edges :=
  earlier8.check entry8 (by kernel_check_true) (by kernel_check_true)

theorem completeSearch : Receipt (catalogue 8) ledger ranks (catalogue 8).count [] :=
  solved8

#print axioms completeSearch
end Levine.BookPair.ResidualTransfers.Row0008
