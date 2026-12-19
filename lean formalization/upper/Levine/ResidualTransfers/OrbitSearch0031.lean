import Levine.ResidualTransfers.OrbitData0031
import Levine.ResidualTransfers.GuideData0031
import Levine.BookPairGuidedSound

namespace Levine.BookPair.ResidualTransfers.Row0031
open PriceSearch PriceSearch.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def entry0 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,10)], [0], 1546739712⟩

private def earlier0 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved0 : Receipt (catalogue 31) cutLedger ranks entry0.count entry0.edges :=
  earlier0.check entry0 guidedBook 8 (by kernel_check_true) (by kernel_check_true)

private def entry1 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,9)], [0], 1545019392⟩

private def earlier1 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved1 : Receipt (catalogue 31) cutLedger ranks entry1.count entry1.edges :=
  earlier1.check entry1 guidedBook 9 (by kernel_check_true) (by kernel_check_true)

private def entry2 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,8)], [0], 1543790592⟩

private def earlier2 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved2 : Receipt (catalogue 31) cutLedger ranks entry2.count entry2.edges :=
  earlier2.check entry2 guidedBook 10 (by kernel_check_true) (by kernel_check_true)

private def entry3 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,6)], [0], 1544650752⟩

private def earlier3 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved3 : Receipt (catalogue 31) cutLedger ranks entry3.count entry3.edges :=
  earlier3.check entry3 guidedBook 11 (by kernel_check_true) (by kernel_check_true)

private def entry4 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,5)], [0], 1538629632⟩

private def earlier4 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved4 : Receipt (catalogue 31) cutLedger ranks entry4.count entry4.edges :=
  earlier4.check entry4 guidedBook 12 (by kernel_check_true) (by kernel_check_true)

private def entry5 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4),(6,1,4),(7,0,3)], [0], 1529536512⟩

private def earlier5 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved5 : Receipt (catalogue 31) cutLedger ranks entry5.count entry5.edges :=
  earlier5.check entry5 guidedBook 297 (by kernel_check_true) (by kernel_check_true)

private theorem moved0 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved5

private theorem moved1 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved5

private def entry6 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,0),(4,1,3),(5,0,4),(6,1,4),(7,0,3)], [0], 1524744192⟩

private def earlier6 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved6 : Receipt (catalogue 31) cutLedger ranks entry6.count entry6.edges :=
  earlier6.check entry6 guidedBook 923 (by kernel_check_true) (by kernel_check_true)

private theorem moved2 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,0)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved6

private theorem moved3 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved3

private def entry7 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,10),(6,1,4)], [0], 1546739712⟩

private def earlier7 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved7 : Receipt (catalogue 31) cutLedger ranks entry7.count entry7.edges :=
  earlier7.check entry7 guidedBook 23 (by kernel_check_true) (by kernel_check_true)

private def entry8 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2),(6,1,4),(7,0,3)], [0], 1529536512⟩

private def earlier8 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved8 : Receipt (catalogue 31) cutLedger ranks entry8.count entry8.edges :=
  earlier8.check entry8 guidedBook 74 (by kernel_check_true) (by kernel_check_true)

private theorem moved4 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved8

private theorem moved5 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,2),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved8

private def entry9 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,1),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,3)], [0], 1524744192⟩

private def earlier9 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved9 : Receipt (catalogue 31) cutLedger ranks entry9.count entry9.edges :=
  earlier9.check entry9 guidedBook 1824 (by kernel_check_true) (by kernel_check_true)

private theorem moved6 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,1),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved9

private def entry10 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,9),(6,1,4)], [0], 1545019392⟩

private def earlier10 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved10 : Receipt (catalogue 31) cutLedger ranks entry10.count entry10.edges :=
  earlier10.check entry10 guidedBook 28 (by kernel_check_true) (by kernel_check_true)

private def entry11 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,8),(6,1,4)], [0], 1543790592⟩

private def earlier11 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved11 : Receipt (catalogue 31) cutLedger ranks entry11.count entry11.edges :=
  earlier11.check entry11 guidedBook 30 (by kernel_check_true) (by kernel_check_true)

private def entry12 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,5),(6,1,4)], [0], 1544650752⟩

private def earlier12 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved12 : Receipt (catalogue 31) cutLedger ranks entry12.count entry12.edges :=
  earlier12.check entry12 guidedBook 32 (by kernel_check_true) (by kernel_check_true)

private theorem moved7 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,7),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved12

private def entry13 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,6),(6,1,4)], [0], 1538629632⟩

private def earlier13 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved13 : Receipt (catalogue 31) cutLedger ranks entry13.count entry13.edges :=
  earlier13.check entry13 guidedBook 35 (by kernel_check_true) (by kernel_check_true)

private def entry14 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)], [0, 6, 7], 1181724672⟩

private def earlier14 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.split 265993136998559437558529 (Notebook.split 265992920825777323774721 (((((Notebook.empty (catalogue 31) cutLedger ranks).add moved2).add moved1).add moved0).add moved6)
    (Notebook.split 265993028912168380666625 (((Notebook.empty (catalogue 31) cutLedger ranks).add moved5).add moved4)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved12).add solved13).add moved7)))
    (Notebook.split 266140530807164019151617 (((((Notebook.empty (catalogue 31) cutLedger ranks).add solved11).add solved10).add solved7).add solved4)
    (Notebook.split 266288104759753695564545 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved3).add moved3)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved2).add solved1).add solved0)))

private theorem solved14 : Receipt (catalogue 31) cutLedger ranks entry14.count entry14.edges :=
  earlier14.check entry14 guidedBook 5 (by kernel_check_true) (by kernel_check_true)

private theorem moved8 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved7

private def entry15 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,4)], [0, 7], 1336369152⟩

private def earlier15 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved8

private theorem solved15 : Receipt (catalogue 31) cutLedger ranks entry15.count entry15.edges :=
  earlier15.check entry15 guidedBook 55 (by kernel_check_true) (by kernel_check_true)

private def entry16 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,10),(7,0,3)], [0], 1523939328⟩

private def earlier16 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved16 : Receipt (catalogue 31) cutLedger ranks entry16.count entry16.edges :=
  earlier16.check entry16 guidedBook 57 (by kernel_check_true) (by kernel_check_true)

private def entry17 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,10)], [0, 7], 1313538048⟩

private def earlier17 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add solved16

private theorem solved17 : Receipt (catalogue 31) cutLedger ranks entry17.count entry17.edges :=
  earlier17.check entry17 guidedBook 56 (by kernel_check_true) (by kernel_check_true)

private def entry18 : SearchPosition :=
  ⟨2, 12, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,11)], [0, 7], 1294835712⟩

private def earlier18 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved18 : Receipt (catalogue 31) cutLedger ranks entry18.count entry18.edges :=
  earlier18.check entry18 guidedBook 58 (by kernel_check_true) (by kernel_check_true)

private def entry19 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,9)], [0, 7], 1293053952⟩

private def earlier19 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved19 : Receipt (catalogue 31) cutLedger ranks entry19.count entry19.edges :=
  earlier19.check entry19 guidedBook 62 (by kernel_check_true) (by kernel_check_true)

private def entry20 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,8)], [0, 7], 1291517952⟩

private def earlier20 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved20 : Receipt (catalogue 31) cutLedger ranks entry20.count entry20.edges :=
  earlier20.check entry20 guidedBook 64 (by kernel_check_true) (by kernel_check_true)

private def entry21 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,6)], [0, 7], 1292378112⟩

private def earlier21 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved21 : Receipt (catalogue 31) cutLedger ranks entry21.count entry21.edges :=
  earlier21.check entry21 guidedBook 66 (by kernel_check_true) (by kernel_check_true)

private def entry22 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,5)], [0, 7], 1287155712⟩

private def earlier22 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved22 : Receipt (catalogue 31) cutLedger ranks entry22.count entry22.edges :=
  earlier22.check entry22 guidedBook 70 (by kernel_check_true) (by kernel_check_true)

private theorem moved9 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved8

private def entry23 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2),(6,1,4)], [0, 7], 1312776192⟩

private def earlier23 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add solved8

private theorem solved23 : Receipt (catalogue 31) cutLedger ranks entry23.count entry23.edges :=
  earlier23.check entry23 guidedBook 73 (by kernel_check_true) (by kernel_check_true)

private def entry24 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,1),(2,1,2),(4,1,3),(5,0,4),(6,1,4)], [0, 7], 1307553792⟩

private def earlier24 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add solved9

private theorem solved24 : Receipt (catalogue 31) cutLedger ranks entry24.count entry24.edges :=
  earlier24.check entry24 guidedBook 1823 (by kernel_check_true) (by kernel_check_true)

private theorem moved10 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved24

private theorem moved11 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved10

private def entry25 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(6,1,4)], [0, 7], 1332498432⟩

private def earlier25 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved11

private theorem solved25 : Receipt (catalogue 31) cutLedger ranks entry25.count entry25.edges :=
  earlier25.check entry25 guidedBook 87 (by kernel_check_true) (by kernel_check_true)

private def entry26 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(6,1,10)], [0, 7], 1293053952⟩

private def earlier26 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved26 : Receipt (catalogue 31) cutLedger ranks entry26.count entry26.edges :=
  earlier26.check entry26 guidedBook 88 (by kernel_check_true) (by kernel_check_true)

private def entry27 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(6,1,9)], [0, 7], 1308131328⟩

private def earlier27 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved27 : Receipt (catalogue 31) cutLedger ranks entry27.count entry27.edges :=
  earlier27.check entry27 guidedBook 90 (by kernel_check_true) (by kernel_check_true)

private def entry28 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(6,1,8)], [0, 7], 1287585792⟩

private def earlier28 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved28 : Receipt (catalogue 31) cutLedger ranks entry28.count entry28.edges :=
  earlier28.check entry28 guidedBook 92 (by kernel_check_true) (by kernel_check_true)

private def entry29 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(6,1,7)], [0, 7], 1289177088⟩

private def earlier29 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved29 : Receipt (catalogue 31) cutLedger ranks entry29.count entry29.edges :=
  earlier29.check entry29 guidedBook 96 (by kernel_check_true) (by kernel_check_true)

private def entry30 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(6,1,5)], [0, 7], 1285675008⟩

private def earlier30 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved30 : Receipt (catalogue 31) cutLedger ranks entry30.count entry30.edges :=
  earlier30.check entry30 guidedBook 98 (by kernel_check_true) (by kernel_check_true)

private theorem moved12 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved11

private def entry31 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(6,1,4)], [0, 7], 1332989952⟩

private def earlier31 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved12

private theorem solved31 : Receipt (catalogue 31) cutLedger ranks entry31.count entry31.edges :=
  earlier31.check entry31 guidedBook 101 (by kernel_check_true) (by kernel_check_true)

private def entry32 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(6,1,10)], [0, 7], 1291517952⟩

private def earlier32 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved32 : Receipt (catalogue 31) cutLedger ranks entry32.count entry32.edges :=
  earlier32.check entry32 guidedBook 102 (by kernel_check_true) (by kernel_check_true)

private def entry33 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(6,1,9)], [0, 7], 1287585792⟩

private def earlier33 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved33 : Receipt (catalogue 31) cutLedger ranks entry33.count entry33.edges :=
  earlier33.check entry33 guidedBook 106 (by kernel_check_true) (by kernel_check_true)

private def entry34 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(6,1,8)], [0, 7], 1305919488⟩

private def earlier34 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved34 : Receipt (catalogue 31) cutLedger ranks entry34.count entry34.edges :=
  earlier34.check entry34 guidedBook 108 (by kernel_check_true) (by kernel_check_true)

private def entry35 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(6,1,6)], [0, 7], 1288568832⟩

private def earlier35 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved35 : Receipt (catalogue 31) cutLedger ranks entry35.count entry35.edges :=
  earlier35.check entry35 guidedBook 110 (by kernel_check_true) (by kernel_check_true)

private def entry36 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(6,1,5)], [0, 7], 1283463168⟩

private def earlier36 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved36 : Receipt (catalogue 31) cutLedger ranks entry36.count entry36.edges :=
  earlier36.check entry36 guidedBook 114 (by kernel_check_true) (by kernel_check_true)

private theorem moved13 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved12

private def entry37 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(6,1,4)], [0, 7], 1333420032⟩

private def earlier37 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved13

private theorem solved37 : Receipt (catalogue 31) cutLedger ranks entry37.count entry37.edges :=
  earlier37.check entry37 guidedBook 133 (by kernel_check_true) (by kernel_check_true)

private def entry38 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(6,1,9)], [0, 7], 1289177088⟩

private def earlier38 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved38 : Receipt (catalogue 31) cutLedger ranks entry38.count entry38.edges :=
  earlier38.check entry38 guidedBook 136 (by kernel_check_true) (by kernel_check_true)

private def entry39 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(6,1,6)], [0, 7], 1289975808⟩

private def earlier39 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved39 : Receipt (catalogue 31) cutLedger ranks entry39.count entry39.edges :=
  earlier39.check entry39 guidedBook 140 (by kernel_check_true) (by kernel_check_true)

private def entry40 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(6,1,5)], [0, 7], 1281159168⟩

private def earlier40 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved40 : Receipt (catalogue 31) cutLedger ranks entry40.count entry40.edges :=
  earlier40.check entry40 guidedBook 144 (by kernel_check_true) (by kernel_check_true)

private theorem moved14 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved12

private def entry41 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(6,1,10)], [0, 7], 1292378112⟩

private def earlier41 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved41 : Receipt (catalogue 31) cutLedger ranks entry41.count entry41.edges :=
  earlier41.check entry41 guidedBook 118 (by kernel_check_true) (by kernel_check_true)

private def entry42 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(6,1,8)], [0, 7], 1288568832⟩

private def earlier42 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved42 : Receipt (catalogue 31) cutLedger ranks entry42.count entry42.edges :=
  earlier42.check entry42 guidedBook 124 (by kernel_check_true) (by kernel_check_true)

private def entry43 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(6,1,6)], [0, 7], 1306779648⟩

private def earlier43 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved43 : Receipt (catalogue 31) cutLedger ranks entry43.count entry43.edges :=
  earlier43.check entry43 guidedBook 126 (by kernel_check_true) (by kernel_check_true)

private theorem moved15 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved13

private def entry44 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(6,1,4)], [0, 7], 1327398912⟩

private def earlier44 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved15

private theorem solved44 : Receipt (catalogue 31) cutLedger ranks entry44.count entry44.edges :=
  earlier44.check entry44 guidedBook 147 (by kernel_check_true) (by kernel_check_true)

private def entry45 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(6,1,10)], [0, 7], 1287155712⟩

private def earlier45 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved45 : Receipt (catalogue 31) cutLedger ranks entry45.count entry45.edges :=
  earlier45.check entry45 guidedBook 148 (by kernel_check_true) (by kernel_check_true)

private def entry46 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(6,1,9)], [0, 7], 1285675008⟩

private def earlier46 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved46 : Receipt (catalogue 31) cutLedger ranks entry46.count entry46.edges :=
  earlier46.check entry46 guidedBook 150 (by kernel_check_true) (by kernel_check_true)

private def entry47 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(6,1,8)], [0, 7], 1283463168⟩

private def earlier47 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved47 : Receipt (catalogue 31) cutLedger ranks entry47.count entry47.edges :=
  earlier47.check entry47 guidedBook 152 (by kernel_check_true) (by kernel_check_true)

private def entry48 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(6,1,7)], [0, 7], 1281159168⟩

private def earlier48 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved48 : Receipt (catalogue 31) cutLedger ranks entry48.count entry48.edges :=
  earlier48.check entry48 guidedBook 156 (by kernel_check_true) (by kernel_check_true)

private def entry49 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(6,1,5)], [0, 7], 1294430208⟩

private def earlier49 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved49 : Receipt (catalogue 31) cutLedger ranks entry49.count entry49.edges :=
  earlier49.check entry49 guidedBook 158 (by kernel_check_true) (by kernel_check_true)

private def entry50 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,10,4),(6,1,4)], [0, 7], 1299720192⟩

private def earlier50 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved50 : Receipt (catalogue 31) cutLedger ranks entry50.count entry50.edges :=
  earlier50.check entry50 guidedBook 161 (by kernel_check_true) (by kernel_check_true)

private def entry51 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,4),(6,1,4)], [0, 7], 1295388672⟩

private def earlier51 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved51 : Receipt (catalogue 31) cutLedger ranks entry51.count entry51.edges :=
  earlier51.check entry51 guidedBook 164 (by kernel_check_true) (by kernel_check_true)

private def entry52 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,4),(6,1,4)], [0, 7], 1302700032⟩

private def earlier52 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved52 : Receipt (catalogue 31) cutLedger ranks entry52.count entry52.edges :=
  earlier52.check entry52 guidedBook 167 (by kernel_check_true) (by kernel_check_true)

private def entry53 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,4),(6,1,4)], [0, 7], 1295204352⟩

private def earlier53 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved53 : Receipt (catalogue 31) cutLedger ranks entry53.count entry53.edges :=
  earlier53.check entry53 guidedBook 173 (by kernel_check_true) (by kernel_check_true)

private def entry54 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,6,4),(6,1,4)], [0, 7], 1291517952⟩

private def earlier54 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved54 : Receipt (catalogue 31) cutLedger ranks entry54.count entry54.edges :=
  earlier54.check entry54 guidedBook 176 (by kernel_check_true) (by kernel_check_true)

private def entry55 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,5,4),(6,1,4)], [0, 7], 1292378112⟩

private def earlier55 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved55 : Receipt (catalogue 31) cutLedger ranks entry55.count entry55.edges :=
  earlier55.check entry55 guidedBook 182 (by kernel_check_true) (by kernel_check_true)

private def entry56 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,1,4),(6,1,4)], [0, 7], 1292808192⟩

private def earlier56 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved56 : Receipt (catalogue 31) cutLedger ranks entry56.count entry56.edges :=
  earlier56.check entry56 guidedBook 185 (by kernel_check_true) (by kernel_check_true)

private def entry57 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3)], [0, 5, 6, 7], 983212032⟩

private def earlier57 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.split 129942509747534566145 (Notebook.split 129872070634612724481 (Notebook.split 129870452153496638209 (Notebook.split 129870346600380371713 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved14).add moved10)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved23).add solved44).add solved37))
    (Notebook.split 129870663259729171201 ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved31).add solved25).add solved15)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved56).add solved52).add solved55)))
    (Notebook.split 129906463358329557761 (Notebook.split 129872915059542856449 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved54).add solved51)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved53).add solved50).add solved49))
    (Notebook.split 129906516134887691009 ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved40).add solved36).add solved30)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved22).add solved43).add solved39))))
    (Notebook.split 130050596138591458049 (Notebook.split 130014532157200405249 (Notebook.split 129978485767995396865 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved35).add solved21)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved48).add solved29).add solved47))
    (Notebook.split 130014602525944582913 ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved42).add solved34).add solved28)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved20).add solved46).add solved38)))
    (Notebook.split 130086624935610422017 (Notebook.split 130050631322963546881 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved33).add solved27)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved19).add solved45).add solved41))
    (Notebook.split 130122688917001474817 ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved32).add solved26).add solved17)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved18).add moved9).add moved14))))

private theorem solved57 : Receipt (catalogue 31) cutLedger ranks entry57.count entry57.edges :=
  earlier57.check entry57 guidedBook 4 (by kernel_check_true) (by kernel_check_true)

private theorem moved16 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved0

private theorem moved17 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,4),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved16

private def entry58 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,10)], [0, 5, 6, 7], 927301632⟩

private def earlier58 : Notebook (catalogue 31) cutLedger ranks :=
  ((Notebook.empty (catalogue 31) cutLedger ranks).add moved16).add moved17

private theorem solved58 : Receipt (catalogue 31) cutLedger ranks entry58.count entry58.edges :=
  earlier58.check entry58 guidedBook 246 (by kernel_check_true) (by kernel_check_true)

private def entry59 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4),(6,1,4)], [0, 7], 1349025792⟩

private def earlier59 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add solved5

private theorem solved59 : Receipt (catalogue 31) cutLedger ranks entry59.count entry59.edges :=
  earlier59.check entry59 guidedBook 296 (by kernel_check_true) (by kernel_check_true)

private theorem moved18 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved59

private theorem moved19 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved6

private def entry60 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,0)], [0, 5, 6, 7], 917962752⟩

private def earlier60 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved19

private theorem solved60 : Receipt (catalogue 31) cutLedger ranks entry60.count entry60.edges :=
  earlier60.check entry60 guidedBook 343 (by kernel_check_true) (by kernel_check_true)

private theorem moved20 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private def entry61 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,9)], [0, 5, 6, 7], 923123712⟩

private def earlier61 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved20

private theorem solved61 : Receipt (catalogue 31) cutLedger ranks entry61.count entry61.edges :=
  earlier61.check entry61 guidedBook 383 (by kernel_check_true) (by kernel_check_true)

private theorem moved21 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved2

private def entry62 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,8)], [0, 5, 6, 7], 924106752⟩

private def earlier62 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved21

private theorem solved62 : Receipt (catalogue 31) cutLedger ranks entry62.count entry62.edges :=
  earlier62.check entry62 guidedBook 426 (by kernel_check_true) (by kernel_check_true)

private theorem moved22 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved3

private def entry63 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(6,1,4)], [0, 7], 1365245952⟩

private def earlier63 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved22

private theorem solved63 : Receipt (catalogue 31) cutLedger ranks entry63.count entry63.edges :=
  earlier63.check entry63 guidedBook 471 (by kernel_check_true) (by kernel_check_true)

private theorem moved23 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved63

private def entry64 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,7)], [0, 5, 6, 7], 922509312⟩

private def earlier64 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved23

private theorem solved64 : Receipt (catalogue 31) cutLedger ranks entry64.count entry64.edges :=
  earlier64.check entry64 guidedBook 510 (by kernel_check_true) (by kernel_check_true)

private def entry65 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,5)], [0, 5, 6, 7], 924106752⟩

private def earlier65 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add solved63

private theorem solved65 : Receipt (catalogue 31) cutLedger ranks entry65.count entry65.edges :=
  earlier65.check entry65 guidedBook 469 (by kernel_check_true) (by kernel_check_true)

private theorem moved24 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved4

private def entry66 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,6)], [0, 5, 6, 7], 917102592⟩

private def earlier66 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved24

private theorem solved66 : Receipt (catalogue 31) cutLedger ranks entry66.count entry66.edges :=
  earlier66.check entry66 guidedBook 543 (by kernel_check_true) (by kernel_check_true)

private def entry67 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,2,3),(5,0,4),(6,1,4)], [0, 7], 1305341952⟩

private def earlier67 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved67 : Receipt (catalogue 31) cutLedger ranks entry67.count entry67.edges :=
  earlier67.check entry67 guidedBook 611 (by kernel_check_true) (by kernel_check_true)

private theorem moved25 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,4,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved67

private def entry68 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,5,3),(5,0,4),(6,1,4)], [0, 7], 1294159872⟩

private def earlier68 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved68 : Receipt (catalogue 31) cutLedger ranks entry68.count entry68.edges :=
  earlier68.check entry68 guidedBook 646 (by kernel_check_true) (by kernel_check_true)

private theorem moved26 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,7,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved68

private def entry69 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,4)], [0, 5, 6, 7], 918331392⟩

private def earlier69 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved18

private theorem solved69 : Receipt (catalogue 31) cutLedger ranks entry69.count entry69.edges :=
  earlier69.check entry69 guidedBook 322 (by kernel_check_true) (by kernel_check_true)

private def entry70 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,2)], [0, 5, 6, 7], 921034752⟩

private def earlier70 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add solved59

private theorem solved70 : Receipt (catalogue 31) cutLedger ranks entry70.count entry70.edges :=
  earlier70.check entry70 guidedBook 294 (by kernel_check_true) (by kernel_check_true)

private def entry71 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(1,0,2),(2,1,2),(4,10,3)], [0, 5, 6, 7], 875814912⟩

private def earlier71 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved71 : Receipt (catalogue 31) cutLedger ranks entry71.count entry71.edges :=
  earlier71.check entry71 guidedBook 582 (by kernel_check_true) (by kernel_check_true)

private def entry72 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,9,3)], [0, 5, 6, 7], 871514112⟩

private def earlier72 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved72 : Receipt (catalogue 31) cutLedger ranks entry72.count entry72.edges :=
  earlier72.check entry72 guidedBook 596 (by kernel_check_true) (by kernel_check_true)

private def entry73 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,8,3)], [0, 5, 6, 7], 872128512⟩

private def earlier73 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved73 : Receipt (catalogue 31) cutLedger ranks entry73.count entry73.edges :=
  earlier73.check entry73 guidedBook 631 (by kernel_check_true) (by kernel_check_true)

private def entry74 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,6,3)], [0, 5, 6, 7], 868933632⟩

private def earlier74 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved74 : Receipt (catalogue 31) cutLedger ranks entry74.count entry74.edges :=
  earlier74.check entry74 guidedBook 668 (by kernel_check_true) (by kernel_check_true)

private def entry75 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,1,2)], [0, 4, 5, 6, 7], 752566272⟩

private def earlier75 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.split 26613840876289 (Notebook.split 26570891203329 (((((Notebook.empty (catalogue 31) cutLedger ranks).add solved60).add solved70).add solved57).add solved69)
    (Notebook.split 26588071072513 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved65).add solved66)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved64).add solved62).add solved61)))
    (Notebook.split 27790661915393 (((((Notebook.empty (catalogue 31) cutLedger ranks).add solved58).add solved74).add solved73).add solved72)
    (Notebook.split 129870382197069320961 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved71).add solved67)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add moved25).add solved68).add moved26)))

private theorem solved75 : Receipt (catalogue 31) cutLedger ranks entry75.count entry75.edges :=
  earlier75.check entry75 guidedBook 3 (by kernel_check_true) (by kernel_check_true)

private theorem moved27 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,10),(5,0,4),(4,1,3),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved0

private def entry76 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,2),(2,1,10)], [0, 4, 5, 6, 7], 686948352⟩

private def earlier76 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved27

private theorem solved76 : Receipt (catalogue 31) cutLedger ranks entry76.count entry76.edges :=
  earlier76.check entry76 guidedBook 820 (by kernel_check_true) (by kernel_check_true)

private theorem moved28 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,4),(4,1,3),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved5

private def entry77 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,1,4)], [0, 4, 5, 6, 7], 687501312⟩

private def earlier77 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved28

private theorem solved77 : Receipt (catalogue 31) cutLedger ranks entry77.count entry77.edges :=
  earlier77.check entry77 guidedBook 877 (by kernel_check_true) (by kernel_check_true)

private theorem moved29 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,9),(4,1,3),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private def entry78 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,1,9)], [0, 4, 5, 6, 7], 682033152⟩

private def earlier78 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved29

private theorem solved78 : Receipt (catalogue 31) cutLedger ranks entry78.count entry78.edges :=
  earlier78.check entry78 guidedBook 951 (by kernel_check_true) (by kernel_check_true)

private theorem moved30 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved2

private def entry79 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,1,8)], [0, 4, 5, 6, 7], 684736512⟩

private def earlier79 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved30

private theorem solved79 : Receipt (catalogue 31) cutLedger ranks entry79.count entry79.edges :=
  earlier79.check entry79 guidedBook 999 (by kernel_check_true) (by kernel_check_true)

private theorem moved31 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,6),(4,1,3),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved3

private def entry80 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,1,6)], [0, 4, 5, 6, 7], 683200512⟩

private def earlier80 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved31

private theorem solved80 : Receipt (catalogue 31) cutLedger ranks entry80.count entry80.edges :=
  earlier80.check entry80 guidedBook 1048 (by kernel_check_true) (by kernel_check_true)

private theorem moved32 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved4

private def entry81 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,3,2)], [0, 4, 5, 6, 7], 639823872⟩

private def earlier81 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved81 : Receipt (catalogue 31) cutLedger ranks entry81.count entry81.edges :=
  earlier81.check entry81 guidedBook 1207 (by kernel_check_true) (by kernel_check_true)

private def entry82 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,5,2)], [0, 4, 5, 6, 7], 637612032⟩

private def earlier82 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved82 : Receipt (catalogue 31) cutLedger ranks entry82.count entry82.edges :=
  earlier82.check entry82 guidedBook 1267 (by kernel_check_true) (by kernel_check_true)

private def entry83 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,0,4)], [0, 4, 5, 6, 7], 576970752⟩

private def earlier83 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved83 : Receipt (catalogue 31) cutLedger ranks entry83.count entry83.edges :=
  earlier83.check entry83 guidedBook 1470 (by kernel_check_true) (by kernel_check_true)

private def entry84 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,0,6)], [0, 4, 5, 6, 7], 572669952⟩

private def earlier84 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved84 : Receipt (catalogue 31) cutLedger ranks entry84.count entry84.edges :=
  earlier84.check entry84 guidedBook 1474 (by kernel_check_true) (by kernel_check_true)

private def entry85 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,1,7)], [0, 4, 5, 6, 7], 675274752⟩

private def earlier85 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved32

private theorem solved85 : Receipt (catalogue 31) cutLedger ranks entry85.count entry85.edges :=
  earlier85.check entry85 guidedBook 1097 (by kernel_check_true) (by kernel_check_true)

private def entry86 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,2),(2,10,2)], [0, 4, 5, 6, 7], 645844992⟩

private def earlier86 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved86 : Receipt (catalogue 31) cutLedger ranks entry86.count entry86.edges :=
  earlier86.check entry86 guidedBook 1142 (by kernel_check_true) (by kernel_check_true)

private def entry87 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,9,2)], [0, 4, 5, 6, 7], 641114112⟩

private def earlier87 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved87 : Receipt (catalogue 31) cutLedger ranks entry87.count entry87.edges :=
  earlier87.check entry87 guidedBook 1176 (by kernel_check_true) (by kernel_check_true)

private theorem moved33 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved77

private theorem moved34 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved80

private theorem moved35 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved81

private theorem moved36 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved82

private theorem moved37 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved83

private theorem moved38 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved84

private def entry88 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,0,2)], [0, 2, 4, 5, 6, 7], 514547712⟩

private def earlier88 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.split 10838610689 (Notebook.split 10817639169 (Notebook.split 10758918913 (((Notebook.empty (catalogue 31) cutLedger ranks).add moved37).add solved83)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add moved38).add solved84).add solved75))
    (Notebook.split 10826027777 (((Notebook.empty (catalogue 31) cutLedger ranks).add moved33).add solved77)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add moved34).add solved80).add solved85)))
    (Notebook.split 11081880321 (Notebook.split 10846999297 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved79).add solved78)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved76).add solved81).add moved35))
    (Notebook.split 11350315777 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved82).add moved36)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved87).add solved86).add solved6)))

private theorem solved88 : Receipt (catalogue 31) cutLedger ranks entry88.count entry88.edges :=
  earlier88.check entry88 guidedBook 2 (by kernel_check_true) (by kernel_check_true)

private theorem moved39 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(5,0,4),(4,1,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved15

private def entry89 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,1,2)], [0, 4, 5, 6, 7], 686948352⟩

private def earlier89 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved39

private theorem solved89 : Receipt (catalogue 31) cutLedger ranks entry89.count entry89.edges :=
  earlier89.check entry89 guidedBook 1483 (by kernel_check_true) (by kernel_check_true)

private theorem moved40 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,10),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved17

private theorem moved41 : Receipt (catalogue 31) cutLedger ranks 12 [(3,0,1),(1,0,10),(2,1,11),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved18

private def entry90 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,1,4)], [0, 4, 5, 6, 7], 644186112⟩

private def earlier90 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved90 : Receipt (catalogue 31) cutLedger ranks entry90.count entry90.edges :=
  earlier90.check entry90 guidedBook 1585 (by kernel_check_true) (by kernel_check_true)

private theorem moved42 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,9),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved19

private theorem moved43 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,8),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved20

private theorem moved44 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,6),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved21

private def entry91 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,1,6)], [0, 4, 5, 6, 7], 638103552⟩

private def earlier91 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved44

private theorem solved91 : Receipt (catalogue 31) cutLedger ranks entry91.count entry91.edges :=
  earlier91.check entry91 guidedBook 1623 (by kernel_check_true) (by kernel_check_true)

private theorem moved45 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,7),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved22

private theorem moved46 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved90

private theorem moved47 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved91

private def entry92 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(1,0,10)], [0, 2, 4, 5, 6, 7], 464166912⟩

private def earlier92 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.split 129870381784773448449 (Notebook.split 10821849857 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved89).add moved46)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved90).add moved47).add solved91))
    (Notebook.split 129870381784781837057 (((Notebook.empty (catalogue 31) cutLedger ranks).add moved45).add moved43)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add moved42).add moved40).add moved41))

private theorem solved92 : Receipt (catalogue 31) cutLedger ranks entry92.count entry92.edges :=
  earlier92.check entry92 guidedBook 1482 (by kernel_check_true) (by kernel_check_true)

private theorem moved48 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,4),(2,1,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved23

private def entry93 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,3),(2,1,0)], [0, 4, 5, 6, 7], 608980992⟩

private def earlier93 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved93 : Receipt (catalogue 31) cutLedger ranks entry93.count entry93.edges :=
  earlier93.check entry93 guidedBook 4355 (by kernel_check_true) (by kernel_check_true)

private theorem moved49 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,4),(2,1,0)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved93

private def entry94 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,0,4)], [0, 2, 4, 5, 6, 7], 464105472⟩

private def earlier94 : Notebook (catalogue 31) cutLedger ranks :=
  ((Notebook.empty (catalogue 31) cutLedger ranks).add moved49).add moved48

private theorem solved94 : Receipt (catalogue 31) cutLedger ranks entry94.count entry94.edges :=
  earlier94.check entry94 guidedBook 1680 (by kernel_check_true) (by kernel_check_true)

private def entry95 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,1),(2,1,4)], [0, 4, 5, 6, 7], 608980992⟩

private def earlier95 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved95 : Receipt (catalogue 31) cutLedger ranks entry95.count entry95.edges :=
  earlier95.check entry95 guidedBook 1854 (by kernel_check_true) (by kernel_check_true)

private def entry96 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,1),(2,1,5)], [0, 4, 5, 6, 7], 604803072⟩

private def earlier96 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved96 : Receipt (catalogue 31) cutLedger ranks entry96.count entry96.edges :=
  earlier96.check entry96 guidedBook 1864 (by kernel_check_true) (by kernel_check_true)

private theorem moved50 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,1),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved95

private theorem moved51 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,1),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved96

private def entry97 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,0,1)], [0, 2, 4, 5, 6, 7], 451878912⟩

private def earlier97 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.split 10826025729 (((Notebook.empty (catalogue 31) cutLedger ranks).add moved50).add solved95)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved96).add moved51).add solved24)

private theorem solved97 : Receipt (catalogue 31) cutLedger ranks entry97.count entry97.edges :=
  earlier97.check entry97 guidedBook 1819 (by kernel_check_true) (by kernel_check_true)

private theorem moved52 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved25

private def entry98 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,9),(2,1,2)], [0, 4, 5, 6, 7], 688054272⟩

private def earlier98 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved52

private theorem solved98 : Receipt (catalogue 31) cutLedger ranks entry98.count entry98.edges :=
  earlier98.check entry98 guidedBook 1907 (by kernel_check_true) (by kernel_check_true)

private theorem moved53 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,9),(2,1,10),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved26

private def entry99 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,9),(2,1,4)], [0, 4, 5, 6, 7], 645070848⟩

private def earlier99 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved99 : Receipt (catalogue 31) cutLedger ranks entry99.count entry99.edges :=
  earlier99.check entry99 guidedBook 1969 (by kernel_check_true) (by kernel_check_true)

private theorem moved54 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,9),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved27

private theorem moved55 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,8),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved28

private theorem moved56 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,5),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved29

private def entry100 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,9),(2,1,5)], [0, 4, 5, 6, 7], 640192512⟩

private def earlier100 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved56

private theorem solved100 : Receipt (catalogue 31) cutLedger ranks entry100.count entry100.edges :=
  earlier100.check entry100 guidedBook 2020 (by kernel_check_true) (by kernel_check_true)

private theorem moved57 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,7),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved30

private theorem moved58 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved99

private theorem moved59 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved100

private def entry101 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,0,9)], [0, 2, 4, 5, 6, 7], 461586432⟩

private def earlier101 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.split 10830236417 (((((Notebook.empty (catalogue 31) cutLedger ranks).add solved98).add moved58).add solved99).add solved100)
    (Notebook.split 129870381784777640705 (((Notebook.empty (catalogue 31) cutLedger ranks).add moved59).add moved57)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add moved55).add moved54).add moved53))

private theorem solved101 : Receipt (catalogue 31) cutLedger ranks entry101.count entry101.edges :=
  earlier101.check entry101 guidedBook 1906 (by kernel_check_true) (by kernel_check_true)

private theorem moved60 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved31

private def entry102 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,8),(2,1,2)], [0, 4, 5, 6, 7], 678715392⟩

private def earlier102 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved60

private theorem solved102 : Receipt (catalogue 31) cutLedger ranks entry102.count entry102.edges :=
  earlier102.check entry102 guidedBook 2073 (by kernel_check_true) (by kernel_check_true)

private theorem moved61 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,8),(2,1,10),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved32

private def entry103 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,8),(2,1,4)], [0, 4, 5, 6, 7], 636137472⟩

private def earlier103 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved103 : Receipt (catalogue 31) cutLedger ranks entry103.count entry103.edges :=
  earlier103.check entry103 guidedBook 2132 (by kernel_check_true) (by kernel_check_true)

private theorem moved62 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,9),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved33

private theorem moved63 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,8),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved34

private theorem moved64 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,6),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved35

private def entry104 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,8),(2,1,6)], [0, 4, 5, 6, 7], 628273152⟩

private def earlier104 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved64

private theorem solved104 : Receipt (catalogue 31) cutLedger ranks entry104.count entry104.edges :=
  earlier104.check entry104 guidedBook 2173 (by kernel_check_true) (by kernel_check_true)

private theorem moved65 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,7),(5,0,4),(4,1,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved36

private theorem moved66 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved103

private theorem moved67 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved104

private def entry105 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,0,8)], [0, 2, 4, 5, 6, 7], 459620352⟩

private def earlier105 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.split 10830234369 (((((Notebook.empty (catalogue 31) cutLedger ranks).add solved102).add moved66).add solved103).add moved67)
    (Notebook.split 129870381784777638657 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved104).add moved65)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add moved63).add moved62).add moved61))

private theorem solved105 : Receipt (catalogue 31) cutLedger ranks entry105.count entry105.edges :=
  earlier105.check entry105 guidedBook 2072 (by kernel_check_true) (by kernel_check_true)

private theorem moved68 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved37

private def entry106 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,5),(2,1,2)], [0, 4, 5, 6, 7], 683200512⟩

private def earlier106 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved68

private theorem solved106 : Receipt (catalogue 31) cutLedger ranks entry106.count entry106.edges :=
  earlier106.check entry106 guidedBook 2220 (by kernel_check_true) (by kernel_check_true)

private theorem moved69 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,9),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved38

private theorem moved70 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,6),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved39

private theorem moved71 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,7),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved40

private theorem moved72 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,6),(2,1,10),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved41

private def entry107 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,6),(2,1,10)], [0, 4, 5, 6, 7], 638103552⟩

private def earlier107 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved72

private theorem solved107 : Receipt (catalogue 31) cutLedger ranks entry107.count entry107.edges :=
  earlier107.check entry107 guidedBook 4358 (by kernel_check_true) (by kernel_check_true)

private theorem moved73 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,5),(2,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved107

private def entry108 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,6),(2,1,4)], [0, 4, 5, 6, 7], 639393792⟩

private def earlier108 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved108 : Receipt (catalogue 31) cutLedger ranks entry108.count entry108.edges :=
  earlier108.check entry108 guidedBook 4370 (by kernel_check_true) (by kernel_check_true)

private theorem moved74 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved108

private theorem moved75 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,6),(2,1,8),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved42

private def entry109 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,6),(2,1,8)], [0, 4, 5, 6, 7], 634294272⟩

private def earlier109 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved75

private theorem solved109 : Receipt (catalogue 31) cutLedger ranks entry109.count entry109.edges :=
  earlier109.check entry109 guidedBook 4378 (by kernel_check_true) (by kernel_check_true)

private theorem moved76 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved109

private theorem moved77 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,6),(2,1,6),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved43

private def entry110 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,6),(2,1,6)], [0, 4, 5, 6, 7], 654102528⟩

private def earlier110 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved77

private theorem solved110 : Receipt (catalogue 31) cutLedger ranks entry110.count entry110.edges :=
  earlier110.check entry110 guidedBook 4388 (by kernel_check_true) (by kernel_check_true)

private theorem moved78 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved110

private def entry111 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,0,5)], [0, 2, 4, 5, 6, 7], 459927552⟩

private def earlier111 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.split 10847005441 (((((Notebook.empty (catalogue 31) cutLedger ranks).add solved106).add moved74).add moved78).add moved76)
    (((((Notebook.empty (catalogue 31) cutLedger ranks).add moved73).add moved70).add moved71).add moved69)

private theorem solved111 : Receipt (catalogue 31) cutLedger ranks entry111.count entry111.edges :=
  earlier111.check entry111 guidedBook 2219 (by kernel_check_true) (by kernel_check_true)

private theorem moved79 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved44

private theorem moved80 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,0,7),(2,1,10),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved45

private def entry112 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,7),(2,1,4)], [0, 4, 5, 6, 7], 634417152⟩

private def earlier112 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved112 : Receipt (catalogue 31) cutLedger ranks entry112.count entry112.edges :=
  earlier112.check entry112 guidedBook 2397 (by kernel_check_true) (by kernel_check_true)

private theorem moved81 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,9),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved46

private theorem moved82 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,8),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved47

private theorem moved83 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,5),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved48

private def entry113 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,7),(2,1,5)], [0, 4, 5, 6, 7], 627290112⟩

private def earlier113 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved83

private theorem solved113 : Receipt (catalogue 31) cutLedger ranks entry113.count entry113.edges :=
  earlier113.check entry113 guidedBook 2420 (by kernel_check_true) (by kernel_check_true)

private theorem moved84 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,7),(4,1,3),(6,1,4),(5,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved49

private theorem moved85 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved112

private theorem moved86 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved113

private def entry114 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,0,7)], [0, 2, 4, 5, 6, 7], 452739072⟩

private def earlier114 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.split 120075334070219324161 (((((Notebook.empty (catalogue 31) cutLedger ranks).add moved85).add solved112).add solved113).add moved86)
    (Notebook.split 129870381784777636609 (((Notebook.empty (catalogue 31) cutLedger ranks).add moved84).add moved79)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add moved82).add moved81).add moved80))

private theorem solved114 : Receipt (catalogue 31) cutLedger ranks entry114.count entry114.edges :=
  earlier114.check entry114 guidedBook 2342 (by kernel_check_true) (by kernel_check_true)

private theorem moved87 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,10,2),(5,0,4),(2,1,2),(4,1,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved50

private def entry115 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(1,10,2)], [0, 2, 4, 5, 6, 7], 407764992⟩

private def earlier115 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved87

private theorem solved115 : Receipt (catalogue 31) cutLedger ranks entry115.count entry115.edges :=
  earlier115.check entry115 guidedBook 2470 (by kernel_check_true) (by kernel_check_true)

private theorem moved88 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,8,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved51

private theorem moved89 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,4,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved52

private def entry116 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,4,2),(2,1,2)], [0, 4, 5, 6, 7], 639823872⟩

private def earlier116 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved89

private theorem solved116 : Receipt (catalogue 31) cutLedger ranks entry116.count entry116.edges :=
  earlier116.check entry116 guidedBook 4412 (by kernel_check_true) (by kernel_check_true)

private theorem moved90 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,3,2),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved116

private def entry117 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,3,2)], [0, 2, 4, 5, 6, 7], 402358272⟩

private def earlier117 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved90

private theorem solved117 : Receipt (catalogue 31) cutLedger ranks entry117.count entry117.edges :=
  earlier117.check entry117 guidedBook 2585 (by kernel_check_true) (by kernel_check_true)

private theorem moved91 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,9,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved53

private theorem moved92 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,6,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved54

private def entry118 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,6,2)], [0, 2, 4, 5, 6, 7], 400023552⟩

private def earlier118 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved92

private theorem solved118 : Receipt (catalogue 31) cutLedger ranks entry118.count entry118.edges :=
  earlier118.check entry118 guidedBook 2659 (by kernel_check_true) (by kernel_check_true)

private theorem moved93 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,7,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved55

private theorem moved94 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,1,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved56

private def entry119 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,1,2),(2,1,6)], [0, 4, 5, 6, 7], 572669952⟩

private def earlier119 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved119 : Receipt (catalogue 31) cutLedger ranks entry119.count entry119.edges :=
  earlier119.check entry119 guidedBook 2801 (by kernel_check_true) (by kernel_check_true)

private theorem moved95 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,1,2),(2,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved119

private def entry120 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(1,10,5)], [0, 2, 4, 5, 6, 7], 352960512⟩

private def earlier120 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved120 : Receipt (catalogue 31) cutLedger ranks entry120.count entry120.edges :=
  earlier120.check entry120 guidedBook 2810 (by kernel_check_true) (by kernel_check_true)

private def entry121 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(1,10,3)], [0, 2, 4, 5, 6, 7], 351301632⟩

private def earlier121 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved121 : Receipt (catalogue 31) cutLedger ranks entry121.count entry121.edges :=
  earlier121.check entry121 guidedBook 2827 (by kernel_check_true) (by kernel_check_true)

private def entry122 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,3,4)], [0, 2, 4, 5, 6, 7], 351916032⟩

private def earlier122 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved122 : Receipt (catalogue 31) cutLedger ranks entry122.count entry122.edges :=
  earlier122.check entry122 guidedBook 2855 (by kernel_check_true) (by kernel_check_true)

private def entry123 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,7,3)], [0, 2, 4, 5, 6, 7], 348659712⟩

private def earlier123 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved123 : Receipt (catalogue 31) cutLedger ranks entry123.count entry123.edges :=
  earlier123.check entry123 guidedBook 2859 (by kernel_check_true) (by kernel_check_true)

private def entry124 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,8,3)], [0, 2, 4, 5, 6, 7], 347369472⟩

private def earlier124 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved124 : Receipt (catalogue 31) cutLedger ranks entry124.count entry124.edges :=
  earlier124.check entry124 guidedBook 2888 (by kernel_check_true) (by kernel_check_true)

private def entry125 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,5,6)], [0, 2, 4, 5, 6, 7], 347369472⟩

private def earlier125 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved125 : Receipt (catalogue 31) cutLedger ranks entry125.count entry125.edges :=
  earlier125.check entry125 guidedBook 2962 (by kernel_check_true) (by kernel_check_true)

private def entry126 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,8,5)], [0, 2, 4, 5, 6, 7], 343805952⟩

private def earlier126 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved126 : Receipt (catalogue 31) cutLedger ranks entry126.count entry126.edges :=
  earlier126.check entry126 guidedBook 2986 (by kernel_check_true) (by kernel_check_true)

private def entry127 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,1,4)], [0, 2, 4, 5, 6, 7], 338276352⟩

private def earlier127 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved127 : Receipt (catalogue 31) cutLedger ranks entry127.count entry127.edges :=
  earlier127.check entry127 guidedBook 3028 (by kernel_check_true) (by kernel_check_true)

private def entry128 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,1,5)], [0, 2, 4, 5, 6, 7], 334098432⟩

private def earlier128 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved128 : Receipt (catalogue 31) cutLedger ranks entry128.count entry128.edges :=
  earlier128.check entry128 guidedBook 3052 (by kernel_check_true) (by kernel_check_true)

private def entry129 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,1,2)], [0, 2, 4, 5, 6, 7], 388718592⟩

private def earlier129 : Notebook (catalogue 31) cutLedger ranks :=
  (((Notebook.empty (catalogue 31) cutLedger ranks).add moved95).add solved119).add moved94

private theorem solved129 : Receipt (catalogue 31) cutLedger ranks entry129.count entry129.edges :=
  earlier129.check entry129 guidedBook 2760 (by kernel_check_true) (by kernel_check_true)

private def entry130 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,8,2)], [0, 2, 4, 5, 6, 7], 402604032⟩

private def earlier130 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved88

private theorem solved130 : Receipt (catalogue 31) cutLedger ranks entry130.count entry130.edges :=
  earlier130.check entry130 guidedBook 2532 (by kernel_check_true) (by kernel_check_true)

private def entry131 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,7,2)], [0, 2, 4, 5, 6, 7], 398548992⟩

private def earlier131 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved93

private theorem solved131 : Receipt (catalogue 31) cutLedger ranks entry131.count entry131.edges :=
  earlier131.check entry131 guidedBook 2709 (by kernel_check_true) (by kernel_check_true)

private def entry132 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,9,2)], [0, 2, 4, 5, 6, 7], 403709952⟩

private def earlier132 : Notebook (catalogue 31) cutLedger ranks :=
  (Notebook.empty (catalogue 31) cutLedger ranks).add moved91

private theorem solved132 : Receipt (catalogue 31) cutLedger ranks entry132.count entry132.edges :=
  earlier132.check entry132 guidedBook 2607 (by kernel_check_true) (by kernel_check_true)

private theorem moved96 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved94

private theorem moved97 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved111

private theorem moved98 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved117

private theorem moved99 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,5,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved118

private theorem moved100 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,10,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved120

private theorem moved101 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,1),(1,10,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved121

private theorem moved102 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,4,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved122

private theorem moved103 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,7,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved123

private theorem moved104 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved124

private theorem moved105 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,6,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved125

private theorem moved106 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,8,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved126

private theorem moved107 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved127

private theorem moved108 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,1),(1,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved128

private def entry133 : SearchPosition :=
  ⟨7, 10, [(3,0,1)], [0, 1, 2, 4, 5, 6, 7], 279969792⟩

private def earlier133 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.split 4856577 (Notebook.split 4739841 (Notebook.split 4729601 (((((Notebook.empty (catalogue 31) cutLedger ranks).add solved97).add solved88).add moved96).add solved94)
    (Notebook.split 4733697 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved111).add moved97)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved114).add solved105).add solved101)))
    (Notebook.split 4762369 (((((Notebook.empty (catalogue 31) cutLedger ranks).add solved92).add solved129).add moved107).add solved127)
    (Notebook.split 4821761 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved128).add moved108)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved117).add solved122).add moved98))))
    (Notebook.split 4987649 (Notebook.split 4926209 (((((Notebook.empty (catalogue 31) cutLedger ranks).add moved102).add moved99).add solved125).add solved118)
    (Notebook.split 4954881 (((Notebook.empty (catalogue 31) cutLedger ranks).add moved105).add solved131)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved123).add moved103).add solved130)))
    (Notebook.split 5051137 (Notebook.split 4991745 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved124).add moved104)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved126).add moved106).add solved132))
    (Notebook.split 5055233 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved115).add solved121)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add moved101).add solved120).add moved100))))

private theorem solved133 : Receipt (catalogue 31) cutLedger ranks entry133.count entry133.edges :=
  earlier133.check entry133 guidedBook 1 (by kernel_check_true) (by kernel_check_true)

private def entry134 : SearchPosition :=
  ⟨6, 10, [(3,0,9),(1,0,2)], [0, 2, 4, 5, 6, 7], 414892032⟩

private def earlier134 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved134 : Receipt (catalogue 31) cutLedger ranks entry134.count entry134.edges :=
  earlier134.check entry134 guidedBook 3101 (by kernel_check_true) (by kernel_check_true)

private def entry135 : SearchPosition :=
  ⟨6, 10, [(3,0,9),(1,0,4)], [0, 2, 4, 5, 6, 7], 391974912⟩

private def earlier135 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved135 : Receipt (catalogue 31) cutLedger ranks entry135.count entry135.edges :=
  earlier135.check entry135 guidedBook 3166 (by kernel_check_true) (by kernel_check_true)

private def entry136 : SearchPosition :=
  ⟨6, 10, [(3,0,9),(1,0,5)], [0, 2, 4, 5, 6, 7], 384294912⟩

private def earlier136 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved136 : Receipt (catalogue 31) cutLedger ranks entry136.count entry136.edges :=
  earlier136.check entry136 guidedBook 3210 (by kernel_check_true) (by kernel_check_true)

private theorem moved109 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,9),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved135

private theorem moved110 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,9),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved136

private def entry137 : SearchPosition :=
  ⟨7, 10, [(3,0,9)], [0, 1, 2, 4, 5, 6, 7], 203784192⟩

private def earlier137 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.split 4727561 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved134).add moved109)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved135).add solved136).add moved110)

private theorem solved137 : Receipt (catalogue 31) cutLedger ranks entry137.count entry137.edges :=
  earlier137.check entry137 guidedBook 3100 (by kernel_check_true) (by kernel_check_true)

private def entry138 : SearchPosition :=
  ⟨6, 10, [(3,0,2),(1,0,4)], [0, 2, 4, 5, 6, 7], 381837312⟩

private def earlier138 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved138 : Receipt (catalogue 31) cutLedger ranks entry138.count entry138.edges :=
  earlier138.check entry138 guidedBook 3301 (by kernel_check_true) (by kernel_check_true)

private def entry139 : SearchPosition :=
  ⟨6, 10, [(3,0,2),(1,0,5)], [0, 2, 4, 5, 6, 7], 374095872⟩

private def earlier139 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved139 : Receipt (catalogue 31) cutLedger ranks entry139.count entry139.edges :=
  earlier139.check entry139 guidedBook 3338 (by kernel_check_true) (by kernel_check_true)

private theorem moved111 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,2),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved138

private theorem moved112 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,2),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved139

private def entry140 : SearchPosition :=
  ⟨7, 10, [(3,0,2)], [0, 1, 2, 4, 5, 6, 7], 203538432⟩

private def earlier140 : Notebook (catalogue 31) cutLedger ranks :=
  ((((Notebook.empty (catalogue 31) cutLedger ranks).add moved111).add solved138).add solved139).add moved112

private theorem solved140 : Receipt (catalogue 31) cutLedger ranks entry140.count entry140.edges :=
  earlier140.check entry140 guidedBook 3255 (by kernel_check_true) (by kernel_check_true)

private def entry141 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,2),(2,1,3)], [0, 4, 5, 6, 7], 593676288⟩

private def earlier141 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved141 : Receipt (catalogue 31) cutLedger ranks entry141.count entry141.edges :=
  earlier141.check entry141 guidedBook 3417 (by kernel_check_true) (by kernel_check_true)

private def entry142 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,2),(2,1,5)], [0, 4, 5, 6, 7], 586616832⟩

private def earlier142 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved142 : Receipt (catalogue 31) cutLedger ranks entry142.count entry142.edges :=
  earlier142.check entry142 guidedBook 3424 (by kernel_check_true) (by kernel_check_true)

private theorem moved113 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,10),(1,0,2),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved141

private theorem moved114 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,10),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved142

private def entry143 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,0,2)], [0, 2, 4, 5, 6, 7], 412127232⟩

private def earlier143 : Notebook (catalogue 31) cutLedger ranks :=
  ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved141).add moved113).add solved142).add moved114

private theorem solved143 : Receipt (catalogue 31) cutLedger ranks entry143.count entry143.edges :=
  earlier143.check entry143 guidedBook 3384 (by kernel_check_true) (by kernel_check_true)

private def entry144 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,0,3)], [0, 2, 4, 5, 6, 7], 386783232⟩

private def earlier144 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved144 : Receipt (catalogue 31) cutLedger ranks entry144.count entry144.edges :=
  earlier144.check entry144 guidedBook 3465 (by kernel_check_true) (by kernel_check_true)

private def entry145 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,0,5)], [0, 2, 4, 5, 6, 7], 378365952⟩

private def earlier145 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved145 : Receipt (catalogue 31) cutLedger ranks entry145.count entry145.edges :=
  earlier145.check entry145 guidedBook 3511 (by kernel_check_true) (by kernel_check_true)

private theorem moved115 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,10),(1,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved144

private theorem moved116 : Receipt (catalogue 31) cutLedger ranks 11 [(3,0,10),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved145

private def entry146 : SearchPosition :=
  ⟨7, 11, [(3,0,10)], [0, 1, 2, 4, 5, 6, 7], 197578752⟩

private def earlier146 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.split 4727562 (((Notebook.empty (catalogue 31) cutLedger ranks).add solved143).add solved144)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add moved115).add solved145).add moved116)

private theorem solved146 : Receipt (catalogue 31) cutLedger ranks entry146.count entry146.edges :=
  earlier146.check entry146 guidedBook 3383 (by kernel_check_true) (by kernel_check_true)

private def entry147 : SearchPosition :=
  ⟨6, 10, [(3,0,7),(1,0,3)], [0, 2, 4, 5, 6, 7], 384073728⟩

private def earlier147 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved147 : Receipt (catalogue 31) cutLedger ranks entry147.count entry147.edges :=
  earlier147.check entry147 guidedBook 3617 (by kernel_check_true) (by kernel_check_true)

private def entry148 : SearchPosition :=
  ⟨6, 10, [(3,0,7),(1,0,5)], [0, 2, 4, 5, 6, 7], 374771712⟩

private def earlier148 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved148 : Receipt (catalogue 31) cutLedger ranks entry148.count entry148.edges :=
  earlier148.check entry148 guidedBook 3657 (by kernel_check_true) (by kernel_check_true)

private theorem moved117 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,7),(1,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved147

private theorem moved118 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,7),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved148

private def entry149 : SearchPosition :=
  ⟨7, 10, [(3,0,7)], [0, 1, 2, 4, 5, 6, 7], 194691072⟩

private def earlier149 : Notebook (catalogue 31) cutLedger ranks :=
  ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved147).add moved117).add solved148).add moved118

private theorem solved149 : Receipt (catalogue 31) cutLedger ranks entry149.count entry149.edges :=
  earlier149.check entry149 guidedBook 3557 (by kernel_check_true) (by kernel_check_true)

private def entry150 : SearchPosition :=
  ⟨6, 10, [(3,0,8),(2,1,3)], [0, 1, 4, 5, 6, 7], 376799232⟩

private def earlier150 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved150 : Receipt (catalogue 31) cutLedger ranks entry150.count entry150.edges :=
  earlier150.check entry150 guidedBook 3760 (by kernel_check_true) (by kernel_check_true)

private def entry151 : SearchPosition :=
  ⟨6, 10, [(3,0,8),(2,1,5)], [0, 1, 4, 5, 6, 7], 368197632⟩

private def earlier151 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved151 : Receipt (catalogue 31) cutLedger ranks entry151.count entry151.edges :=
  earlier151.check entry151 guidedBook 3795 (by kernel_check_true) (by kernel_check_true)

private theorem moved119 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,8),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved150

private theorem moved120 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,8),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved151

private def entry152 : SearchPosition :=
  ⟨7, 10, [(3,0,8)], [0, 1, 2, 4, 5, 6, 7], 187686912⟩

private def earlier152 : Notebook (catalogue 31) cutLedger ranks :=
  ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved150).add moved119).add solved151).add moved120

private theorem solved152 : Receipt (catalogue 31) cutLedger ranks entry152.count entry152.edges :=
  earlier152.check entry152 guidedBook 3695 (by kernel_check_true) (by kernel_check_true)

private def entry153 : SearchPosition :=
  ⟨6, 11, [(3,10,1),(1,0,4)], [0, 2, 4, 5, 6, 7], 344389632⟩

private def earlier153 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved153 : Receipt (catalogue 31) cutLedger ranks entry153.count entry153.edges :=
  earlier153.check entry153 guidedBook 3897 (by kernel_check_true) (by kernel_check_true)

private theorem moved121 : Receipt (catalogue 31) cutLedger ranks 11 [(3,10,1),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved153

private def entry154 : SearchPosition :=
  ⟨7, 11, [(3,10,1)], [0, 1, 2, 4, 5, 6, 7], 164708352⟩

private def earlier154 : Notebook (catalogue 31) cutLedger ranks :=
  ((Notebook.empty (catalogue 31) cutLedger ranks).add moved121).add solved153

private theorem solved154 : Receipt (catalogue 31) cutLedger ranks entry154.count entry154.edges :=
  earlier154.check entry154 guidedBook 3833 (by kernel_check_true) (by kernel_check_true)

private def entry155 : SearchPosition :=
  ⟨6, 10, [(3,2,1),(1,0,3)], [0, 2, 4, 5, 6, 7], 343314432⟩

private def earlier155 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved155 : Receipt (catalogue 31) cutLedger ranks entry155.count entry155.edges :=
  earlier155.check entry155 guidedBook 3983 (by kernel_check_true) (by kernel_check_true)

private def entry156 : SearchPosition :=
  ⟨6, 10, [(3,2,1),(1,0,5)], [0, 2, 4, 5, 6, 7], 343437312⟩

private def earlier156 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved156 : Receipt (catalogue 31) cutLedger ranks entry156.count entry156.edges :=
  earlier156.check entry156 guidedBook 4008 (by kernel_check_true) (by kernel_check_true)

private theorem moved122 : Receipt (catalogue 31) cutLedger ranks 10 [(3,2,1),(1,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved155

private theorem moved123 : Receipt (catalogue 31) cutLedger ranks 10 [(3,2,1),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved156

private def entry157 : SearchPosition :=
  ⟨7, 10, [(3,2,1)], [0, 1, 2, 4, 5, 6, 7], 164216832⟩

private def earlier157 : Notebook (catalogue 31) cutLedger ranks :=
  ((((Notebook.empty (catalogue 31) cutLedger ranks).add solved155).add moved122).add solved156).add moved123

private theorem solved157 : Receipt (catalogue 31) cutLedger ranks entry157.count entry157.edges :=
  earlier157.check entry157 guidedBook 3940 (by kernel_check_true) (by kernel_check_true)

private def entry158 : SearchPosition :=
  ⟨7, 10, [(3,9,1)], [0, 1, 2, 4, 5, 6, 7], 163110912⟩

private def earlier158 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved158 : Receipt (catalogue 31) cutLedger ranks entry158.count entry158.edges :=
  earlier158.check entry158 guidedBook 4021 (by kernel_check_true) (by kernel_check_true)

private def entry159 : SearchPosition :=
  ⟨7, 10, [(3,7,1)], [0, 1, 2, 4, 5, 6, 7], 155492352⟩

private def earlier159 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved159 : Receipt (catalogue 31) cutLedger ranks entry159.count entry159.edges :=
  earlier159.check entry159 guidedBook 4108 (by kernel_check_true) (by kernel_check_true)

private def entry160 : SearchPosition :=
  ⟨7, 10, [(3,3,2)], [0, 1, 2, 4, 5, 6, 7], 88031232⟩

private def earlier160 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved160 : Receipt (catalogue 31) cutLedger ranks entry160.count entry160.edges :=
  earlier160.check entry160 guidedBook 4241 (by kernel_check_true) (by kernel_check_true)

private def entry161 : SearchPosition :=
  ⟨7, 11, [(3,10,2)], [0, 1, 2, 4, 5, 6, 7], 87539712⟩

private def earlier161 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved161 : Receipt (catalogue 31) cutLedger ranks entry161.count entry161.edges :=
  earlier161.check entry161 guidedBook 4247 (by kernel_check_true) (by kernel_check_true)

private def entry162 : SearchPosition :=
  ⟨7, 10, [(3,8,2)], [0, 1, 2, 4, 5, 6, 7], 87539712⟩

private def earlier162 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved162 : Receipt (catalogue 31) cutLedger ranks entry162.count entry162.edges :=
  earlier162.check entry162 guidedBook 4244 (by kernel_check_true) (by kernel_check_true)

private def entry163 : SearchPosition :=
  ⟨7, 11, [(3,10,7)], [0, 1, 2, 4, 5, 6, 7], 87478272⟩

private def earlier163 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved163 : Receipt (catalogue 31) cutLedger ranks entry163.count entry163.edges :=
  earlier163.check entry163 guidedBook 4250 (by kernel_check_true) (by kernel_check_true)

private def entry164 : SearchPosition :=
  ⟨7, 10, [(3,3,9)], [0, 1, 2, 4, 5, 6, 7], 84344832⟩

private def earlier164 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved164 : Receipt (catalogue 31) cutLedger ranks entry164.count entry164.edges :=
  earlier164.check entry164 guidedBook 4259 (by kernel_check_true) (by kernel_check_true)

private def entry165 : SearchPosition :=
  ⟨7, 10, [(3,5,9)], [0, 1, 2, 4, 5, 6, 7], 83976192⟩

private def earlier165 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved165 : Receipt (catalogue 31) cutLedger ranks entry165.count entry165.edges :=
  earlier165.check entry165 guidedBook 4268 (by kernel_check_true) (by kernel_check_true)

private def entry166 : SearchPosition :=
  ⟨7, 10, [(3,5,2)], [0, 1, 2, 4, 5, 6, 7], 83607552⟩

private def earlier166 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved166 : Receipt (catalogue 31) cutLedger ranks entry166.count entry166.edges :=
  earlier166.check entry166 guidedBook 4274 (by kernel_check_true) (by kernel_check_true)

private def entry167 : SearchPosition :=
  ⟨7, 10, [(3,9,2)], [0, 1, 2, 4, 5, 6, 7], 82501632⟩

private def earlier167 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved167 : Receipt (catalogue 31) cutLedger ranks entry167.count entry167.edges :=
  earlier167.check entry167 guidedBook 4298 (by kernel_check_true) (by kernel_check_true)

private def entry168 : SearchPosition :=
  ⟨7, 10, [(3,9,5)], [0, 1, 2, 4, 5, 6, 7], 82010112⟩

private def earlier168 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved168 : Receipt (catalogue 31) cutLedger ranks entry168.count entry168.edges :=
  earlier168.check entry168 guidedBook 4301 (by kernel_check_true) (by kernel_check_true)

private def entry169 : SearchPosition :=
  ⟨7, 10, [(3,8,7)], [0, 1, 2, 4, 5, 6, 7], 81272832⟩

private def earlier169 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved169 : Receipt (catalogue 31) cutLedger ranks entry169.count entry169.edges :=
  earlier169.check entry169 guidedBook 4304 (by kernel_check_true) (by kernel_check_true)

private def entry170 : SearchPosition :=
  ⟨7, 11, [(3,5,10)], [0, 1, 2, 4, 5, 6, 7], 81149952⟩

private def earlier170 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved170 : Receipt (catalogue 31) cutLedger ranks entry170.count entry170.edges :=
  earlier170.check entry170 guidedBook 4307 (by kernel_check_true) (by kernel_check_true)

private def entry171 : SearchPosition :=
  ⟨7, 11, [(3,3,10)], [0, 1, 2, 4, 5, 6, 7], 81088512⟩

private def earlier171 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved171 : Receipt (catalogue 31) cutLedger ranks entry171.count entry171.edges :=
  earlier171.check entry171 guidedBook 4310 (by kernel_check_true) (by kernel_check_true)

private def entry172 : SearchPosition :=
  ⟨7, 10, [(3,7,2)], [0, 1, 2, 4, 5, 6, 7], 81027072⟩

private def earlier172 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved172 : Receipt (catalogue 31) cutLedger ranks entry172.count entry172.edges :=
  earlier172.check entry172 guidedBook 4316 (by kernel_check_true) (by kernel_check_true)

private def entry173 : SearchPosition :=
  ⟨7, 10, [(3,5,7)], [0, 1, 2, 4, 5, 6, 7], 77586432⟩

private def earlier173 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.empty (catalogue 31) cutLedger ranks

private theorem solved173 : Receipt (catalogue 31) cutLedger ranks entry173.count entry173.edges :=
  earlier173.check entry173 guidedBook 4340 (by kernel_check_true) (by kernel_check_true)

private theorem moved124 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved140

private theorem moved125 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved140

private theorem moved126 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved149

private theorem moved127 : Receipt (catalogue 31) cutLedger ranks 10 [(3,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved149

private theorem moved128 : Receipt (catalogue 31) cutLedger ranks 10 [(3,4,1)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved157

private theorem moved129 : Receipt (catalogue 31) cutLedger ranks 10 [(3,3,1)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved157

private theorem moved130 : Receipt (catalogue 31) cutLedger ranks 10 [(3,6,1)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved159

private theorem moved131 : Receipt (catalogue 31) cutLedger ranks 10 [(3,5,1)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved159

private theorem moved132 : Receipt (catalogue 31) cutLedger ranks 10 [(3,4,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved160

private theorem moved133 : Receipt (catalogue 31) cutLedger ranks 10 [(3,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved160

private theorem moved134 : Receipt (catalogue 31) cutLedger ranks 10 [(3,3,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved160

private theorem moved135 : Receipt (catalogue 31) cutLedger ranks 10 [(3,2,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved160

private theorem moved136 : Receipt (catalogue 31) cutLedger ranks 10 [(3,2,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved160

private theorem moved137 : Receipt (catalogue 31) cutLedger ranks 11 [(3,10,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved161

private theorem moved138 : Receipt (catalogue 31) cutLedger ranks 11 [(3,10,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved161

private theorem moved139 : Receipt (catalogue 31) cutLedger ranks 10 [(3,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved162

private theorem moved140 : Receipt (catalogue 31) cutLedger ranks 10 [(3,8,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved162

private theorem moved141 : Receipt (catalogue 31) cutLedger ranks 11 [(3,10,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved163

private theorem moved142 : Receipt (catalogue 31) cutLedger ranks 11 [(3,10,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved163

private theorem moved143 : Receipt (catalogue 31) cutLedger ranks 10 [(3,2,9)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved164

private theorem moved144 : Receipt (catalogue 31) cutLedger ranks 10 [(3,7,9)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved165

private theorem moved145 : Receipt (catalogue 31) cutLedger ranks 10 [(3,6,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved165

private theorem moved146 : Receipt (catalogue 31) cutLedger ranks 10 [(3,7,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved166

private theorem moved147 : Receipt (catalogue 31) cutLedger ranks 10 [(3,7,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved166

private theorem moved148 : Receipt (catalogue 31) cutLedger ranks 10 [(3,6,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved166

private theorem moved149 : Receipt (catalogue 31) cutLedger ranks 10 [(3,5,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved166

private theorem moved150 : Receipt (catalogue 31) cutLedger ranks 10 [(3,9,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved167

private theorem moved151 : Receipt (catalogue 31) cutLedger ranks 10 [(3,9,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved167

private theorem moved152 : Receipt (catalogue 31) cutLedger ranks 10 [(3,9,7)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved168

private theorem moved153 : Receipt (catalogue 31) cutLedger ranks 10 [(3,9,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved168

private theorem moved154 : Receipt (catalogue 31) cutLedger ranks 10 [(3,8,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved169

private theorem moved155 : Receipt (catalogue 31) cutLedger ranks 10 [(3,8,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved169

private theorem moved156 : Receipt (catalogue 31) cutLedger ranks 11 [(3,7,10)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved170

private theorem moved157 : Receipt (catalogue 31) cutLedger ranks 11 [(3,6,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved170

private theorem moved158 : Receipt (catalogue 31) cutLedger ranks 11 [(3,2,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved171

private theorem moved159 : Receipt (catalogue 31) cutLedger ranks 10 [(3,6,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved172

private theorem moved160 : Receipt (catalogue 31) cutLedger ranks 10 [(3,5,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved172

private theorem moved161 : Receipt (catalogue 31) cutLedger ranks 10 [(3,7,6)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved173

private theorem moved162 : Receipt (catalogue 31) cutLedger ranks 10 [(3,7,5)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved173

private theorem moved163 : Receipt (catalogue 31) cutLedger ranks 10 [(3,6,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved173

private theorem moved164 : Receipt (catalogue 31) cutLedger ranks 10 [(3,5,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved173

private def entry174 : SearchPosition :=
  ⟨8, 10, [], [0, 1, 2, 3, 4, 5, 6, 7], 0⟩

private def earlier174 : Notebook (catalogue 31) cutLedger ranks :=
  Notebook.split 2915 (Notebook.split 2866 (Notebook.split 2825 (Notebook.split 2821 (((((Notebook.empty (catalogue 31) cutLedger ranks).add solved133).add solved140).add moved125).add moved124)
    (((((Notebook.empty (catalogue 31) cutLedger ranks).add moved127).add moved126).add solved149).add solved152))
    (Notebook.split 2852 (((((Notebook.empty (catalogue 31) cutLedger ranks).add solved137).add solved146).add solved157).add moved136)
    (((((Notebook.empty (catalogue 31) cutLedger ranks).add moved135).add moved143).add moved158).add moved129)))
    (Notebook.split 2898 (Notebook.split 2881 (((((Notebook.empty (catalogue 31) cutLedger ranks).add solved160).add moved134).add solved164).add solved171)
    (((((Notebook.empty (catalogue 31) cutLedger ranks).add moved128).add moved133).add moved132).add moved131))
    (Notebook.split 2903 (((((Notebook.empty (catalogue 31) cutLedger ranks).add solved166).add moved149).add moved160).add moved164)
    (((((Notebook.empty (catalogue 31) cutLedger ranks).add solved173).add solved165).add solved170).add moved130))))
    (Notebook.split 2949 (Notebook.split 2932 (Notebook.split 2922 (((((Notebook.empty (catalogue 31) cutLedger ranks).add moved159).add moved148).add moved163).add moved145)
    (((((Notebook.empty (catalogue 31) cutLedger ranks).add moved157).add solved159).add solved172).add moved147))
    (Notebook.split 2938 (((((Notebook.empty (catalogue 31) cutLedger ranks).add moved146).add moved162).add moved161).add moved144)
    (((((Notebook.empty (catalogue 31) cutLedger ranks).add moved156).add solved162).add moved140).add moved139)))
    (Notebook.split 2966 (Notebook.split 2962 (((((Notebook.empty (catalogue 31) cutLedger ranks).add moved155).add moved154).add solved169).add solved158)
    (((((Notebook.empty (catalogue 31) cutLedger ranks).add solved167).add moved151).add moved150).add solved168))
    (Notebook.split 2979 (((((Notebook.empty (catalogue 31) cutLedger ranks).add moved153).add moved152).add solved154).add solved161)
    (Notebook.split 2981 (((Notebook.empty (catalogue 31) cutLedger ranks).add moved138).add moved137)
    ((((Notebook.empty (catalogue 31) cutLedger ranks).add moved142).add moved141).add solved163)))))

private theorem solved174 : Receipt (catalogue 31) cutLedger ranks entry174.count entry174.edges :=
  earlier174.check entry174 guidedBook 0 (by kernel_check_true) (by kernel_check_true)

theorem completeSearch : Receipt (catalogue 31) cutLedger ranks (catalogue 31).count [] :=
  solved174

#print axioms completeSearch
end Levine.BookPair.ResidualTransfers.Row0031
