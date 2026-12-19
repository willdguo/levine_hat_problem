import Levine.ResidualTransfers.OrbitData8133
import Levine.ResidualTransfers.GuideData8133
import Levine.BookPairGuidedSound

namespace Levine.BookPair.ResidualTransfers.Row8133
open PriceSearch PriceSearch.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def entry0 : SearchPosition :=
  ⟨3, 10, [(1,0,1),(6,0,6),(2,0,2),(5,0,5),(7,0,4)], [0, 3, 4], 1088458752⟩

private def earlier0 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved0 : Receipt (catalogue 8133) cutLedger ranks entry0.count entry0.edges :=
  earlier0.check entry0 guidedBook 33 (by kernel_check_true) (by kernel_check_true)

private def entry1 : SearchPosition :=
  ⟨3, 10, [(1,0,1),(6,0,6),(2,0,2),(5,0,5),(7,0,1)], [0, 3, 4], 1069350912⟩

private def earlier1 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved1 : Receipt (catalogue 8133) cutLedger ranks entry1.count entry1.edges :=
  earlier1.check entry1 guidedBook 31 (by kernel_check_true) (by kernel_check_true)

private theorem moved0 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,2),(5,0,5),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private theorem moved1 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,2),(5,0,5),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private theorem moved2 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,2),(5,0,5),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved0

private theorem moved3 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,2),(5,0,5),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private def entry2 : SearchPosition :=
  ⟨4, 10, [(1,0,1),(6,0,6),(2,0,2),(5,0,5)], [0, 3, 4, 7], 932339712⟩

private def earlier2 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 67635403379716353 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved1).add moved3).add moved2)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved0).add moved1).add moved0)

private theorem solved2 : Receipt (catalogue 8133) cutLedger ranks entry2.count entry2.edges :=
  earlier2.check entry2 guidedBook 4 (by kernel_check_true) (by kernel_check_true)

private def entry3 : SearchPosition :=
  ⟨3, 10, [(1,0,1),(6,0,6),(2,0,2),(5,0,8),(7,0,7)], [0, 3, 4], 1081393152⟩

private def earlier3 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved3 : Receipt (catalogue 8133) cutLedger ranks entry3.count entry3.edges :=
  earlier3.check entry3 guidedBook 76 (by kernel_check_true) (by kernel_check_true)

private def entry4 : SearchPosition :=
  ⟨3, 10, [(1,0,1),(6,0,6),(2,0,2),(5,0,8),(7,0,9)], [0, 3, 4], 1056940032⟩

private def earlier4 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved4 : Receipt (catalogue 8133) cutLedger ranks entry4.count entry4.edges :=
  earlier4.check entry4 guidedBook 79 (by kernel_check_true) (by kernel_check_true)

private def entry5 : SearchPosition :=
  ⟨3, 11, [(1,0,1),(6,0,6),(2,0,2),(5,0,10),(7,0,7)], [0, 3, 4], 1084065792⟩

private def earlier5 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved5 : Receipt (catalogue 8133) cutLedger ranks entry5.count entry5.edges :=
  earlier5.check entry5 guidedBook 90 (by kernel_check_true) (by kernel_check_true)

private def entry6 : SearchPosition :=
  ⟨3, 11, [(1,0,1),(6,0,6),(2,0,2),(5,0,10),(7,0,9)], [0, 3, 4], 1060780032⟩

private def earlier6 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved6 : Receipt (catalogue 8133) cutLedger ranks entry6.count entry6.edges :=
  earlier6.check entry6 guidedBook 94 (by kernel_check_true) (by kernel_check_true)

private def entry7 : SearchPosition :=
  ⟨3, 10, [(1,0,1),(6,0,5),(7,0,7),(2,0,2),(5,0,5)], [0, 3, 4], 1083236352⟩

private def earlier7 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved7 : Receipt (catalogue 8133) cutLedger ranks entry7.count entry7.edges :=
  earlier7.check entry7 guidedBook 4659 (by kernel_check_true) (by kernel_check_true)

private theorem moved4 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,2),(5,0,6),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved7

private def entry8 : SearchPosition :=
  ⟨4, 10, [(1,0,1),(6,0,6),(2,0,2),(5,0,6)], [0, 3, 4, 7], 877719552⟩

private def earlier8 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved4

private theorem solved8 : Receipt (catalogue 8133) cutLedger ranks entry8.count entry8.edges :=
  earlier8.check entry8 guidedBook 117 (by kernel_check_true) (by kernel_check_true)

private def entry9 : SearchPosition :=
  ⟨4, 10, [(1,0,1),(6,0,6),(2,0,2),(5,0,3)], [0, 3, 4, 7], 869916672⟩

private def earlier9 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved9 : Receipt (catalogue 8133) cutLedger ranks entry9.count entry9.edges :=
  earlier9.check entry9 guidedBook 105 (by kernel_check_true) (by kernel_check_true)

private def entry10 : SearchPosition :=
  ⟨4, 10, [(1,0,1),(6,0,6),(2,0,2),(5,3,5)], [0, 3, 4, 7], 830595072⟩

private def earlier10 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved10 : Receipt (catalogue 8133) cutLedger ranks entry10.count entry10.edges :=
  earlier10.check entry10 guidedBook 182 (by kernel_check_true) (by kernel_check_true)

private def entry11 : SearchPosition :=
  ⟨4, 10, [(1,0,1),(6,0,6),(2,0,2),(5,1,5)], [0, 3, 4, 7], 821747712⟩

private def earlier11 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved11 : Receipt (catalogue 8133) cutLedger ranks entry11.count entry11.edges :=
  earlier11.check entry11 guidedBook 180 (by kernel_check_true) (by kernel_check_true)

private theorem moved5 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,2),(5,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved9

private theorem moved6 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,2),(5,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved8

private theorem moved7 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,2),(5,6,5)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved11

private theorem moved8 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,2),(5,4,5)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved10

private def entry12 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,6),(2,0,2)], [0, 3, 4, 5, 7], 715702272⟩

private def earlier12 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 29044727886081 (Notebook.split 28632411025665 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved6).add solved9).add moved5)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved2).add solved8).add solved11))
    (Notebook.split 67688205707653377 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved10).add moved8).add moved7)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved3).add solved5).add solved4).add solved6))

private theorem solved12 : Receipt (catalogue 8133) cutLedger ranks entry12.count entry12.edges :=
  earlier12.check entry12 guidedBook 3 (by kernel_check_true) (by kernel_check_true)

private def entry13 : SearchPosition :=
  ⟨3, 10, [(1,0,1),(6,0,6),(2,0,7),(7,0,7),(5,0,5)], [0, 3, 4], 1064558592⟩

private def earlier13 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved13 : Receipt (catalogue 8133) cutLedger ranks entry13.count entry13.edges :=
  earlier13.check entry13 guidedBook 230 (by kernel_check_true) (by kernel_check_true)

private def entry14 : SearchPosition :=
  ⟨3, 10, [(1,0,1),(6,0,6),(2,0,7),(7,0,9),(5,0,5)], [0, 3, 4], 1048215552⟩

private def earlier14 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved14 : Receipt (catalogue 8133) cutLedger ranks entry14.count entry14.edges :=
  earlier14.check entry14 guidedBook 243 (by kernel_check_true) (by kernel_check_true)

private def entry15 : SearchPosition :=
  ⟨4, 10, [(1,0,1),(6,0,6),(2,0,7),(7,0,3)], [0, 3, 4, 5], 841039872⟩

private def earlier15 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved15 : Receipt (catalogue 8133) cutLedger ranks entry15.count entry15.edges :=
  earlier15.check entry15 guidedBook 258 (by kernel_check_true) (by kernel_check_true)

private theorem moved9 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,7),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved15

private def entry16 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,6),(2,0,7)], [0, 3, 4, 5, 7], 665935872⟩

private def earlier16 : Notebook (catalogue 8133) cutLedger ranks :=
  ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved15).add moved9).add solved13).add solved14

private theorem solved16 : Receipt (catalogue 8133) cutLedger ranks entry16.count entry16.edges :=
  earlier16.check entry16 guidedBook 228 (by kernel_check_true) (by kernel_check_true)

private theorem moved10 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,8),(7,0,7),(5,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved3

private theorem moved11 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,8),(7,0,9),(5,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved4

private def entry17 : SearchPosition :=
  ⟨4, 10, [(1,0,1),(6,0,6),(2,0,8),(7,0,3)], [0, 3, 4, 5], 828162048⟩

private def earlier17 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved17 : Receipt (catalogue 8133) cutLedger ranks entry17.count entry17.edges :=
  earlier17.check entry17 guidedBook 303 (by kernel_check_true) (by kernel_check_true)

private theorem moved12 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,8),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved17

private theorem moved13 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,0,6),(2,0,10),(7,0,7),(5,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved5

private theorem moved14 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,0,6),(2,0,10),(7,0,9),(5,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved6

private def entry18 : SearchPosition :=
  ⟨4, 11, [(1,0,1),(6,0,6),(2,0,10),(7,0,3)], [0, 3, 4, 5], 834336768⟩

private def earlier18 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved18 : Receipt (catalogue 8133) cutLedger ranks entry18.count entry18.edges :=
  earlier18.check entry18 guidedBook 355 (by kernel_check_true) (by kernel_check_true)

private def entry19 : SearchPosition :=
  ⟨4, 11, [(1,0,1),(6,0,6),(2,0,10),(7,0,1)], [0, 3, 4, 5], 812992512⟩

private def earlier19 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved19 : Receipt (catalogue 8133) cutLedger ranks entry19.count entry19.edges :=
  earlier19.check entry19 guidedBook 351 (by kernel_check_true) (by kernel_check_true)

private theorem moved15 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,0,6),(2,0,10),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved19

private theorem moved16 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,0,6),(2,0,10),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved18

private def entry20 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,6),(2,0,10)], [0, 3, 4, 5, 7], 664891392⟩

private def earlier20 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 33039081025793 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved19).add solved18).add moved16)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved15).add moved13).add moved14)

private theorem solved20 : Receipt (catalogue 8133) cutLedger ranks entry20.count entry20.edges :=
  earlier20.check entry20 guidedBook 313 (by kernel_check_true) (by kernel_check_true)

private theorem moved17 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,3),(5,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved9

private def entry21 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,6),(2,0,3)], [0, 3, 4, 5, 7], 651313152⟩

private def earlier21 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved17

private theorem solved21 : Receipt (catalogue 8133) cutLedger ranks entry21.count entry21.edges :=
  earlier21.check entry21 guidedBook 421 (by kernel_check_true) (by kernel_check_true)

private theorem moved18 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,1),(7,0,7),(5,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[19]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved7

private def entry22 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,6),(2,0,1)], [0, 3, 4, 5, 7], 656412672⟩

private def earlier22 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved18

private theorem solved22 : Receipt (catalogue 8133) cutLedger ranks entry22.count entry22.edges :=
  earlier22.check entry22 guidedBook 369 (by kernel_check_true) (by kernel_check_true)

private def entry23 : SearchPosition :=
  ⟨3, 10, [(1,0,1),(6,0,1),(7,0,7),(2,0,2),(5,0,5)], [0, 3, 4], 1049137152⟩

private def earlier23 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved23 : Receipt (catalogue 8133) cutLedger ranks entry23.count entry23.edges :=
  earlier23.check entry23 guidedBook 1414 (by kernel_check_true) (by kernel_check_true)

private theorem moved19 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,5),(7,0,7),(5,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved23

private def entry24 : SearchPosition :=
  ⟨3, 10, [(1,0,1),(6,0,6),(2,0,9),(7,0,7),(5,0,5)], [0, 3, 4], 1077460992⟩

private def earlier24 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved24 : Receipt (catalogue 8133) cutLedger ranks entry24.count entry24.edges :=
  earlier24.check entry24 guidedBook 477 (by kernel_check_true) (by kernel_check_true)

private def entry25 : SearchPosition :=
  ⟨3, 10, [(1,0,1),(6,0,6),(2,0,9),(7,0,9),(5,0,5)], [0, 3, 4], 1047232512⟩

private def earlier25 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved25 : Receipt (catalogue 8133) cutLedger ranks entry25.count entry25.edges :=
  earlier25.check entry25 guidedBook 491 (by kernel_check_true) (by kernel_check_true)

private def entry26 : SearchPosition :=
  ⟨4, 10, [(1,0,1),(6,0,6),(2,0,9),(7,0,3)], [0, 3, 4, 5], 826748928⟩

private def earlier26 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved26 : Receipt (catalogue 8133) cutLedger ranks entry26.count entry26.edges :=
  earlier26.check entry26 guidedBook 505 (by kernel_check_true) (by kernel_check_true)

private theorem moved20 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,9),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved26

private def entry27 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,6),(2,3,2)], [0, 3, 4, 5, 7], 611807232⟩

private def earlier27 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved27 : Receipt (catalogue 8133) cutLedger ranks entry27.count entry27.edges :=
  earlier27.check entry27 guidedBook 598 (by kernel_check_true) (by kernel_check_true)

private def entry28 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,6),(2,1,2)], [0, 3, 4, 5, 7], 606339072⟩

private def earlier28 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved28 : Receipt (catalogue 8133) cutLedger ranks entry28.count entry28.edges :=
  earlier28.check entry28 guidedBook 586 (by kernel_check_true) (by kernel_check_true)

private def entry29 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,6),(2,3,1)], [0, 3, 4, 5, 7], 562925568⟩

private def earlier29 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved29 : Receipt (catalogue 8133) cutLedger ranks entry29.count entry29.edges :=
  earlier29.check entry29 guidedBook 653 (by kernel_check_true) (by kernel_check_true)

private def entry30 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,6),(2,3,10)], [0, 3, 4, 5, 7], 559183872⟩

private def earlier30 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved30 : Receipt (catalogue 8133) cutLedger ranks entry30.count entry30.edges :=
  earlier30.check entry30 guidedBook 657 (by kernel_check_true) (by kernel_check_true)

private def entry31 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,6),(2,10,1)], [0, 3, 4, 5, 7], 552978432⟩

private def earlier31 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved31 : Receipt (catalogue 8133) cutLedger ranks entry31.count entry31.edges :=
  earlier31.check entry31 guidedBook 671 (by kernel_check_true) (by kernel_check_true)

private def entry32 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,6),(2,5,1)], [0, 3, 4, 5, 7], 551104512⟩

private def earlier32 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved32 : Receipt (catalogue 8133) cutLedger ranks entry32.count entry32.edges :=
  earlier32.check entry32 guidedBook 675 (by kernel_check_true) (by kernel_check_true)

private def entry33 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,6),(2,7,1)], [0, 3, 4, 5, 7], 551596032⟩

private def earlier33 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved33 : Receipt (catalogue 8133) cutLedger ranks entry33.count entry33.edges :=
  earlier33.check entry33 guidedBook 687 (by kernel_check_true) (by kernel_check_true)

private def entry34 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,6),(2,3,6)], [0, 3, 4, 5, 7], 558409728⟩

private def earlier34 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved34 : Receipt (catalogue 8133) cutLedger ranks entry34.count entry34.edges :=
  earlier34.check entry34 guidedBook 697 (by kernel_check_true) (by kernel_check_true)

private def entry35 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,6),(2,3,9)], [0, 3, 4, 5, 7], 557150208⟩

private def earlier35 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved35 : Receipt (catalogue 8133) cutLedger ranks entry35.count entry35.edges :=
  earlier35.check entry35 guidedBook 707 (by kernel_check_true) (by kernel_check_true)

private def entry36 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,6),(2,3,8)], [0, 3, 4, 5, 7], 555651072⟩

private def earlier36 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved36 : Receipt (catalogue 8133) cutLedger ranks entry36.count entry36.edges :=
  earlier36.check entry36 guidedBook 721 (by kernel_check_true) (by kernel_check_true)

private def entry37 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,6),(2,0,9)], [0, 3, 4, 5, 7], 660897792⟩

private def earlier37 : Notebook (catalogue 8133) cutLedger ranks :=
  ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved26).add moved20).add solved24).add solved25

private theorem solved37 : Receipt (catalogue 8133) cutLedger ranks entry37.count entry37.edges :=
  earlier37.check entry37 guidedBook 475 (by kernel_check_true) (by kernel_check_true)

private def entry38 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,6),(2,0,8)], [0, 3, 4, 5, 7], 659607552⟩

private def earlier38 : Notebook (catalogue 8133) cutLedger ranks :=
  ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved17).add moved12).add moved10).add moved11

private theorem solved38 : Receipt (catalogue 8133) cutLedger ranks entry38.count entry38.edges :=
  earlier38.check entry38 guidedBook 271 (by kernel_check_true) (by kernel_check_true)

private def entry39 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,6),(2,0,5)], [0, 3, 4, 5, 7], 657948672⟩

private def earlier39 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved19

private theorem solved39 : Receipt (catalogue 8133) cutLedger ranks entry39.count entry39.edges :=
  earlier39.check entry39 guidedBook 440 (by kernel_check_true) (by kernel_check_true)

private theorem moved21 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved22

private theorem moved22 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved21

private theorem moved23 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved28

private theorem moved24 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved27

private theorem moved25 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,4,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved29

private theorem moved26 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,0,6),(2,4,10)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved30

private theorem moved27 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,0,6),(2,10,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved31

private theorem moved28 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,5,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved32

private theorem moved29 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,7,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved33

private theorem moved30 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,4,1)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved34

private theorem moved31 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,4,9)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved35

private theorem moved32 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,6),(2,4,8)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved36

private def entry40 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,0,6)], [0, 2, 3, 4, 5, 7], 487391232⟩

private def earlier40 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 10979651841 (Notebook.split 10774130945 (Notebook.split 10757353729 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved22).add solved12).add solved21)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved22).add solved39).add moved21).add solved16))
    (Notebook.split 10946097409 (((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved38).add solved37).add solved20).add solved28)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved29).add solved27).add solved34).add solved36)))
    (Notebook.split 11050955009 (Notebook.split 11017400577 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved35).add solved30).add moved30)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved24).add moved25).add moved32).add moved31))
    (Notebook.split 11214532865 (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved26).add solved32).add moved28).add moved23)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved33).add moved29).add solved31).add moved27)))

private theorem solved40 : Receipt (catalogue 8133) cutLedger ranks entry40.count entry40.edges :=
  earlier40.check entry40 guidedBook 2 (by kernel_check_true) (by kernel_check_true)

private theorem moved33 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,7),(7,0,7),(2,0,2),(5,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved13

private theorem moved34 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,7),(7,0,9),(2,0,2),(5,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved14

private def entry41 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,7),(7,0,5)], [0, 2, 3, 4, 5], 603205632⟩

private def earlier41 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved41 : Receipt (catalogue 8133) cutLedger ranks entry41.count entry41.edges :=
  earlier41.check entry41 guidedBook 801 (by kernel_check_true) (by kernel_check_true)

private theorem moved35 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,7),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved41

private theorem moved36 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,7),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved41

private theorem moved37 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,7),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved41

private def entry42 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,0,7)], [0, 2, 3, 4, 5, 7], 427548672⟩

private def earlier42 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 16130259201 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved37).add moved36).add moved35)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved41).add moved33).add moved34)

private theorem solved42 : Receipt (catalogue 8133) cutLedger ranks entry42.count entry42.edges :=
  earlier42.check entry42 guidedBook 728 (by kernel_check_true) (by kernel_check_true)

private theorem moved38 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,8),(7,0,7),(2,0,2),(5,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved3

private def entry43 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,8),(7,0,7)], [0, 2, 3, 4, 5], 658132992⟩

private def earlier43 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved38

private theorem solved43 : Receipt (catalogue 8133) cutLedger ranks entry43.count entry43.edges :=
  earlier43.check entry43 guidedBook 834 (by kernel_check_true) (by kernel_check_true)

private theorem moved39 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,8),(7,0,9),(2,0,2),(5,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved4

private def entry44 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,8),(7,0,5)], [0, 2, 3, 4, 5], 622854144⟩

private def earlier44 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved44 : Receipt (catalogue 8133) cutLedger ranks entry44.count entry44.edges :=
  earlier44.check entry44 guidedBook 948 (by kernel_check_true) (by kernel_check_true)

private theorem moved40 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,8),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved44

private theorem moved41 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,8),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved44

private theorem moved42 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,8),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved44

private def entry45 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,0,8)], [0, 2, 3, 4, 5, 7], 442294272⟩

private def earlier45 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 16130261249 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved42).add moved41).add moved40)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved44).add solved43).add moved39)

private theorem solved45 : Receipt (catalogue 8133) cutLedger ranks entry45.count entry45.edges :=
  earlier45.check entry45 guidedBook 833 (by kernel_check_true) (by kernel_check_true)

private theorem moved43 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,0,10),(7,0,7),(2,0,2),(5,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved5

private def entry46 : SearchPosition :=
  ⟨3, 11, [(1,0,1),(6,0,5),(7,0,7),(2,0,10),(5,0,5)], [0, 3, 4], 1036612608⟩

private def earlier46 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved46 : Receipt (catalogue 8133) cutLedger ranks entry46.count entry46.edges :=
  earlier46.check entry46 guidedBook 4661 (by kernel_check_true) (by kernel_check_true)

private theorem moved44 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,0,10),(7,0,7),(2,0,2),(5,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved46

private def entry47 : SearchPosition :=
  ⟨4, 11, [(1,0,10),(7,0,7),(6,0,6),(2,0,10)], [0, 3, 4, 5], 825596928⟩

private def earlier47 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved47 : Receipt (catalogue 8133) cutLedger ranks entry47.count entry47.edges :=
  earlier47.check entry47 guidedBook 4662 (by kernel_check_true) (by kernel_check_true)

private theorem moved45 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,0,10),(7,0,7),(2,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved47

private def entry48 : SearchPosition :=
  ⟨4, 11, [(1,0,10),(7,0,7),(6,0,6),(2,0,1)], [0, 3, 4, 5], 829728768⟩

private def earlier48 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved48 : Receipt (catalogue 8133) cutLedger ranks entry48.count entry48.edges :=
  earlier48.check entry48 guidedBook 4664 (by kernel_check_true) (by kernel_check_true)

private theorem moved46 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,0,10),(7,0,7),(2,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved48

private def entry49 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,10),(7,0,7)], [0, 2, 3, 4, 5], 658286592⟩

private def earlier49 : Notebook (catalogue 8133) cutLedger ranks :=
  ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved46).add moved45).add moved44).add moved43

private theorem solved49 : Receipt (catalogue 8133) cutLedger ranks entry49.count entry49.edges :=
  earlier49.check entry49 guidedBook 1023 (by kernel_check_true) (by kernel_check_true)

private theorem moved47 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,0,10),(7,0,9),(2,0,2),(5,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved6

private def entry50 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,10),(7,0,9)], [0, 2, 3, 4, 5], 646060032⟩

private def earlier50 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved47

private theorem solved50 : Receipt (catalogue 8133) cutLedger ranks entry50.count entry50.edges :=
  earlier50.check entry50 guidedBook 1082 (by kernel_check_true) (by kernel_check_true)

private def entry51 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,10),(7,0,10)], [0, 2, 3, 4, 5], 616086528⟩

private def earlier51 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved51 : Receipt (catalogue 8133) cutLedger ranks entry51.count entry51.edges :=
  earlier51.check entry51 guidedBook 1115 (by kernel_check_true) (by kernel_check_true)

private def entry52 : SearchPosition :=
  ⟨5, 12, [(1,0,1),(6,0,10),(7,0,11)], [0, 2, 3, 4, 5], 621116928⟩

private def earlier52 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved52 : Receipt (catalogue 8133) cutLedger ranks entry52.count entry52.edges :=
  earlier52.check entry52 guidedBook 1136 (by kernel_check_true) (by kernel_check_true)

private def entry53 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,10),(7,0,6)], [0, 2, 3, 4, 5], 604311552⟩

private def earlier53 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved53 : Receipt (catalogue 8133) cutLedger ranks entry53.count entry53.edges :=
  earlier53.check entry53 guidedBook 1186 (by kernel_check_true) (by kernel_check_true)

private def entry54 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,10),(7,0,5)], [0, 2, 3, 4, 5], 622030848⟩

private def earlier54 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved54 : Receipt (catalogue 8133) cutLedger ranks entry54.count entry54.edges :=
  earlier54.check entry54 guidedBook 1173 (by kernel_check_true) (by kernel_check_true)

private def entry55 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,10),(7,0,1)], [0, 2, 3, 4, 5], 595617792⟩

private def earlier55 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved55 : Receipt (catalogue 8133) cutLedger ranks entry55.count entry55.edges :=
  earlier55.check entry55 guidedBook 1166 (by kernel_check_true) (by kernel_check_true)

private def entry56 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,10),(7,0,8)], [0, 2, 3, 4, 5], 600735744⟩

private def earlier56 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved56 : Receipt (catalogue 8133) cutLedger ranks entry56.count entry56.edges :=
  earlier56.check entry56 guidedBook 1199 (by kernel_check_true) (by kernel_check_true)

private def entry57 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,10),(7,8,7)], [0, 2, 3, 4, 5], 548984832⟩

private def earlier57 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved57 : Receipt (catalogue 8133) cutLedger ranks entry57.count entry57.edges :=
  earlier57.check entry57 guidedBook 1205 (by kernel_check_true) (by kernel_check_true)

private def entry58 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,10),(7,10,7)], [0, 2, 3, 4, 5], 542466048⟩

private def earlier58 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved58 : Receipt (catalogue 8133) cutLedger ranks entry58.count entry58.edges :=
  earlier58.check entry58 guidedBook 1208 (by kernel_check_true) (by kernel_check_true)

private def entry59 : SearchPosition :=
  ⟨5, 12, [(1,0,1),(6,0,10),(7,11,7)], [0, 2, 3, 4, 5], 539831808⟩

private def earlier59 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved59 : Receipt (catalogue 8133) cutLedger ranks entry59.count entry59.edges :=
  earlier59.check entry59 guidedBook 1210 (by kernel_check_true) (by kernel_check_true)

private def entry60 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,10),(7,6,7)], [0, 2, 3, 4, 5], 544723968⟩

private def earlier60 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved60 : Receipt (catalogue 8133) cutLedger ranks entry60.count entry60.edges :=
  earlier60.check entry60 guidedBook 1222 (by kernel_check_true) (by kernel_check_true)

private def entry61 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,10),(7,2,7)], [0, 2, 3, 4, 5], 535753728⟩

private def earlier61 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved61 : Receipt (catalogue 8133) cutLedger ranks entry61.count entry61.edges :=
  earlier61.check entry61 guidedBook 1216 (by kernel_check_true) (by kernel_check_true)

private def entry62 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,10),(7,1,7)], [0, 2, 3, 4, 5], 544708608⟩

private def earlier62 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved62 : Receipt (catalogue 8133) cutLedger ranks entry62.count entry62.edges :=
  earlier62.check entry62 guidedBook 1214 (by kernel_check_true) (by kernel_check_true)

private theorem moved48 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,0,10),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved54

private theorem moved49 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,0,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved54

private theorem moved50 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,0,10),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved54

private theorem moved51 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,0,10),(7,5,7)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved61

private def entry63 : SearchPosition :=
  ⟨6, 11, [(1,0,1),(6,0,10)], [0, 2, 3, 4, 5, 7], 443768832⟩

private def earlier63 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 16151236865 (Notebook.split 16130265345 (((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved55).add moved50).add moved49).add moved48)
    (Notebook.split 16138653953 (((Notebook.empty (catalogue 8133) cutLedger ranks).add solved54).add solved53)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved49).add solved56).add solved50)))
    (Notebook.split 16474198273 (((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved51).add solved52).add solved62).add solved61)
    (Notebook.split 16675524865 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved51).add solved60)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved57).add solved58).add solved59)))

private theorem solved63 : Receipt (catalogue 8133) cutLedger ranks entry63.count entry63.edges :=
  earlier63.check entry63 guidedBook 1022 (by kernel_check_true) (by kernel_check_true)

private def entry64 : SearchPosition :=
  ⟨3, 10, [(1,0,1),(6,0,3),(7,0,7),(2,0,2),(5,0,5)], [0, 3, 4], 1074266112⟩

private def earlier64 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved64 : Receipt (catalogue 8133) cutLedger ranks entry64.count entry64.edges :=
  earlier64.check entry64 guidedBook 4669 (by kernel_check_true) (by kernel_check_true)

private theorem moved52 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,4),(7,0,7),(2,0,2),(5,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved64

private def entry65 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,4),(7,0,7)], [0, 2, 3, 4, 5], 658624512⟩

private def earlier65 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved52

private theorem solved65 : Receipt (catalogue 8133) cutLedger ranks entry65.count entry65.edges :=
  earlier65.check entry65 guidedBook 1266 (by kernel_check_true) (by kernel_check_true)

private def entry66 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,4),(7,0,10)], [0, 2, 3, 4, 5], 621539328⟩

private def earlier66 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved66 : Receipt (catalogue 8133) cutLedger ranks entry66.count entry66.edges :=
  earlier66.check entry66 guidedBook 1311 (by kernel_check_true) (by kernel_check_true)

private def entry67 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,4),(7,0,6)], [0, 2, 3, 4, 5], 604372992⟩

private def earlier67 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved67 : Receipt (catalogue 8133) cutLedger ranks entry67.count entry67.edges :=
  earlier67.check entry67 guidedBook 1366 (by kernel_check_true) (by kernel_check_true)

private def entry68 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,4),(7,0,5)], [0, 2, 3, 4, 5], 623960064⟩

private def earlier68 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved68 : Receipt (catalogue 8133) cutLedger ranks entry68.count entry68.edges :=
  earlier68.check entry68 guidedBook 1358 (by kernel_check_true) (by kernel_check_true)

private def entry69 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,4),(7,0,4)], [0, 2, 3, 4, 5], 617422848⟩

private def earlier69 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved69 : Receipt (catalogue 8133) cutLedger ranks entry69.count entry69.edges :=
  earlier69.check entry69 guidedBook 1350 (by kernel_check_true) (by kernel_check_true)

private def entry70 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,4),(7,0,3)], [0, 2, 3, 4, 5], 621502464⟩

private def earlier70 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved70 : Receipt (catalogue 8133) cutLedger ranks entry70.count entry70.edges :=
  earlier70.check entry70 guidedBook 1338 (by kernel_check_true) (by kernel_check_true)

private def entry71 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,4),(7,0,2)], [0, 2, 3, 4, 5], 621502464⟩

private def earlier71 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved71 : Receipt (catalogue 8133) cutLedger ranks entry71.count entry71.edges :=
  earlier71.check entry71 guidedBook 1329 (by kernel_check_true) (by kernel_check_true)

private def entry72 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,4),(7,0,1)], [0, 2, 3, 4, 5], 597123072⟩

private def earlier72 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved72 : Receipt (catalogue 8133) cutLedger ranks entry72.count entry72.edges :=
  earlier72.check entry72 guidedBook 1325 (by kernel_check_true) (by kernel_check_true)

private def entry73 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,4),(7,0,8)], [0, 2, 3, 4, 5], 599384064⟩

private def earlier73 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved73 : Receipt (catalogue 8133) cutLedger ranks entry73.count entry73.edges :=
  earlier73.check entry73 guidedBook 1370 (by kernel_check_true) (by kernel_check_true)

private def entry74 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,4),(7,8,7)], [0, 2, 3, 4, 5], 545968128⟩

private def earlier74 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved74 : Receipt (catalogue 8133) cutLedger ranks entry74.count entry74.edges :=
  earlier74.check entry74 guidedBook 1374 (by kernel_check_true) (by kernel_check_true)

private def entry75 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,4),(7,1,7)], [0, 2, 3, 4, 5], 542244864⟩

private def earlier75 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved75 : Receipt (catalogue 8133) cutLedger ranks entry75.count entry75.edges :=
  earlier75.check entry75 guidedBook 1379 (by kernel_check_true) (by kernel_check_true)

private def entry76 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(7,0,9),(6,0,6)], [0, 2, 3, 4, 5], 647442432⟩

private def earlier76 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved76 : Receipt (catalogue 8133) cutLedger ranks entry76.count entry76.edges :=
  earlier76.check entry76 guidedBook 3157 (by kernel_check_true) (by kernel_check_true)

private theorem moved53 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved76

private def entry77 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,0,4)], [0, 2, 3, 4, 5, 7], 441987072⟩

private def earlier77 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 16138641665 (Notebook.split 16126058753 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved72).add solved71).add solved70)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved69).add solved68).add solved67))
    (Notebook.split 16151224577 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved65).add solved73).add moved53)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved66).add solved75).add solved74))

private theorem solved77 : Receipt (catalogue 8133) cutLedger ranks entry77.count entry77.edges :=
  earlier77.check entry77 guidedBook 1265 (by kernel_check_true) (by kernel_check_true)

private def entry78 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,1),(7,0,7)], [0, 2, 3, 4, 5], 617213952⟩

private def earlier78 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add solved23

private theorem solved78 : Receipt (catalogue 8133) cutLedger ranks entry78.count entry78.edges :=
  earlier78.check entry78 guidedBook 1412 (by kernel_check_true) (by kernel_check_true)

private def entry79 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,1),(7,0,9)], [0, 2, 3, 4, 5], 607506432⟩

private def earlier79 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved79 : Receipt (catalogue 8133) cutLedger ranks entry79.count entry79.edges :=
  earlier79.check entry79 guidedBook 1441 (by kernel_check_true) (by kernel_check_true)

private def entry80 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,1),(7,0,10)], [0, 2, 3, 4, 5], 579222528⟩

private def earlier80 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved80 : Receipt (catalogue 8133) cutLedger ranks entry80.count entry80.edges :=
  earlier80.check entry80 guidedBook 1459 (by kernel_check_true) (by kernel_check_true)

private def entry81 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,1),(7,0,6)], [0, 2, 3, 4, 5], 563699712⟩

private def earlier81 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved81 : Receipt (catalogue 8133) cutLedger ranks entry81.count entry81.edges :=
  earlier81.check entry81 guidedBook 1467 (by kernel_check_true) (by kernel_check_true)

private def entry82 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,1),(7,0,5)], [0, 2, 3, 4, 5], 579268608⟩

private def earlier82 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved82 : Receipt (catalogue 8133) cutLedger ranks entry82.count entry82.edges :=
  earlier82.check entry82 guidedBook 1464 (by kernel_check_true) (by kernel_check_true)

private def entry83 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,1),(7,0,1)], [0, 2, 3, 4, 5], 546312192⟩

private def earlier83 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved83 : Receipt (catalogue 8133) cutLedger ranks entry83.count entry83.edges :=
  earlier83.check entry83 guidedBook 1462 (by kernel_check_true) (by kernel_check_true)

private def entry84 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,1),(7,0,8)], [0, 2, 3, 4, 5], 561481728⟩

private def earlier84 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved84 : Receipt (catalogue 8133) cutLedger ranks entry84.count entry84.edges :=
  earlier84.check entry84 guidedBook 1470 (by kernel_check_true) (by kernel_check_true)

private theorem moved54 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,1),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved82

private theorem moved55 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,1),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved82

private theorem moved56 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,1),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved82

private def entry85 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,0,1)], [0, 2, 3, 4, 5, 7], 415383552⟩

private def earlier85 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 16134441217 (Notebook.split 16121858305 (((Notebook.empty (catalogue 8133) cutLedger ranks).add solved83).add moved56)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved55).add moved54).add solved82))
    (Notebook.split 16142829825 (((Notebook.empty (catalogue 8133) cutLedger ranks).add solved81).add solved78)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved84).add solved79).add solved80))

private theorem solved85 : Receipt (catalogue 8133) cutLedger ranks entry85.count entry85.edges :=
  earlier85.check entry85 guidedBook 1411 (by kernel_check_true) (by kernel_check_true)

private theorem moved57 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,9),(7,0,7),(2,0,2),(5,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved24

private def entry86 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,9),(7,0,7)], [0, 2, 3, 4, 5], 650569728⟩

private def earlier86 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved57

private theorem solved86 : Receipt (catalogue 8133) cutLedger ranks entry86.count entry86.edges :=
  earlier86.check entry86 guidedBook 1490 (by kernel_check_true) (by kernel_check_true)

private theorem moved58 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,9),(7,0,9),(2,0,2),(5,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved25

private def entry87 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,9),(7,0,9)], [0, 2, 3, 4, 5], 633495552⟩

private def earlier87 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved58

private theorem solved87 : Receipt (catalogue 8133) cutLedger ranks entry87.count entry87.edges :=
  earlier87.check entry87 guidedBook 1533 (by kernel_check_true) (by kernel_check_true)

private def entry88 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,0,9),(7,0,10)], [0, 2, 3, 4, 5], 611708928⟩

private def earlier88 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved88 : Receipt (catalogue 8133) cutLedger ranks entry88.count entry88.edges :=
  earlier88.check entry88 guidedBook 1560 (by kernel_check_true) (by kernel_check_true)

private def entry89 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,9),(7,0,6)], [0, 2, 3, 4, 5], 595027968⟩

private def earlier89 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved89 : Receipt (catalogue 8133) cutLedger ranks entry89.count entry89.edges :=
  earlier89.check entry89 guidedBook 1596 (by kernel_check_true) (by kernel_check_true)

private def entry90 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,9),(7,0,5)], [0, 2, 3, 4, 5], 612777984⟩

private def earlier90 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved90 : Receipt (catalogue 8133) cutLedger ranks entry90.count entry90.edges :=
  earlier90.check entry90 guidedBook 1588 (by kernel_check_true) (by kernel_check_true)

private def entry91 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,9),(7,0,1)], [0, 2, 3, 4, 5], 593805312⟩

private def earlier91 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved91 : Receipt (catalogue 8133) cutLedger ranks entry91.count entry91.edges :=
  earlier91.check entry91 guidedBook 1581 (by kernel_check_true) (by kernel_check_true)

private def entry92 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,9),(7,0,8)], [0, 2, 3, 4, 5], 582426624⟩

private def earlier92 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved92 : Receipt (catalogue 8133) cutLedger ranks entry92.count entry92.edges :=
  earlier92.check entry92 guidedBook 1602 (by kernel_check_true) (by kernel_check_true)

private def entry93 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,0,9),(7,8,7)], [0, 2, 3, 4, 5], 543111168⟩

private def earlier93 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved93 : Receipt (catalogue 8133) cutLedger ranks entry93.count entry93.edges :=
  earlier93.check entry93 guidedBook 1605 (by kernel_check_true) (by kernel_check_true)

private theorem moved59 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,9),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved90

private theorem moved60 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,9),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved90

private theorem moved61 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,9),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved90

private def entry94 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,0,9)], [0, 2, 3, 4, 5, 7], 432771072⟩

private def earlier94 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 16134457601 (Notebook.split 16121874689 (((Notebook.empty (catalogue 8133) cutLedger ranks).add solved91).add moved61)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved60).add moved59).add solved90))
    (Notebook.split 16147040513 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved89).add solved86).add solved92)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved87).add solved88).add solved93))

private theorem solved94 : Receipt (catalogue 8133) cutLedger ranks entry94.count entry94.edges :=
  earlier94.check entry94 guidedBook 1489 (by kernel_check_true) (by kernel_check_true)

private def entry95 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,10,6),(7,0,7)], [0, 2, 3, 4, 5], 605601792⟩

private def earlier95 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved95 : Receipt (catalogue 8133) cutLedger ranks entry95.count entry95.edges :=
  earlier95.check entry95 guidedBook 1632 (by kernel_check_true) (by kernel_check_true)

private def entry96 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,10,6),(7,0,9)], [0, 2, 3, 4, 5], 586801152⟩

private def earlier96 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved96 : Receipt (catalogue 8133) cutLedger ranks entry96.count entry96.edges :=
  earlier96.check entry96 guidedBook 1659 (by kernel_check_true) (by kernel_check_true)

private def entry97 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,10,6),(7,0,10)], [0, 2, 3, 4, 5], 564928512⟩

private def earlier97 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved97 : Receipt (catalogue 8133) cutLedger ranks entry97.count entry97.edges :=
  earlier97.check entry97 guidedBook 1664 (by kernel_check_true) (by kernel_check_true)

private def entry98 : SearchPosition :=
  ⟨5, 12, [(1,0,1),(6,10,6),(7,0,11)], [0, 2, 3, 4, 5], 565112832⟩

private def earlier98 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved98 : Receipt (catalogue 8133) cutLedger ranks entry98.count entry98.edges :=
  earlier98.check entry98 guidedBook 1667 (by kernel_check_true) (by kernel_check_true)

private def entry99 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,10,6),(7,0,6)], [0, 2, 3, 4, 5], 551411712⟩

private def earlier99 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved99 : Receipt (catalogue 8133) cutLedger ranks entry99.count entry99.edges :=
  earlier99.check entry99 guidedBook 1675 (by kernel_check_true) (by kernel_check_true)

private def entry100 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,10,6),(7,0,2)], [0, 2, 3, 4, 5], 564375552⟩

private def earlier100 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved100 : Receipt (catalogue 8133) cutLedger ranks entry100.count entry100.edges :=
  earlier100.check entry100 guidedBook 1673 (by kernel_check_true) (by kernel_check_true)

private def entry101 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,10,6),(7,0,1)], [0, 2, 3, 4, 5], 549015552⟩

private def earlier101 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved101 : Receipt (catalogue 8133) cutLedger ranks entry101.count entry101.edges :=
  earlier101.check entry101 guidedBook 1670 (by kernel_check_true) (by kernel_check_true)

private def entry102 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,10,6),(7,0,8)], [0, 2, 3, 4, 5], 547258368⟩

private def earlier102 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved102 : Receipt (catalogue 8133) cutLedger ranks entry102.count entry102.edges :=
  earlier102.check entry102 guidedBook 1678 (by kernel_check_true) (by kernel_check_true)

private theorem moved62 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,10,6),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved100

private theorem moved63 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,10,6),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved100

private theorem moved64 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,10,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved100

private def entry103 : SearchPosition :=
  ⟨6, 11, [(1,0,1),(6,10,6)], [0, 2, 3, 4, 5, 7], 390868992⟩

private def earlier103 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 16134779137 (Notebook.split 16122196225 (((Notebook.empty (catalogue 8133) cutLedger ranks).add solved101).add solved100)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved64).add moved63).add moved62))
    (Notebook.split 16147362049 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved99).add solved95).add solved102)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved96).add solved97).add solved98))

private theorem solved103 : Receipt (catalogue 8133) cutLedger ranks entry103.count entry103.edges :=
  earlier103.check entry103 guidedBook 1631 (by kernel_check_true) (by kernel_check_true)

private def entry104 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,9,6),(7,0,2)], [0, 2, 3, 4, 5], 566218752⟩

private def earlier104 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved104 : Receipt (catalogue 8133) cutLedger ranks entry104.count entry104.edges :=
  earlier104.check entry104 guidedBook 1716 (by kernel_check_true) (by kernel_check_true)

private theorem moved65 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,9,6),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved104

private theorem moved66 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,9,6),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved104

private theorem moved67 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,9,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved104

private def entry105 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,9,6)], [0, 2, 3, 4, 5, 7], 393142272⟩

private def earlier105 : Notebook (catalogue 8133) cutLedger ranks :=
  ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved104).add moved67).add moved66).add moved65

private theorem solved105 : Receipt (catalogue 8133) cutLedger ranks entry105.count entry105.edges :=
  earlier105.check entry105 guidedBook 1683 (by kernel_check_true) (by kernel_check_true)

private def entry106 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,7,6),(7,0,2)], [0, 2, 3, 4, 5], 578568192⟩

private def earlier106 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved106 : Receipt (catalogue 8133) cutLedger ranks entry106.count entry106.edges :=
  earlier106.check entry106 guidedBook 1774 (by kernel_check_true) (by kernel_check_true)

private theorem moved68 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,7,6),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved106

private theorem moved69 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,7,6),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved106

private theorem moved70 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,7,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved106

private def entry107 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,7,6)], [0, 2, 3, 4, 5, 7], 397320192⟩

private def earlier107 : Notebook (catalogue 8133) cutLedger ranks :=
  ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved106).add moved70).add moved69).add moved68

private theorem solved107 : Receipt (catalogue 8133) cutLedger ranks entry107.count entry107.edges :=
  earlier107.check entry107 guidedBook 1732 (by kernel_check_true) (by kernel_check_true)

private def entry108 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,1,6)], [0, 2, 3, 4, 5, 7], 387612672⟩

private def earlier108 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved108 : Receipt (catalogue 8133) cutLedger ranks entry108.count entry108.edges :=
  earlier108.check entry108 guidedBook 1793 (by kernel_check_true) (by kernel_check_true)

private def entry109 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,8,6)], [0, 2, 3, 4, 5, 7], 375693312⟩

private def earlier109 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved109 : Receipt (catalogue 8133) cutLedger ranks entry109.count entry109.edges :=
  earlier109.check entry109 guidedBook 1841 (by kernel_check_true) (by kernel_check_true)

private def entry110 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,1,10),(7,0,7)], [0, 2, 3, 4, 5], 565874688⟩

private def earlier110 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved110 : Receipt (catalogue 8133) cutLedger ranks entry110.count entry110.edges :=
  earlier110.check entry110 guidedBook 1877 (by kernel_check_true) (by kernel_check_true)

private def entry111 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,1,10),(7,0,9)], [0, 2, 3, 4, 5], 553264128⟩

private def earlier111 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved111 : Receipt (catalogue 8133) cutLedger ranks entry111.count entry111.edges :=
  earlier111.check entry111 guidedBook 1880 (by kernel_check_true) (by kernel_check_true)

private def entry112 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,7,9),(7,0,7)], [0, 2, 3, 4, 5], 558071808⟩

private def earlier112 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved112 : Receipt (catalogue 8133) cutLedger ranks entry112.count entry112.edges :=
  earlier112.check entry112 guidedBook 1892 (by kernel_check_true) (by kernel_check_true)

private def entry113 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,7,9),(7,0,9)], [0, 2, 3, 4, 5], 557518848⟩

private def earlier113 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved113 : Receipt (catalogue 8133) cutLedger ranks entry113.count entry113.edges :=
  earlier113.check entry113 guidedBook 1895 (by kernel_check_true) (by kernel_check_true)

private def entry114 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,1,9),(7,0,7)], [0, 2, 3, 4, 5], 568639488⟩

private def earlier114 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved114 : Receipt (catalogue 8133) cutLedger ranks entry114.count entry114.edges :=
  earlier114.check entry114 guidedBook 1918 (by kernel_check_true) (by kernel_check_true)

private def entry115 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,1,9),(7,0,9)], [0, 2, 3, 4, 5], 555835392⟩

private def earlier115 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved115 : Receipt (catalogue 8133) cutLedger ranks entry115.count entry115.edges :=
  earlier115.check entry115 guidedBook 1921 (by kernel_check_true) (by kernel_check_true)

private def entry116 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,2,4),(7,0,7)], [0, 2, 3, 4, 5], 551497728⟩

private def earlier116 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved116 : Receipt (catalogue 8133) cutLedger ranks entry116.count entry116.edges :=
  earlier116.check entry116 guidedBook 1941 (by kernel_check_true) (by kernel_check_true)

private def entry117 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,2,4)], [0, 2, 3, 4, 5, 7], 337723392⟩

private def earlier117 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add solved116

private theorem solved117 : Receipt (catalogue 8133) cutLedger ranks entry117.count entry117.edges :=
  earlier117.check entry117 guidedBook 1940 (by kernel_check_true) (by kernel_check_true)

private def entry118 : SearchPosition :=
  ⟨6, 11, [(1,0,1),(6,2,10)], [0, 2, 3, 4, 5, 7], 331149312⟩

private def earlier118 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved118 : Receipt (catalogue 8133) cutLedger ranks entry118.count entry118.edges :=
  earlier118.check entry118 guidedBook 1951 (by kernel_check_true) (by kernel_check_true)

private def entry119 : SearchPosition :=
  ⟨6, 11, [(1,0,1),(6,10,7)], [0, 2, 3, 4, 5, 7], 318339072⟩

private def earlier119 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved119 : Receipt (catalogue 8133) cutLedger ranks entry119.count entry119.edges :=
  earlier119.check entry119 guidedBook 1958 (by kernel_check_true) (by kernel_check_true)

private def entry120 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,9,8)], [0, 2, 3, 4, 5, 7], 328691712⟩

private def earlier120 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved120 : Receipt (catalogue 8133) cutLedger ranks entry120.count entry120.edges :=
  earlier120.check entry120 guidedBook 1960 (by kernel_check_true) (by kernel_check_true)

private def entry121 : SearchPosition :=
  ⟨6, 12, [(1,0,1),(6,10,11)], [0, 2, 3, 4, 5, 7], 333545472⟩

private def earlier121 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved121 : Receipt (catalogue 8133) cutLedger ranks entry121.count entry121.edges :=
  earlier121.check entry121 guidedBook 1967 (by kernel_check_true) (by kernel_check_true)

private def entry122 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,9,4)], [0, 2, 3, 4, 5, 7], 334405632⟩

private def earlier122 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved122 : Receipt (catalogue 8133) cutLedger ranks entry122.count entry122.edges :=
  earlier122.check entry122 guidedBook 1978 (by kernel_check_true) (by kernel_check_true)

private def entry123 : SearchPosition :=
  ⟨6, 11, [(1,0,1),(6,7,10)], [0, 2, 3, 4, 5, 7], 348751872⟩

private def earlier123 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved123 : Receipt (catalogue 8133) cutLedger ranks entry123.count entry123.edges :=
  earlier123.check entry123 guidedBook 1980 (by kernel_check_true) (by kernel_check_true)

private def entry124 : SearchPosition :=
  ⟨6, 11, [(1,0,1),(6,10,2)], [0, 2, 3, 4, 5, 7], 335941632⟩

private def earlier124 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved124 : Receipt (catalogue 8133) cutLedger ranks entry124.count entry124.edges :=
  earlier124.check entry124 guidedBook 1995 (by kernel_check_true) (by kernel_check_true)

private def entry125 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,1,2),(7,0,7)], [0, 2, 3, 4, 5], 564707328⟩

private def earlier125 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved125 : Receipt (catalogue 8133) cutLedger ranks entry125.count entry125.edges :=
  earlier125.check entry125 guidedBook 4707 (by kernel_check_true) (by kernel_check_true)

private theorem moved71 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,1,4),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved125

private def entry126 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,1,4)], [0, 2, 3, 4, 5, 7], 339320832⟩

private def earlier126 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved71

private theorem solved126 : Receipt (catalogue 8133) cutLedger ranks entry126.count entry126.edges :=
  earlier126.check entry126 guidedBook 2007 (by kernel_check_true) (by kernel_check_true)

private def entry127 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,3,7)], [0, 2, 3, 4, 5, 7], 314683392⟩

private def earlier127 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved127 : Receipt (catalogue 8133) cutLedger ranks entry127.count entry127.edges :=
  earlier127.check entry127 guidedBook 2019 (by kernel_check_true) (by kernel_check_true)

private def entry128 : SearchPosition :=
  ⟨6, 11, [(1,0,1),(6,10,8)], [0, 2, 3, 4, 5, 7], 334927872⟩

private def earlier128 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved128 : Receipt (catalogue 8133) cutLedger ranks entry128.count entry128.edges :=
  earlier128.check entry128 guidedBook 2023 (by kernel_check_true) (by kernel_check_true)

private def entry129 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,9,1)], [0, 2, 3, 4, 5, 7], 330043392⟩

private def earlier129 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved129 : Receipt (catalogue 8133) cutLedger ranks entry129.count entry129.edges :=
  earlier129.check entry129 guidedBook 2034 (by kernel_check_true) (by kernel_check_true)

private def entry130 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,7,2),(7,0,7)], [0, 2, 3, 4, 5], 563785728⟩

private def earlier130 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved130 : Receipt (catalogue 8133) cutLedger ranks entry130.count entry130.edges :=
  earlier130.check entry130 guidedBook 4710 (by kernel_check_true) (by kernel_check_true)

private theorem moved72 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,7,4),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private def entry131 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,7,4)], [0, 2, 3, 4, 5, 7], 349888512⟩

private def earlier131 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved72

private theorem solved131 : Receipt (catalogue 8133) cutLedger ranks entry131.count entry131.edges :=
  earlier131.check entry131 guidedBook 2042 (by kernel_check_true) (by kernel_check_true)

private def entry132 : SearchPosition :=
  ⟨6, 11, [(1,0,1),(6,10,9)], [0, 2, 3, 4, 5, 7], 333637632⟩

private def earlier132 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved132 : Receipt (catalogue 8133) cutLedger ranks entry132.count entry132.edges :=
  earlier132.check entry132 guidedBook 2052 (by kernel_check_true) (by kernel_check_true)

private def entry133 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,7,1)], [0, 2, 3, 4, 5, 7], 348561408⟩

private def earlier133 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved133 : Receipt (catalogue 8133) cutLedger ranks entry133.count entry133.edges :=
  earlier133.check entry133 guidedBook 2061 (by kernel_check_true) (by kernel_check_true)

private def entry134 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,5,4)], [0, 2, 3, 4, 5, 7], 333484032⟩

private def earlier134 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved134 : Receipt (catalogue 8133) cutLedger ranks entry134.count entry134.edges :=
  earlier134.check entry134 guidedBook 2073 (by kernel_check_true) (by kernel_check_true)

private def entry135 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,3,4)], [0, 2, 3, 4, 5, 7], 331886592⟩

private def earlier135 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved135 : Receipt (catalogue 8133) cutLedger ranks entry135.count entry135.edges :=
  earlier135.check entry135 guidedBook 2075 (by kernel_check_true) (by kernel_check_true)

private def entry136 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,8,9)], [0, 2, 3, 4, 5, 7], 326111232⟩

private def earlier136 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved136 : Receipt (catalogue 8133) cutLedger ranks entry136.count entry136.edges :=
  earlier136.check entry136 guidedBook 2077 (by kernel_check_true) (by kernel_check_true)

private def entry137 : SearchPosition :=
  ⟨6, 11, [(1,0,1),(6,10,1)], [0, 2, 3, 4, 5, 7], 326642688⟩

private def earlier137 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved137 : Receipt (catalogue 8133) cutLedger ranks entry137.count entry137.edges :=
  earlier137.check entry137 guidedBook 2082 (by kernel_check_true) (by kernel_check_true)

private def entry138 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,2,9)], [0, 2, 3, 4, 5, 7], 329797632⟩

private def earlier138 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved138 : Receipt (catalogue 8133) cutLedger ranks entry138.count entry138.edges :=
  earlier138.check entry138 guidedBook 2087 (by kernel_check_true) (by kernel_check_true)

private def entry139 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,1,8)], [0, 2, 3, 4, 5, 7], 336986112⟩

private def earlier139 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved139 : Receipt (catalogue 8133) cutLedger ranks entry139.count entry139.edges :=
  earlier139.check entry139 guidedBook 2092 (by kernel_check_true) (by kernel_check_true)

private def entry140 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,2,1)], [0, 2, 3, 4, 5, 7], 321380352⟩

private def earlier140 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved140 : Receipt (catalogue 8133) cutLedger ranks entry140.count entry140.edges :=
  earlier140.check entry140 guidedBook 2108 (by kernel_check_true) (by kernel_check_true)

private def entry141 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,8,4)], [0, 2, 3, 4, 5, 7], 327585792⟩

private def earlier141 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved141 : Receipt (catalogue 8133) cutLedger ranks entry141.count entry141.edges :=
  earlier141.check entry141 guidedBook 2112 (by kernel_check_true) (by kernel_check_true)

private def entry142 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,5,8)], [0, 2, 3, 4, 5, 7], 325558272⟩

private def earlier142 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved142 : Receipt (catalogue 8133) cutLedger ranks entry142.count entry142.edges :=
  earlier142.check entry142 guidedBook 2114 (by kernel_check_true) (by kernel_check_true)

private def entry143 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(6,7,8)], [0, 2, 3, 4, 5, 7], 343990272⟩

private def earlier143 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved143 : Receipt (catalogue 8133) cutLedger ranks entry143.count entry143.edges :=
  earlier143.check entry143 guidedBook 2117 (by kernel_check_true) (by kernel_check_true)

private theorem moved73 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved77

private theorem moved74 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved77

private theorem moved75 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved77

private def entry144 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,5,6),(2,0,2)], [0, 3, 4, 5, 7], 609964032⟩

private def earlier144 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved144 : Receipt (catalogue 8133) cutLedger ranks entry144.count entry144.edges :=
  earlier144.check entry144 guidedBook 4671 (by kernel_check_true) (by kernel_check_true)

private theorem moved76 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,5,1),(6,0,6),(2,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved144

private def entry145 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(6,5,6),(2,0,10)], [0, 3, 4, 5, 7], 560504832⟩

private def earlier145 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved145 : Receipt (catalogue 8133) cutLedger ranks entry145.count entry145.edges :=
  earlier145.check entry145 guidedBook 4687 (by kernel_check_true) (by kernel_check_true)

private theorem moved77 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,5,1),(6,0,6),(2,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved145

private def entry146 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(6,5,6),(2,0,9)], [0, 3, 4, 5, 7], 555773952⟩

private def earlier146 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved146 : Receipt (catalogue 8133) cutLedger ranks entry146.count entry146.edges :=
  earlier146.check entry146 guidedBook 4689 (by kernel_check_true) (by kernel_check_true)

private theorem moved78 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,5,1),(6,0,6),(2,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved146

private def entry147 : SearchPosition :=
  ⟨6, 10, [(1,5,1),(6,0,6)], [0, 2, 3, 4, 5, 7], 383311872⟩

private def earlier147 : Notebook (catalogue 8133) cutLedger ranks :=
  (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved76).add moved78).add moved77

private theorem solved147 : Receipt (catalogue 8133) cutLedger ranks entry147.count entry147.edges :=
  earlier147.check entry147 guidedBook 4691 (by kernel_check_true) (by kernel_check_true)

private theorem moved79 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,5,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved147

private theorem moved80 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,4,6)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved147

private theorem moved81 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,3,6)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved147

private theorem moved82 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,2,6)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved147

private theorem moved83 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,5,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved117

private theorem moved84 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved117

private theorem moved85 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,3,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved117

private theorem moved86 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,5,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved118

private theorem moved87 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,4,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved118

private theorem moved88 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,3,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved118

private theorem moved89 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,9,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved122

private theorem moved90 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,9,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved122

private theorem moved91 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved122

private theorem moved92 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,10,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved124

private theorem moved93 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,10,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved124

private theorem moved94 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,1),(6,10,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved124

private theorem moved95 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved126

private theorem moved96 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved126

private theorem moved97 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved126

private theorem moved98 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,4,7)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved127

private theorem moved99 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,7,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved131

private theorem moved100 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,7,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved131

private theorem moved101 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,7,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved131

private theorem moved102 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,4,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved134

private theorem moved103 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,3,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved134

private theorem moved104 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,2,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved134

private theorem moved105 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,5,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved135

private theorem moved106 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,4,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved135

private theorem moved107 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,2,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved135

private theorem moved108 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,5,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved138

private theorem moved109 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,4,9)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved138

private theorem moved110 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,3,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved138

private theorem moved111 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,5,1)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved140

private theorem moved112 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,4,1)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved140

private theorem moved113 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,8,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved141

private theorem moved114 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,8,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved141

private theorem moved115 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved141

private theorem moved116 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,4,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved142

private theorem moved117 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,3,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved142

private theorem moved118 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,1),(6,2,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved142

private def entry148 : SearchPosition :=
  ⟨7, 10, [(1,0,1)], [0, 2, 3, 4, 5, 6, 7], 268050432⟩

private def earlier148 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 7510273 (Notebook.split 7422209 (Notebook.split 7377153 (Notebook.split 7352577 (Notebook.split 7346433 (((Notebook.empty (catalogue 8133) cutLedger ranks).add solved85).add moved75)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved74).add solved77).add moved73))
    (Notebook.split 7356673 (((Notebook.empty (catalogue 8133) cutLedger ranks).add solved40).add solved42)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved45).add solved94).add solved63)))
    (Notebook.split 7389441 (Notebook.split 7381249 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved97).add moved96)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved126).add moved95).add solved108))
    (Notebook.split 7414017 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved139).add solved140).add moved104)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved117).add moved107).add moved82))))
    (Notebook.split 7473409 (Notebook.split 7448833 (Notebook.split 7426305 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved118).add solved138)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved118).add moved103).add solved135))
    (Notebook.split 7454977 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved85).add moved81).add solved127)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved117).add moved110).add moved88)))
    (Notebook.split 7485697 (Notebook.split 7477505 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved112).add moved84)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved106).add moved102).add moved80))
    (Notebook.split 7491841 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved98).add moved116).add moved109)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved87).add moved111).add moved105)))))
    (Notebook.split 7639297 (Notebook.split 7579905 (Notebook.split 7524609 (Notebook.split 7516417 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved83).add solved134)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved79).add solved142).add moved108))
    (Notebook.split 7573761 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved86).add solved133)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved101).add moved100).add solved131)))
    (Notebook.split 7608577 (Notebook.split 7586049 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved99).add solved107)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved143).add solved123).add moved115))
    (Notebook.split 7614721 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved114).add solved141).add moved113)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved109).add solved136).add solved129))))
    (Notebook.split 7680257 (Notebook.split 7651585 (Notebook.split 7643393 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved91).add moved90)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved122).add moved89).add solved105))
    (Notebook.split 7674113 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved120).add solved137).add solved124)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved94).add moved93).add moved92)))
    (Notebook.split 16138684673 (Notebook.split 7684353 (((Notebook.empty (catalogue 8133) cutLedger ranks).add solved103).add solved119)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved128).add solved132).add solved121))
    (Notebook.split 16147073281 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved114).add solved110).add solved112)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved115).add solved111).add solved113)))))

private theorem solved148 : Receipt (catalogue 8133) cutLedger ranks entry148.count entry148.edges :=
  earlier148.check entry148 guidedBook 1 (by kernel_check_true) (by kernel_check_true)

private def entry149 : SearchPosition :=
  ⟨6, 10, [(1,0,7),(6,0,8)], [0, 2, 3, 4, 5, 7], 369942528⟩

private def earlier149 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved149 : Receipt (catalogue 8133) cutLedger ranks entry149.count entry149.edges :=
  earlier149.check entry149 guidedBook 2145 (by kernel_check_true) (by kernel_check_true)

private def entry150 : SearchPosition :=
  ⟨6, 10, [(1,0,7),(6,0,4)], [0, 2, 3, 4, 5, 7], 376799232⟩

private def earlier150 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved150 : Receipt (catalogue 8133) cutLedger ranks entry150.count entry150.edges :=
  earlier150.check entry150 guidedBook 2172 (by kernel_check_true) (by kernel_check_true)

private def entry151 : SearchPosition :=
  ⟨5, 11, [(1,0,7),(6,10,6),(7,0,7)], [0, 2, 3, 4, 5], 544253952⟩

private def earlier151 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved151 : Receipt (catalogue 8133) cutLedger ranks entry151.count entry151.edges :=
  earlier151.check entry151 guidedBook 2212 (by kernel_check_true) (by kernel_check_true)

private def entry152 : SearchPosition :=
  ⟨6, 10, [(1,0,7),(6,9,6)], [0, 2, 3, 4, 5, 7], 336678912⟩

private def earlier152 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved152 : Receipt (catalogue 8133) cutLedger ranks entry152.count entry152.edges :=
  earlier152.check entry152 guidedBook 2223 (by kernel_check_true) (by kernel_check_true)

private def entry153 : SearchPosition :=
  ⟨6, 10, [(1,0,7),(6,7,6)], [0, 2, 3, 4, 5, 7], 346079232⟩

private def earlier153 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved153 : Receipt (catalogue 8133) cutLedger ranks entry153.count entry153.edges :=
  earlier153.check entry153 guidedBook 2234 (by kernel_check_true) (by kernel_check_true)

private def entry154 : SearchPosition :=
  ⟨6, 10, [(1,0,7),(6,5,6)], [0, 2, 3, 4, 5, 7], 334897152⟩

private def earlier154 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved154 : Receipt (catalogue 8133) cutLedger ranks entry154.count entry154.edges :=
  earlier154.check entry154 guidedBook 2246 (by kernel_check_true) (by kernel_check_true)

private def entry155 : SearchPosition :=
  ⟨6, 10, [(1,0,7),(6,1,6)], [0, 2, 3, 4, 5, 7], 335695872⟩

private def earlier155 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved155 : Receipt (catalogue 8133) cutLedger ranks entry155.count entry155.edges :=
  earlier155.check entry155 guidedBook 2255 (by kernel_check_true) (by kernel_check_true)

private def entry156 : SearchPosition :=
  ⟨6, 10, [(1,0,7),(6,8,6)], [0, 2, 3, 4, 5, 7], 336003072⟩

private def earlier156 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved156 : Receipt (catalogue 8133) cutLedger ranks entry156.count entry156.edges :=
  earlier156.check entry156 guidedBook 2269 (by kernel_check_true) (by kernel_check_true)

private theorem moved119 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved42

private theorem moved120 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,7),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved150

private theorem moved121 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,7),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved150

private theorem moved122 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,7),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved150

private theorem moved123 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,7),(6,4,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved154

private theorem moved124 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,7),(6,3,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved154

private theorem moved125 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,7),(6,2,6)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved154

private def entry157 : SearchPosition :=
  ⟨7, 10, [(1,0,7)], [0, 2, 3, 4, 5, 6, 7], 229711872⟩

private def earlier157 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 7418119 (Notebook.split 7350535 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved122).add moved121).add solved150)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved120).add moved119).add solved149).add solved155))
    (Notebook.split 7581959 (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved125).add moved124).add moved123).add solved154)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved153).add solved156).add solved152).add solved151))

private theorem solved157 : Receipt (catalogue 8133) cutLedger ranks entry157.count entry157.edges :=
  earlier157.check entry157 guidedBook 2133 (by kernel_check_true) (by kernel_check_true)

private def entry158 : SearchPosition :=
  ⟨5, 11, [(1,0,8),(6,0,10),(7,0,7)], [0, 2, 3, 4, 5], 608845824⟩

private def earlier158 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved158 : Receipt (catalogue 8133) cutLedger ranks entry158.count entry158.edges :=
  earlier158.check entry158 guidedBook 2401 (by kernel_check_true) (by kernel_check_true)

private def entry159 : SearchPosition :=
  ⟨5, 11, [(1,0,8),(6,0,10),(7,0,9)], [0, 2, 3, 4, 5], 602723328⟩

private def earlier159 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved159 : Receipt (catalogue 8133) cutLedger ranks entry159.count entry159.edges :=
  earlier159.check entry159 guidedBook 2417 (by kernel_check_true) (by kernel_check_true)

private def entry160 : SearchPosition :=
  ⟨5, 11, [(1,0,8),(6,0,10),(7,0,10)], [0, 2, 3, 4, 5], 573947904⟩

private def earlier160 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved160 : Receipt (catalogue 8133) cutLedger ranks entry160.count entry160.edges :=
  earlier160.check entry160 guidedBook 2424 (by kernel_check_true) (by kernel_check_true)

private def entry161 : SearchPosition :=
  ⟨5, 12, [(1,0,8),(6,0,10),(7,0,11)], [0, 2, 3, 4, 5], 571244544⟩

private def earlier161 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved161 : Receipt (catalogue 8133) cutLedger ranks entry161.count entry161.edges :=
  earlier161.check entry161 guidedBook 2426 (by kernel_check_true) (by kernel_check_true)

private def entry162 : SearchPosition :=
  ⟨5, 11, [(1,0,8),(6,0,10),(7,0,6)], [0, 2, 3, 4, 5], 554677248⟩

private def earlier162 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved162 : Receipt (catalogue 8133) cutLedger ranks entry162.count entry162.edges :=
  earlier162.check entry162 guidedBook 2433 (by kernel_check_true) (by kernel_check_true)

private def entry163 : SearchPosition :=
  ⟨5, 11, [(1,0,8),(6,0,10),(7,0,2)], [0, 2, 3, 4, 5], 572411904⟩

private def earlier163 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved163 : Receipt (catalogue 8133) cutLedger ranks entry163.count entry163.edges :=
  earlier163.check entry163 guidedBook 2431 (by kernel_check_true) (by kernel_check_true)

private def entry164 : SearchPosition :=
  ⟨5, 11, [(1,0,8),(6,0,10),(7,0,1)], [0, 2, 3, 4, 5], 556130304⟩

private def earlier164 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved164 : Receipt (catalogue 8133) cutLedger ranks entry164.count entry164.edges :=
  earlier164.check entry164 guidedBook 2429 (by kernel_check_true) (by kernel_check_true)

private theorem moved126 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,8),(6,0,10),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved163

private theorem moved127 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,8),(6,0,10),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved163

private theorem moved128 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,8),(6,0,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved163

private def entry165 : SearchPosition :=
  ⟨6, 11, [(1,0,8),(6,0,10)], [0, 2, 3, 4, 5, 7], 397744128⟩

private def earlier165 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 16134459656 (Notebook.split 16121876744 (((Notebook.empty (catalogue 8133) cutLedger ranks).add solved164).add solved163)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved128).add moved127).add moved126))
    (Notebook.split 16147042568 (((Notebook.empty (catalogue 8133) cutLedger ranks).add solved162).add solved158)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved159).add solved160).add solved161))

private theorem solved165 : Receipt (catalogue 8133) cutLedger ranks entry165.count entry165.edges :=
  earlier165.check entry165 guidedBook 2400 (by kernel_check_true) (by kernel_check_true)

private def entry166 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(7,0,7),(6,0,8)], [0, 2, 3, 4, 5], 608722944⟩

private def earlier166 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved166 : Receipt (catalogue 8133) cutLedger ranks entry166.count entry166.edges :=
  earlier166.check entry166 guidedBook 3093 (by kernel_check_true) (by kernel_check_true)

private theorem moved129 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,0,4),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved166

private def entry167 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(7,0,9),(6,0,8)], [0, 2, 3, 4, 5], 604545024⟩

private def earlier167 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved167 : Receipt (catalogue 8133) cutLedger ranks entry167.count entry167.edges :=
  earlier167.check entry167 guidedBook 3187 (by kernel_check_true) (by kernel_check_true)

private theorem moved130 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved167

private def entry168 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(7,0,10),(6,0,8)], [0, 2, 3, 4, 5], 572289024⟩

private def earlier168 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved168 : Receipt (catalogue 8133) cutLedger ranks entry168.count entry168.edges :=
  earlier168.check entry168 guidedBook 4713 (by kernel_check_true) (by kernel_check_true)

private theorem moved131 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,8),(6,0,4),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved168

private def entry169 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(7,0,5),(6,0,8)], [0, 2, 3, 4, 5], 577142784⟩

private def earlier169 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved169 : Receipt (catalogue 8133) cutLedger ranks entry169.count entry169.edges :=
  earlier169.check entry169 guidedBook 3323 (by kernel_check_true) (by kernel_check_true)

private theorem moved132 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,0,4),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved169

private def entry170 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,2),(6,0,8)], [0, 2, 3, 4, 5], 576159744⟩

private def earlier170 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved170 : Receipt (catalogue 8133) cutLedger ranks entry170.count entry170.edges :=
  earlier170.check entry170 guidedBook 4715 (by kernel_check_true) (by kernel_check_true)

private theorem moved133 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,0,4),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved170

private def entry171 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,5),(6,0,8)], [0, 2, 3, 4, 5], 573333504⟩

private def earlier171 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved171 : Receipt (catalogue 8133) cutLedger ranks entry171.count entry171.edges :=
  earlier171.check entry171 guidedBook 4717 (by kernel_check_true) (by kernel_check_true)

private theorem moved134 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved171

private def entry172 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,3),(6,0,8)], [0, 2, 3, 4, 5], 573579264⟩

private def earlier172 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved172 : Receipt (catalogue 8133) cutLedger ranks entry172.count entry172.edges :=
  earlier172.check entry172 guidedBook 4719 (by kernel_check_true) (by kernel_check_true)

private theorem moved135 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,0,4),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved172

private def entry173 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(7,0,6),(6,0,8)], [0, 2, 3, 4, 5], 555761664⟩

private def earlier173 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved173 : Receipt (catalogue 8133) cutLedger ranks entry173.count entry173.edges :=
  earlier173.check entry173 guidedBook 3344 (by kernel_check_true) (by kernel_check_true)

private theorem moved136 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,0,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved173

private def entry174 : SearchPosition :=
  ⟨6, 10, [(1,0,8),(6,0,4)], [0, 2, 3, 4, 5, 7], 396632064⟩

private def earlier174 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 16130253064 (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved136).add moved135).add moved134).add moved133)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved132).add moved129).add moved130).add moved131)

private theorem solved174 : Receipt (catalogue 8133) cutLedger ranks entry174.count entry174.edges :=
  earlier174.check entry174 guidedBook 2439 (by kernel_check_true) (by kernel_check_true)

private def entry175 : SearchPosition :=
  ⟨5, 10, [(1,0,8),(6,0,9),(7,0,7)], [0, 2, 3, 4, 5], 596189184⟩

private def earlier175 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved175 : Receipt (catalogue 8133) cutLedger ranks entry175.count entry175.edges :=
  earlier175.check entry175 guidedBook 2468 (by kernel_check_true) (by kernel_check_true)

private def entry176 : SearchPosition :=
  ⟨5, 10, [(1,0,8),(6,0,9),(7,0,9)], [0, 2, 3, 4, 5], 597362688⟩

private def earlier176 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved176 : Receipt (catalogue 8133) cutLedger ranks entry176.count entry176.edges :=
  earlier176.check entry176 guidedBook 2476 (by kernel_check_true) (by kernel_check_true)

private def entry177 : SearchPosition :=
  ⟨5, 11, [(1,0,8),(6,0,9),(7,0,10)], [0, 2, 3, 4, 5], 564178944⟩

private def earlier177 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved177 : Receipt (catalogue 8133) cutLedger ranks entry177.count entry177.edges :=
  earlier177.check entry177 guidedBook 2481 (by kernel_check_true) (by kernel_check_true)

private def entry178 : SearchPosition :=
  ⟨5, 10, [(1,0,8),(6,0,9),(7,0,2)], [0, 2, 3, 4, 5], 564609024⟩

private def earlier178 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved178 : Receipt (catalogue 8133) cutLedger ranks entry178.count entry178.edges :=
  earlier178.check entry178 guidedBook 2485 (by kernel_check_true) (by kernel_check_true)

private def entry179 : SearchPosition :=
  ⟨5, 10, [(1,0,8),(6,0,9),(7,0,1)], [0, 2, 3, 4, 5], 555147264⟩

private def earlier179 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved179 : Receipt (catalogue 8133) cutLedger ranks entry179.count entry179.edges :=
  earlier179.check entry179 guidedBook 2483 (by kernel_check_true) (by kernel_check_true)

private theorem moved137 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,0,9),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved178

private theorem moved138 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,0,9),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved178

private theorem moved139 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,0,9),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved178

private def entry180 : SearchPosition :=
  ⟨5, 11, [(1,0,8),(6,10,6),(7,0,7)], [0, 2, 3, 4, 5], 557872128⟩

private def earlier180 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved180 : Receipt (catalogue 8133) cutLedger ranks entry180.count entry180.edges :=
  earlier180.check entry180 guidedBook 2492 (by kernel_check_true) (by kernel_check_true)

private def entry181 : SearchPosition :=
  ⟨6, 10, [(1,0,8),(6,9,6)], [0, 2, 3, 4, 5, 7], 338890752⟩

private def earlier181 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved181 : Receipt (catalogue 8133) cutLedger ranks entry181.count entry181.edges :=
  earlier181.check entry181 guidedBook 2504 (by kernel_check_true) (by kernel_check_true)

private def entry182 : SearchPosition :=
  ⟨6, 10, [(1,0,8),(6,7,6)], [0, 2, 3, 4, 5, 7], 358428672⟩

private def earlier182 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved182 : Receipt (catalogue 8133) cutLedger ranks entry182.count entry182.edges :=
  earlier182.check entry182 guidedBook 2516 (by kernel_check_true) (by kernel_check_true)

private def entry183 : SearchPosition :=
  ⟨6, 10, [(1,0,8),(6,2,6)], [0, 2, 3, 4, 5, 7], 336863232⟩

private def earlier183 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved183 : Receipt (catalogue 8133) cutLedger ranks entry183.count entry183.edges :=
  earlier183.check entry183 guidedBook 2528 (by kernel_check_true) (by kernel_check_true)

private def entry184 : SearchPosition :=
  ⟨6, 10, [(1,0,8),(6,1,6)], [0, 2, 3, 4, 5, 7], 336494592⟩

private def earlier184 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved184 : Receipt (catalogue 8133) cutLedger ranks entry184.count entry184.edges :=
  earlier184.check entry184 guidedBook 2539 (by kernel_check_true) (by kernel_check_true)

private def entry185 : SearchPosition :=
  ⟨6, 10, [(1,0,8),(6,8,6)], [0, 2, 3, 4, 5, 7], 337477632⟩

private def earlier185 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved185 : Receipt (catalogue 8133) cutLedger ranks entry185.count entry185.edges :=
  earlier185.check entry185 guidedBook 2552 (by kernel_check_true) (by kernel_check_true)

private theorem moved140 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved45

private theorem moved141 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved149

private theorem moved142 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved174

private theorem moved143 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved174

private theorem moved144 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved174

private theorem moved145 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,5,6)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved183

private theorem moved146 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,4,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved183

private theorem moved147 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,8),(6,3,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved183

private def entry186 : SearchPosition :=
  ⟨7, 10, [(1,0,8)], [0, 2, 3, 4, 5, 6, 7], 228360192⟩

private def earlier186 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 7581960 (Notebook.split 7360776 (Notebook.split 7350536 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved144).add moved143).add solved174)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved142).add moved140).add moved141))
    (Notebook.split 7450888 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved165).add solved184).add solved183)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved147).add moved146).add moved145)))
    (Notebook.split 16126069000 (Notebook.split 16113486088 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved182).add solved185).add solved181)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved179).add solved178).add moved139))
    (Notebook.split 16138973448 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved138).add moved137).add solved175)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved180).add solved176).add solved177)))

private theorem solved186 : Receipt (catalogue 8133) cutLedger ranks entry186.count entry186.edges :=
  earlier186.check entry186 guidedBook 2386 (by kernel_check_true) (by kernel_check_true)

private def entry187 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(7,0,7),(6,10,6)], [0, 2, 3, 4, 5], 557611008⟩

private def earlier187 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved187 : Receipt (catalogue 8133) cutLedger ranks entry187.count entry187.edges :=
  earlier187.check entry187 guidedBook 2702 (by kernel_check_true) (by kernel_check_true)

private def entry188 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(7,0,7),(6,9,6)], [0, 2, 3, 4, 5], 553586688⟩

private def earlier188 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved188 : Receipt (catalogue 8133) cutLedger ranks entry188.count entry188.edges :=
  earlier188.check entry188 guidedBook 2708 (by kernel_check_true) (by kernel_check_true)

private def entry189 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(7,0,7),(6,7,6)], [0, 2, 3, 4, 5], 563484672⟩

private def earlier189 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved189 : Receipt (catalogue 8133) cutLedger ranks entry189.count entry189.edges :=
  earlier189.check entry189 guidedBook 2711 (by kernel_check_true) (by kernel_check_true)

private def entry190 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(7,0,7),(6,2,6)], [0, 2, 3, 4, 5], 549076992⟩

private def earlier190 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved190 : Receipt (catalogue 8133) cutLedger ranks entry190.count entry190.edges :=
  earlier190.check entry190 guidedBook 2714 (by kernel_check_true) (by kernel_check_true)

private def entry191 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(7,0,7),(6,1,6)], [0, 2, 3, 4, 5], 563063808⟩

private def earlier191 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved191 : Receipt (catalogue 8133) cutLedger ranks entry191.count entry191.edges :=
  earlier191.check entry191 guidedBook 2716 (by kernel_check_true) (by kernel_check_true)

private theorem moved148 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved49

private theorem moved149 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,7),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved158

private def entry192 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(7,0,7),(6,0,10)], [0, 2, 3, 4, 5], 608600064⟩

private def earlier192 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved192 : Receipt (catalogue 8133) cutLedger ranks entry192.count entry192.edges :=
  earlier192.check entry192 guidedBook 3100 (by kernel_check_true) (by kernel_check_true)

private theorem moved150 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,7),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved192

private theorem moved151 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,7),(6,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved192

private theorem moved152 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,7),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved192

private theorem moved153 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,7),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved192

private def entry193 : SearchPosition :=
  ⟨5, 11, [(1,0,6),(7,0,7),(6,0,10)], [0, 2, 3, 4, 5], 587716608⟩

private def earlier193 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved193 : Receipt (catalogue 8133) cutLedger ranks entry193.count entry193.edges :=
  earlier193.check entry193 guidedBook 3467 (by kernel_check_true) (by kernel_check_true)

private theorem moved154 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,7),(6,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved193

private def entry194 : SearchPosition :=
  ⟨5, 11, [(1,0,9),(7,0,7),(6,0,10)], [0, 2, 3, 4, 5], 597602304⟩

private def earlier194 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved194 : Receipt (catalogue 8133) cutLedger ranks entry194.count entry194.edges :=
  earlier194.check entry194 guidedBook 3646 (by kernel_check_true) (by kernel_check_true)

private theorem moved155 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,7),(6,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved194

private theorem moved156 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,7),(6,5,6)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved190

private theorem moved157 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,7),(6,4,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved190

private theorem moved158 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,7),(6,3,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved190

private def entry195 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(7,0,7)], [0, 2, 3, 4, 5, 6], 443676672⟩

private def earlier195 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15128344842 (Notebook.split 15057041674 (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved154).add moved153).add moved152).add moved151)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved150).add moved148).add moved149).add moved155))
    (Notebook.split 15396780298 (((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved191).add solved190).add moved158).add moved157)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved156).add solved189).add solved188).add solved187))

private theorem solved195 : Receipt (catalogue 8133) cutLedger ranks entry195.count entry195.edges :=
  earlier195.check entry195 guidedBook 2672 (by kernel_check_true) (by kernel_check_true)

private def entry196 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(7,0,9),(6,7,6)], [0, 2, 3, 4, 5], 552425472⟩

private def earlier196 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved196 : Receipt (catalogue 8133) cutLedger ranks entry196.count entry196.edges :=
  earlier196.check entry196 guidedBook 2788 (by kernel_check_true) (by kernel_check_true)

private def entry197 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(7,0,9),(6,1,6)], [0, 2, 3, 4, 5], 549752832⟩

private def earlier197 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved197 : Receipt (catalogue 8133) cutLedger ranks entry197.count entry197.edges :=
  earlier197.check entry197 guidedBook 2794 (by kernel_check_true) (by kernel_check_true)

private theorem moved159 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,9),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved50

private theorem moved160 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,9),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved159

private def entry198 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(7,0,9),(6,0,10)], [0, 2, 3, 4, 5], 607822848⟩

private def earlier198 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved198 : Receipt (catalogue 8133) cutLedger ranks entry198.count entry198.edges :=
  earlier198.check entry198 guidedBook 3191 (by kernel_check_true) (by kernel_check_true)

private theorem moved161 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,9),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved198

private theorem moved162 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,9),(6,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved198

private theorem moved163 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,9),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved198

private theorem moved164 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,9),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved198

private def entry199 : SearchPosition :=
  ⟨5, 11, [(1,0,6),(7,0,9),(6,0,10)], [0, 2, 3, 4, 5], 587937792⟩

private def earlier199 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved199 : Receipt (catalogue 8133) cutLedger ranks entry199.count entry199.edges :=
  earlier199.check entry199 guidedBook 3509 (by kernel_check_true) (by kernel_check_true)

private theorem moved165 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,9),(6,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved199

private def entry200 : SearchPosition :=
  ⟨5, 11, [(1,0,9),(7,0,9),(6,0,10)], [0, 2, 3, 4, 5], 592217088⟩

private def earlier200 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved200 : Receipt (catalogue 8133) cutLedger ranks entry200.count entry200.edges :=
  earlier200.check entry200 guidedBook 3689 (by kernel_check_true) (by kernel_check_true)

private theorem moved166 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,9),(6,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved200

private def entry201 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(7,0,9)], [0, 2, 3, 4, 5, 6], 437256192⟩

private def earlier201 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15061240074 (Notebook.split 15048657162 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved165).add moved164)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved163).add moved162).add moved161))
    (Notebook.split 15073822986 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved159).add moved160)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved166).add solved197).add solved196))

private theorem solved201 : Receipt (catalogue 8133) cutLedger ranks entry201.count entry201.edges :=
  earlier201.check entry201 guidedBook 2767 (by kernel_check_true) (by kernel_check_true)

private theorem moved167 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,10),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved51

private theorem moved168 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,10),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved160

private def entry202 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(7,0,10),(6,0,10)], [0, 2, 3, 4, 5], 568602624⟩

private def earlier202 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved202 : Receipt (catalogue 8133) cutLedger ranks entry202.count entry202.edges :=
  earlier202.check entry202 guidedBook 4721 (by kernel_check_true) (by kernel_check_true)

private theorem moved169 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,10),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved202

private theorem moved170 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,10),(6,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved202

private theorem moved171 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,10),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved202

private theorem moved172 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,10),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved202

private def entry203 : SearchPosition :=
  ⟨5, 11, [(1,0,6),(7,0,10),(6,0,10)], [0, 2, 3, 4, 5], 544324608⟩

private def earlier203 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved203 : Receipt (catalogue 8133) cutLedger ranks entry203.count entry203.edges :=
  earlier203.check entry203 guidedBook 3539 (by kernel_check_true) (by kernel_check_true)

private theorem moved173 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,10),(6,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved203

private def entry204 : SearchPosition :=
  ⟨5, 11, [(1,0,9),(7,0,10),(6,0,10)], [0, 2, 3, 4, 5], 554962944⟩

private def earlier204 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved204 : Receipt (catalogue 8133) cutLedger ranks entry204.count entry204.edges :=
  earlier204.check entry204 guidedBook 3713 (by kernel_check_true) (by kernel_check_true)

private theorem moved174 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,10),(6,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved204

private def entry205 : SearchPosition :=
  ⟨5, 12, [(1,0,10),(7,0,11),(6,0,3)], [0, 2, 3, 4, 5], 570998784⟩

private def earlier205 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved205 : Receipt (catalogue 8133) cutLedger ranks entry205.count entry205.edges :=
  earlier205.check entry205 guidedBook 2868 (by kernel_check_true) (by kernel_check_true)

private theorem moved175 : Receipt (catalogue 8133) cutLedger ranks 12 [(1,0,10),(7,0,11),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved52

private theorem moved176 : Receipt (catalogue 8133) cutLedger ranks 12 [(1,0,10),(7,0,11),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved161

private theorem moved177 : Receipt (catalogue 8133) cutLedger ranks 12 [(1,0,10),(7,0,11),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved205

private theorem moved178 : Receipt (catalogue 8133) cutLedger ranks 12 [(1,0,10),(7,0,11),(6,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved205

private theorem moved179 : Receipt (catalogue 8133) cutLedger ranks 12 [(1,0,10),(7,0,11),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved205

private theorem moved180 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,6),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved55

private theorem moved181 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,6),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved164

private def entry206 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(7,0,1),(6,0,10)], [0, 2, 3, 4, 5], 554409984⟩

private def earlier206 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved206 : Receipt (catalogue 8133) cutLedger ranks entry206.count entry206.edges :=
  earlier206.check entry206 guidedBook 3273 (by kernel_check_true) (by kernel_check_true)

private theorem moved182 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,6),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved206

private theorem moved183 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,6),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved206

private theorem moved184 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,6),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved206

private theorem moved185 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,5),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved54

private theorem moved186 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,5),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved163

private def entry207 : SearchPosition :=
  ⟨5, 12, [(1,0,10),(7,0,2),(6,0,11)], [0, 2, 3, 4, 5], 570384384⟩

private def earlier207 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved207 : Receipt (catalogue 8133) cutLedger ranks entry207.count entry207.edges :=
  earlier207.check entry207 guidedBook 4723 (by kernel_check_true) (by kernel_check_true)

private theorem moved187 : Receipt (catalogue 8133) cutLedger ranks 12 [(1,0,10),(7,0,5),(6,0,11)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved207

private def entry208 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(7,0,2),(6,0,10)], [0, 2, 3, 4, 5], 568725504⟩

private def earlier208 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved208 : Receipt (catalogue 8133) cutLedger ranks entry208.count entry208.edges :=
  earlier208.check entry208 guidedBook 4725 (by kernel_check_true) (by kernel_check_true)

private theorem moved188 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,5),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved208

private def entry209 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(7,0,5),(6,0,10)], [0, 2, 3, 4, 5], 575299584⟩

private def earlier209 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved209 : Receipt (catalogue 8133) cutLedger ranks entry209.count entry209.edges :=
  earlier209.check entry209 guidedBook 3325 (by kernel_check_true) (by kernel_check_true)

private theorem moved189 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,5),(6,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved209

private def entry210 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(7,0,2),(6,0,10)], [0, 2, 3, 4, 5], 571736064⟩

private def earlier210 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved210 : Receipt (catalogue 8133) cutLedger ranks entry210.count entry210.edges :=
  earlier210.check entry210 guidedBook 3289 (by kernel_check_true) (by kernel_check_true)

private theorem moved190 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,5),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved210

private def entry211 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(7,0,5),(6,0,10)], [0, 2, 3, 4, 5], 572166144⟩

private def earlier211 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved211 : Receipt (catalogue 8133) cutLedger ranks entry211.count entry211.edges :=
  earlier211.check entry211 guidedBook 4727 (by kernel_check_true) (by kernel_check_true)

private theorem moved191 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,5),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved211

private def entry212 : SearchPosition :=
  ⟨5, 11, [(1,0,9),(7,0,2),(6,0,10)], [0, 2, 3, 4, 5], 560738304⟩

private def earlier212 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved212 : Receipt (catalogue 8133) cutLedger ranks entry212.count entry212.edges :=
  earlier212.check entry212 guidedBook 4729 (by kernel_check_true) (by kernel_check_true)

private theorem moved192 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,5),(6,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved212

private def entry213 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(7,0,5)], [0, 2, 3, 4, 5, 6], 408603648⟩

private def earlier213 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15061231882 (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved191).add moved190).add moved189).add moved188)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved185).add moved186).add moved192).add moved187)

private theorem solved213 : Receipt (catalogue 8133) cutLedger ranks entry213.count entry213.edges :=
  earlier213.check entry213 guidedBook 2901 (by kernel_check_true) (by kernel_check_true)

private theorem moved193 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,1),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved53

private theorem moved194 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,1),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved162

private def entry214 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(7,0,6),(6,0,10)], [0, 2, 3, 4, 5], 555024384⟩

private def earlier214 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved214 : Receipt (catalogue 8133) cutLedger ranks entry214.count entry214.edges :=
  earlier214.check entry214 guidedBook 3346 (by kernel_check_true) (by kernel_check_true)

private theorem moved195 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,1),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private theorem moved196 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,1),(6,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private theorem moved197 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,1),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private theorem moved198 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,1),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private def entry215 : SearchPosition :=
  ⟨5, 11, [(1,0,9),(7,0,6),(6,0,10)], [0, 2, 3, 4, 5], 550791168⟩

private def earlier215 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved215 : Receipt (catalogue 8133) cutLedger ranks entry215.count entry215.edges :=
  earlier215.check entry215 guidedBook 3751 (by kernel_check_true) (by kernel_check_true)

private theorem moved199 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,1),(6,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved215

private theorem moved200 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,8),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved56

private def entry216 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(7,0,8),(6,0,10)], [0, 2, 3, 4, 5], 548265984⟩

private def earlier216 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved216 : Receipt (catalogue 8133) cutLedger ranks entry216.count entry216.edges :=
  earlier216.check entry216 guidedBook 4731 (by kernel_check_true) (by kernel_check_true)

private theorem moved201 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,8),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved216

private theorem moved202 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,8),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved216

private theorem moved203 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,8,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved57

private theorem moved204 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,10,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved58

private theorem moved205 : Receipt (catalogue 8133) cutLedger ranks 12 [(1,0,10),(7,11,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved59

private theorem moved206 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,6,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved62

private def entry217 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(7,2,7)], [0, 2, 3, 4, 5, 6], 323155968⟩

private def earlier217 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved217 : Receipt (catalogue 8133) cutLedger ranks entry217.count entry217.edges :=
  earlier217.check entry217 guidedBook 2969 (by kernel_check_true) (by kernel_check_true)

private theorem moved207 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,1,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved60

private def entry218 : SearchPosition :=
  ⟨6, 12, [(1,0,10),(7,0,11)], [0, 2, 3, 4, 5, 6], 409387008⟩

private def earlier218 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15057049866 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved179).add solved205).add moved178)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved177).add moved175).add moved176)

private theorem solved218 : Receipt (catalogue 8133) cutLedger ranks entry218.count entry218.edges :=
  earlier218.check entry218 guidedBook 2858 (by kernel_check_true) (by kernel_check_true)

private def entry219 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(7,0,6)], [0, 2, 3, 4, 5, 6], 390531072⟩

private def earlier219 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15057039626 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved184).add moved183)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved182).add moved180).add moved181)

private theorem solved219 : Receipt (catalogue 8133) cutLedger ranks entry219.count entry219.edges :=
  earlier219.check entry219 guidedBook 2915 (by kernel_check_true) (by kernel_check_true)

private def entry220 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(7,0,10)], [0, 2, 3, 4, 5, 6], 402997248⟩

private def earlier220 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15057047818 (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved173).add moved172).add moved171).add moved170)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved169).add moved167).add moved168).add moved174)

private theorem solved220 : Receipt (catalogue 8133) cutLedger ranks entry220.count entry220.edges :=
  earlier220.check entry220 guidedBook 2842 (by kernel_check_true) (by kernel_check_true)

private def entry221 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(7,0,1)], [0, 2, 3, 4, 5, 6], 405654528⟩

private def earlier221 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15057029386 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved198).add moved197).add moved196)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved195).add moved193).add moved194).add moved199)

private theorem solved221 : Receipt (catalogue 8133) cutLedger ranks entry221.count entry221.edges :=
  earlier221.check entry221 guidedBook 2885 (by kernel_check_true) (by kernel_check_true)

private def entry222 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(7,0,8)], [0, 2, 3, 4, 5, 6], 382623744⟩

private def earlier222 : Notebook (catalogue 8133) cutLedger ranks :=
  (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved202).add moved201).add moved200

private theorem solved222 : Receipt (catalogue 8133) cutLedger ranks entry222.count entry222.edges :=
  earlier222.check entry222 guidedBook 2932 (by kernel_check_true) (by kernel_check_true)

private theorem moved208 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved213

private theorem moved209 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved213

private theorem moved210 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved213

private theorem moved211 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,5,7)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved217

private theorem moved212 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,4,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved217

private theorem moved213 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,10),(7,3,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved217

private def entry223 : SearchPosition :=
  ⟨7, 11, [(1,0,10)], [0, 2, 3, 4, 5, 6, 7], 225411072⟩

private def earlier223 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 7887114 (Notebook.split 7876874 (Notebook.split 7870730 (((Notebook.empty (catalogue 8133) cutLedger ranks).add solved221).add moved210)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved209).add moved208).add solved213))
    (Notebook.split 7880970 (((Notebook.empty (catalogue 8133) cutLedger ranks).add solved219).add solved195)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved222).add solved201).add solved220)))
    (Notebook.split 15061268746 (Notebook.split 7977226 (((Notebook.empty (catalogue 8133) cutLedger ranks).add solved218).add solved217)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved213).add moved212).add moved211))
    (Notebook.split 15061498122 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved207).add moved206)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved203).add moved204).add moved205)))

private theorem solved223 : Receipt (catalogue 8133) cutLedger ranks entry223.count entry223.edges :=
  earlier223.check entry223 guidedBook 2671 (by kernel_check_true) (by kernel_check_true)

private def entry224 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(7,0,7),(6,0,9)], [0, 2, 3, 4, 5], 598769664⟩

private def earlier224 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved224 : Receipt (catalogue 8133) cutLedger ranks entry224.count entry224.edges :=
  earlier224.check entry224 guidedBook 3111 (by kernel_check_true) (by kernel_check_true)

private def entry225 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(7,0,7),(6,10,6)], [0, 2, 3, 4, 5], 555122688⟩

private def earlier225 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved225 : Receipt (catalogue 8133) cutLedger ranks entry225.count entry225.edges :=
  earlier225.check entry225 guidedBook 3115 (by kernel_check_true) (by kernel_check_true)

private def entry226 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(7,0,7),(6,9,6)], [0, 2, 3, 4, 5], 551958528⟩

private def earlier226 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved226 : Receipt (catalogue 8133) cutLedger ranks entry226.count entry226.edges :=
  earlier226.check entry226 guidedBook 3117 (by kernel_check_true) (by kernel_check_true)

private def entry227 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(7,0,7),(6,5,6)], [0, 2, 3, 4, 5], 553992192⟩

private def earlier227 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved227 : Receipt (catalogue 8133) cutLedger ranks entry227.count entry227.edges :=
  earlier227.check entry227 guidedBook 3121 (by kernel_check_true) (by kernel_check_true)

private def entry228 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(7,0,7),(6,2,6)], [0, 2, 3, 4, 5], 552480768⟩

private def earlier228 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved228 : Receipt (catalogue 8133) cutLedger ranks entry228.count entry228.edges :=
  earlier228.check entry228 guidedBook 3119 (by kernel_check_true) (by kernel_check_true)

private def entry229 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(7,0,7),(6,1,6)], [0, 2, 3, 4, 5], 560898048⟩

private def earlier229 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved229 : Receipt (catalogue 8133) cutLedger ranks entry229.count entry229.edges :=
  earlier229.check entry229 guidedBook 3123 (by kernel_check_true) (by kernel_check_true)

private theorem moved214 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved65

private def entry230 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,7),(6,0,7)], [0, 2, 3, 4, 5], 584675328⟩

private def earlier230 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved230 : Receipt (catalogue 8133) cutLedger ranks entry230.count entry230.edges :=
  earlier230.check entry230 guidedBook 4732 (by kernel_check_true) (by kernel_check_true)

private theorem moved215 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,7),(6,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved230

private def entry231 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,7),(6,0,4)], [0, 2, 3, 4, 5], 608845824⟩

private def earlier231 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved231 : Receipt (catalogue 8133) cutLedger ranks entry231.count entry231.edges :=
  earlier231.check entry231 guidedBook 4735 (by kernel_check_true) (by kernel_check_true)

private theorem moved216 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,7),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved231

private def entry232 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,7),(6,0,2)], [0, 2, 3, 4, 5], 588693504⟩

private def earlier232 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved232 : Receipt (catalogue 8133) cutLedger ranks entry232.count entry232.edges :=
  earlier232.check entry232 guidedBook 4742 (by kernel_check_true) (by kernel_check_true)

private theorem moved217 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,7),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved232

private theorem moved218 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,7),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved231

private def entry233 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,7),(6,0,1)], [0, 2, 3, 4, 5], 586395648⟩

private def earlier233 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved233 : Receipt (catalogue 8133) cutLedger ranks entry233.count entry233.edges :=
  earlier233.check entry233 guidedBook 4745 (by kernel_check_true) (by kernel_check_true)

private theorem moved219 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,7),(6,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved233

private def entry234 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,7),(6,7,6)], [0, 2, 3, 4, 5], 563785728⟩

private def earlier234 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved234 : Receipt (catalogue 8133) cutLedger ranks entry234.count entry234.edges :=
  earlier234.check entry234 guidedBook 4748 (by kernel_check_true) (by kernel_check_true)

private theorem moved220 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,7),(6,7,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved234

private def entry235 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,7),(6,5,6)], [0, 2, 3, 4, 5], 539492352⟩

private def earlier235 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved235 : Receipt (catalogue 8133) cutLedger ranks entry235.count entry235.edges :=
  earlier235.check entry235 guidedBook 4751 (by kernel_check_true) (by kernel_check_true)

private theorem moved221 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,7),(6,4,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved235

private def entry236 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,7),(6,2,6)], [0, 2, 3, 4, 5], 549261312⟩

private def earlier236 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved236 : Receipt (catalogue 8133) cutLedger ranks entry236.count entry236.edges :=
  earlier236.check entry236 guidedBook 4753 (by kernel_check_true) (by kernel_check_true)

private theorem moved222 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,7),(6,3,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved236

private def entry237 : SearchPosition :=
  ⟨6, 10, [(1,0,3),(7,0,7)], [0, 2, 3, 4, 5, 6], 441556992⟩

private def earlier237 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15078013187 (Notebook.split 15061235971 (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved219).add moved218).add moved217).add moved216)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved214).add moved215).add solved166).add solved224))
    (Notebook.split 15329671427 (((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved192).add solved229).add solved228).add moved222)
    (Notebook.split 15530998019 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved221).add solved227)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved220).add solved226).add solved225)))

private theorem solved237 : Receipt (catalogue 8133) cutLedger ranks entry237.count entry237.edges :=
  earlier237.check entry237 guidedBook 3092 (by kernel_check_true) (by kernel_check_true)

private def entry238 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(7,0,9),(6,0,1)], [0, 2, 3, 4, 5], 589320192⟩

private def earlier238 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved238 : Receipt (catalogue 8133) cutLedger ranks entry238.count entry238.edges :=
  earlier238.check entry238 guidedBook 3203 (by kernel_check_true) (by kernel_check_true)

private def entry239 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(7,0,9),(6,0,9)], [0, 2, 3, 4, 5], 593522688⟩

private def earlier239 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved239 : Receipt (catalogue 8133) cutLedger ranks entry239.count entry239.edges :=
  earlier239.check entry239 guidedBook 3206 (by kernel_check_true) (by kernel_check_true)

private def entry240 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,9),(6,0,4)], [0, 2, 3, 4, 5], 609589248⟩

private def earlier240 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved240 : Receipt (catalogue 8133) cutLedger ranks entry240.count entry240.edges :=
  earlier240.check entry240 guidedBook 4755 (by kernel_check_true) (by kernel_check_true)

private theorem moved223 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,9),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved240

private theorem moved224 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,9),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved240

private def entry241 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(7,0,10),(6,0,1)], [0, 2, 3, 4, 5], 548941824⟩

private def earlier241 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved241 : Receipt (catalogue 8133) cutLedger ranks entry241.count entry241.edges :=
  earlier241.check entry241 guidedBook 3259 (by kernel_check_true) (by kernel_check_true)

private theorem moved225 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,3),(7,0,10),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved66

private theorem moved226 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,3),(7,0,10),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved168

private theorem moved227 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,3),(7,0,10),(6,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved202

private def entry242 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(7,0,10),(6,0,3)], [0, 2, 3, 4, 5], 572903424⟩

private def earlier242 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved242 : Receipt (catalogue 8133) cutLedger ranks entry242.count entry242.edges :=
  earlier242.check entry242 guidedBook 4761 (by kernel_check_true) (by kernel_check_true)

private theorem moved228 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,3),(7,0,10),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved242

private def entry243 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(7,0,10),(6,0,2)], [0, 2, 3, 4, 5], 550232064⟩

private def earlier243 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved243 : Receipt (catalogue 8133) cutLedger ranks entry243.count entry243.edges :=
  earlier243.check entry243 guidedBook 4763 (by kernel_check_true) (by kernel_check_true)

private theorem moved229 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,3),(7,0,10),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved243

private theorem moved230 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,3),(7,0,10),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved242

private def entry244 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(7,0,10),(6,0,9)], [0, 2, 3, 4, 5], 561475584⟩

private def earlier244 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved244 : Receipt (catalogue 8133) cutLedger ranks entry244.count entry244.edges :=
  earlier244.check entry244 guidedBook 4764 (by kernel_check_true) (by kernel_check_true)

private theorem moved231 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,3),(7,0,10),(6,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved244

private theorem moved232 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,6),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved72

private def entry245 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,6),(6,0,4)], [0, 2, 3, 4, 5], 553918464⟩

private def earlier245 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved245 : Receipt (catalogue 8133) cutLedger ranks entry245.count entry245.edges :=
  earlier245.check entry245 guidedBook 4766 (by kernel_check_true) (by kernel_check_true)

private theorem moved233 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,6),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved245

private def entry246 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(7,0,5),(6,0,9)], [0, 2, 3, 4, 5], 565346304⟩

private def earlier246 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved246 : Receipt (catalogue 8133) cutLedger ranks entry246.count entry246.edges :=
  earlier246.check entry246 guidedBook 3331 (by kernel_check_true) (by kernel_check_true)

private theorem moved234 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,5),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved68

private def entry247 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,4),(6,0,4)], [0, 2, 3, 4, 5], 574808064⟩

private def earlier247 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved247 : Receipt (catalogue 8133) cutLedger ranks entry247.count entry247.edges :=
  earlier247.check entry247 guidedBook 4767 (by kernel_check_true) (by kernel_check_true)

private theorem moved235 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,5),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved247

private def entry248 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,5),(6,0,4)], [0, 2, 3, 4, 5], 577634304⟩

private def earlier248 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved248 : Receipt (catalogue 8133) cutLedger ranks entry248.count entry248.edges :=
  earlier248.check entry248 guidedBook 4769 (by kernel_check_true) (by kernel_check_true)

private theorem moved236 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,5),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved248

private def entry249 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(7,0,3),(6,0,4)], [0, 2, 3, 4, 5], 574685184⟩

private def earlier249 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved249 : Receipt (catalogue 8133) cutLedger ranks entry249.count entry249.edges :=
  earlier249.check entry249 guidedBook 3309 (by kernel_check_true) (by kernel_check_true)

private theorem moved237 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,3),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved69

private theorem moved238 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,3),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved170

private theorem moved239 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,3),(7,0,3),(6,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved208

private def entry250 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,2),(6,0,4)], [0, 2, 3, 4, 5], 571244544⟩

private def earlier250 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved250 : Receipt (catalogue 8133) cutLedger ranks entry250.count entry250.edges :=
  earlier250.check entry250 guidedBook 4788 (by kernel_check_true) (by kernel_check_true)

private theorem moved240 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,3),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved250

private theorem moved241 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,3),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved247

private def entry251 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,2),(6,0,9)], [0, 2, 3, 4, 5], 556990464⟩

private def earlier251 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved251 : Receipt (catalogue 8133) cutLedger ranks entry251.count entry251.edges :=
  earlier251.check entry251 guidedBook 4790 (by kernel_check_true) (by kernel_check_true)

private theorem moved242 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,3),(6,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved251

private def entry252 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(7,0,2),(6,0,9)], [0, 2, 3, 4, 5], 561782784⟩

private def earlier252 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved252 : Receipt (catalogue 8133) cutLedger ranks entry252.count entry252.edges :=
  earlier252.check entry252 guidedBook 3295 (by kernel_check_true) (by kernel_check_true)

private theorem moved243 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,2),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved71

private theorem moved244 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,2),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved172

private def entry253 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,3),(6,0,4)], [0, 2, 3, 4, 5], 574070784⟩

private def earlier253 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved253 : Receipt (catalogue 8133) cutLedger ranks entry253.count entry253.edges :=
  earlier253.check entry253 guidedBook 4771 (by kernel_check_true) (by kernel_check_true)

private theorem moved245 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,2),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved253

private theorem moved246 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,2),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved250

private theorem moved247 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,1),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved67

private def entry254 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,1),(6,0,4)], [0, 2, 3, 4, 5], 555024384⟩

private def earlier254 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved254 : Receipt (catalogue 8133) cutLedger ranks entry254.count entry254.edges :=
  earlier254.check entry254 guidedBook 4792 (by kernel_check_true) (by kernel_check_true)

private theorem moved248 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,1),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved254

private theorem moved249 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,8),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved73

private theorem moved250 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,8,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved74

private theorem moved251 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,6,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved75

private def entry255 : SearchPosition :=
  ⟨6, 10, [(1,0,3),(7,0,9)], [0, 2, 3, 4, 5, 6], 438239232⟩

private def earlier255 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15061240067 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved238).add moved224).add moved223)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved76).add solved167).add solved239).add solved198)

private theorem solved255 : Receipt (catalogue 8133) cutLedger ranks entry255.count entry255.edges :=
  earlier255.check entry255 guidedBook 3156 (by kernel_check_true) (by kernel_check_true)

private def entry256 : SearchPosition :=
  ⟨6, 11, [(1,0,3),(7,0,10)], [0, 2, 3, 4, 5, 6], 408972288⟩

private def earlier256 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15061242115 (((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved241).add moved230).add moved229).add moved228)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved225).add moved226).add moved231).add moved227)

private theorem solved256 : Receipt (catalogue 8133) cutLedger ranks entry256.count entry256.edges :=
  earlier256.check entry256 guidedBook 3253 (by kernel_check_true) (by kernel_check_true)

private def entry257 : SearchPosition :=
  ⟨6, 10, [(1,0,3),(7,0,5)], [0, 2, 3, 4, 5, 6], 410640384⟩

private def earlier257 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15069620483 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved236).add moved235).add moved234)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved169).add solved246).add solved209)

private theorem solved257 : Receipt (catalogue 8133) cutLedger ranks entry257.count entry257.edges :=
  earlier257.check entry257 guidedBook 3321 (by kernel_check_true) (by kernel_check_true)

private def entry258 : SearchPosition :=
  ⟨6, 10, [(1,0,3),(7,0,2)], [0, 2, 3, 4, 5, 6], 407076864⟩

private def earlier258 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15069614339 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved246).add moved245).add moved243)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved244).add solved252).add solved210)

private theorem solved258 : Receipt (catalogue 8133) cutLedger ranks entry258.count entry258.edges :=
  earlier258.check entry258 guidedBook 3287 (by kernel_check_true) (by kernel_check_true)

private def entry259 : SearchPosition :=
  ⟨6, 10, [(1,0,3),(7,0,1)], [0, 2, 3, 4, 5, 6], 403488768⟩

private def earlier259 : Notebook (catalogue 8133) cutLedger ranks :=
  (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved248).add moved247).add solved206

private theorem solved259 : Receipt (catalogue 8133) cutLedger ranks entry259.count entry259.edges :=
  earlier259.check entry259 guidedBook 3270 (by kernel_check_true) (by kernel_check_true)

private def entry260 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,5),(6,0,9)], [0, 2, 3, 4, 5], 563257344⟩

private def earlier260 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved260 : Receipt (catalogue 8133) cutLedger ranks entry260.count entry260.edges :=
  earlier260.check entry260 guidedBook 4777 (by kernel_check_true) (by kernel_check_true)

private theorem moved252 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,2),(7,0,5),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved70

private theorem moved253 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,2),(7,0,5),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved249

private theorem moved254 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,2),(7,0,5),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved253

private def entry261 : SearchPosition :=
  ⟨6, 10, [(1,0,2),(7,0,5)], [0, 2, 3, 4, 5, 6], 408059904⟩

private def earlier261 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15061231874 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved254).add solved248).add moved253)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved252).add solved171).add solved260).add solved211)

private theorem solved261 : Receipt (catalogue 8133) cutLedger ranks entry261.count entry261.edges :=
  earlier261.check entry261 guidedBook 4773 (by kernel_check_true) (by kernel_check_true)

private theorem moved255 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved261

private def entry262 : SearchPosition :=
  ⟨6, 10, [(1,0,2),(7,8,9)], [0, 2, 3, 4, 5, 6], 328937472⟩

private def earlier262 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved262 : Receipt (catalogue 8133) cutLedger ranks entry262.count entry262.edges :=
  earlier262.check entry262 guidedBook 4793 (by kernel_check_true) (by kernel_check_true)

private theorem moved256 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,8,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved262

private def entry263 : SearchPosition :=
  ⟨6, 11, [(1,0,2),(7,10,7)], [0, 2, 3, 4, 5, 6], 321558528⟩

private def earlier263 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved263 : Receipt (catalogue 8133) cutLedger ranks entry263.count entry263.edges :=
  earlier263.check entry263 guidedBook 4799 (by kernel_check_true) (by kernel_check_true)

private theorem moved257 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,3),(7,10,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved263

private def entry264 : SearchPosition :=
  ⟨6, 10, [(1,0,2),(7,6,9)], [0, 2, 3, 4, 5, 6], 332279808⟩

private def earlier264 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved264 : Receipt (catalogue 8133) cutLedger ranks entry264.count entry264.edges :=
  earlier264.check entry264 guidedBook 4801 (by kernel_check_true) (by kernel_check_true)

private theorem moved258 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,6,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved264

private def entry265 : SearchPosition :=
  ⟨6, 10, [(1,0,2),(7,1,9)], [0, 2, 3, 4, 5, 6], 322301952⟩

private def earlier265 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved265 : Receipt (catalogue 8133) cutLedger ranks entry265.count entry265.edges :=
  earlier265.check entry265 guidedBook 4807 (by kernel_check_true) (by kernel_check_true)

private theorem moved259 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,3),(7,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved265

private def entry266 : SearchPosition :=
  ⟨7, 10, [(1,0,3)], [0, 2, 3, 4, 5, 6, 7], 222216192⟩

private def earlier266 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15052839171 (Notebook.split 7885059 (Notebook.split 7874819 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved259).add solved258).add moved255)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved257).add solved237).add solved255))
    (Notebook.split 8145155 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved256).add moved259).add moved258)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved256).add moved257).add moved241)))
    (Notebook.split 15061432579 (Notebook.split 15061227779 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved249).add moved240).add moved233)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved237).add moved232).add moved249))
    (Notebook.split 15069622531 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved251).add moved250).add moved238)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved173).add moved242).add moved239).add solved214)))

private theorem solved266 : Receipt (catalogue 8133) cutLedger ranks entry266.count entry266.edges :=
  earlier266.check entry266 guidedBook 3091 (by kernel_check_true) (by kernel_check_true)

private def entry267 : SearchPosition :=
  ⟨5, 10, [(1,0,6),(7,0,7),(6,0,9)], [0, 2, 3, 4, 5], 577511424⟩

private def earlier267 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved267 : Receipt (catalogue 8133) cutLedger ranks entry267.count entry267.edges :=
  earlier267.check entry267 guidedBook 3476 (by kernel_check_true) (by kernel_check_true)

private def entry268 : SearchPosition :=
  ⟨5, 10, [(1,0,6),(7,0,7),(6,7,6)], [0, 2, 3, 4, 5], 551718912⟩

private def earlier268 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved268 : Receipt (catalogue 8133) cutLedger ranks entry268.count entry268.edges :=
  earlier268.check entry268 guidedBook 3483 (by kernel_check_true) (by kernel_check_true)

private theorem moved260 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved78

private theorem moved261 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,7),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved233

private theorem moved262 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,7),(6,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved233

private theorem moved263 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,7),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved233

private theorem moved264 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,7),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved233

private def entry269 : SearchPosition :=
  ⟨5, 10, [(1,0,6),(7,0,9),(6,0,9)], [0, 2, 3, 4, 5], 575305728⟩

private def earlier269 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved269 : Receipt (catalogue 8133) cutLedger ranks entry269.count entry269.edges :=
  earlier269.check entry269 guidedBook 3515 (by kernel_check_true) (by kernel_check_true)

private theorem moved265 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,9),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved79

private theorem moved266 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,9),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved238

private theorem moved267 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,9),(6,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved238

private theorem moved268 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,9),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved238

private theorem moved269 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,9),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved238

private theorem moved270 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,6),(7,0,10),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved80

private theorem moved271 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,6),(7,0,10),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved241

private theorem moved272 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,6),(7,0,10),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved241

private theorem moved273 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,6),(7,0,10),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved241

private theorem moved274 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,6),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved83

private theorem moved275 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,5),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved82

private def entry270 : SearchPosition :=
  ⟨6, 10, [(1,0,6),(7,0,5)], [0, 2, 3, 4, 5, 6], 384841728⟩

private def earlier270 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved275

private theorem solved270 : Receipt (catalogue 8133) cutLedger ranks entry270.count entry270.edges :=
  earlier270.check entry270 guidedBook 3560 (by kernel_check_true) (by kernel_check_true)

private theorem moved276 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,1),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved81

private theorem moved277 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,8),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved84

private def entry271 : SearchPosition :=
  ⟨6, 10, [(1,0,6),(7,0,7)], [0, 2, 3, 4, 5, 6], 423923712⟩

private def earlier271 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15061235974 (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved264).add moved263).add moved262).add moved261)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved260).add solved267).add solved193).add solved268)

private theorem solved271 : Receipt (catalogue 8133) cutLedger ranks entry271.count entry271.edges :=
  earlier271.check entry271 guidedBook 3460 (by kernel_check_true) (by kernel_check_true)

private theorem moved278 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved270

private theorem moved279 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved270

private theorem moved280 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,6),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved270

private def entry272 : SearchPosition :=
  ⟨7, 10, [(1,0,6)], [0, 2, 3, 4, 5, 6, 7], 216686592⟩

private def earlier272 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15057045766 (Notebook.split 15044462854 (Notebook.split 7872774 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved280).add moved279)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved278).add solved270).add solved271))
    (Notebook.split 15048657158 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved269).add moved273)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved268).add moved272).add moved267)))
    (Notebook.split 15061240070 (Notebook.split 15061223686 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved266).add moved271)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved276).add moved274).add moved277))
    (Notebook.split 15073822982 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved265).add moved270)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved269).add solved199).add solved203)))

private theorem solved272 : Receipt (catalogue 8133) cutLedger ranks entry272.count entry272.edges :=
  earlier272.check entry272 guidedBook 3459 (by kernel_check_true) (by kernel_check_true)

private def entry273 : SearchPosition :=
  ⟨5, 11, [(1,0,9),(7,0,7),(6,10,6)], [0, 2, 3, 4, 5], 546567168⟩

private def earlier273 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved273 : Receipt (catalogue 8133) cutLedger ranks entry273.count entry273.edges :=
  earlier273.check entry273 guidedBook 3658 (by kernel_check_true) (by kernel_check_true)

private def entry274 : SearchPosition :=
  ⟨5, 10, [(1,0,9),(7,0,7),(6,7,6)], [0, 2, 3, 4, 5], 554016768⟩

private def earlier274 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved274 : Receipt (catalogue 8133) cutLedger ranks entry274.count entry274.edges :=
  earlier274.check entry274 guidedBook 3662 (by kernel_check_true) (by kernel_check_true)

private def entry275 : SearchPosition :=
  ⟨5, 10, [(1,0,9),(7,0,7),(6,3,6)], [0, 2, 3, 4, 5], 539578368⟩

private def earlier275 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved275 : Receipt (catalogue 8133) cutLedger ranks entry275.count entry275.edges :=
  earlier275.check entry275 guidedBook 3665 (by kernel_check_true) (by kernel_check_true)

private theorem moved281 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved86

private theorem moved282 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved175

private theorem moved283 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved224

private theorem moved284 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved224

private theorem moved285 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved224

private theorem moved286 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved224

private theorem moved287 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved267

private theorem moved288 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,5,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved275

private theorem moved289 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,4,6)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved275

private theorem moved290 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,2,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved275

private def entry276 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(7,0,7)], [0, 2, 3, 4, 5, 6], 438607872⟩

private def earlier276 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15078013193 (Notebook.split 15052847369 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved287).add moved286).add moved285)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved284).add moved283).add moved281).add moved282))
    (Notebook.split 15329671433 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved194).add moved290).add solved275)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved289).add moved288).add solved274).add solved273))

private theorem solved276 : Receipt (catalogue 8133) cutLedger ranks entry276.count entry276.edges :=
  earlier276.check entry276 guidedBook 3642 (by kernel_check_true) (by kernel_check_true)

private theorem moved291 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,9),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved87

private theorem moved292 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,9),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved176

private theorem moved293 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,9),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved239

private theorem moved294 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,9),(6,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved239

private theorem moved295 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,9),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved239

private theorem moved296 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,9),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved239

private theorem moved297 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,9),(6,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved269

private theorem moved298 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,9),(7,0,10),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved88

private theorem moved299 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,9),(7,0,10),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved177

private theorem moved300 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,9),(7,0,10),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved244

private theorem moved301 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,9),(7,0,10),(6,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved244

private theorem moved302 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,9),(7,0,10),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved244

private theorem moved303 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,9),(7,0,10),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved244

private theorem moved304 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,6),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved91

private theorem moved305 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,6),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved179

private def entry277 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,1),(6,0,9)], [0, 2, 3, 4, 5], 551952384⟩

private def earlier277 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved277 : Receipt (catalogue 8133) cutLedger ranks entry277.count entry277.edges :=
  earlier277.check entry277 guidedBook 4814 (by kernel_check_true) (by kernel_check_true)

private theorem moved306 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,6),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved277

private theorem moved307 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,6),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved277

private theorem moved308 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,5),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved90

private theorem moved309 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,5),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved178

private theorem moved310 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,0,9),(7,0,5),(6,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved212

private theorem moved311 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,5),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved251

private theorem moved312 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,5),(6,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved246

private theorem moved313 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,5),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved252

private theorem moved314 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,5),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved260

private def entry278 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(7,0,5)], [0, 2, 3, 4, 5, 6], 400601088⟩

private def earlier278 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15057037577 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved314).add moved313).add moved312)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved311).add moved308).add moved309).add moved310)

private theorem solved278 : Receipt (catalogue 8133) cutLedger ranks entry278.count entry278.edges :=
  earlier278.check entry278 guidedBook 3739 (by kernel_check_true) (by kernel_check_true)

private theorem moved315 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,1),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved89

private def entry279 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(7,0,6),(6,0,9)], [0, 2, 3, 4, 5], 541753344⟩

private def earlier279 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved279 : Receipt (catalogue 8133) cutLedger ranks entry279.count entry279.edges :=
  earlier279.check entry279 guidedBook 4815 (by kernel_check_true) (by kernel_check_true)

private theorem moved316 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,1),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved279

private theorem moved317 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,1),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved279

private theorem moved318 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,8),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved92

private theorem moved319 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,8,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved93

private def entry280 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(7,2,7)], [0, 2, 3, 4, 5, 6], 314953728⟩

private def earlier280 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved280 : Receipt (catalogue 8133) cutLedger ranks entry280.count entry280.edges :=
  earlier280.check entry280 guidedBook 3786 (by kernel_check_true) (by kernel_check_true)

private def entry281 : SearchPosition :=
  ⟨6, 11, [(1,0,9),(7,0,10)], [0, 2, 3, 4, 5, 6], 399771648⟩

private def earlier281 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15057047817 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved303).add moved302).add moved301)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved300).add moved298).add moved299).add solved204)

private theorem solved281 : Receipt (catalogue 8133) cutLedger ranks entry281.count entry281.edges :=
  earlier281.check entry281 guidedBook 3711 (by kernel_check_true) (by kernel_check_true)

private theorem moved320 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved278

private theorem moved321 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved278

private theorem moved322 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved278

private theorem moved323 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,9),(7,5,7)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved280

private def entry282 : SearchPosition :=
  ⟨7, 10, [(1,0,9)], [0, 2, 3, 4, 5, 6, 7], 213860352⟩

private def earlier282 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15052851465 (Notebook.split 7944457 (Notebook.split 7874825 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved322).add moved321).add moved320)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved278).add solved276).add solved281))
    (Notebook.split 15044462857 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved280).add moved323).add moved297)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved296).add moved317).add moved307).add moved295)))
    (Notebook.split 15061238025 (Notebook.split 15057045769 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved294).add moved316).add moved306)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved293).add moved315).add moved304))
    (Notebook.split 15069622537 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved318).add moved291).add moved319)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved305).add moved292).add solved215).add solved200)))

private theorem solved282 : Receipt (catalogue 8133) cutLedger ranks entry282.count entry282.edges :=
  earlier282.check entry282 guidedBook 3641 (by kernel_check_true) (by kernel_check_true)

private theorem moved324 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved95

private theorem moved325 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,7),(6,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved151

private theorem moved326 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,7),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved180

private theorem moved327 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,7),(6,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved187

private theorem moved328 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,7),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved225

private theorem moved329 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,7),(6,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved225

private theorem moved330 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,7),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved225

private theorem moved331 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,7),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved225

private theorem moved332 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,7),(6,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved273

private theorem moved333 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,9),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved96

private def entry283 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(7,0,9),(6,10,6)], [0, 2, 3, 4, 5], 546404352⟩

private def earlier283 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved283 : Receipt (catalogue 8133) cutLedger ranks entry283.count entry283.edges :=
  earlier283.check entry283 guidedBook 4816 (by kernel_check_true) (by kernel_check_true)

private theorem moved334 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,9),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved283

private theorem moved335 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,9),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved283

private theorem moved336 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,10),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved97

private theorem moved337 : Receipt (catalogue 8133) cutLedger ranks 12 [(1,10,1),(7,0,11),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved98

private theorem moved338 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,6),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved101

private theorem moved339 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,2),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved100

private def entry284 : SearchPosition :=
  ⟨6, 11, [(1,10,1),(7,0,2)], [0, 2, 3, 4, 5, 6], 347246592⟩

private def earlier284 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved339

private theorem solved284 : Receipt (catalogue 8133) cutLedger ranks entry284.count entry284.edges :=
  earlier284.check entry284 guidedBook 3900 (by kernel_check_true) (by kernel_check_true)

private theorem moved340 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,1),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved99

private theorem moved341 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,8),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved102

private theorem moved342 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved284

private theorem moved343 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved284

private theorem moved344 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,1),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved284

private def entry285 : SearchPosition :=
  ⟨7, 11, [(1,10,1)], [0, 2, 3, 4, 5, 6, 7], 167503872⟩

private def earlier285 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 15061223841 (Notebook.split 15048653217 (Notebook.split 7872929 (((Notebook.empty (catalogue 8133) cutLedger ranks).add solved284).add moved344)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved343).add moved342).add moved331))
    (Notebook.split 15052847521 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved330).add moved335)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved329).add moved328).add moved334)))
    (Notebook.split 15061242273 (Notebook.split 15061236129 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved340).add moved338)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved324).add moved341).add moved333))
    (Notebook.split 15069624737 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved336).add moved337).add moved325)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved326).add moved332).add moved327)))

private theorem solved285 : Receipt (catalogue 8133) cutLedger ranks entry285.count entry285.edges :=
  earlier285.check entry285 guidedBook 3843 (by kernel_check_true) (by kernel_check_true)

private theorem moved345 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,9,1),(6,0,10),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved188

private theorem moved346 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,9,1),(6,0,3),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved226

private def entry286 : SearchPosition :=
  ⟨6, 10, [(1,9,1),(6,0,3)], [0, 2, 3, 4, 5, 7], 336617472⟩

private def earlier286 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved346

private theorem solved286 : Receipt (catalogue 8133) cutLedger ranks entry286.count entry286.edges :=
  earlier286.check entry286 guidedBook 3942 (by kernel_check_true) (by kernel_check_true)

private theorem moved347 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,9,1),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved105

private theorem moved348 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,9,1),(6,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved152

private theorem moved349 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,9,1),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved181

private theorem moved350 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,9,1),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved286

private theorem moved351 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,9,1),(6,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved286

private theorem moved352 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,9,1),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved286

private theorem moved353 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,7,1),(6,0,10),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved189

private theorem moved354 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,7,1),(6,0,10),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved196

private theorem moved355 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,1),(6,0,2),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved234

private def entry287 : SearchPosition :=
  ⟨6, 10, [(1,7,1),(6,0,2)], [0, 2, 3, 4, 5, 7], 350441472⟩

private def earlier287 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved355

private theorem solved287 : Receipt (catalogue 8133) cutLedger ranks entry287.count entry287.edges :=
  earlier287.check entry287 guidedBook 3995 (by kernel_check_true) (by kernel_check_true)

private theorem moved356 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,1),(6,0,1),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved268

private theorem moved357 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,1),(6,0,9),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved274

private theorem moved358 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,1),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved107

private theorem moved359 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,1),(6,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved153

private theorem moved360 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,1),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved182

private theorem moved361 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,1),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved287

private theorem moved362 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,1),(6,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved287

private theorem moved363 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,1),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved287

private def entry288 : SearchPosition :=
  ⟨7, 10, [(1,7,1)], [0, 2, 3, 4, 5, 6, 7], 162004992⟩

private def earlier288 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 7354737 (Notebook.split 7348593 (((Notebook.empty (catalogue 8133) cutLedger ranks).add solved287).add moved363)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved362).add moved361).add moved358))
    (Notebook.split 16138652017 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved359).add moved360).add moved356)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved357).add moved353).add moved354))

private theorem solved288 : Receipt (catalogue 8133) cutLedger ranks entry288.count entry288.edges :=
  earlier288.check entry288 guidedBook 3984 (by kernel_check_true) (by kernel_check_true)

private theorem moved364 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,4,1),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved147

private theorem moved365 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,4,1),(6,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved154

private theorem moved366 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,4,1),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved183

private theorem moved367 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,2,1),(6,0,10),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved190

private def entry289 : SearchPosition :=
  ⟨6, 11, [(1,2,1),(6,0,10)], [0, 2, 3, 4, 5, 7], 336125952⟩

private def earlier289 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved367

private theorem solved289 : Receipt (catalogue 8133) cutLedger ranks entry289.count entry289.edges :=
  earlier289.check entry289 guidedBook 4817 (by kernel_check_true) (by kernel_check_true)

private theorem moved368 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,4,1),(6,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved289

private theorem moved369 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,5,1),(6,0,4),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved227

private def entry290 : SearchPosition :=
  ⟨6, 10, [(1,5,1),(6,0,4)], [0, 2, 3, 4, 5, 7], 338583552⟩

private def earlier290 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved369

private theorem solved290 : Receipt (catalogue 8133) cutLedger ranks entry290.count entry290.edges :=
  earlier290.check entry290 guidedBook 4827 (by kernel_check_true) (by kernel_check_true)

private theorem moved370 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,4,1),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved290

private def entry291 : SearchPosition :=
  ⟨6, 10, [(1,5,1),(6,0,2)], [0, 2, 3, 4, 5, 7], 322609152⟩

private def earlier291 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved291 : Receipt (catalogue 8133) cutLedger ranks entry291.count entry291.edges :=
  earlier291.check entry291 guidedBook 4836 (by kernel_check_true) (by kernel_check_true)

private theorem moved371 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,4,1),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved291

private theorem moved372 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,2,1),(6,0,4),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved228

private def entry292 : SearchPosition :=
  ⟨6, 10, [(1,2,1),(6,0,4)], [0, 2, 3, 4, 5, 7], 338644992⟩

private def earlier292 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved372

private theorem solved292 : Receipt (catalogue 8133) cutLedger ranks entry292.count entry292.edges :=
  earlier292.check entry292 guidedBook 4839 (by kernel_check_true) (by kernel_check_true)

private theorem moved373 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,4,1),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved292

private def entry293 : SearchPosition :=
  ⟨7, 10, [(1,4,1)], [0, 2, 3, 4, 5, 6, 7], 160899072⟩

private def earlier293 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 7352641 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved373).add moved371).add moved370)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved364).add moved365).add moved366).add moved368)

private theorem solved293 : Receipt (catalogue 8133) cutLedger ranks entry293.count entry293.edges :=
  earlier293.check entry293 guidedBook 4036 (by kernel_check_true) (by kernel_check_true)

private theorem moved374 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,6,1),(6,0,10),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved191

private theorem moved375 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,6,1),(6,0,10),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved197

private theorem moved376 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,6,1),(6,0,4),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved229

private def entry294 : SearchPosition :=
  ⟨6, 10, [(1,6,1),(6,0,4)], [0, 2, 3, 4, 5, 7], 337231872⟩

private def earlier294 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved376

private theorem solved294 : Receipt (catalogue 8133) cutLedger ranks entry294.count entry294.edges :=
  earlier294.check entry294 guidedBook 4064 (by kernel_check_true) (by kernel_check_true)

private theorem moved377 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,6,1),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved108

private theorem moved378 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,6,1),(6,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved155

private theorem moved379 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,6,1),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved184

private theorem moved380 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,6,1),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved294

private theorem moved381 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,6,1),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved294

private theorem moved382 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,6,1),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved294

private def entry295 : SearchPosition :=
  ⟨6, 10, [(1,8,1),(6,0,4)], [0, 2, 3, 4, 5, 7], 329981952⟩

private def earlier295 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved295 : Receipt (catalogue 8133) cutLedger ranks entry295.count entry295.edges :=
  earlier295.check entry295 guidedBook 4103 (by kernel_check_true) (by kernel_check_true)

private theorem moved383 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,8,1),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved109

private theorem moved384 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,8,1),(6,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved156

private theorem moved385 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,8,1),(6,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved185

private theorem moved386 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,8,1),(6,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved295

private theorem moved387 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,8,1),(6,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved295

private theorem moved388 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,8,1),(6,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved295

private theorem moved389 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,6,10),(7,0,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved110

private theorem moved390 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,6,10),(7,0,9),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved111

private theorem moved391 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,9),(7,0,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved112

private theorem moved392 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,9),(7,0,9),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved113

private theorem moved393 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,6,9),(7,0,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved114

private theorem moved394 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,6,9),(7,0,9),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved115

private theorem moved395 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,2,3),(7,0,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved116

private def entry296 : SearchPosition :=
  ⟨7, 10, [(1,2,3)], [0, 2, 3, 4, 5, 6, 7], 114081792⟩

private def earlier296 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved395

private theorem solved296 : Receipt (catalogue 8133) cutLedger ranks entry296.count entry296.edges :=
  earlier296.check entry296 guidedBook 4325 (by kernel_check_true) (by kernel_check_true)

private def entry297 : SearchPosition :=
  ⟨7, 11, [(1,2,10)], [0, 2, 3, 4, 5, 6, 7], 113958912⟩

private def earlier297 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved297 : Receipt (catalogue 8133) cutLedger ranks entry297.count entry297.edges :=
  earlier297.check entry297 guidedBook 4353 (by kernel_check_true) (by kernel_check_true)

private theorem moved396 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,7),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved119

private theorem moved397 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,9,8),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved120

private theorem moved398 : Receipt (catalogue 8133) cutLedger ranks 12 [(1,10,11),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved121

private theorem moved399 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,9,3),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved122

private def entry298 : SearchPosition :=
  ⟨7, 10, [(1,9,3)], [0, 2, 3, 4, 5, 6, 7], 113344512⟩

private def earlier298 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved399

private theorem solved298 : Receipt (catalogue 8133) cutLedger ranks entry298.count entry298.edges :=
  earlier298.check entry298 guidedBook 4407 (by kernel_check_true) (by kernel_check_true)

private theorem moved400 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,7,10),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved123

private theorem moved401 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,3),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved124

private def entry299 : SearchPosition :=
  ⟨7, 11, [(1,10,3)], [0, 2, 3, 4, 5, 6, 7], 112760832⟩

private def earlier299 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved401

private theorem solved299 : Receipt (catalogue 8133) cutLedger ranks entry299.count entry299.edges :=
  earlier299.check entry299 guidedBook 4437 (by kernel_check_true) (by kernel_check_true)

private theorem moved402 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,6,3),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved126

private def entry300 : SearchPosition :=
  ⟨7, 10, [(1,6,3)], [0, 2, 3, 4, 5, 6, 7], 112730112⟩

private def earlier300 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved402

private theorem solved300 : Receipt (catalogue 8133) cutLedger ranks entry300.count entry300.edges :=
  earlier300.check entry300 guidedBook 4447 (by kernel_check_true) (by kernel_check_true)

private def entry301 : SearchPosition :=
  ⟨7, 10, [(1,4,7)], [0, 2, 3, 4, 5, 6, 7], 112545792⟩

private def earlier301 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved301 : Receipt (catalogue 8133) cutLedger ranks entry301.count entry301.edges :=
  earlier301.check entry301 guidedBook 4458 (by kernel_check_true) (by kernel_check_true)

private theorem moved403 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,8),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved128

private theorem moved404 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,9,6),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved129

private theorem moved405 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,3),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved131

private def entry302 : SearchPosition :=
  ⟨7, 10, [(1,7,3)], [0, 2, 3, 4, 5, 6, 7], 111009792⟩

private def earlier302 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved405

private theorem solved302 : Receipt (catalogue 8133) cutLedger ranks entry302.count entry302.edges :=
  earlier302.check entry302 guidedBook 4489 (by kernel_check_true) (by kernel_check_true)

private theorem moved406 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,9),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved132

private theorem moved407 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,6),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved133

private theorem moved408 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,5,3),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved134

private def entry303 : SearchPosition :=
  ⟨7, 10, [(1,5,3)], [0, 2, 3, 4, 5, 6, 7], 109965312⟩

private def earlier303 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved408

private theorem solved303 : Receipt (catalogue 8133) cutLedger ranks entry303.count entry303.edges :=
  earlier303.check entry303 guidedBook 4541 (by kernel_check_true) (by kernel_check_true)

private def entry304 : SearchPosition :=
  ⟨7, 10, [(1,4,3)], [0, 2, 3, 4, 5, 6, 7], 108920832⟩

private def earlier304 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved304 : Receipt (catalogue 8133) cutLedger ranks entry304.count entry304.edges :=
  earlier304.check entry304 guidedBook 4547 (by kernel_check_true) (by kernel_check_true)

private theorem moved409 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,8,9),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved136

private theorem moved410 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,6),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved137

private theorem moved411 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,2,9),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved138

private def entry305 : SearchPosition :=
  ⟨7, 10, [(1,2,9)], [0, 2, 3, 4, 5, 6, 7], 108060672⟩

private def earlier305 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved411

private theorem solved305 : Receipt (catalogue 8133) cutLedger ranks entry305.count entry305.edges :=
  earlier305.check entry305 guidedBook 4583 (by kernel_check_true) (by kernel_check_true)

private theorem moved412 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,6,8),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved139

private def entry306 : SearchPosition :=
  ⟨7, 10, [(1,2,6)], [0, 2, 3, 4, 5, 6, 7], 104435712⟩

private def earlier306 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved306 : Receipt (catalogue 8133) cutLedger ranks entry306.count entry306.edges :=
  earlier306.check entry306 guidedBook 4602 (by kernel_check_true) (by kernel_check_true)

private def entry307 : SearchPosition :=
  ⟨7, 10, [(1,8,3)], [0, 2, 3, 4, 5, 6, 7], 104312832⟩

private def earlier307 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved307 : Receipt (catalogue 8133) cutLedger ranks entry307.count entry307.edges :=
  earlier307.check entry307 guidedBook 4611 (by kernel_check_true) (by kernel_check_true)

private theorem moved413 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,2,8),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved142

private def entry308 : SearchPosition :=
  ⟨7, 10, [(1,2,8)], [0, 2, 3, 4, 5, 6, 7], 103821312⟩

private def earlier308 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved413

private theorem solved308 : Receipt (catalogue 8133) cutLedger ranks entry308.count entry308.edges :=
  earlier308.check entry308 guidedBook 4621 (by kernel_check_true) (by kernel_check_true)

private theorem moved414 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,8),(6,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved143

private def entry309 : SearchPosition :=
  ⟨7, 10, [(1,9,1)], [0, 2, 3, 4, 5, 6, 7], 166060032⟩

private def earlier309 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 7352721 (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved352).add solved286).add moved351).add moved350)
    (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved347).add moved348).add moved349).add moved345)

private theorem solved309 : Receipt (catalogue 8133) cutLedger ranks entry309.count entry309.edges :=
  earlier309.check entry309 guidedBook 3931 (by kernel_check_true) (by kernel_check_true)

private def entry310 : SearchPosition :=
  ⟨7, 11, [(1,6,10)], [0, 2, 3, 4, 5, 6, 7], 118106112⟩

private def earlier310 : Notebook (catalogue 8133) cutLedger ranks :=
  ((Notebook.empty (catalogue 8133) cutLedger ranks).add moved389).add moved390

private theorem solved310 : Receipt (catalogue 8133) cutLedger ranks entry310.count entry310.edges :=
  earlier310.check entry310 guidedBook 4151 (by kernel_check_true) (by kernel_check_true)

private def entry311 : SearchPosition :=
  ⟨7, 11, [(1,9,10)], [0, 2, 3, 4, 5, 6, 7], 116600832⟩

private def earlier311 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved311 : Receipt (catalogue 8133) cutLedger ranks entry311.count entry311.edges :=
  earlier311.check entry311 guidedBook 4225 (by kernel_check_true) (by kernel_check_true)

private def entry312 : SearchPosition :=
  ⟨7, 10, [(1,6,7)], [0, 2, 3, 4, 5, 6, 7], 119918592⟩

private def earlier312 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved312 : Receipt (catalogue 8133) cutLedger ranks entry312.count entry312.edges :=
  earlier312.check entry312 guidedBook 4114 (by kernel_check_true) (by kernel_check_true)

private def entry313 : SearchPosition :=
  ⟨7, 11, [(1,8,10)], [0, 2, 3, 4, 5, 6, 7], 114204672⟩

private def earlier313 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved313 : Receipt (catalogue 8133) cutLedger ranks entry313.count entry313.edges :=
  earlier313.check entry313 guidedBook 4295 (by kernel_check_true) (by kernel_check_true)

private def entry314 : SearchPosition :=
  ⟨7, 10, [(1,6,9)], [0, 2, 3, 4, 5, 6, 7], 115249152⟩

private def earlier314 : Notebook (catalogue 8133) cutLedger ranks :=
  ((Notebook.empty (catalogue 8133) cutLedger ranks).add moved393).add moved394

private theorem solved314 : Receipt (catalogue 8133) cutLedger ranks entry314.count entry314.edges :=
  earlier314.check entry314 guidedBook 4259 (by kernel_check_true) (by kernel_check_true)

private def entry315 : SearchPosition :=
  ⟨7, 11, [(1,7,10)], [0, 2, 3, 4, 5, 6, 7], 113190912⟩

private def earlier315 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved400

private theorem solved315 : Receipt (catalogue 8133) cutLedger ranks entry315.count entry315.edges :=
  earlier315.check entry315 guidedBook 4416 (by kernel_check_true) (by kernel_check_true)

private def entry316 : SearchPosition :=
  ⟨7, 12, [(1,10,11)], [0, 2, 3, 4, 5, 6, 7], 113359872⟩

private def earlier316 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved398

private theorem solved316 : Receipt (catalogue 8133) cutLedger ranks entry316.count entry316.edges :=
  earlier316.check entry316 guidedBook 4389 (by kernel_check_true) (by kernel_check_true)

private def entry317 : SearchPosition :=
  ⟨7, 10, [(1,7,9)], [0, 2, 3, 4, 5, 6, 7], 116723712⟩

private def earlier317 : Notebook (catalogue 8133) cutLedger ranks :=
  ((Notebook.empty (catalogue 8133) cutLedger ranks).add moved391).add moved392

private theorem solved317 : Receipt (catalogue 8133) cutLedger ranks entry317.count entry317.edges :=
  earlier317.check entry317 guidedBook 4190 (by kernel_check_true) (by kernel_check_true)

private def entry318 : SearchPosition :=
  ⟨7, 10, [(1,6,1)], [0, 2, 3, 4, 5, 6, 7], 160223232⟩

private def earlier318 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 7352673 (((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved382).add moved381).add solved294).add moved380)
    (Notebook.split 7356769 (((Notebook.empty (catalogue 8133) cutLedger ranks).add moved377).add moved378)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved379).add moved374).add moved375))

private theorem solved318 : Receipt (catalogue 8133) cutLedger ranks entry318.count entry318.edges :=
  earlier318.check entry318 guidedBook 4053 (by kernel_check_true) (by kernel_check_true)

private def entry319 : SearchPosition :=
  ⟨7, 10, [(1,9,7)], [0, 2, 3, 4, 5, 6, 7], 119697408⟩

private def earlier319 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.empty (catalogue 8133) cutLedger ranks

private theorem solved319 : Receipt (catalogue 8133) cutLedger ranks entry319.count entry319.edges :=
  earlier319.check entry319 guidedBook 4138 (by kernel_check_true) (by kernel_check_true)

private def entry320 : SearchPosition :=
  ⟨7, 10, [(1,7,6)], [0, 2, 3, 4, 5, 6, 7], 110088192⟩

private def earlier320 : Notebook (catalogue 8133) cutLedger ranks :=
  (Notebook.empty (catalogue 8133) cutLedger ranks).add moved407

private theorem solved320 : Receipt (catalogue 8133) cutLedger ranks entry320.count entry320.edges :=
  earlier320.check entry320 guidedBook 4522 (by kernel_check_true) (by kernel_check_true)

private theorem moved415 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved266

private theorem moved416 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved266

private theorem moved417 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved266

private theorem moved418 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,5,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved293

private theorem moved419 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,3,1)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved293

private theorem moved420 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,2,1)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved293

private theorem moved421 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,5,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved296

private theorem moved422 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,4,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved296

private theorem moved423 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,3,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved296

private theorem moved424 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,5,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved297

private theorem moved425 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,4,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved297

private theorem moved426 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,3,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved297

private theorem moved427 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,9,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved298

private theorem moved428 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,9,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved298

private theorem moved429 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved298

private theorem moved430 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved299

private theorem moved431 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved299

private theorem moved432 : Receipt (catalogue 8133) cutLedger ranks 11 [(1,10,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved299

private theorem moved433 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,6,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved300

private theorem moved434 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,6,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved300

private theorem moved435 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved300

private theorem moved436 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,5,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved301

private theorem moved437 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,3,7)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved301

private theorem moved438 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,2,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved301

private theorem moved439 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved302

private theorem moved440 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved302

private theorem moved441 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,7,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved302

private theorem moved442 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved303

private theorem moved443 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,3,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved303

private theorem moved444 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,2,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved303

private theorem moved445 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,5,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved304

private theorem moved446 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,3,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved304

private theorem moved447 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,2,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved304

private theorem moved448 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,5,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved305

private theorem moved449 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,4,9)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved305

private theorem moved450 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,3,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved305

private theorem moved451 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,5,6)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved306

private theorem moved452 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,4,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved306

private theorem moved453 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,3,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved306

private theorem moved454 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,8,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved307

private theorem moved455 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved307

private theorem moved456 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved307

private theorem moved457 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,5,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved308

private theorem moved458 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,4,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved308

private theorem moved459 : Receipt (catalogue 8133) cutLedger ranks 10 [(1,3,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved308

private def entry321 : SearchPosition :=
  ⟨8, 10, [], [0, 1, 2, 3, 4, 5, 6, 7], 0⟩

private def earlier321 : Notebook (catalogue 8133) cutLedger ranks :=
  Notebook.split 2403 (Notebook.split 2359 (Notebook.split 2340 (Notebook.split 2311 (Notebook.split 2308 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved148).add moved417).add solved266)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved416).add moved415).add solved272))
    (Notebook.split 2314 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved157).add solved186).add solved282)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved223).add moved420).add solved296)))
    (Notebook.split 2346 (Notebook.split 2343 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved444).add moved447).add solved306)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved438).add solved308).add solved305))
    (Notebook.split 2356 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved297).add moved419).add moved423)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved446).add moved443).add moved453))))
    (Notebook.split 2378 (Notebook.split 2371 (Notebook.split 2362 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved437).add moved459).add moved450)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved426).add solved293).add moved442))
    (Notebook.split 2375 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved304).add moved422).add moved452)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved301).add moved458).add moved449)))
    (Notebook.split 2391 (Notebook.split 2387 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved425).add moved418).add moved445)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved303).add moved421).add moved451))
    (Notebook.split 2394 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved436).add moved457).add moved448)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved424).add solved318).add moved435)))))
    (Notebook.split 2455 (Notebook.split 2425 (Notebook.split 2417 (Notebook.split 2407 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved300).add moved434).add moved433)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved312).add solved314).add solved310))
    (Notebook.split 2420 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved288).add moved441).add solved302)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved440).add moved439).add solved320)))
    (Notebook.split 2442 (Notebook.split 2435 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved317).add solved315).add moved456)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved307).add moved455).add moved454))
    (Notebook.split 2451 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved313).add solved309).add moved429)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved298).add moved428).add moved427))))
    (Notebook.split 7352680 (Notebook.split 2469 (Notebook.split 2466 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add solved319).add solved311).add solved285)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved432).add solved299).add moved431))
    (Notebook.split 7346561 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved430).add solved316).add moved388)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved387).add solved295).add moved386)))
    (Notebook.split 7352742 (Notebook.split 7352713 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved412).add moved414).add moved383)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved409).add moved404).add moved397))
    (Notebook.split 7352745 ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved410).add moved396).add moved403)
    ((((Notebook.empty (catalogue 8133) cutLedger ranks).add moved406).add moved384).add moved385)))))

private theorem solved321 : Receipt (catalogue 8133) cutLedger ranks entry321.count entry321.edges :=
  earlier321.check entry321 guidedBook 0 (by kernel_check_true) (by kernel_check_true)

theorem completeSearch : Receipt (catalogue 8133) cutLedger ranks (catalogue 8133).count [] :=
  solved321

#print axioms completeSearch
end Levine.BookPair.ResidualTransfers.Row8133
