import Levine.ResidualTransfers.OrbitData0001
import Levine.ResidualTransfers.GuideData0001
import Levine.BookPairGuidedSound

namespace Levine.BookPair.ResidualTransfers.Row0001
open PriceSearch PriceSearch.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def entry0 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,10)], [0], 1557921792⟩

private def earlier0 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved0 : Receipt (catalogue 1) cutLedger ranks entry0.count entry0.edges :=
  earlier0.check entry0 guidedBook 8 (by kernel_check_true) (by kernel_check_true)

private def entry1 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,8)], [0], 1555955712⟩

private def earlier1 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved1 : Receipt (catalogue 1) cutLedger ranks entry1.count entry1.edges :=
  earlier1.check entry1 guidedBook 9 (by kernel_check_true) (by kernel_check_true)

private def entry2 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,6)], [0], 1554972672⟩

private def earlier2 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved2 : Receipt (catalogue 1) cutLedger ranks entry2.count entry2.edges :=
  earlier2.check entry2 guidedBook 10 (by kernel_check_true) (by kernel_check_true)

private def entry3 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,5)], [0], 1553006592⟩

private def earlier3 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved3 : Receipt (catalogue 1) cutLedger ranks entry3.count entry3.edges :=
  earlier3.check entry3 guidedBook 11 (by kernel_check_true) (by kernel_check_true)

private def entry4 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,10,4)], [0], 1511718912⟩

private def earlier4 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved4 : Receipt (catalogue 1) cutLedger ranks entry4.count entry4.edges :=
  earlier4.check entry4 guidedBook 12 (by kernel_check_true) (by kernel_check_true)

private def entry5 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,2,4)], [0], 1513684992⟩

private def earlier5 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved5 : Receipt (catalogue 1) cutLedger ranks entry5.count entry5.edges :=
  earlier5.check entry5 guidedBook 13 (by kernel_check_true) (by kernel_check_true)

private def entry6 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4),(7,0,3),(6,1,4)], [0], 1541210112⟩

private def earlier6 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved6 : Receipt (catalogue 1) cutLedger ranks entry6.count entry6.edges :=
  earlier6.check entry6 guidedBook 459 (by kernel_check_true) (by kernel_check_true)

private theorem moved0 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved6

private theorem moved1 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved6

private theorem moved2 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private def entry7 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,0),(4,1,3),(5,0,4),(7,0,3),(6,1,4)], [0], 1535311872⟩

private def earlier7 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved7 : Receipt (catalogue 1) cutLedger ranks entry7.count entry7.edges :=
  earlier7.check entry7 guidedBook 1731 (by kernel_check_true) (by kernel_check_true)

private theorem moved3 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,0)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved7

private theorem moved4 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved2

private theorem moved5 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,3,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved5

private def entry8 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3)], [0, 6], 1409482752⟩

private def earlier8 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 266288104759753695564545 (Notebook.split 266066743830869180945153 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved3).add moved1).add moved0)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved3).add solved2).add moved4))
    (Notebook.split 267173548475291754042113 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved1).add moved2).add solved0)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved5).add moved5).add solved4))

private theorem solved8 : Receipt (catalogue 1) cutLedger ranks entry8.count entry8.edges :=
  earlier8.check entry8 guidedBook 6 (by kernel_check_true) (by kernel_check_true)

private def entry9 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,10),(6,1,4)], [0], 1557921792⟩

private def earlier9 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved9 : Receipt (catalogue 1) cutLedger ranks entry9.count entry9.edges :=
  earlier9.check entry9 guidedBook 30 (by kernel_check_true) (by kernel_check_true)

private def entry10 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,10)], [0, 6], 1345093632⟩

private def earlier10 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved9

private theorem solved10 : Receipt (catalogue 1) cutLedger ranks entry10.count entry10.edges :=
  earlier10.check entry10 guidedBook 29 (by kernel_check_true) (by kernel_check_true)

private def entry11 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2),(7,0,3),(6,1,4)], [0], 1541210112⟩

private def earlier11 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved11 : Receipt (catalogue 1) cutLedger ranks entry11.count entry11.edges :=
  earlier11.check entry11 guidedBook 92 (by kernel_check_true) (by kernel_check_true)

private theorem moved6 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved11

private def entry12 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,4)], [0, 6], 1334771712⟩

private def earlier12 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved6

private theorem solved12 : Receipt (catalogue 1) cutLedger ranks entry12.count entry12.edges :=
  earlier12.check entry12 guidedBook 22 (by kernel_check_true) (by kernel_check_true)

private theorem moved7 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,2),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved11

private def entry13 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,8),(6,1,4)], [0], 1555955712⟩

private def earlier13 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved13 : Receipt (catalogue 1) cutLedger ranks entry13.count entry13.edges :=
  earlier13.check entry13 guidedBook 41 (by kernel_check_true) (by kernel_check_true)

private def entry14 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,8)], [0, 6], 1342636032⟩

private def earlier14 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved13

private theorem solved14 : Receipt (catalogue 1) cutLedger ranks entry14.count entry14.edges :=
  earlier14.check entry14 guidedBook 40 (by kernel_check_true) (by kernel_check_true)

private def entry15 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,5),(6,1,4)], [0], 1554972672⟩

private def earlier15 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved15 : Receipt (catalogue 1) cutLedger ranks entry15.count entry15.edges :=
  earlier15.check entry15 guidedBook 50 (by kernel_check_true) (by kernel_check_true)

private theorem moved8 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,7),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[10]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved15

private def entry16 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,5)], [0, 6], 1341652992⟩

private def earlier16 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved15

private theorem solved16 : Receipt (catalogue 1) cutLedger ranks entry16.count entry16.edges :=
  earlier16.check entry16 guidedBook 49 (by kernel_check_true) (by kernel_check_true)

private def entry17 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,6),(6,1,4)], [0], 1553006592⟩

private def earlier17 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved17 : Receipt (catalogue 1) cutLedger ranks entry17.count entry17.edges :=
  earlier17.check entry17 guidedBook 67 (by kernel_check_true) (by kernel_check_true)

private def entry18 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,6)], [0, 6], 1339686912⟩

private def earlier18 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved17

private theorem solved18 : Receipt (catalogue 1) cutLedger ranks entry18.count entry18.edges :=
  earlier18.check entry18 guidedBook 66 (by kernel_check_true) (by kernel_check_true)

private def entry19 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,10,3),(6,1,4)], [0], 1511718912⟩

private def earlier19 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved19 : Receipt (catalogue 1) cutLedger ranks entry19.count entry19.edges :=
  earlier19.check entry19 guidedBook 76 (by kernel_check_true) (by kernel_check_true)

private def entry20 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,10,3)], [0, 6], 1308229632⟩

private def earlier20 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved19

private theorem solved20 : Receipt (catalogue 1) cutLedger ranks entry20.count entry20.edges :=
  earlier20.check entry20 guidedBook 75 (by kernel_check_true) (by kernel_check_true)

private def entry21 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,8,3)], [0, 6], 1304297472⟩

private def earlier21 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved21 : Receipt (catalogue 1) cutLedger ranks entry21.count entry21.edges :=
  earlier21.check entry21 guidedBook 80 (by kernel_check_true) (by kernel_check_true)

private def entry22 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,2,3),(6,1,4)], [0], 1513684992⟩

private def earlier22 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved22 : Receipt (catalogue 1) cutLedger ranks entry22.count entry22.edges :=
  earlier22.check entry22 guidedBook 78 (by kernel_check_true) (by kernel_check_true)

private theorem moved9 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,4,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[10]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved22

private def entry23 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,2,3)], [0, 6], 1294467072⟩

private def earlier23 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved22

private theorem solved23 : Receipt (catalogue 1) cutLedger ranks entry23.count entry23.edges :=
  earlier23.check entry23 guidedBook 77 (by kernel_check_true) (by kernel_check_true)

private def entry24 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,5,3)], [0, 6], 1301348352⟩

private def earlier24 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved24 : Receipt (catalogue 1) cutLedger ranks entry24.count entry24.edges :=
  earlier24.check entry24 guidedBook 82 (by kernel_check_true) (by kernel_check_true)

private def entry25 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,6,3)], [0, 6], 1297416192⟩

private def earlier25 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved25 : Receipt (catalogue 1) cutLedger ranks entry25.count entry25.edges :=
  earlier25.check entry25 guidedBook 86 (by kernel_check_true) (by kernel_check_true)

private def entry26 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,1,3)], [0, 6], 1301348352⟩

private def earlier26 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved26 : Receipt (catalogue 1) cutLedger ranks entry26.count entry26.edges :=
  earlier26.check entry26 guidedBook 88 (by kernel_check_true) (by kernel_check_true)

private theorem moved10 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved14

private def entry27 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,1),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)], [0], 1535311872⟩

private def earlier27 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved27 : Receipt (catalogue 1) cutLedger ranks entry27.count entry27.edges :=
  earlier27.check entry27 guidedBook 3385 (by kernel_check_true) (by kernel_check_true)

private def entry28 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,1),(2,1,2),(4,1,3),(5,0,4),(7,0,3)], [0, 6], 1316093952⟩

private def earlier28 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved27

private theorem solved28 : Receipt (catalogue 1) cutLedger ranks entry28.count entry28.edges :=
  earlier28.check entry28 guidedBook 3384 (by kernel_check_true) (by kernel_check_true)

private theorem moved11 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved28

private theorem moved12 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,9,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved21

private def entry29 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)], [0, 6, 7], 1190264832⟩

private def earlier29 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 139634185776891695873 (Notebook.split 138589350663341740801 (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved11).add solved8).add solved12).add solved16)
    (Notebook.split 138697437054398632705 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved18).add solved14)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved10).add solved10).add solved26)))
    (Notebook.split 143669411043015660289 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved23).add solved24).add solved25).add solved21)
    (Notebook.split 265992920825777323774721 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved12).add solved20)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved7).add moved8).add moved9)))

private theorem solved29 : Receipt (catalogue 1) cutLedger ranks entry29.count entry29.edges :=
  earlier29.check entry29 guidedBook 5 (by kernel_check_true) (by kernel_check_true)

private def entry30 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3),(6,1,10)], [0], 1542193152⟩

private def earlier30 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved30 : Receipt (catalogue 1) cutLedger ranks entry30.count entry30.edges :=
  earlier30.check entry30 guidedBook 138 (by kernel_check_true) (by kernel_check_true)

private def entry31 : SearchPosition :=
  ⟨1, 12, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3),(6,1,11)], [0], 1528430592⟩

private def earlier31 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved31 : Receipt (catalogue 1) cutLedger ranks entry31.count entry31.edges :=
  earlier31.check entry31 guidedBook 139 (by kernel_check_true) (by kernel_check_true)

private def entry32 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3),(6,1,8)], [0], 1526464512⟩

private def earlier32 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved32 : Receipt (catalogue 1) cutLedger ranks entry32.count entry32.edges :=
  earlier32.check entry32 guidedBook 141 (by kernel_check_true) (by kernel_check_true)

private def entry33 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3),(6,1,6)], [0], 1524498432⟩

private def earlier33 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved33 : Receipt (catalogue 1) cutLedger ranks entry33.count entry33.edges :=
  earlier33.check entry33 guidedBook 142 (by kernel_check_true) (by kernel_check_true)

private def entry34 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3),(6,1,5)], [0], 1524498432⟩

private def earlier34 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved34 : Receipt (catalogue 1) cutLedger ranks entry34.count entry34.edges :=
  earlier34.check entry34 guidedBook 143 (by kernel_check_true) (by kernel_check_true)

private theorem moved13 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved9

private theorem moved14 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3),(6,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved32

private theorem moved15 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved33

private def entry35 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,10)], [0, 6], 1295941632⟩

private def earlier35 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved35 : Receipt (catalogue 1) cutLedger ranks entry35.count entry35.edges :=
  earlier35.check entry35 guidedBook 148 (by kernel_check_true) (by kernel_check_true)

private def entry36 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,4)], [0, 6], 1295941632⟩

private def earlier36 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved36 : Receipt (catalogue 1) cutLedger ranks entry36.count entry36.edges :=
  earlier36.check entry36 guidedBook 146 (by kernel_check_true) (by kernel_check_true)

private def entry37 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,8)], [0, 6], 1298890752⟩

private def earlier37 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved37 : Receipt (catalogue 1) cutLedger ranks entry37.count entry37.edges :=
  earlier37.check entry37 guidedBook 154 (by kernel_check_true) (by kernel_check_true)

private def entry38 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,5)], [0, 6], 1297907712⟩

private def earlier38 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved38 : Receipt (catalogue 1) cutLedger ranks entry38.count entry38.edges :=
  earlier38.check entry38 guidedBook 157 (by kernel_check_true) (by kernel_check_true)

private def entry39 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,6)], [0, 6], 1295941632⟩

private def earlier39 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved39 : Receipt (catalogue 1) cutLedger ranks entry39.count entry39.edges :=
  earlier39.check entry39 guidedBook 161 (by kernel_check_true) (by kernel_check_true)

private theorem moved16 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved37

private def entry40 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10)], [0, 6, 7], 1149468672⟩

private def earlier40 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 266066743936422297211649 (Notebook.split 138661513810495935233 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved36).add solved38).add solved39)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved37).add moved16).add solved35).add moved13))
    (Notebook.split 266288104865306811831041 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved34).add solved33).add moved15)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved32).add moved14).add solved30).add solved31))

private theorem solved40 : Receipt (catalogue 1) cutLedger ranks entry40.count entry40.edges :=
  earlier40.check entry40 guidedBook 134 (by kernel_check_true) (by kernel_check_true)

private def entry41 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3),(7,0,10)], [0, 6], 1286602752⟩

private def earlier41 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved41 : Receipt (catalogue 1) cutLedger ranks entry41.count entry41.edges :=
  earlier41.check entry41 guidedBook 116 (by kernel_check_true) (by kernel_check_true)

private def entry42 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3),(7,0,8)], [0, 6], 1284636672⟩

private def earlier42 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved42 : Receipt (catalogue 1) cutLedger ranks entry42.count entry42.edges :=
  earlier42.check entry42 guidedBook 119 (by kernel_check_true) (by kernel_check_true)

private def entry43 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3),(7,0,5)], [0, 6], 1282670592⟩

private def earlier43 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved43 : Receipt (catalogue 1) cutLedger ranks entry43.count entry43.edges :=
  earlier43.check entry43 guidedBook 121 (by kernel_check_true) (by kernel_check_true)

private def entry44 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2),(7,0,3)], [0, 6], 1359347712⟩

private def earlier44 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved11

private theorem solved44 : Receipt (catalogue 1) cutLedger ranks entry44.count entry44.edges :=
  earlier44.check entry44 guidedBook 91 (by kernel_check_true) (by kernel_check_true)

private theorem moved17 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved44

private theorem moved18 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved42

private def entry45 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3),(6,1,10)], [0], 1526464512⟩

private def earlier45 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved45 : Receipt (catalogue 1) cutLedger ranks entry45.count entry45.edges :=
  earlier45.check entry45 guidedBook 206 (by kernel_check_true) (by kernel_check_true)

private def entry46 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3),(6,1,8)], [0], 1538260992⟩

private def earlier46 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved46 : Receipt (catalogue 1) cutLedger ranks entry46.count entry46.edges :=
  earlier46.check entry46 guidedBook 208 (by kernel_check_true) (by kernel_check_true)

private def entry47 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3),(6,1,6)], [0], 1522532352⟩

private def earlier47 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved47 : Receipt (catalogue 1) cutLedger ranks entry47.count entry47.edges :=
  earlier47.check entry47 guidedBook 210 (by kernel_check_true) (by kernel_check_true)

private def entry48 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3),(6,1,5)], [0], 1522532352⟩

private def earlier48 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved48 : Receipt (catalogue 1) cutLedger ranks entry48.count entry48.edges :=
  earlier48.check entry48 guidedBook 211 (by kernel_check_true) (by kernel_check_true)

private theorem moved19 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved13

private theorem moved20 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved47

private def entry49 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,10)], [0, 6], 1298890752⟩

private def earlier49 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved49 : Receipt (catalogue 1) cutLedger ranks entry49.count entry49.edges :=
  earlier49.check entry49 guidedBook 215 (by kernel_check_true) (by kernel_check_true)

private def entry50 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,4)], [0, 6], 1293484032⟩

private def earlier50 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved50 : Receipt (catalogue 1) cutLedger ranks entry50.count entry50.edges :=
  earlier50.check entry50 guidedBook 213 (by kernel_check_true) (by kernel_check_true)

private def entry51 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,9)], [0, 6], 1295450112⟩

private def earlier51 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved51 : Receipt (catalogue 1) cutLedger ranks entry51.count entry51.edges :=
  earlier51.check entry51 guidedBook 220 (by kernel_check_true) (by kernel_check_true)

private def entry52 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,8)], [0, 6], 1291517952⟩

private def earlier52 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved52 : Receipt (catalogue 1) cutLedger ranks entry52.count entry52.edges :=
  earlier52.check entry52 guidedBook 218 (by kernel_check_true) (by kernel_check_true)

private def entry53 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,5)], [0, 6], 1295450112⟩

private def earlier53 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved53 : Receipt (catalogue 1) cutLedger ranks entry53.count entry53.edges :=
  earlier53.check entry53 guidedBook 222 (by kernel_check_true) (by kernel_check_true)

private def entry54 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,6)], [0, 6], 1296433152⟩

private def earlier54 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved54 : Receipt (catalogue 1) cutLedger ranks entry54.count entry54.edges :=
  earlier54.check entry54 guidedBook 226 (by kernel_check_true) (by kernel_check_true)

private def entry55 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)], [0, 6, 7], 1147011072⟩

private def earlier55 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 265992956924943086916353 (Notebook.split 138661478626123846401 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved50).add solved53).add solved54)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved52).add solved51).add solved49))
    (Notebook.split 266214317853827601535745 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved19).add solved48).add solved47)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved20).add solved46).add solved45))

private theorem solved55 : Receipt (catalogue 1) cutLedger ranks entry55.count entry55.edges :=
  earlier55.check entry55 guidedBook 202 (by kernel_check_true) (by kernel_check_true)

private theorem moved21 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved27

private def entry56 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1)], [0, 6, 7], 1144061952⟩

private def earlier56 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved21

private theorem solved56 : Receipt (catalogue 1) cutLedger ranks entry56.count entry56.edges :=
  earlier56.check entry56 guidedBook 173 (by kernel_check_true) (by kernel_check_true)

private def entry57 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,10)], [0, 6], 1296924672⟩

private def earlier57 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved57 : Receipt (catalogue 1) cutLedger ranks entry57.count entry57.edges :=
  earlier57.check entry57 guidedBook 274 (by kernel_check_true) (by kernel_check_true)

private def entry58 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,4)], [0, 6], 1292500992⟩

private def earlier58 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved58 : Receipt (catalogue 1) cutLedger ranks entry58.count entry58.edges :=
  earlier58.check entry58 guidedBook 272 (by kernel_check_true) (by kernel_check_true)

private def entry59 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,8)], [0, 6], 1294467072⟩

private def earlier59 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved59 : Receipt (catalogue 1) cutLedger ranks entry59.count entry59.edges :=
  earlier59.check entry59 guidedBook 277 (by kernel_check_true) (by kernel_check_true)

private def entry60 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,5)], [0, 6], 1295450112⟩

private def earlier60 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved60 : Receipt (catalogue 1) cutLedger ranks entry60.count entry60.edges :=
  earlier60.check entry60 guidedBook 279 (by kernel_check_true) (by kernel_check_true)

private def entry61 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,6)], [0, 6], 1292500992⟩

private def earlier61 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved61 : Receipt (catalogue 1) cutLedger ranks entry61.count entry61.edges :=
  earlier61.check entry61 guidedBook 283 (by kernel_check_true) (by kernel_check_true)

private def entry62 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3),(6,1,10)], [0], 1524498432⟩

private def earlier62 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved62 : Receipt (catalogue 1) cutLedger ranks entry62.count entry62.edges :=
  earlier62.check entry62 guidedBook 241 (by kernel_check_true) (by kernel_check_true)

private def entry63 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3),(6,1,8)], [0], 1522532352⟩

private def earlier63 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved63 : Receipt (catalogue 1) cutLedger ranks entry63.count entry63.edges :=
  earlier63.check entry63 guidedBook 243 (by kernel_check_true) (by kernel_check_true)

private def entry64 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3),(6,1,7)], [0], 1520566272⟩

private def earlier64 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved64 : Receipt (catalogue 1) cutLedger ranks entry64.count entry64.edges :=
  earlier64.check entry64 guidedBook 245 (by kernel_check_true) (by kernel_check_true)

private def entry65 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3),(6,1,6)], [0], 1534328832⟩

private def earlier65 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved65 : Receipt (catalogue 1) cutLedger ranks entry65.count entry65.edges :=
  earlier65.check entry65 guidedBook 244 (by kernel_check_true) (by kernel_check_true)

private def entry66 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3),(6,1,5)], [0], 1518600192⟩

private def earlier66 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved66 : Receipt (catalogue 1) cutLedger ranks entry66.count entry66.edges :=
  earlier66.check entry66 guidedBook 246 (by kernel_check_true) (by kernel_check_true)

private theorem moved22 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved15

private theorem moved23 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3),(6,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved63

private def entry67 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3)], [0, 6], 1375076352⟩

private def earlier67 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 266214317818643229446913 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved22).add solved66).add solved65)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved64).add solved63).add moved23).add solved62)

private theorem solved67 : Receipt (catalogue 1) cutLedger ranks entry67.count entry67.edges :=
  earlier67.check entry67 guidedBook 238 (by kernel_check_true) (by kernel_check_true)

private theorem moved24 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved67

private theorem moved25 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved59

private def entry68 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,10)], [0, 6], 1297907712⟩

private def earlier68 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved68 : Receipt (catalogue 1) cutLedger ranks entry68.count entry68.edges :=
  earlier68.check entry68 guidedBook 250 (by kernel_check_true) (by kernel_check_true)

private def entry69 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,4)], [0, 6], 1292500992⟩

private def earlier69 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved69 : Receipt (catalogue 1) cutLedger ranks entry69.count entry69.edges :=
  earlier69.check entry69 guidedBook 248 (by kernel_check_true) (by kernel_check_true)

private def entry70 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,8)], [0, 6], 1298399232⟩

private def earlier70 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved70 : Receipt (catalogue 1) cutLedger ranks entry70.count entry70.edges :=
  earlier70.check entry70 guidedBook 253 (by kernel_check_true) (by kernel_check_true)

private theorem moved26 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved70

private def entry71 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,10)], [0], 1524498432⟩

private def earlier71 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved71 : Receipt (catalogue 1) cutLedger ranks entry71.count entry71.edges :=
  earlier71.check entry71 guidedBook 298 (by kernel_check_true) (by kernel_check_true)

private def entry72 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,8)], [0], 1522532352⟩

private def earlier72 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved72 : Receipt (catalogue 1) cutLedger ranks entry72.count entry72.edges :=
  earlier72.check entry72 guidedBook 300 (by kernel_check_true) (by kernel_check_true)

private def entry73 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,6)], [0], 1518600192⟩

private def earlier73 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved73 : Receipt (catalogue 1) cutLedger ranks entry73.count entry73.edges :=
  earlier73.check entry73 guidedBook 301 (by kernel_check_true) (by kernel_check_true)

private def entry74 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,5)], [0], 1534328832⟩

private def earlier74 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved74 : Receipt (catalogue 1) cutLedger ranks entry74.count entry74.edges :=
  earlier74.check entry74 guidedBook 302 (by kernel_check_true) (by kernel_check_true)

private theorem moved27 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved17

private theorem moved28 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved72

private theorem moved29 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved73

private def entry75 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,10)], [0, 6], 1295941632⟩

private def earlier75 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved75 : Receipt (catalogue 1) cutLedger ranks entry75.count entry75.edges :=
  earlier75.check entry75 guidedBook 306 (by kernel_check_true) (by kernel_check_true)

private def entry76 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,8)], [0, 6], 1293484032⟩

private def earlier76 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved76 : Receipt (catalogue 1) cutLedger ranks entry76.count entry76.edges :=
  earlier76.check entry76 guidedBook 309 (by kernel_check_true) (by kernel_check_true)

private theorem moved30 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved76

private def entry77 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5)], [0, 6, 7], 1143078912⟩

private def earlier77 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 266140530824756205196033 (Notebook.split 138733483443603641089 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved76).add moved30)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved75).add moved27).add solved74))
    (Notebook.split 266288104777345881608961 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved73).add moved29)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved72).add moved28).add solved71))

private theorem solved77 : Receipt (catalogue 1) cutLedger ranks entry77.count entry77.edges :=
  earlier77.check entry77 guidedBook 294 (by kernel_check_true) (by kernel_check_true)

private theorem moved31 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,10,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved19

private def entry78 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,4)], [0, 6, 7], 1086062592⟩

private def earlier78 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved78 : Receipt (catalogue 1) cutLedger ranks entry78.count entry78.edges :=
  earlier78.check entry78 guidedBook 332 (by kernel_check_true) (by kernel_check_true)

private theorem moved32 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved22

private def entry79 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,4),(7,0,3)], [0, 6], 1316093952⟩

private def earlier79 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved32

private theorem solved79 : Receipt (catalogue 1) cutLedger ranks entry79.count entry79.edges :=
  earlier79.check entry79 guidedBook 329 (by kernel_check_true) (by kernel_check_true)

private theorem moved33 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,3,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved79

private def entry80 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,6,4),(7,0,3)], [0, 6], 1305280512⟩

private def earlier80 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved80 : Receipt (catalogue 1) cutLedger ranks entry80.count entry80.edges :=
  earlier80.check entry80 guidedBook 336 (by kernel_check_true) (by kernel_check_true)

private theorem moved34 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,7,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved80

private def entry81 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,1)], [0, 6, 7], 1038876672⟩

private def earlier81 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved81 : Receipt (catalogue 1) cutLedger ranks entry81.count entry81.edges :=
  earlier81.check entry81 guidedBook 357 (by kernel_check_true) (by kernel_check_true)

private def entry82 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,10,8)], [0, 6, 7], 1033961472⟩

private def earlier82 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved82 : Receipt (catalogue 1) cutLedger ranks entry82.count entry82.edges :=
  earlier82.check entry82 guidedBook 369 (by kernel_check_true) (by kernel_check_true)

private def entry83 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,5)], [0, 6, 7], 1035927552⟩

private def earlier83 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved83 : Receipt (catalogue 1) cutLedger ranks entry83.count entry83.edges :=
  earlier83.check entry83 guidedBook 367 (by kernel_check_true) (by kernel_check_true)

private def entry84 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,3)], [0, 6, 7], 1023148032⟩

private def earlier84 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved84 : Receipt (catalogue 1) cutLedger ranks entry84.count entry84.edges :=
  earlier84.check entry84 guidedBook 379 (by kernel_check_true) (by kernel_check_true)

private def entry85 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,10)], [0, 6, 7], 1032486912⟩

private def earlier85 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved85 : Receipt (catalogue 1) cutLedger ranks entry85.count entry85.edges :=
  earlier85.check entry85 guidedBook 401 (by kernel_check_true) (by kernel_check_true)

private def entry86 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,9)], [0, 6, 7], 1030029312⟩

private def earlier86 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved86 : Receipt (catalogue 1) cutLedger ranks entry86.count entry86.edges :=
  earlier86.check entry86 guidedBook 399 (by kernel_check_true) (by kernel_check_true)

private def entry87 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,7)], [0, 6, 7], 1032978432⟩

private def earlier87 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved87 : Receipt (catalogue 1) cutLedger ranks entry87.count entry87.edges :=
  earlier87.check entry87 guidedBook 397 (by kernel_check_true) (by kernel_check_true)

private def entry88 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,6)], [0, 6, 7], 1035927552⟩

private def earlier88 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved88 : Receipt (catalogue 1) cutLedger ranks entry88.count entry88.edges :=
  earlier88.check entry88 guidedBook 395 (by kernel_check_true) (by kernel_check_true)

private def entry89 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,3,8)], [0, 6, 7], 1040842752⟩

private def earlier89 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved89 : Receipt (catalogue 1) cutLedger ranks entry89.count entry89.edges :=
  earlier89.check entry89 guidedBook 393 (by kernel_check_true) (by kernel_check_true)

private def entry90 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,8)], [0, 6, 7], 1049690112⟩

private def earlier90 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved90 : Receipt (catalogue 1) cutLedger ranks entry90.count entry90.edges :=
  earlier90.check entry90 guidedBook 387 (by kernel_check_true) (by kernel_check_true)

private def entry91 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,5,8)], [0, 6, 7], 1031995392⟩

private def earlier91 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved91 : Receipt (catalogue 1) cutLedger ranks entry91.count entry91.edges :=
  earlier91.check entry91 guidedBook 415 (by kernel_check_true) (by kernel_check_true)

private def entry92 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,7,8)], [0, 6, 7], 1031012352⟩

private def earlier92 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved92 : Receipt (catalogue 1) cutLedger ranks entry92.count entry92.edges :=
  earlier92.check entry92 guidedBook 427 (by kernel_check_true) (by kernel_check_true)

private def entry93 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,6,8)], [0, 6, 7], 1033961472⟩

private def earlier93 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved93 : Receipt (catalogue 1) cutLedger ranks entry93.count entry93.edges :=
  earlier93.check entry93 guidedBook 423 (by kernel_check_true) (by kernel_check_true)

private def entry94 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6)], [0, 6, 7], 1145044992⟩

private def earlier94 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138661443441751757569 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved67).add solved69)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved70).add moved26).add solved68)

private theorem solved94 : Receipt (catalogue 1) cutLedger ranks entry94.count entry94.edges :=
  earlier94.check entry94 guidedBook 237 (by kernel_check_true) (by kernel_check_true)

private def entry95 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7)], [0, 6, 7], 1145044992⟩

private def earlier95 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138589403439899874049 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved24).add solved58).add solved60)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved61).add solved59).add moved25).add solved57)

private theorem solved95 : Receipt (catalogue 1) cutLedger ranks entry95.count entry95.edges :=
  earlier95.check entry95 guidedBook 270 (by kernel_check_true) (by kernel_check_true)

private def entry96 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3)], [0, 6, 7], 1137180672⟩

private def earlier96 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138661390665193624321 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved17).add solved43)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved42).add moved18).add solved41)

private theorem solved96 : Receipt (catalogue 1) cutLedger ranks entry96.count entry96.edges :=
  earlier96.check entry96 guidedBook 113 (by kernel_check_true) (by kernel_check_true)

private def entry97 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2)], [0, 6, 7], 1122435072⟩

private def earlier97 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved44

private theorem solved97 : Receipt (catalogue 1) cutLedger ranks entry97.count entry97.edges :=
  earlier97.check entry97 guidedBook 90 (by kernel_check_true) (by kernel_check_true)

private theorem moved35 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved55

private theorem moved36 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved78

private theorem moved37 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved81

private theorem moved38 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,10,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved82

private theorem moved39 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved83

private theorem moved40 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved84

private theorem moved41 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved85

private theorem moved42 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved86

private theorem moved43 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved87

private theorem moved44 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved88

private theorem moved45 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,3,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved89

private theorem moved46 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved90

private theorem moved47 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,5,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved91

private theorem moved48 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,7,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved92

private theorem moved49 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,6,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved93

private def entry98 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3)], [0, 5, 6, 7], 990707712⟩

private def earlier98 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 60860333052924673 (Notebook.split 59259444122882817 (Notebook.split 58661309797372673 (Notebook.split 58608533239239425 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved56).add solved97)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved96).add solved29).add solved77))
    (Notebook.split 58696494169461505 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved94).add solved95)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved55).add moved35).add solved40)))
    (Notebook.split 60121461239059201 (Notebook.split 59540919099593473 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved90).add moved46)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved89).add moved45).add solved91))
    (Notebook.split 60666819006436097 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved47).add solved93).add moved49)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved92).add moved48).add solved81))))
    (Notebook.split 61194584587768577 (Notebook.split 60965886169191169 (Notebook.split 60895517425013505 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved84).add solved78)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved83).add solved88).add solved87))
    (Notebook.split 61141808029635329 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved86).add solved85).add moved37)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved40).add moved36).add moved39)))
    (Notebook.split 61528836122612481 (Notebook.split 61229768959857409 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved44).add moved43)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved42).add moved41).add solved82))
    (Notebook.split 138482953122145112833 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved38).add solved79).add moved33)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved80).add moved34).add moved31))))

private theorem solved98 : Receipt (catalogue 1) cutLedger ranks entry98.count entry98.edges :=
  earlier98.check entry98 guidedBook 4 (by kernel_check_true) (by kernel_check_true)

private theorem moved50 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved0

private def entry99 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,3)], [0, 6], 1345093632⟩

private def earlier99 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved50

private theorem solved99 : Receipt (catalogue 1) cutLedger ranks entry99.count entry99.edges :=
  earlier99.check entry99 guidedBook 603 (by kernel_check_true) (by kernel_check_true)

private theorem moved51 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,10),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved30

private def entry100 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,10)], [0, 6], 1326415872⟩

private def earlier100 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved51

private theorem solved100 : Receipt (catalogue 1) cutLedger ranks entry100.count entry100.edges :=
  earlier100.check entry100 guidedBook 617 (by kernel_check_true) (by kernel_check_true)

private def entry101 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,4)], [0, 6], 1288568832⟩

private def earlier101 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved101 : Receipt (catalogue 1) cutLedger ranks entry101.count entry101.edges :=
  earlier101.check entry101 guidedBook 615 (by kernel_check_true) (by kernel_check_true)

private theorem moved52 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,8),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved45

private def entry102 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,8)], [0, 6], 1301348352⟩

private def earlier102 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved52

private theorem solved102 : Receipt (catalogue 1) cutLedger ranks entry102.count entry102.edges :=
  earlier102.check entry102 guidedBook 623 (by kernel_check_true) (by kernel_check_true)

private theorem moved53 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,7),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved62

private def entry103 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,7)], [0, 6], 1299382272⟩

private def earlier103 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved53

private theorem solved103 : Receipt (catalogue 1) cutLedger ranks entry103.count entry103.edges :=
  earlier103.check entry103 guidedBook 625 (by kernel_check_true) (by kernel_check_true)

private theorem moved54 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,5),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved62

private theorem moved55 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,6),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved71

private def entry104 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,6)], [0, 6], 1299382272⟩

private def earlier104 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved55

private theorem solved104 : Receipt (catalogue 1) cutLedger ranks entry104.count entry104.edges :=
  earlier104.check entry104 guidedBook 626 (by kernel_check_true) (by kernel_check_true)

private theorem moved56 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved102

private def entry105 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,1),(2,1,10),(4,1,3),(5,0,4),(7,0,3)], [0, 6], 1275297792⟩

private def earlier105 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved105 : Receipt (catalogue 1) cutLedger ranks entry105.count entry105.edges :=
  earlier105.check entry105 guidedBook 3461 (by kernel_check_true) (by kernel_check_true)

private theorem moved57 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved105

private def entry106 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,10),(7,0,3)], [0, 6], 1295941632⟩

private def earlier106 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved106 : Receipt (catalogue 1) cutLedger ranks entry106.count entry106.edges :=
  earlier106.check entry106 guidedBook 635 (by kernel_check_true) (by kernel_check_true)

private def entry107 : SearchPosition :=
  ⟨2, 12, [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,11),(7,0,3)], [0, 6], 1301102592⟩

private def earlier107 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved107 : Receipt (catalogue 1) cutLedger ranks entry107.count entry107.edges :=
  earlier107.check entry107 guidedBook 639 (by kernel_check_true) (by kernel_check_true)

private def entry108 : SearchPosition :=
  ⟨2, 12, [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,11),(7,0,10)], [0, 6], 1271365632⟩

private def earlier108 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved108 : Receipt (catalogue 1) cutLedger ranks entry108.count entry108.edges :=
  earlier108.check entry108 guidedBook 642 (by kernel_check_true) (by kernel_check_true)

private def entry109 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,3),(7,0,3)], [0, 6], 1286602752⟩

private def earlier109 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved109 : Receipt (catalogue 1) cutLedger ranks entry109.count entry109.edges :=
  earlier109.check entry109 guidedBook 631 (by kernel_check_true) (by kernel_check_true)

private def entry110 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,8),(7,0,3)], [0, 6], 1298890752⟩

private def earlier110 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved110 : Receipt (catalogue 1) cutLedger ranks entry110.count entry110.edges :=
  earlier110.check entry110 guidedBook 649 (by kernel_check_true) (by kernel_check_true)

private def entry111 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,8)], [0, 6, 7], 1089503232⟩

private def earlier111 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved110

private theorem solved111 : Receipt (catalogue 1) cutLedger ranks entry111.count entry111.edges :=
  earlier111.check entry111 guidedBook 648 (by kernel_check_true) (by kernel_check_true)

private def entry112 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,7),(7,0,3)], [0, 6], 1296924672⟩

private def earlier112 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved112 : Receipt (catalogue 1) cutLedger ranks entry112.count entry112.edges :=
  earlier112.check entry112 guidedBook 658 (by kernel_check_true) (by kernel_check_true)

private def entry113 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,6),(7,0,3)], [0, 6], 1297907712⟩

private def earlier113 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved113 : Receipt (catalogue 1) cutLedger ranks entry113.count entry113.edges :=
  earlier113.check entry113 guidedBook 654 (by kernel_check_true) (by kernel_check_true)

private def entry114 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,5),(7,0,3)], [0, 6], 1295941632⟩

private def earlier114 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved114 : Receipt (catalogue 1) cutLedger ranks entry114.count entry114.edges :=
  earlier114.check entry114 guidedBook 662 (by kernel_check_true) (by kernel_check_true)

private theorem moved58 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved111

private def entry115 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,10)], [0, 5, 6, 7], 933199872⟩

private def earlier115 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481387477716701953 (Notebook.split 138481264332414391041 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved111).add moved58).add moved57).add solved109)
    (Notebook.split 138481299516786479873 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved99).add solved114)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved113).add solved112).add solved106)))
    (Notebook.split 138661408317509210881 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved107).add solved101).add solved104).add solved103)
    (Notebook.split 138733465911547138817 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved102).add moved56)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved100).add solved108).add moved54)))

private theorem solved115 : Receipt (catalogue 1) cutLedger ranks entry115.count entry115.edges :=
  earlier115.check entry115 guidedBook 601 (by kernel_check_true) (by kernel_check_true)

private theorem moved59 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[10]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved6

private def entry116 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4),(7,0,3)], [0, 6], 1334771712⟩

private def earlier116 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved59

private theorem solved116 : Receipt (catalogue 1) cutLedger ranks entry116.count entry116.edges :=
  earlier116.check entry116 guidedBook 532 (by kernel_check_true) (by kernel_check_true)

private def entry117 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4),(7,0,10)], [0, 6], 1288568832⟩

private def earlier117 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved117 : Receipt (catalogue 1) cutLedger ranks entry117.count entry117.edges :=
  earlier117.check entry117 guidedBook 543 (by kernel_check_true) (by kernel_check_true)

private def entry118 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4),(7,0,4)], [0, 6], 1296433152⟩

private def earlier118 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved118 : Receipt (catalogue 1) cutLedger ranks entry118.count entry118.edges :=
  earlier118.check entry118 guidedBook 541 (by kernel_check_true) (by kernel_check_true)

private def entry119 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4),(7,0,8)], [0, 6], 1286602752⟩

private def earlier119 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved119 : Receipt (catalogue 1) cutLedger ranks entry119.count entry119.edges :=
  earlier119.check entry119 guidedBook 545 (by kernel_check_true) (by kernel_check_true)

private def entry120 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4),(7,0,7)], [0, 6], 1284636672⟩

private def earlier120 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved120 : Receipt (catalogue 1) cutLedger ranks entry120.count entry120.edges :=
  earlier120.check entry120 guidedBook 549 (by kernel_check_true) (by kernel_check_true)

private def entry121 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4),(7,0,5)], [0, 6], 1284636672⟩

private def earlier121 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved121 : Receipt (catalogue 1) cutLedger ranks entry121.count entry121.edges :=
  earlier121.check entry121 guidedBook 547 (by kernel_check_true) (by kernel_check_true)

private def entry122 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4),(7,0,6)], [0, 6], 1282670592⟩

private def earlier122 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved122 : Receipt (catalogue 1) cutLedger ranks entry122.count entry122.edges :=
  earlier122.check entry122 guidedBook 551 (by kernel_check_true) (by kernel_check_true)

private theorem moved60 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved119

private def entry123 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,1),(2,1,4),(4,1,3),(5,0,4),(7,0,3)], [0, 6], 1251213312⟩

private def earlier123 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved123 : Receipt (catalogue 1) cutLedger ranks entry123.count entry123.edges :=
  earlier123.check entry123 guidedBook 3456 (by kernel_check_true) (by kernel_check_true)

private theorem moved61 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved123

private def entry124 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,10),(7,0,3)], [0, 6], 1295941632⟩

private def earlier124 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved124 : Receipt (catalogue 1) cutLedger ranks entry124.count entry124.edges :=
  earlier124.check entry124 guidedBook 558 (by kernel_check_true) (by kernel_check_true)

private def entry125 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,8),(7,0,3)], [0, 6], 1293484032⟩

private def earlier125 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved125 : Receipt (catalogue 1) cutLedger ranks entry125.count entry125.edges :=
  earlier125.check entry125 guidedBook 565 (by kernel_check_true) (by kernel_check_true)

private def entry126 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,8)], [0, 6, 7], 1080164352⟩

private def earlier126 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved125

private theorem solved126 : Receipt (catalogue 1) cutLedger ranks entry126.count entry126.edges :=
  earlier126.check entry126 guidedBook 564 (by kernel_check_true) (by kernel_check_true)

private def entry127 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,7),(7,0,3)], [0, 6], 1292500992⟩

private def earlier127 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved127 : Receipt (catalogue 1) cutLedger ranks entry127.count entry127.edges :=
  earlier127.check entry127 guidedBook 571 (by kernel_check_true) (by kernel_check_true)

private def entry128 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,6),(7,0,3)], [0, 6], 1292500992⟩

private def earlier128 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved128 : Receipt (catalogue 1) cutLedger ranks entry128.count entry128.edges :=
  earlier128.check entry128 guidedBook 568 (by kernel_check_true) (by kernel_check_true)

private theorem moved62 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved126

private def entry129 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,4)], [0, 5, 6, 7], 923860992⟩

private def earlier129 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138517293077893747457 (Notebook.split 138481264280874783489 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved126).add moved62).add moved61)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved116).add solved128).add solved127).add solved124))
    (Notebook.split 138625379468950639361 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved118).add solved121).add solved122)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved120).add solved119).add moved60).add solved117))

private theorem solved129 : Receipt (catalogue 1) cutLedger ranks entry129.count entry129.edges :=
  earlier129.check entry129 guidedBook 530 (by kernel_check_true) (by kernel_check_true)

private def entry130 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4),(7,0,4)], [0, 6], 1288568832⟩

private def earlier130 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved130 : Receipt (catalogue 1) cutLedger ranks entry130.count entry130.edges :=
  earlier130.check entry130 guidedBook 463 (by kernel_check_true) (by kernel_check_true)

private def entry131 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4),(7,0,8)], [0, 6], 1296433152⟩

private def earlier131 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved131 : Receipt (catalogue 1) cutLedger ranks entry131.count entry131.edges :=
  earlier131.check entry131 guidedBook 467 (by kernel_check_true) (by kernel_check_true)

private theorem moved63 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved131

private def entry132 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,1),(2,1,3),(4,1,3),(5,0,4),(7,0,3)], [0, 6], 1267924992⟩

private def earlier132 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved132 : Receipt (catalogue 1) cutLedger ranks entry132.count entry132.edges :=
  earlier132.check entry132 guidedBook 9161 (by kernel_check_true) (by kernel_check_true)

private theorem moved64 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved132

private def entry133 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,8)], [0, 6, 7], 1083113472⟩

private def earlier133 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved133 : Receipt (catalogue 1) cutLedger ranks entry133.count entry133.edges :=
  earlier133.check entry133 guidedBook 495 (by kernel_check_true) (by kernel_check_true)

private theorem moved65 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved133

private def entry134 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,2)], [0, 5, 6, 7], 926810112⟩

private def earlier134 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138517293060713878273 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved133).add moved65).add moved64)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved130).add solved131).add moved63).add solved6)

private theorem solved134 : Receipt (catalogue 1) cutLedger ranks entry134.count entry134.edges :=
  earlier134.check entry134 guidedBook 456 (by kernel_check_true) (by kernel_check_true)

private theorem moved66 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private def entry135 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,3)], [0, 6], 1342636032⟩

private def earlier135 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved66

private theorem solved135 : Receipt (catalogue 1) cutLedger ranks entry135.count entry135.edges :=
  earlier135.check entry135 guidedBook 748 (by kernel_check_true) (by kernel_check_true)

private theorem moved67 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,10),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved32

private def entry136 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,10)], [0, 6], 1301348352⟩

private def earlier136 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved67

private theorem solved136 : Receipt (catalogue 1) cutLedger ranks entry136.count entry136.edges :=
  earlier136.check entry136 guidedBook 760 (by kernel_check_true) (by kernel_check_true)

private def entry137 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,4)], [0, 6], 1286602752⟩

private def earlier137 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved137 : Receipt (catalogue 1) cutLedger ranks entry137.count entry137.edges :=
  earlier137.check entry137 guidedBook 758 (by kernel_check_true) (by kernel_check_true)

private def entry138 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,9)], [0, 6], 1294467072⟩

private def earlier138 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved138 : Receipt (catalogue 1) cutLedger ranks entry138.count entry138.edges :=
  earlier138.check entry138 guidedBook 762 (by kernel_check_true) (by kernel_check_true)

private theorem moved68 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,8),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved46

private def entry139 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,8)], [0, 6], 1321992192⟩

private def earlier139 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved68

private theorem solved139 : Receipt (catalogue 1) cutLedger ranks entry139.count entry139.edges :=
  earlier139.check entry139 guidedBook 761 (by kernel_check_true) (by kernel_check_true)

private theorem moved69 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,7),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved63

private def entry140 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,7)], [0, 6], 1297416192⟩

private def earlier140 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved69

private theorem solved140 : Receipt (catalogue 1) cutLedger ranks entry140.count entry140.edges :=
  earlier140.check entry140 guidedBook 765 (by kernel_check_true) (by kernel_check_true)

private theorem moved70 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,5),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved63

private theorem moved71 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,6),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved72

private def entry141 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,6)], [0, 6], 1297416192⟩

private def earlier141 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved71

private theorem solved141 : Receipt (catalogue 1) cutLedger ranks entry141.count entry141.edges :=
  earlier141.check entry141 guidedBook 766 (by kernel_check_true) (by kernel_check_true)

private def entry142 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,1),(2,1,8),(4,1,3),(5,0,4),(7,0,3)], [0, 6], 1272840192⟩

private def earlier142 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved142 : Receipt (catalogue 1) cutLedger ranks entry142.count entry142.edges :=
  earlier142.check entry142 guidedBook 3486 (by kernel_check_true) (by kernel_check_true)

private theorem moved72 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved142

private def entry143 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,10),(7,0,3)], [0, 6], 1298890752⟩

private def earlier143 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved143 : Receipt (catalogue 1) cutLedger ranks entry143.count entry143.edges :=
  earlier143.check entry143 guidedBook 774 (by kernel_check_true) (by kernel_check_true)

private def entry144 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,3),(7,0,3)], [0, 6], 1284636672⟩

private def earlier144 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved144 : Receipt (catalogue 1) cutLedger ranks entry144.count entry144.edges :=
  earlier144.check entry144 guidedBook 770 (by kernel_check_true) (by kernel_check_true)

private def entry145 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,9),(7,0,3)], [0, 6], 1295450112⟩

private def earlier145 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved145 : Receipt (catalogue 1) cutLedger ranks entry145.count entry145.edges :=
  earlier145.check entry145 guidedBook 787 (by kernel_check_true) (by kernel_check_true)

private def entry146 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,8),(7,0,3)], [0, 6], 1291517952⟩

private def earlier146 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved146 : Receipt (catalogue 1) cutLedger ranks entry146.count entry146.edges :=
  earlier146.check entry146 guidedBook 783 (by kernel_check_true) (by kernel_check_true)

private def entry147 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,7),(7,0,3)], [0, 6], 1294467072⟩

private def earlier147 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved147 : Receipt (catalogue 1) cutLedger ranks entry147.count entry147.edges :=
  earlier147.check entry147 guidedBook 795 (by kernel_check_true) (by kernel_check_true)

private def entry148 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,6),(7,0,3)], [0, 6], 1298399232⟩

private def earlier148 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved148 : Receipt (catalogue 1) cutLedger ranks entry148.count entry148.edges :=
  earlier148.check entry148 guidedBook 791 (by kernel_check_true) (by kernel_check_true)

private def entry149 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,5),(7,0,3)], [0, 6], 1293484032⟩

private def earlier149 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved149 : Receipt (catalogue 1) cutLedger ranks entry149.count entry149.edges :=
  earlier149.check entry149 guidedBook 799 (by kernel_check_true) (by kernel_check_true)

private def entry150 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,8)], [0, 5, 6, 7], 930742272⟩

private def earlier150 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481369868350788353 (Notebook.split 138481299499606610689 (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved72).add solved144).add solved135).add solved149)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved148).add solved147).add solved146).add solved145))
    (Notebook.split 138661408300329341697 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved143).add solved137).add solved141).add solved140)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved139).add solved138).add solved136).add moved70))

private theorem solved150 : Receipt (catalogue 1) cutLedger ranks entry150.count entry150.edges :=
  earlier150.check entry150 guidedBook 746 (by kernel_check_true) (by kernel_check_true)

private def entry151 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4),(7,0,10)], [0, 6], 1275297792⟩

private def earlier151 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved151 : Receipt (catalogue 1) cutLedger ranks entry151.count entry151.edges :=
  earlier151.check entry151 guidedBook 703 (by kernel_check_true) (by kernel_check_true)

private def entry152 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4),(7,0,4)], [0, 6], 1263009792⟩

private def earlier152 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved152 : Receipt (catalogue 1) cutLedger ranks entry152.count entry152.edges :=
  earlier152.check entry152 guidedBook 701 (by kernel_check_true) (by kernel_check_true)

private def entry153 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4),(7,0,8)], [0, 6], 1272840192⟩

private def earlier153 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved153 : Receipt (catalogue 1) cutLedger ranks entry153.count entry153.edges :=
  earlier153.check entry153 guidedBook 705 (by kernel_check_true) (by kernel_check_true)

private def entry154 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4),(7,0,5)], [0, 6], 1270874112⟩

private def earlier154 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved154 : Receipt (catalogue 1) cutLedger ranks entry154.count entry154.edges :=
  earlier154.check entry154 guidedBook 707 (by kernel_check_true) (by kernel_check_true)

private def entry155 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4),(7,0,6)], [0, 6], 1268908032⟩

private def earlier155 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved155 : Receipt (catalogue 1) cutLedger ranks entry155.count entry155.edges :=
  earlier155.check entry155 guidedBook 711 (by kernel_check_true) (by kernel_check_true)

private def entry156 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,0),(4,1,3),(5,0,4),(7,0,3)], [0, 6], 1316093952⟩

private def earlier156 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved7

private theorem solved156 : Receipt (catalogue 1) cutLedger ranks entry156.count entry156.edges :=
  earlier156.check entry156 guidedBook 1730 (by kernel_check_true) (by kernel_check_true)

private theorem moved73 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved156

private theorem moved74 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved153

private def entry157 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,8)], [0, 6, 7], 1084096512⟩

private def earlier157 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved157 : Receipt (catalogue 1) cutLedger ranks entry157.count entry157.edges :=
  earlier157.check entry157 guidedBook 720 (by kernel_check_true) (by kernel_check_true)

private theorem moved75 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved157

private def entry158 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,0)], [0, 5, 6, 7], 924844032⟩

private def earlier158 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138553321840552973057 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved157).add moved75).add moved73).add solved152)
    (Notebook.split 138661408231609864961 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved154).add solved155)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved153).add moved74).add solved151))

private theorem solved158 : Receipt (catalogue 1) cutLedger ranks entry158.count entry158.edges :=
  earlier158.check entry158 guidedBook 697 (by kernel_check_true) (by kernel_check_true)

private theorem moved76 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved2

private theorem moved77 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,10),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved33

private def entry159 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,4)], [0, 6], 1284636672⟩

private def earlier159 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved159 : Receipt (catalogue 1) cutLedger ranks entry159.count entry159.edges :=
  earlier159.check entry159 guidedBook 908 (by kernel_check_true) (by kernel_check_true)

private theorem moved78 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,8),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved47

private def entry160 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,8)], [0, 6], 1297416192⟩

private def earlier160 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved78

private theorem solved160 : Receipt (catalogue 1) cutLedger ranks entry160.count entry160.edges :=
  earlier160.check entry160 guidedBook 911 (by kernel_check_true) (by kernel_check_true)

private theorem moved79 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,7),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved65

private def entry161 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,7)], [0, 6], 1318060032⟩

private def earlier161 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved79

private theorem solved161 : Receipt (catalogue 1) cutLedger ranks entry161.count entry161.edges :=
  earlier161.check entry161 guidedBook 913 (by kernel_check_true) (by kernel_check_true)

private theorem moved80 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,5),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved64

private def entry162 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,5)], [0, 6], 1297416192⟩

private def earlier162 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved80

private theorem solved162 : Receipt (catalogue 1) cutLedger ranks entry162.count entry162.edges :=
  earlier162.check entry162 guidedBook 912 (by kernel_check_true) (by kernel_check_true)

private theorem moved81 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,6),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved73

private def entry163 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,6)], [0, 6], 1296433152⟩

private def earlier163 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved81

private theorem solved163 : Receipt (catalogue 1) cutLedger ranks entry163.count entry163.edges :=
  earlier163.check entry163 guidedBook 914 (by kernel_check_true) (by kernel_check_true)

private theorem moved82 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved160

private def entry164 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,1),(2,1,6),(4,1,3),(5,0,4),(7,0,3)], [0, 6], 1270874112⟩

private def earlier164 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved164 : Receipt (catalogue 1) cutLedger ranks entry164.count entry164.edges :=
  earlier164.check entry164 guidedBook 9163 (by kernel_check_true) (by kernel_check_true)

private theorem moved83 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved164

private def entry165 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,8)], [0, 6, 7], 1084096512⟩

private def earlier165 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved165 : Receipt (catalogue 1) cutLedger ranks entry165.count entry165.edges :=
  earlier165.check entry165 guidedBook 928 (by kernel_check_true) (by kernel_check_true)

private theorem moved84 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved165

private def entry166 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,7)], [0, 5, 6, 7], 927793152⟩

private def earlier166 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138589350697701479169 (Notebook.split 138409206712606659329 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved165).add moved84)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved83).add solved159).add solved162))
    (Notebook.split 138697437088758371073 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved163).add solved161).add solved160)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved82).add moved76).add moved77))

private theorem solved166 : Receipt (catalogue 1) cutLedger ranks entry166.count entry166.edges :=
  earlier166.check entry166 guidedBook 896 (by kernel_check_true) (by kernel_check_true)

private theorem moved85 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved2

private def entry167 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,3)], [0, 6], 1341652992⟩

private def earlier167 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved85

private theorem solved167 : Receipt (catalogue 1) cutLedger ranks entry167.count entry167.edges :=
  earlier167.check entry167 guidedBook 828 (by kernel_check_true) (by kernel_check_true)

private theorem moved86 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,10),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved33

private def entry168 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,10)], [0, 6], 1299382272⟩

private def earlier168 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved86

private theorem solved168 : Receipt (catalogue 1) cutLedger ranks entry168.count entry168.edges :=
  earlier168.check entry168 guidedBook 840 (by kernel_check_true) (by kernel_check_true)

private def entry169 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,4)], [0, 6], 1284636672⟩

private def earlier169 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved169 : Receipt (catalogue 1) cutLedger ranks entry169.count entry169.edges :=
  earlier169.check entry169 guidedBook 838 (by kernel_check_true) (by kernel_check_true)

private theorem moved87 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,8),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved47

private def entry170 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,8)], [0, 6], 1300365312⟩

private def earlier170 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved87

private theorem solved170 : Receipt (catalogue 1) cutLedger ranks entry170.count entry170.edges :=
  earlier170.check entry170 guidedBook 841 (by kernel_check_true) (by kernel_check_true)

private theorem moved88 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,7),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved64

private theorem moved89 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,5),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved65

private theorem moved90 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,6),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved73

private theorem moved91 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved170

private def entry171 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,1),(2,1,5),(4,1,3),(5,0,4),(7,0,3)], [0, 6], 1270874112⟩

private def earlier171 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved171 : Receipt (catalogue 1) cutLedger ranks entry171.count entry171.edges :=
  earlier171.check entry171 guidedBook 3502 (by kernel_check_true) (by kernel_check_true)

private theorem moved92 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved171

private def entry172 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,10),(7,0,3)], [0, 6], 1297907712⟩

private def earlier172 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved172 : Receipt (catalogue 1) cutLedger ranks entry172.count entry172.edges :=
  earlier172.check entry172 guidedBook 852 (by kernel_check_true) (by kernel_check_true)

private def entry173 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,3),(7,0,3)], [0, 6], 1282670592⟩

private def earlier173 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved173 : Receipt (catalogue 1) cutLedger ranks entry173.count entry173.edges :=
  earlier173.check entry173 guidedBook 848 (by kernel_check_true) (by kernel_check_true)

private def entry174 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,8),(7,0,3)], [0, 6], 1295450112⟩

private def earlier174 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved174 : Receipt (catalogue 1) cutLedger ranks entry174.count entry174.edges :=
  earlier174.check entry174 guidedBook 859 (by kernel_check_true) (by kernel_check_true)

private def entry175 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,8)], [0, 6, 7], 1085079552⟩

private def earlier175 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved174

private theorem solved175 : Receipt (catalogue 1) cutLedger ranks entry175.count entry175.edges :=
  earlier175.check entry175 guidedBook 858 (by kernel_check_true) (by kernel_check_true)

private def entry176 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,7),(7,0,3)], [0, 6], 1295450112⟩

private def earlier176 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved176 : Receipt (catalogue 1) cutLedger ranks entry176.count entry176.edges :=
  earlier176.check entry176 guidedBook 867 (by kernel_check_true) (by kernel_check_true)

private theorem moved93 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved175

private def entry177 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,5)], [0, 5, 6, 7], 927793152⟩

private def earlier177 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138517293086483682049 (Notebook.split 138481246697278673665 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved175).add moved93).add moved92)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved173).add solved167).add solved176).add solved172))
    (Notebook.split 138733465868597465857 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved169).add solved170).add moved91)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved168).add moved89).add moved90).add moved88))

private theorem solved177 : Receipt (catalogue 1) cutLedger ranks entry177.count entry177.edges :=
  earlier177.check entry177 guidedBook 826 (by kernel_check_true) (by kernel_check_true)

private theorem moved94 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved3

private def entry178 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,3)], [0, 6], 1339686912⟩

private def earlier178 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved94

private theorem solved178 : Receipt (catalogue 1) cutLedger ranks entry178.count entry178.edges :=
  earlier178.check entry178 guidedBook 966 (by kernel_check_true) (by kernel_check_true)

private theorem moved95 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,10),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved34

private def entry179 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,10)], [0, 6], 1299382272⟩

private def earlier179 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved95

private theorem solved179 : Receipt (catalogue 1) cutLedger ranks entry179.count entry179.edges :=
  earlier179.check entry179 guidedBook 978 (by kernel_check_true) (by kernel_check_true)

private def entry180 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,4)], [0, 6], 1282670592⟩

private def earlier180 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved180 : Receipt (catalogue 1) cutLedger ranks entry180.count entry180.edges :=
  earlier180.check entry180 guidedBook 976 (by kernel_check_true) (by kernel_check_true)

private theorem moved96 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,8),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved48

private def entry181 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,8)], [0, 6], 1297416192⟩

private def earlier181 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved96

private theorem solved181 : Receipt (catalogue 1) cutLedger ranks entry181.count entry181.edges :=
  earlier181.check entry181 guidedBook 979 (by kernel_check_true) (by kernel_check_true)

private theorem moved97 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,7),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved66

private def entry182 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,7)], [0, 6], 1296433152⟩

private def earlier182 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved97

private theorem solved182 : Receipt (catalogue 1) cutLedger ranks entry182.count entry182.edges :=
  earlier182.check entry182 guidedBook 981 (by kernel_check_true) (by kernel_check_true)

private theorem moved98 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,5),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved66

private theorem moved99 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,6),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved74

private def entry183 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,6)], [0, 6], 1318060032⟩

private def earlier183 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved99

private theorem solved183 : Receipt (catalogue 1) cutLedger ranks entry183.count entry183.edges :=
  earlier183.check entry183 guidedBook 982 (by kernel_check_true) (by kernel_check_true)

private theorem moved100 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved181

private def entry184 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,1),(2,1,7),(4,1,3),(5,0,4),(7,0,3)], [0, 6], 1268908032⟩

private def earlier184 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved184 : Receipt (catalogue 1) cutLedger ranks entry184.count entry184.edges :=
  earlier184.check entry184 guidedBook 3515 (by kernel_check_true) (by kernel_check_true)

private theorem moved101 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved184

private def entry185 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,10),(7,0,3)], [0, 6], 1295941632⟩

private def earlier185 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved185 : Receipt (catalogue 1) cutLedger ranks entry185.count entry185.edges :=
  earlier185.check entry185 guidedBook 990 (by kernel_check_true) (by kernel_check_true)

private def entry186 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,8),(7,0,3)], [0, 6], 1296433152⟩

private def earlier186 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved186 : Receipt (catalogue 1) cutLedger ranks entry186.count entry186.edges :=
  earlier186.check entry186 guidedBook 997 (by kernel_check_true) (by kernel_check_true)

private def entry187 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,8)], [0, 6, 7], 1083113472⟩

private def earlier187 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved186

private theorem solved187 : Receipt (catalogue 1) cutLedger ranks entry187.count entry187.edges :=
  earlier187.check entry187 guidedBook 996 (by kernel_check_true) (by kernel_check_true)

private def entry188 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,7),(7,0,3)], [0, 6], 1292500992⟩

private def earlier188 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved188 : Receipt (catalogue 1) cutLedger ranks entry188.count entry188.edges :=
  earlier188.check entry188 guidedBook 1004 (by kernel_check_true) (by kernel_check_true)

private theorem moved102 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved187

private def entry189 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,6)], [0, 5, 6, 7], 925827072⟩

private def earlier189 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138517293095073616641 (Notebook.split 138481264298054652673 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved187).add moved102).add moved101)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved178).add solved188).add solved185))
    (Notebook.split 138661408283149472513 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved180).add solved183).add solved182)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved181).add moved100).add solved179).add moved98))

private theorem solved189 : Receipt (catalogue 1) cutLedger ranks entry189.count entry189.edges :=
  earlier189.check entry189 guidedBook 964 (by kernel_check_true) (by kernel_check_true)

private theorem moved103 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,10,3),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved4

private def entry190 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,2),(4,10,3),(5,0,4),(7,0,3)], [0, 6], 1308229632⟩

private def earlier190 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved103

private theorem solved190 : Receipt (catalogue 1) cutLedger ranks entry190.count entry190.edges :=
  earlier190.check entry190 guidedBook 1035 (by kernel_check_true) (by kernel_check_true)

private def entry191 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(1,0,2),(2,1,2),(4,10,3),(5,0,8)], [0, 6, 7], 1039368192⟩

private def earlier191 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved191 : Receipt (catalogue 1) cutLedger ranks entry191.count entry191.edges :=
  earlier191.check entry191 guidedBook 1046 (by kernel_check_true) (by kernel_check_true)

private theorem moved104 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,10,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved191

private def entry192 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,8,3),(5,0,4),(7,0,3)], [0, 6], 1304297472⟩

private def earlier192 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved192 : Receipt (catalogue 1) cutLedger ranks entry192.count entry192.edges :=
  earlier192.check entry192 guidedBook 1104 (by kernel_check_true) (by kernel_check_true)

private def entry193 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,8,3)], [0, 5, 6, 7], 877658112⟩

private def earlier193 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved192

private theorem solved193 : Receipt (catalogue 1) cutLedger ranks entry193.count entry193.edges :=
  earlier193.check entry193 guidedBook 1102 (by kernel_check_true) (by kernel_check_true)

private theorem moved105 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,4,3),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved5

private def entry194 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,4,3),(5,0,8)], [0, 6, 7], 1040842752⟩

private def earlier194 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved194 : Receipt (catalogue 1) cutLedger ranks entry194.count entry194.edges :=
  earlier194.check entry194 guidedBook 1088 (by kernel_check_true) (by kernel_check_true)

private theorem moved106 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,4,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved194

private theorem moved107 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,2,3),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved5

private def entry195 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,2,3),(5,0,4),(7,0,3)], [0, 6], 1294467072⟩

private def earlier195 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved107

private theorem solved195 : Receipt (catalogue 1) cutLedger ranks entry195.count entry195.edges :=
  earlier195.check entry195 guidedBook 1062 (by kernel_check_true) (by kernel_check_true)

private def entry196 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,2,3),(5,0,8)], [0, 6, 7], 1030029312⟩

private def earlier196 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved196 : Receipt (catalogue 1) cutLedger ranks entry196.count entry196.edges :=
  earlier196.check entry196 guidedBook 1068 (by kernel_check_true) (by kernel_check_true)

private theorem moved108 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,2,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved196

private def entry197 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,7,3),(5,0,8)], [0, 6, 7], 1031012352⟩

private def earlier197 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved197 : Receipt (catalogue 1) cutLedger ranks entry197.count entry197.edges :=
  earlier197.check entry197 guidedBook 1157 (by kernel_check_true) (by kernel_check_true)

private theorem moved109 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,7,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved197

private def entry198 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,5,3),(5,0,4),(7,0,3)], [0, 6], 1301348352⟩

private def earlier198 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved198 : Receipt (catalogue 1) cutLedger ranks entry198.count entry198.edges :=
  earlier198.check entry198 guidedBook 1127 (by kernel_check_true) (by kernel_check_true)

private def entry199 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,5,3),(5,0,8)], [0, 6, 7], 1036910592⟩

private def earlier199 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved199 : Receipt (catalogue 1) cutLedger ranks entry199.count entry199.edges :=
  earlier199.check entry199 guidedBook 1136 (by kernel_check_true) (by kernel_check_true)

private theorem moved110 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,5,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved199

private def entry200 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,6,3),(5,0,4),(7,0,3)], [0, 6], 1297416192⟩

private def earlier200 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved200 : Receipt (catalogue 1) cutLedger ranks entry200.count entry200.edges :=
  earlier200.check entry200 guidedBook 1168 (by kernel_check_true) (by kernel_check_true)

private def entry201 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,6,3),(5,0,8)], [0, 6, 7], 1031995392⟩

private def earlier201 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved201 : Receipt (catalogue 1) cutLedger ranks entry201.count entry201.edges :=
  earlier201.check entry201 guidedBook 1177 (by kernel_check_true) (by kernel_check_true)

private theorem moved111 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,6,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved201

private def entry202 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,0,2),(4,1,3),(5,0,4),(7,0,3)], [0, 6], 1301348352⟩

private def earlier202 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved202 : Receipt (catalogue 1) cutLedger ranks entry202.count entry202.edges :=
  earlier202.check entry202 guidedBook 2530 (by kernel_check_true) (by kernel_check_true)

private theorem moved112 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,0,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved202

private def entry203 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,8,6)], [0, 5, 6, 7], 818675712⟩

private def earlier203 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved203 : Receipt (catalogue 1) cutLedger ranks entry203.count entry203.edges :=
  earlier203.check entry203 guidedBook 1240 (by kernel_check_true) (by kernel_check_true)

private def entry204 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,8,0)], [0, 5, 6, 7], 820641792⟩

private def earlier204 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved204 : Receipt (catalogue 1) cutLedger ranks entry204.count entry204.edges :=
  earlier204.check entry204 guidedBook 1247 (by kernel_check_true) (by kernel_check_true)

private def entry205 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(1,0,2),(2,1,2),(4,10,8)], [0, 5, 6, 7], 817201152⟩

private def earlier205 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved205 : Receipt (catalogue 1) cutLedger ranks entry205.count entry205.edges :=
  earlier205.check entry205 guidedBook 1260 (by kernel_check_true) (by kernel_check_true)

private def entry206 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,8,4)], [0, 5, 6, 7], 806879232⟩

private def earlier206 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved206 : Receipt (catalogue 1) cutLedger ranks entry206.count entry206.edges :=
  earlier206.check entry206 guidedBook 1278 (by kernel_check_true) (by kernel_check_true)

private def entry207 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,8,2)], [0, 5, 6, 7], 816709632⟩

private def earlier207 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved207 : Receipt (catalogue 1) cutLedger ranks entry207.count entry207.edges :=
  earlier207.check entry207 guidedBook 1274 (by kernel_check_true) (by kernel_check_true)

private def entry208 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(1,0,2),(2,1,2),(4,8,10)], [0, 5, 6, 7], 815235072⟩

private def earlier208 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved208 : Receipt (catalogue 1) cutLedger ranks entry208.count entry208.edges :=
  earlier208.check entry208 guidedBook 1310 (by kernel_check_true) (by kernel_check_true)

private def entry209 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,8,9)], [0, 5, 6, 7], 806879232⟩

private def earlier209 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved209 : Receipt (catalogue 1) cutLedger ranks entry209.count entry209.edges :=
  earlier209.check entry209 guidedBook 1308 (by kernel_check_true) (by kernel_check_true)

private def entry210 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,8,7)], [0, 5, 6, 7], 815726592⟩

private def earlier210 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved210 : Receipt (catalogue 1) cutLedger ranks entry210.count entry210.edges :=
  earlier210.check entry210 guidedBook 1306 (by kernel_check_true) (by kernel_check_true)

private def entry211 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,8,5)], [0, 5, 6, 7], 814743552⟩

private def earlier211 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved211 : Receipt (catalogue 1) cutLedger ranks entry211.count entry211.edges :=
  earlier211.check entry211 guidedBook 1304 (by kernel_check_true) (by kernel_check_true)

private def entry212 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,4,8)], [0, 5, 6, 7], 823590912⟩

private def earlier212 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved212 : Receipt (catalogue 1) cutLedger ranks entry212.count entry212.edges :=
  earlier212.check entry212 guidedBook 1299 (by kernel_check_true) (by kernel_check_true)

private def entry213 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,2,8)], [0, 5, 6, 7], 811794432⟩

private def earlier213 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved213 : Receipt (catalogue 1) cutLedger ranks entry213.count entry213.edges :=
  earlier213.check entry213 guidedBook 1284 (by kernel_check_true) (by kernel_check_true)

private def entry214 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,6,8)], [0, 5, 6, 7], 814743552⟩

private def earlier214 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved214 : Receipt (catalogue 1) cutLedger ranks entry214.count entry214.edges :=
  earlier214.check entry214 guidedBook 1327 (by kernel_check_true) (by kernel_check_true)

private def entry215 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,7,8)], [0, 5, 6, 7], 813760512⟩

private def earlier215 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved215 : Receipt (catalogue 1) cutLedger ranks entry215.count entry215.edges :=
  earlier215.check entry215 guidedBook 1351 (by kernel_check_true) (by kernel_check_true)

private def entry216 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,5,8)], [0, 5, 6, 7], 812777472⟩

private def earlier216 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved216 : Receipt (catalogue 1) cutLedger ranks entry216.count entry216.edges :=
  earlier216.check entry216 guidedBook 1347 (by kernel_check_true) (by kernel_check_true)

private def entry217 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(1,0,2),(2,1,2),(4,10,3)], [0, 5, 6, 7], 881590272⟩

private def earlier217 : Notebook (catalogue 1) cutLedger ranks :=
  (((Notebook.empty (catalogue 1) cutLedger ranks).add solved191).add moved104).add solved190

private theorem solved217 : Receipt (catalogue 1) cutLedger ranks entry217.count entry217.edges :=
  earlier217.check entry217 guidedBook 1033 (by kernel_check_true) (by kernel_check_true)

private def entry218 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,4,3)], [0, 5, 6, 7], 875692032⟩

private def earlier218 : Notebook (catalogue 1) cutLedger ranks :=
  (((Notebook.empty (catalogue 1) cutLedger ranks).add solved194).add moved106).add moved105

private theorem solved218 : Receipt (catalogue 1) cutLedger ranks entry218.count entry218.edges :=
  earlier218.check entry218 guidedBook 1077 (by kernel_check_true) (by kernel_check_true)

private def entry219 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,7,3)], [0, 5, 6, 7], 875692032⟩

private def earlier219 : Notebook (catalogue 1) cutLedger ranks :=
  ((Notebook.empty (catalogue 1) cutLedger ranks).add solved197).add moved109

private theorem solved219 : Receipt (catalogue 1) cutLedger ranks entry219.count entry219.edges :=
  earlier219.check entry219 guidedBook 1146 (by kernel_check_true) (by kernel_check_true)

private def entry220 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,5,3)], [0, 5, 6, 7], 875692032⟩

private def earlier220 : Notebook (catalogue 1) cutLedger ranks :=
  (((Notebook.empty (catalogue 1) cutLedger ranks).add solved199).add moved110).add solved198

private theorem solved220 : Receipt (catalogue 1) cutLedger ranks entry220.count entry220.edges :=
  earlier220.check entry220 guidedBook 1125 (by kernel_check_true) (by kernel_check_true)

private def entry221 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,6,3)], [0, 5, 6, 7], 871759872⟩

private def earlier221 : Notebook (catalogue 1) cutLedger ranks :=
  (((Notebook.empty (catalogue 1) cutLedger ranks).add solved201).add moved111).add solved200

private theorem solved221 : Receipt (catalogue 1) cutLedger ranks entry221.count entry221.edges :=
  earlier221.check entry221 guidedBook 1166 (by kernel_check_true) (by kernel_check_true)

private def entry222 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,2,3)], [0, 5, 6, 7], 875692032⟩

private def earlier222 : Notebook (catalogue 1) cutLedger ranks :=
  (((Notebook.empty (catalogue 1) cutLedger ranks).add solved196).add moved108).add solved195

private theorem solved222 : Receipt (catalogue 1) cutLedger ranks entry222.count entry222.edges :=
  earlier222.check entry222 guidedBook 1060 (by kernel_check_true) (by kernel_check_true)

private def entry223 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,0,3)], [0, 5, 6, 7], 864878592⟩

private def earlier223 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved112

private theorem solved223 : Receipt (catalogue 1) cutLedger ranks entry223.count entry223.edges :=
  earlier223.check entry223 guidedBook 1185 (by kernel_check_true) (by kernel_check_true)

private def entry224 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,4,2)], [0, 5, 6, 7], 830472192⟩

private def earlier224 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved224 : Receipt (catalogue 1) cutLedger ranks entry224.count entry224.edges :=
  earlier224.check entry224 guidedBook 1214 (by kernel_check_true) (by kernel_check_true)

private def entry225 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,4,0)], [0, 5, 6, 7], 830472192⟩

private def earlier225 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved225 : Receipt (catalogue 1) cutLedger ranks entry225.count entry225.edges :=
  earlier225.check entry225 guidedBook 1227 (by kernel_check_true) (by kernel_check_true)

private theorem moved113 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved150

private theorem moved114 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,9,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved193

private theorem moved115 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,9,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved203

private theorem moved116 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,9,0)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved204

private theorem moved117 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,10,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved205

private theorem moved118 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,9,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved206

private theorem moved119 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved207

private theorem moved120 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,2),(4,9,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved208

private theorem moved121 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,9,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved209

private theorem moved122 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,9,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved210

private theorem moved123 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,9,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved211

private theorem moved124 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,4,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved212

private theorem moved125 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,2,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved213

private theorem moved126 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,6,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private theorem moved127 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,7,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved215

private theorem moved128 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,5,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved216

private def entry226 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,1,2)], [0, 4, 5, 6, 7], 759693312⟩

private def earlier226 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 27292445709057 (Notebook.split 26734099960577 (Notebook.split 26579481137921 (Notebook.split 26553711334145 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved223).add solved158).add solved134)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved98).add solved129).add solved177))
    (Notebook.split 26605250941697 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved189).add solved166).add solved150)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved113).add solved115).add solved222)))
    (Notebook.split 27017567802113 (Notebook.split 26957438259969 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved213).add moved125).add solved225)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved224).add solved218).add solved212))
    (Notebook.split 27155006755585 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved124).add solved220).add solved216)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved128).add solved221).add solved214))))
    (Notebook.split 27575913550593 (Notebook.split 27515784008449 (Notebook.split 27429884662529 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved126).add solved219).add solved215)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved127).add solved204).add solved207))
    (Notebook.split 27541553812225 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved193).add solved206).add solved211)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved203).add solved210).add solved209)))
    (Notebook.split 27678992765697 (Notebook.split 27653222961921 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved208).add moved116).add moved119)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved114).add moved118).add moved123))
    (Notebook.split 27713352504065 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved115).add moved122).add moved121)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved120).add solved217).add solved205).add moved117))))

private theorem solved226 : Receipt (catalogue 1) cutLedger ranks entry226.count entry226.edges :=
  earlier226.check entry226 guidedBook 3 (by kernel_check_true) (by kernel_check_true)

private def entry227 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,4),(7,0,10)], [0, 6], 1276280832⟩

private def earlier227 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved227 : Receipt (catalogue 1) cutLedger ranks entry227.count entry227.edges :=
  earlier227.check entry227 guidedBook 1544 (by kernel_check_true) (by kernel_check_true)

private def entry228 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,4),(7,0,8)], [0, 6], 1268908032⟩

private def earlier228 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved228 : Receipt (catalogue 1) cutLedger ranks entry228.count entry228.edges :=
  earlier228.check entry228 guidedBook 1548 (by kernel_check_true) (by kernel_check_true)

private def entry229 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,4),(7,0,5)], [0, 6], 1267433472⟩

private def earlier229 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved229 : Receipt (catalogue 1) cutLedger ranks entry229.count entry229.edges :=
  earlier229.check entry229 guidedBook 1550 (by kernel_check_true) (by kernel_check_true)

private def entry230 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,4),(7,0,6)], [0, 6], 1266450432⟩

private def earlier230 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved230 : Receipt (catalogue 1) cutLedger ranks entry230.count entry230.edges :=
  earlier230.check entry230 guidedBook 1554 (by kernel_check_true) (by kernel_check_true)

private theorem moved129 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved99

private theorem moved130 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved228

private theorem moved131 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved106

private theorem moved132 : Receipt (catalogue 1) cutLedger ranks 12 [(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,11),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved107

private theorem moved133 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,2),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved109

private theorem moved134 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,8),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved110

private def entry231 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,8)], [0, 6, 7], 1066401792⟩

private def earlier231 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved134

private theorem solved231 : Receipt (catalogue 1) cutLedger ranks entry231.count entry231.edges :=
  earlier231.check entry231 guidedBook 1564 (by kernel_check_true) (by kernel_check_true)

private theorem moved135 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,7),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved113

private theorem moved136 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved112

private theorem moved137 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,5),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved114

private theorem moved138 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved231

private def entry232 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(1,0,2),(2,1,10),(4,1,3)], [0, 5, 6, 7], 912064512⟩

private def earlier232 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481369825434669825 (Notebook.split 138481264272318403329 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved231).add moved138).add moved133)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved129).add moved137).add moved136).add moved135))
    (Notebook.split 138589350663375295233 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved131).add moved132).add solved229)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved230).add solved228).add moved130).add solved227))

private theorem solved232 : Receipt (catalogue 1) cutLedger ranks entry232.count entry232.edges :=
  earlier232.check entry232 guidedBook 1538 (by kernel_check_true) (by kernel_check_true)

private def entry233 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,3),(4,1,10),(5,0,4),(7,0,3)], [0, 6], 1270382592⟩

private def earlier233 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved233 : Receipt (catalogue 1) cutLedger ranks entry233.count entry233.edges :=
  earlier233.check entry233 guidedBook 9165 (by kernel_check_true) (by kernel_check_true)

private theorem moved139 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,10),(4,1,2),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved233

private def entry234 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,8),(4,1,10),(5,0,4),(7,0,3)], [0, 6], 1267924992⟩

private def earlier234 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved234 : Receipt (catalogue 1) cutLedger ranks entry234.count entry234.edges :=
  earlier234.check entry234 guidedBook 1866 (by kernel_check_true) (by kernel_check_true)

private theorem moved140 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,10),(4,1,8),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved234

private def entry235 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(1,0,2),(2,1,10),(4,1,8)], [0, 5, 6, 7], 851116032⟩

private def earlier235 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved140

private theorem solved235 : Receipt (catalogue 1) cutLedger ranks entry235.count entry235.edges :=
  earlier235.check entry235 guidedBook 1643 (by kernel_check_true) (by kernel_check_true)

private def entry236 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,6),(4,1,10),(5,0,4),(7,0,3)], [0, 6], 1267433472⟩

private def earlier236 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved236 : Receipt (catalogue 1) cutLedger ranks entry236.count entry236.edges :=
  earlier236.check entry236 guidedBook 9167 (by kernel_check_true) (by kernel_check_true)

private theorem moved141 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,10),(4,1,7),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved236

private def entry237 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,5),(4,1,10),(5,0,4),(7,0,3)], [0, 6], 1266450432⟩

private def earlier237 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved237 : Receipt (catalogue 1) cutLedger ranks entry237.count entry237.edges :=
  earlier237.check entry237 guidedBook 2032 (by kernel_check_true) (by kernel_check_true)

private theorem moved142 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,10),(4,1,5),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved237

private def entry238 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,7),(4,1,10),(5,0,4),(7,0,3)], [0, 6], 1265467392⟩

private def earlier238 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved238 : Receipt (catalogue 1) cutLedger ranks entry238.count entry238.edges :=
  earlier238.check entry238 guidedBook 2190 (by kernel_check_true) (by kernel_check_true)

private theorem moved143 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,10),(4,1,6),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved238

private theorem moved144 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,10),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved235

private def entry239 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,2),(2,1,10)], [0, 4, 5, 6, 7], 689897472⟩

private def earlier239 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481264263728468737 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved232).add solved235).add moved144)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved139).add moved142).add moved143).add moved141)

private theorem solved239 : Receipt (catalogue 1) cutLedger ranks entry239.count entry239.edges :=
  earlier239.check entry239 guidedBook 1537 (by kernel_check_true) (by kernel_check_true)

private theorem moved145 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,4),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved116

private theorem moved146 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,4),(4,1,3),(5,0,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved124

private theorem moved147 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,4),(4,1,3),(5,0,8),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved125

private def entry240 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,4),(4,1,3),(5,0,8)], [0, 6, 7], 1058537472⟩

private def earlier240 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved147

private theorem solved240 : Receipt (catalogue 1) cutLedger ranks entry240.count entry240.edges :=
  earlier240.check entry240 guidedBook 1409 (by kernel_check_true) (by kernel_check_true)

private theorem moved148 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,4),(4,1,3),(5,0,7),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved128

private theorem moved149 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,4),(4,1,3),(5,0,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved127

private theorem moved150 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,4),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved240

private def entry241 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,4),(4,1,3)], [0, 5, 6, 7], 906166272⟩

private def earlier241 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481299456665326337 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved240).add moved150).add moved145)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved149).add moved148).add moved146)

private theorem solved241 : Receipt (catalogue 1) cutLedger ranks entry241.count entry241.edges :=
  earlier241.check entry241 guidedBook 1392 (by kernel_check_true) (by kernel_check_true)

private def entry242 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,4),(4,1,8)], [0, 5, 6, 7], 840302592⟩

private def earlier242 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved242 : Receipt (catalogue 1) cutLedger ranks entry242.count entry242.edges :=
  earlier242.check entry242 guidedBook 1461 (by kernel_check_true) (by kernel_check_true)

private theorem moved151 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,4),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved242

private def entry243 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,1,4)], [0, 4, 5, 6, 7], 690880512⟩

private def earlier243 : Notebook (catalogue 1) cutLedger ranks :=
  (((Notebook.empty (catalogue 1) cutLedger ranks).add solved241).add solved242).add moved151

private theorem solved243 : Receipt (catalogue 1) cutLedger ranks entry243.count entry243.edges :=
  earlier243.check entry243 guidedBook 1391 (by kernel_check_true) (by kernel_check_true)

private def entry244 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,4),(7,0,10)], [0, 6], 1268908032⟩

private def earlier244 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved244 : Receipt (catalogue 1) cutLedger ranks entry244.count entry244.edges :=
  earlier244.check entry244 guidedBook 1812 (by kernel_check_true) (by kernel_check_true)

private def entry245 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,4),(7,0,9)], [0, 6], 1268908032⟩

private def earlier245 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved245 : Receipt (catalogue 1) cutLedger ranks entry245.count entry245.edges :=
  earlier245.check entry245 guidedBook 1816 (by kernel_check_true) (by kernel_check_true)

private def entry246 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,4),(7,0,8)], [0, 6], 1271857152⟩

private def earlier246 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved246 : Receipt (catalogue 1) cutLedger ranks entry246.count entry246.edges :=
  earlier246.check entry246 guidedBook 1814 (by kernel_check_true) (by kernel_check_true)

private def entry247 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,4),(7,0,5)], [0, 6], 1264975872⟩

private def earlier247 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved247 : Receipt (catalogue 1) cutLedger ranks entry247.count entry247.edges :=
  earlier247.check entry247 guidedBook 1818 (by kernel_check_true) (by kernel_check_true)

private def entry248 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,4),(7,0,6)], [0, 6], 1264975872⟩

private def earlier248 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved248 : Receipt (catalogue 1) cutLedger ranks entry248.count entry248.edges :=
  earlier248.check entry248 guidedBook 1822 (by kernel_check_true) (by kernel_check_true)

private theorem moved152 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved135

private theorem moved153 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved143

private theorem moved154 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,2),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved144

private theorem moved155 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,9),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved145

private theorem moved156 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,8),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved146

private theorem moved157 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,7),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved148

private theorem moved158 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved147

private theorem moved159 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,5),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved149

private def entry249 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,8),(4,1,3)], [0, 5, 6, 7], 909115392⟩

private def earlier249 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481352233240236801 (Notebook.split 138481299456682103553 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved154).add moved152).add moved159)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved158).add moved157).add moved156))
    (Notebook.split 138589350663366906625 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved155).add moved153).add solved247)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved248).add solved246).add solved245).add solved244))

private theorem solved249 : Receipt (catalogue 1) cutLedger ranks entry249.count entry249.edges :=
  earlier249.check entry249 guidedBook 1807 (by kernel_check_true) (by kernel_check_true)

private def entry250 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,3),(4,1,8),(5,0,4),(7,0,3)], [0, 6], 1267924992⟩

private def earlier250 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved250 : Receipt (catalogue 1) cutLedger ranks entry250.count entry250.edges :=
  earlier250.check entry250 guidedBook 9169 (by kernel_check_true) (by kernel_check_true)

private theorem moved160 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,8),(4,1,2),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved250

private def entry251 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,6),(4,1,8),(5,0,4),(7,0,3)], [0, 6], 1265467392⟩

private def earlier251 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved251 : Receipt (catalogue 1) cutLedger ranks entry251.count entry251.edges :=
  earlier251.check entry251 guidedBook 9171 (by kernel_check_true) (by kernel_check_true)

private theorem moved161 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,8),(4,1,7),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved251

private def entry252 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,5),(4,1,8),(5,0,4),(7,0,3)], [0, 6], 1263501312⟩

private def earlier252 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved252 : Receipt (catalogue 1) cutLedger ranks entry252.count entry252.edges :=
  earlier252.check entry252 guidedBook 2057 (by kernel_check_true) (by kernel_check_true)

private theorem moved162 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,8),(4,1,5),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved252

private def entry253 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,7),(4,1,8),(5,0,4),(7,0,3)], [0, 6], 1263501312⟩

private def earlier253 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved253 : Receipt (catalogue 1) cutLedger ranks entry253.count entry253.edges :=
  earlier253.check entry253 guidedBook 2215 (by kernel_check_true) (by kernel_check_true)

private theorem moved163 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,8),(4,1,6),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved253

private def entry254 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,1,8)], [0, 4, 5, 6, 7], 686948352⟩

private def earlier254 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481264298079818497 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved249).add moved160).add moved162)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved163).add moved161).add solved234)

private theorem solved254 : Receipt (catalogue 1) cutLedger ranks entry254.count entry254.edges :=
  earlier254.check entry254 guidedBook 1806 (by kernel_check_true) (by kernel_check_true)

private def entry255 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,0),(4,1,3),(5,0,8)], [0, 6, 7], 1044774912⟩

private def earlier255 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved255 : Receipt (catalogue 1) cutLedger ranks entry255.count entry255.edges :=
  earlier255.check entry255 guidedBook 1739 (by kernel_check_true) (by kernel_check_true)

private theorem moved164 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,0),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved255

private def entry256 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,0),(4,1,8)], [0, 5, 6, 7], 821624832⟩

private def earlier256 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved256 : Receipt (catalogue 1) cutLedger ranks entry256.count entry256.edges :=
  earlier256.check entry256 guidedBook 1772 (by kernel_check_true) (by kernel_check_true)

private theorem moved165 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,0),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved256

private def entry257 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,1,0)], [0, 4, 5, 6, 7], 656474112⟩

private def earlier257 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 58696494161072897 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved256).add moved165)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved255).add moved164).add solved156)

private theorem solved257 : Receipt (catalogue 1) cutLedger ranks entry257.count entry257.edges :=
  earlier257.check entry257 guidedBook 1727 (by kernel_check_true) (by kernel_check_true)

private def entry258 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,4),(7,0,10)], [0, 6], 1267433472⟩

private def earlier258 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved258 : Receipt (catalogue 1) cutLedger ranks entry258.count entry258.edges :=
  earlier258.check entry258 guidedBook 1977 (by kernel_check_true) (by kernel_check_true)

private def entry259 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,4),(7,0,8)], [0, 6], 1264975872⟩

private def earlier259 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved259 : Receipt (catalogue 1) cutLedger ranks entry259.count entry259.edges :=
  earlier259.check entry259 guidedBook 1979 (by kernel_check_true) (by kernel_check_true)

private def entry260 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,4),(7,0,6)], [0, 6], 1263009792⟩

private def earlier260 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved260 : Receipt (catalogue 1) cutLedger ranks entry260.count entry260.edges :=
  earlier260.check entry260 guidedBook 1985 (by kernel_check_true) (by kernel_check_true)

private theorem moved166 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved167

private theorem moved167 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved259

private theorem moved168 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved172

private theorem moved169 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,2),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved173

private theorem moved170 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,8),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved174

private def entry261 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,8)], [0, 6, 7], 1063944192⟩

private def earlier261 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved170

private theorem solved261 : Receipt (catalogue 1) cutLedger ranks entry261.count entry261.edges :=
  earlier261.check entry261 guidedBook 1993 (by kernel_check_true) (by kernel_check_true)

private theorem moved171 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved176

private theorem moved172 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved261

private def entry262 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,5),(4,1,3)], [0, 5, 6, 7], 907149312⟩

private def earlier262 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481369825413698305 (Notebook.split 138481229087925342977 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved261).add moved172)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved169).add moved166).add moved171))
    (Notebook.split 138661408257392251649 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved168).add solved260)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved259).add moved167).add solved258))

private theorem solved262 : Receipt (catalogue 1) cutLedger ranks entry262.count entry262.edges :=
  earlier262.check entry262 guidedBook 1972 (by kernel_check_true) (by kernel_check_true)

private def entry263 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,3),(4,1,5),(5,0,4),(7,0,3)], [0, 6], 1266941952⟩

private def earlier263 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved263 : Receipt (catalogue 1) cutLedger ranks entry263.count entry263.edges :=
  earlier263.check entry263 guidedBook 9173 (by kernel_check_true) (by kernel_check_true)

private theorem moved173 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,5),(4,1,2),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved263

private def entry264 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,5),(4,1,8)], [0, 5, 6, 7], 847183872⟩

private def earlier264 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved252

private theorem solved264 : Receipt (catalogue 1) cutLedger ranks entry264.count entry264.edges :=
  earlier264.check entry264 guidedBook 2055 (by kernel_check_true) (by kernel_check_true)

private def entry265 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,5),(4,1,6),(5,0,4),(7,0,3)], [0, 6], 1261043712⟩

private def earlier265 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved265 : Receipt (catalogue 1) cutLedger ranks entry265.count entry265.edges :=
  earlier265.check entry265 guidedBook 2091 (by kernel_check_true) (by kernel_check_true)

private theorem moved174 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,5),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved264

private def entry266 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,1,5)], [0, 4, 5, 6, 7], 683999232⟩

private def earlier266 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481264263707497217 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved262).add solved264).add moved174)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved173).add solved265).add solved237)

private theorem solved266 : Receipt (catalogue 1) cutLedger ranks entry266.count entry266.edges :=
  earlier266.check entry266 guidedBook 1971 (by kernel_check_true) (by kernel_check_true)

private def entry267 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,4),(7,0,10)], [0, 6], 1266450432⟩

private def earlier267 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved267 : Receipt (catalogue 1) cutLedger ranks entry267.count entry267.edges :=
  earlier267.check entry267 guidedBook 2131 (by kernel_check_true) (by kernel_check_true)

private def entry268 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,4),(7,0,8)], [0, 6], 1264975872⟩

private def earlier268 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved268 : Receipt (catalogue 1) cutLedger ranks entry268.count entry268.edges :=
  earlier268.check entry268 guidedBook 2133 (by kernel_check_true) (by kernel_check_true)

private def entry269 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,4),(7,0,5)], [0, 6], 1263009792⟩

private def earlier269 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved269 : Receipt (catalogue 1) cutLedger ranks entry269.count entry269.edges :=
  earlier269.check entry269 guidedBook 2135 (by kernel_check_true) (by kernel_check_true)

private theorem moved175 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved178

private theorem moved176 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved268

private theorem moved177 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved185

private theorem moved178 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,8),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved186

private def entry270 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,8)], [0, 6, 7], 1062961152⟩

private def earlier270 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved178

private theorem solved270 : Receipt (catalogue 1) cutLedger ranks entry270.count entry270.edges :=
  earlier270.check entry270 guidedBook 2149 (by kernel_check_true) (by kernel_check_true)

private theorem moved179 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved188

private theorem moved180 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved270

private def entry271 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,7),(4,1,8)], [0, 5, 6, 7], 845217792⟩

private def earlier271 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved253

private theorem solved271 : Receipt (catalogue 1) cutLedger ranks entry271.count entry271.edges :=
  earlier271.check entry271 guidedBook 2213 (by kernel_check_true) (by kernel_check_true)

private theorem moved181 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,7),(4,1,5),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved265

private theorem moved182 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,7),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved271

private def entry272 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,1,7)], [0, 4, 5, 6, 7], 682033152⟩

private def earlier272 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481264332435362561 (Notebook.split 58714086376477441 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved271).add moved182).add solved270)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved180).add moved175).add moved181))
    (Notebook.split 138553321866343748353 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved238).add moved179).add moved177)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved269).add solved268).add moved176).add solved267))

private theorem solved272 : Receipt (catalogue 1) cutLedger ranks entry272.count entry272.edges :=
  earlier272.check entry272 guidedBook 2125 (by kernel_check_true) (by kernel_check_true)

private theorem moved183 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,10,2),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved190

private def entry273 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(1,0,2),(2,10,2),(4,1,3),(5,0,8)], [0, 6, 7], 1035436032⟩

private def earlier273 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved273 : Receipt (catalogue 1) cutLedger ranks entry273.count entry273.edges :=
  earlier273.check entry273 guidedBook 2295 (by kernel_check_true) (by kernel_check_true)

private theorem moved184 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,10,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved273

private def entry274 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(1,0,2),(2,10,2),(4,1,8)], [0, 5, 6, 7], 820150272⟩

private def earlier274 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved274 : Receipt (catalogue 1) cutLedger ranks entry274.count entry274.edges :=
  earlier274.check entry274 guidedBook 2320 (by kernel_check_true) (by kernel_check_true)

private theorem moved185 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,10,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved274

private def entry275 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,2),(2,10,2)], [0, 4, 5, 6, 7], 653033472⟩

private def earlier275 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 58696494773441281 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved274).add moved185)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved273).add moved184).add moved183)

private theorem solved275 : Receipt (catalogue 1) cutLedger ranks entry275.count entry275.edges :=
  earlier275.check entry275 guidedBook 2282 (by kernel_check_true) (by kernel_check_true)

private theorem moved186 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,8,2),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved192

private def entry276 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,8,2)], [0, 4, 5, 6, 7], 648609792⟩

private def earlier276 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved186

private theorem solved276 : Receipt (catalogue 1) cutLedger ranks entry276.count entry276.edges :=
  earlier276.check entry276 guidedBook 2387 (by kernel_check_true) (by kernel_check_true)

private theorem moved187 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,3,2),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved195

private def entry277 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,3,2),(4,1,3),(5,0,8)], [0, 6, 7], 1028063232⟩

private def earlier277 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved277 : Receipt (catalogue 1) cutLedger ranks entry277.count entry277.edges :=
  earlier277.check entry277 guidedBook 2352 (by kernel_check_true) (by kernel_check_true)

private theorem moved188 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,3,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved277

private def entry278 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,3,2),(4,1,8)], [0, 5, 6, 7], 817692672⟩

private def earlier278 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved278 : Receipt (catalogue 1) cutLedger ranks entry278.count entry278.edges :=
  earlier278.check entry278 guidedBook 2370 (by kernel_check_true) (by kernel_check_true)

private theorem moved189 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,3,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved278

private def entry279 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,3,2)], [0, 4, 5, 6, 7], 647626752⟩

private def earlier279 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 58696494303679233 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved278).add moved189)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved277).add moved188).add moved187)

private theorem solved279 : Receipt (catalogue 1) cutLedger ranks entry279.count entry279.edges :=
  earlier279.check entry279 guidedBook 2344 (by kernel_check_true) (by kernel_check_true)

private theorem moved190 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,5,2),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved198

private def entry280 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,5,2),(4,1,3),(5,0,8)], [0, 6, 7], 1031995392⟩

private def earlier280 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved280 : Receipt (catalogue 1) cutLedger ranks entry280.count entry280.edges :=
  earlier280.check entry280 guidedBook 2448 (by kernel_check_true) (by kernel_check_true)

private theorem moved191 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,5,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved280

private def entry281 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,5,2),(4,1,8)], [0, 5, 6, 7], 808845312⟩

private def earlier281 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved281 : Receipt (catalogue 1) cutLedger ranks entry281.count entry281.edges :=
  earlier281.check entry281 guidedBook 2466 (by kernel_check_true) (by kernel_check_true)

private theorem moved192 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,5,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved281

private def entry282 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,5,2)], [0, 4, 5, 6, 7], 644677632⟩

private def earlier282 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 58696494437896961 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved281).add moved192)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved280).add moved191).add moved190)

private theorem solved282 : Receipt (catalogue 1) cutLedger ranks entry282.count entry282.edges :=
  earlier282.check entry282 guidedBook 2438 (by kernel_check_true) (by kernel_check_true)

private theorem moved193 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,7,2),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved200

private def entry283 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,7,2),(4,1,3),(5,0,8)], [0, 6, 7], 1028063232⟩

private def earlier283 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved283 : Receipt (catalogue 1) cutLedger ranks entry283.count entry283.edges :=
  earlier283.check entry283 guidedBook 2493 (by kernel_check_true) (by kernel_check_true)

private theorem moved194 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,7,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved283

private def entry284 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,7,2),(4,1,8)], [0, 5, 6, 7], 811794432⟩

private def earlier284 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved284 : Receipt (catalogue 1) cutLedger ranks entry284.count entry284.edges :=
  earlier284.check entry284 guidedBook 2511 (by kernel_check_true) (by kernel_check_true)

private theorem moved195 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,7,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved284

private def entry285 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,7,2)], [0, 4, 5, 6, 7], 640745472⟩

private def earlier285 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 58696494572114689 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved284).add moved195)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved283).add moved194).add moved193)

private theorem solved285 : Receipt (catalogue 1) cutLedger ranks entry285.count entry285.edges :=
  earlier285.check entry285 guidedBook 2483 (by kernel_check_true) (by kernel_check_true)

private def entry286 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,0,2),(4,1,3),(5,0,8)], [0, 6, 7], 1027080192⟩

private def earlier286 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved286 : Receipt (catalogue 1) cutLedger ranks entry286.count entry286.edges :=
  earlier286.check entry286 guidedBook 2539 (by kernel_check_true) (by kernel_check_true)

private theorem moved196 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,0,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved286

private def entry287 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,0,2),(4,1,8)], [0, 5, 6, 7], 812777472⟩

private def earlier287 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved287 : Receipt (catalogue 1) cutLedger ranks entry287.count entry287.edges :=
  earlier287.check entry287 guidedBook 2557 (by kernel_check_true) (by kernel_check_true)

private theorem moved197 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,0,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved287

private def entry288 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,0,2)], [0, 4, 5, 6, 7], 641728512⟩

private def earlier288 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 58696494102352641 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved287).add moved197)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved286).add moved196).add solved202)

private theorem solved288 : Receipt (catalogue 1) cutLedger ranks entry288.count entry288.edges :=
  earlier288.check entry288 guidedBook 2527 (by kernel_check_true) (by kernel_check_true)

private def entry289 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,3,4)], [0, 4, 5, 6, 7], 562102272⟩

private def earlier289 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved289 : Receipt (catalogue 1) cutLedger ranks entry289.count entry289.edges :=
  earlier289.check entry289 guidedBook 2577 (by kernel_check_true) (by kernel_check_true)

private def entry290 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,3,0)], [0, 4, 5, 6, 7], 540475392⟩

private def earlier290 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved290 : Receipt (catalogue 1) cutLedger ranks entry290.count entry290.edges :=
  earlier290.check entry290 guidedBook 2580 (by kernel_check_true) (by kernel_check_true)

private def entry291 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,2),(2,10,5)], [0, 4, 5, 6, 7], 564068352⟩

private def earlier291 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved291 : Receipt (catalogue 1) cutLedger ranks entry291.count entry291.edges :=
  earlier291.check entry291 guidedBook 2589 (by kernel_check_true) (by kernel_check_true)

private def entry292 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,8,7)], [0, 4, 5, 6, 7], 565051392⟩

private def earlier292 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved292 : Receipt (catalogue 1) cutLedger ranks entry292.count entry292.edges :=
  earlier292.check entry292 guidedBook 2586 (by kernel_check_true) (by kernel_check_true)

private def entry293 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,8,0)], [0, 4, 5, 6, 7], 540475392⟩

private def earlier293 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved293 : Receipt (catalogue 1) cutLedger ranks entry293.count entry293.edges :=
  earlier293.check entry293 guidedBook 2592 (by kernel_check_true) (by kernel_check_true)

private def entry294 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,2),(2,10,3)], [0, 4, 5, 6, 7], 566034432⟩

private def earlier294 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved294 : Receipt (catalogue 1) cutLedger ranks entry294.count entry294.edges :=
  earlier294.check entry294 guidedBook 2595 (by kernel_check_true) (by kernel_check_true)

private def entry295 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,2),(2,10,8)], [0, 4, 5, 6, 7], 564068352⟩

private def earlier295 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved295 : Receipt (catalogue 1) cutLedger ranks entry295.count entry295.edges :=
  earlier295.check entry295 guidedBook 2598 (by kernel_check_true) (by kernel_check_true)

private def entry296 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,3,5)], [0, 4, 5, 6, 7], 561119232⟩

private def earlier296 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved296 : Receipt (catalogue 1) cutLedger ranks entry296.count entry296.edges :=
  earlier296.check entry296 guidedBook 2601 (by kernel_check_true) (by kernel_check_true)

private def entry297 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,8,3)], [0, 4, 5, 6, 7], 564068352⟩

private def earlier297 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved297 : Receipt (catalogue 1) cutLedger ranks entry297.count entry297.edges :=
  earlier297.check entry297 guidedBook 2607 (by kernel_check_true) (by kernel_check_true)

private def entry298 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,2),(2,8,10)], [0, 4, 5, 6, 7], 562593792⟩

private def earlier298 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved298 : Receipt (catalogue 1) cutLedger ranks entry298.count entry298.edges :=
  earlier298.check entry298 guidedBook 2625 (by kernel_check_true) (by kernel_check_true)

private def entry299 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,8,9)], [0, 4, 5, 6, 7], 558170112⟩

private def earlier299 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved299 : Receipt (catalogue 1) cutLedger ranks entry299.count entry299.edges :=
  earlier299.check entry299 guidedBook 2622 (by kernel_check_true) (by kernel_check_true)

private def entry300 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,8,5)], [0, 4, 5, 6, 7], 561119232⟩

private def earlier300 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved300 : Receipt (catalogue 1) cutLedger ranks entry300.count entry300.edges :=
  earlier300.check entry300 guidedBook 2619 (by kernel_check_true) (by kernel_check_true)

private def entry301 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,3,8)], [0, 4, 5, 6, 7], 560136192⟩

private def earlier301 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved301 : Receipt (catalogue 1) cutLedger ranks entry301.count entry301.edges :=
  earlier301.check entry301 guidedBook 2616 (by kernel_check_true) (by kernel_check_true)

private def entry302 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,3,7)], [0, 4, 5, 6, 7], 559153152⟩

private def earlier302 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved302 : Receipt (catalogue 1) cutLedger ranks entry302.count entry302.edges :=
  earlier302.check entry302 guidedBook 2613 (by kernel_check_true) (by kernel_check_true)

private def entry303 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,3,6)], [0, 4, 5, 6, 7], 559153152⟩

private def earlier303 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved303 : Receipt (catalogue 1) cutLedger ranks entry303.count entry303.edges :=
  earlier303.check entry303 guidedBook 2610 (by kernel_check_true) (by kernel_check_true)

private def entry304 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,2),(2,3,10)], [0, 4, 5, 6, 7], 560627712⟩

private def earlier304 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved304 : Receipt (catalogue 1) cutLedger ranks entry304.count entry304.edges :=
  earlier304.check entry304 guidedBook 2628 (by kernel_check_true) (by kernel_check_true)

private def entry305 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,7,8)], [0, 4, 5, 6, 7], 563085312⟩

private def earlier305 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved305 : Receipt (catalogue 1) cutLedger ranks entry305.count entry305.edges :=
  earlier305.check entry305 guidedBook 2637 (by kernel_check_true) (by kernel_check_true)

private def entry306 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,5,6)], [0, 4, 5, 6, 7], 566034432⟩

private def earlier306 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved306 : Receipt (catalogue 1) cutLedger ranks entry306.count entry306.edges :=
  earlier306.check entry306 guidedBook 2634 (by kernel_check_true) (by kernel_check_true)

private def entry307 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,5,3)], [0, 4, 5, 6, 7], 565051392⟩

private def earlier307 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved307 : Receipt (catalogue 1) cutLedger ranks entry307.count entry307.edges :=
  earlier307.check entry307 guidedBook 2631 (by kernel_check_true) (by kernel_check_true)

private def entry308 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,2),(2,5,10)], [0, 4, 5, 6, 7], 562593792⟩

private def earlier308 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved308 : Receipt (catalogue 1) cutLedger ranks entry308.count entry308.edges :=
  earlier308.check entry308 guidedBook 2640 (by kernel_check_true) (by kernel_check_true)

private def entry309 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,5,4)], [0, 4, 5, 6, 7], 563085312⟩

private def earlier309 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved309 : Receipt (catalogue 1) cutLedger ranks entry309.count entry309.edges :=
  earlier309.check entry309 guidedBook 2643 (by kernel_check_true) (by kernel_check_true)

private def entry310 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,5,8)], [0, 4, 5, 6, 7], 561119232⟩

private def earlier310 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved310 : Receipt (catalogue 1) cutLedger ranks entry310.count entry310.edges :=
  earlier310.check entry310 guidedBook 2652 (by kernel_check_true) (by kernel_check_true)

private def entry311 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,5,0)], [0, 4, 5, 6, 7], 537526272⟩

private def earlier311 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved311 : Receipt (catalogue 1) cutLedger ranks entry311.count entry311.edges :=
  earlier311.check entry311 guidedBook 2649 (by kernel_check_true) (by kernel_check_true)

private def entry312 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,7,3)], [0, 4, 5, 6, 7], 561119232⟩

private def earlier312 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved312 : Receipt (catalogue 1) cutLedger ranks entry312.count entry312.edges :=
  earlier312.check entry312 guidedBook 2655 (by kernel_check_true) (by kernel_check_true)

private def entry313 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,0,4)], [0, 4, 5, 6, 7], 582746112⟩

private def earlier313 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved313 : Receipt (catalogue 1) cutLedger ranks entry313.count entry313.edges :=
  earlier313.check entry313 guidedBook 2658 (by kernel_check_true) (by kernel_check_true)

private def entry314 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,5,7)], [0, 4, 5, 6, 7], 558170112⟩

private def earlier314 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved314 : Receipt (catalogue 1) cutLedger ranks entry314.count entry314.edges :=
  earlier314.check entry314 guidedBook 2667 (by kernel_check_true) (by kernel_check_true)

private def entry315 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,7,5)], [0, 4, 5, 6, 7], 556204032⟩

private def earlier315 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved315 : Receipt (catalogue 1) cutLedger ranks entry315.count entry315.edges :=
  earlier315.check entry315 guidedBook 2677 (by kernel_check_true) (by kernel_check_true)

private def entry316 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,0,8)], [0, 4, 5, 6, 7], 578813952⟩

private def earlier316 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved316 : Receipt (catalogue 1) cutLedger ranks entry316.count entry316.edges :=
  earlier316.check entry316 guidedBook 2673 (by kernel_check_true) (by kernel_check_true)

private def entry317 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,0,5)], [0, 4, 5, 6, 7], 575864832⟩

private def earlier317 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved317 : Receipt (catalogue 1) cutLedger ranks entry317.count entry317.edges :=
  earlier317.check entry317 guidedBook 2680 (by kernel_check_true) (by kernel_check_true)

private theorem moved198 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved243

private theorem moved199 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved254

private theorem moved200 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved266

private theorem moved201 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved276

private theorem moved202 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved279

private theorem moved203 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved282

private theorem moved204 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,4,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved289

private theorem moved205 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,4,0)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved290

private theorem moved206 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,10,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved291

private theorem moved207 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,9,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved292

private theorem moved208 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,9,0)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved293

private theorem moved209 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,10,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved294

private theorem moved210 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,10,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved295

private theorem moved211 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,4,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved296

private theorem moved212 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,9,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved297

private theorem moved213 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,9,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved297

private theorem moved214 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved297

private theorem moved215 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,9,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved298

private theorem moved216 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,9,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved299

private theorem moved217 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,9,6)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved300

private theorem moved218 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,9,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved300

private theorem moved219 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,8,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved300

private theorem moved220 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,4,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved301

private theorem moved221 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,4,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved301

private theorem moved222 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,3,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved301

private theorem moved223 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,4,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved302

private theorem moved224 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,4,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved303

private theorem moved225 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,4,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved304

private theorem moved226 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,7,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved305

private theorem moved227 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,6,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved306

private theorem moved228 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,6,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved307

private theorem moved229 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,2),(2,6,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved308

private theorem moved230 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,6,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved309

private theorem moved231 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,6,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved310

private theorem moved232 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,6,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved310

private theorem moved233 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,5,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved310

private theorem moved234 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,6,0)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved311

private theorem moved235 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,7,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved312

private theorem moved236 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved313

private theorem moved237 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,6,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved314

private theorem moved238 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,7,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved315

private theorem moved239 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved316

private theorem moved240 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved317

private def entry318 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,0,2)], [0, 2, 4, 5, 6, 7], 522780672⟩

private def earlier318 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 11111240449 (Notebook.split 10964439809 (Notebook.split 10821833473 (Notebook.split 10771501825 (Notebook.split 10754724609 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved288).add moved236)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved313).add solved317).add moved240))
    (Notebook.split 10805056257 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved316).add moved239)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved257).add solved226).add moved198)))
    (Notebook.split 10842804993 (Notebook.split 10830222081 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved243).add solved266)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved200).add solved272).add solved254))
    (Notebook.split 10947662593 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved199).add solved239).add solved290)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved279).add solved289).add solved296))))
    (Notebook.split 11035742977 (Notebook.split 11006382849 (Notebook.split 10972828417 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved303).add solved302)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved301).add moved222).add solved304))
    (Notebook.split 11018965761 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved205).add moved202)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved204).add moved224).add moved211)))
    (Notebook.split 11081880321 (Notebook.split 11044131585 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved223).add moved221)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved220).add moved225).add solved311))
    (Notebook.split 11098657537 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved282).add solved307).add solved309)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved306).add solved314).add solved310)))))
    (Notebook.split 11291595521 (Notebook.split 11182543617 (Notebook.split 11157377793 (Notebook.split 11140600577 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved233).add solved308)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved234).add moved203).add moved230))
    (Notebook.split 11169960705 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved228).add moved227)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved237).add moved232).add moved231)))
    (Notebook.split 11232875265 (Notebook.split 11220292353 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved229).add solved285)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved312).add moved235).add solved315))
    (Notebook.split 11274818305 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved238).add solved305).add moved226)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved293).add solved276).add solved297))))
    (Notebook.split 11367092993 (Notebook.split 11316761345 (Notebook.split 11299984129 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved214).add solved300)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved219).add solved292).add solved299))
    (Notebook.split 11354510081 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved298).add moved208).add moved201)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved213).add moved212).add moved218)))
    (Notebook.split 11421618945 (Notebook.split 11375481601 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved217).add moved207)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved216).add moved215).add solved275))
    (Notebook.split 11434201857 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved294).add moved209).add solved291)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved206).add solved295).add moved210)))))

private theorem solved318 : Receipt (catalogue 1) cutLedger ranks entry318.count entry318.edges :=
  earlier318.check entry318 guidedBook 2 (by kernel_check_true) (by kernel_check_true)

private theorem moved241 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved10

private def entry319 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,3),(2,1,2),(4,1,3),(5,0,4),(7,0,10)], [0, 6], 1270382592⟩

private def earlier319 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved319 : Receipt (catalogue 1) cutLedger ranks entry319.count entry319.edges :=
  earlier319.check entry319 guidedBook 9175 (by kernel_check_true) (by kernel_check_true)

private theorem moved242 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,4),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved319

private def entry320 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,4),(7,0,10)], [0, 6], 1267924992⟩

private def earlier320 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved320 : Receipt (catalogue 1) cutLedger ranks entry320.count entry320.edges :=
  earlier320.check entry320 guidedBook 3625 (by kernel_check_true) (by kernel_check_true)

private theorem moved243 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved320

private theorem moved244 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,4),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved320

private def entry321 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,6),(2,1,2),(4,1,3),(5,0,4),(7,0,10)], [0, 6], 1267433472⟩

private def earlier321 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved321 : Receipt (catalogue 1) cutLedger ranks entry321.count entry321.edges :=
  earlier321.check entry321 guidedBook 9177 (by kernel_check_true) (by kernel_check_true)

private theorem moved245 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,4),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved321

private def entry322 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,4),(7,0,10)], [0, 6], 1266450432⟩

private def earlier322 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved322 : Receipt (catalogue 1) cutLedger ranks entry322.count entry322.edges :=
  earlier322.check entry322 guidedBook 4138 (by kernel_check_true) (by kernel_check_true)

private theorem moved246 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,4),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved322

private def entry323 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,4),(7,0,10)], [0, 6], 1265467392⟩

private def earlier323 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved323 : Receipt (catalogue 1) cutLedger ranks entry323.count entry323.edges :=
  earlier323.check entry323 guidedBook 4453 (by kernel_check_true) (by kernel_check_true)

private theorem moved247 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,4),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved323

private theorem moved248 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved35

private theorem moved249 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,2),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved41

private theorem moved250 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,8),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved49

private def entry324 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,8)], [0, 6, 7], 1066401792⟩

private def earlier324 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved250

private theorem solved324 : Receipt (catalogue 1) cutLedger ranks entry324.count entry324.edges :=
  earlier324.check entry324 guidedBook 2778 (by kernel_check_true) (by kernel_check_true)

private theorem moved251 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,7),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved68

private theorem moved252 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved57

private theorem moved253 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,5),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved75

private theorem moved254 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved324

private def entry325 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(1,0,10),(2,1,2),(4,1,3)], [0, 5, 6, 7], 912064512⟩

private def earlier325 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481317048842998529 (Notebook.split 138481229087912776449 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved324).add moved254).add moved242)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved249).add moved241).add moved253).add moved252))
    (Notebook.split 138589350663341757185 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved251).add moved248).add moved246)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved247).add moved245).add moved244).add moved243))

private theorem solved325 : Receipt (catalogue 1) cutLedger ranks entry325.count entry325.edges :=
  earlier325.check entry325 guidedBook 2759 (by kernel_check_true) (by kernel_check_true)

private theorem moved255 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,10),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved227

private def entry326 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,3),(4,1,3),(5,0,4),(7,0,10)], [0, 6], 1270382592⟩

private def earlier326 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved326 : Receipt (catalogue 1) cutLedger ranks entry326.count entry326.edges :=
  earlier326.check entry326 guidedBook 9179 (by kernel_check_true) (by kernel_check_true)

private theorem moved256 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,2),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved326

private theorem moved257 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,8),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved244

private def entry327 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(1,0,10),(2,1,2),(4,1,8)], [0, 5, 6, 7], 851116032⟩

private def earlier327 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved257

private theorem solved327 : Receipt (catalogue 1) cutLedger ranks entry327.count entry327.edges :=
  earlier327.check entry327 guidedBook 2855 (by kernel_check_true) (by kernel_check_true)

private def entry328 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(1,0,2),(2,1,6),(4,1,3),(5,0,4),(7,0,10)], [0, 6], 1268416512⟩

private def earlier328 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved328 : Receipt (catalogue 1) cutLedger ranks entry328.count entry328.edges :=
  earlier328.check entry328 guidedBook 9181 (by kernel_check_true) (by kernel_check_true)

private theorem moved258 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,7),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved328

private theorem moved259 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,5),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved258

private theorem moved260 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,6),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved267

private theorem moved261 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved327

private def entry329 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,1,2)], [0, 4, 5, 6, 7], 689897472⟩

private def earlier329 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481264289464734465 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved325).add solved327).add moved261).add moved256)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved259).add moved260).add moved258).add moved255)

private theorem solved329 : Receipt (catalogue 1) cutLedger ranks entry329.count entry329.edges :=
  earlier329.check entry329 guidedBook 2758 (by kernel_check_true) (by kernel_check_true)

private theorem moved262 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,10),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved100

private theorem moved263 : Receipt (catalogue 1) cutLedger ranks 12 [(3,0,1),(1,0,10),(2,1,10),(4,1,3),(5,0,11),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved108

private def entry330 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(1,0,10),(2,1,10),(4,1,3),(5,0,8)], [0, 6, 7], 1040351232⟩

private def earlier330 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved330 : Receipt (catalogue 1) cutLedger ranks entry330.count entry330.edges :=
  earlier330.check entry330 guidedBook 2983 (by kernel_check_true) (by kernel_check_true)

private theorem moved264 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,10),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved330

private def entry331 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(1,0,10),(2,1,10),(4,1,8)], [0, 5, 6, 7], 831455232⟩

private def earlier331 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved331 : Receipt (catalogue 1) cutLedger ranks entry331.count entry331.edges :=
  earlier331.check entry331 guidedBook 3035 (by kernel_check_true) (by kernel_check_true)

private theorem moved265 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,10),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved331

private def entry332 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,1,10)], [0, 4, 5, 6, 7], 665321472⟩

private def earlier332 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 58714086389076737 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved331).add moved265).add solved330)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved264).add moved262).add moved263)

private theorem solved332 : Receipt (catalogue 1) cutLedger ranks entry332.count entry332.edges :=
  earlier332.check entry332 guidedBook 2970 (by kernel_check_true) (by kernel_check_true)

private theorem moved266 : Receipt (catalogue 1) cutLedger ranks 12 [(3,0,1),(1,0,10),(2,1,11),(4,1,3),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved31

private def entry333 : SearchPosition :=
  ⟨5, 12, [(3,0,1),(1,0,10),(2,1,11)], [0, 4, 5, 6, 7], 642711552⟩

private def earlier333 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved266

private theorem solved333 : Receipt (catalogue 1) cutLedger ranks entry333.count entry333.edges :=
  earlier333.check entry333 guidedBook 3085 (by kernel_check_true) (by kernel_check_true)

private theorem moved267 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,4),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved117

private def entry334 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,1,4)], [0, 4, 5, 6, 7], 644677632⟩

private def earlier334 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved267

private theorem solved334 : Receipt (catalogue 1) cutLedger ranks entry334.count entry334.edges :=
  earlier334.check entry334 guidedBook 2933 (by kernel_check_true) (by kernel_check_true)

private theorem moved268 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,8),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved136

private def entry335 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,1,8)], [0, 4, 5, 6, 7], 639762432⟩

private def earlier335 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved268

private theorem solved335 : Receipt (catalogue 1) cutLedger ranks entry335.count entry335.edges :=
  earlier335.check entry335 guidedBook 3158 (by kernel_check_true) (by kernel_check_true)

private theorem moved269 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,0),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved151

private theorem moved270 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,5),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved168

private def entry336 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,1,5)], [0, 4, 5, 6, 7], 636813312⟩

private def earlier336 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved270

private theorem solved336 : Receipt (catalogue 1) cutLedger ranks entry336.count entry336.edges :=
  earlier336.check entry336 guidedBook 3197 (by kernel_check_true) (by kernel_check_true)

private theorem moved271 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,7),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved179

private def entry337 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,8,2)], [0, 4, 5, 6, 7], 563085312⟩

private def earlier337 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved337 : Receipt (catalogue 1) cutLedger ranks entry337.count entry337.edges :=
  earlier337.check entry337 guidedBook 3278 (by kernel_check_true) (by kernel_check_true)

private def entry338 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,3,2)], [0, 4, 5, 6, 7], 560627712⟩

private def earlier338 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved338 : Receipt (catalogue 1) cutLedger ranks entry338.count entry338.edges :=
  earlier338.check entry338 guidedBook 3275 (by kernel_check_true) (by kernel_check_true)

private def entry339 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,5,2)], [0, 4, 5, 6, 7], 562593792⟩

private def earlier339 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved339 : Receipt (catalogue 1) cutLedger ranks entry339.count entry339.edges :=
  earlier339.check entry339 guidedBook 3281 (by kernel_check_true) (by kernel_check_true)

private def entry340 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,8,10)], [0, 4, 5, 6, 7], 552271872⟩

private def earlier340 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved340 : Receipt (catalogue 1) cutLedger ranks entry340.count entry340.edges :=
  earlier340.check entry340 guidedBook 3327 (by kernel_check_true) (by kernel_check_true)

private def entry341 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,3,10)], [0, 4, 5, 6, 7], 549814272⟩

private def earlier341 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved341 : Receipt (catalogue 1) cutLedger ranks entry341.count entry341.edges :=
  earlier341.check entry341 guidedBook 3334 (by kernel_check_true) (by kernel_check_true)

private def entry342 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,5,10)], [0, 4, 5, 6, 7], 549322752⟩

private def earlier342 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved342 : Receipt (catalogue 1) cutLedger ranks entry342.count entry342.edges :=
  earlier342.check entry342 guidedBook 3344 (by kernel_check_true) (by kernel_check_true)

private def entry343 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,0,4)], [0, 4, 5, 6, 7], 545390592⟩

private def earlier343 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved343 : Receipt (catalogue 1) cutLedger ranks entry343.count entry343.edges :=
  earlier343.check entry343 guidedBook 3361 (by kernel_check_true) (by kernel_check_true)

private def entry344 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,0,8)], [0, 4, 5, 6, 7], 540475392⟩

private def earlier344 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved344 : Receipt (catalogue 1) cutLedger ranks entry344.count entry344.edges :=
  earlier344.check entry344 guidedBook 3371 (by kernel_check_true) (by kernel_check_true)

private def entry345 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,10),(2,0,5)], [0, 4, 5, 6, 7], 537526272⟩

private def earlier345 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved345 : Receipt (catalogue 1) cutLedger ranks entry345.count entry345.edges :=
  earlier345.check entry345 guidedBook 3375 (by kernel_check_true) (by kernel_check_true)

private theorem moved272 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved334

private theorem moved273 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved335

private theorem moved274 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved336

private theorem moved275 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved337

private theorem moved276 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved338

private theorem moved277 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved339

private theorem moved278 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,9,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved340

private theorem moved279 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,4,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved341

private theorem moved280 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,6,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved342

private theorem moved281 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved343

private theorem moved282 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved344

private theorem moved283 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,10),(2,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved345

private def entry346 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(1,0,10)], [0, 2, 4, 5, 6, 7], 469696512⟩

private def earlier346 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10851209985 (Notebook.split 10817655553 (Notebook.split 10763129601 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved281).add solved343).add solved345)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved283).add solved344).add moved282).add solved329))
    (Notebook.split 10830238465 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved272).add solved334).add solved336)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved274).add solved335).add moved273).add solved332)))
    (Notebook.split 11149005569 (Notebook.split 11014787841 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved333).add solved338).add solved341)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved276).add moved279).add solved339).add solved342))
    (Notebook.split 11350332161 (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved277).add moved280).add solved337).add solved340)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved275).add moved278).add moved269).add moved271)))

private theorem solved346 : Receipt (catalogue 1) cutLedger ranks entry346.count entry346.edges :=
  earlier346.check entry346 guidedBook 2757 (by kernel_check_true) (by kernel_check_true)

private def entry347 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,3),(2,8,2)], [0, 4, 5, 6, 7], 564068352⟩

private def earlier347 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved347 : Receipt (catalogue 1) cutLedger ranks entry347.count entry347.edges :=
  earlier347.check entry347 guidedBook 2692 (by kernel_check_true) (by kernel_check_true)

private theorem moved284 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,4),(2,1,2),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved12

private theorem moved285 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,4),(2,1,2),(4,1,3),(5,0,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved36

private theorem moved286 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,4),(2,1,2),(4,1,3),(5,0,8),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved50

private def entry348 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,4),(2,1,2),(4,1,3),(5,0,8)], [0, 6, 7], 1058537472⟩

private def earlier348 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved286

private theorem solved348 : Receipt (catalogue 1) cutLedger ranks entry348.count entry348.edges :=
  earlier348.check entry348 guidedBook 9183 (by kernel_check_true) (by kernel_check_true)

private theorem moved287 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,4),(2,1,2),(4,1,3),(5,0,7),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved69

private theorem moved288 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,4),(2,1,2),(4,1,3),(5,0,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved58

private theorem moved289 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,4),(2,1,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved348

private def entry349 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,4),(2,1,2),(4,1,8)], [0, 5, 6, 7], 840302592⟩

private def earlier349 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved349 : Receipt (catalogue 1) cutLedger ranks entry349.count entry349.edges :=
  earlier349.check entry349 guidedBook 9184 (by kernel_check_true) (by kernel_check_true)

private theorem moved290 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,4),(2,1,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved349

private def entry350 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,1,2)], [0, 4, 5, 6, 7], 690880512⟩

private def earlier350 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481264272284852993 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved349).add moved290).add solved348).add moved289)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved284).add moved288).add moved287).add moved285)

private theorem solved350 : Receipt (catalogue 1) cutLedger ranks entry350.count entry350.edges :=
  earlier350.check entry350 guidedBook 9194 (by kernel_check_true) (by kernel_check_true)

private theorem moved291 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved350

private theorem moved292 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,4),(2,1,10),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved101

private def entry351 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,4),(2,1,10)], [0, 4, 5, 6, 7], 644677632⟩

private def earlier351 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved292

private theorem solved351 : Receipt (catalogue 1) cutLedger ranks entry351.count entry351.edges :=
  earlier351.check entry351 guidedBook 9319 (by kernel_check_true) (by kernel_check_true)

private theorem moved293 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,3),(2,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved351

private theorem moved294 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,4),(2,1,3),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private def entry352 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,1,3)], [0, 4, 5, 6, 7], 649592832⟩

private def earlier352 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved294

private theorem solved352 : Receipt (catalogue 1) cutLedger ranks entry352.count entry352.edges :=
  earlier352.check entry352 guidedBook 9356 (by kernel_check_true) (by kernel_check_true)

private theorem moved295 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved352

private theorem moved296 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,4),(2,1,4),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved118

private def entry353 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,1,4)], [0, 4, 5, 6, 7], 669253632⟩

private def earlier353 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved296

private theorem solved353 : Receipt (catalogue 1) cutLedger ranks entry353.count entry353.edges :=
  earlier353.check entry353 guidedBook 9392 (by kernel_check_true) (by kernel_check_true)

private theorem moved297 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved353

private theorem moved298 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,4),(2,1,8),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved137

private def entry354 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,1,8)], [0, 4, 5, 6, 7], 641728512⟩

private def earlier354 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved298

private theorem solved354 : Receipt (catalogue 1) cutLedger ranks entry354.count entry354.edges :=
  earlier354.check entry354 guidedBook 9432 (by kernel_check_true) (by kernel_check_true)

private theorem moved299 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved354

private theorem moved300 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved354

private theorem moved301 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,4),(2,1,0),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved152

private def entry355 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,1,0)], [0, 4, 5, 6, 7], 603389952⟩

private def earlier355 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved301

private theorem solved355 : Receipt (catalogue 1) cutLedger ranks entry355.count entry355.edges :=
  earlier355.check entry355 guidedBook 9463 (by kernel_check_true) (by kernel_check_true)

private theorem moved302 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,1,0)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved355

private theorem moved303 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,4),(2,1,5),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved169

private def entry356 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,1,5)], [0, 4, 5, 6, 7], 638779392⟩

private def earlier356 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved303

private theorem solved356 : Receipt (catalogue 1) cutLedger ranks entry356.count entry356.edges :=
  earlier356.check entry356 guidedBook 9467 (by kernel_check_true) (by kernel_check_true)

private theorem moved304 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved356

private theorem moved305 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,4),(2,1,6),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved159

private def entry357 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,1,6)], [0, 4, 5, 6, 7], 638779392⟩

private def earlier357 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved305

private theorem solved357 : Receipt (catalogue 1) cutLedger ranks entry357.count entry357.edges :=
  earlier357.check entry357 guidedBook 9495 (by kernel_check_true) (by kernel_check_true)

private theorem moved306 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved357

private theorem moved307 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,4),(2,1,7),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved180

private def entry358 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,1,7)], [0, 4, 5, 6, 7], 636813312⟩

private def earlier358 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved307

private theorem solved358 : Receipt (catalogue 1) cutLedger ranks entry358.count entry358.edges :=
  earlier358.check entry358 guidedBook 9524 (by kernel_check_true) (by kernel_check_true)

private theorem moved308 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved358

private theorem moved309 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved347

private def entry359 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,3,2)], [0, 4, 5, 6, 7], 562102272⟩

private def earlier359 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved359 : Receipt (catalogue 1) cutLedger ranks entry359.count entry359.edges :=
  earlier359.check entry359 guidedBook 9550 (by kernel_check_true) (by kernel_check_true)

private theorem moved310 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved359

private def entry360 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,0,2)], [0, 4, 5, 6, 7], 582746112⟩

private def earlier360 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved360 : Receipt (catalogue 1) cutLedger ranks entry360.count entry360.edges :=
  earlier360.check entry360 guidedBook 9553 (by kernel_check_true) (by kernel_check_true)

private theorem moved311 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved360

private def entry361 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,3,4)], [0, 4, 5, 6, 7], 559153152⟩

private def earlier361 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved361 : Receipt (catalogue 1) cutLedger ranks entry361.count entry361.edges :=
  earlier361.check entry361 guidedBook 9556 (by kernel_check_true) (by kernel_check_true)

private theorem moved312 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,4,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved361

private def entry362 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,4),(2,10,4)], [0, 4, 5, 6, 7], 557678592⟩

private def earlier362 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved362 : Receipt (catalogue 1) cutLedger ranks entry362.count entry362.edges :=
  earlier362.check entry362 guidedBook 9557 (by kernel_check_true) (by kernel_check_true)

private theorem moved313 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,3),(2,10,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved362

private def entry363 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,8,4)], [0, 4, 5, 6, 7], 555220992⟩

private def earlier363 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved363 : Receipt (catalogue 1) cutLedger ranks entry363.count entry363.edges :=
  earlier363.check entry363 guidedBook 9559 (by kernel_check_true) (by kernel_check_true)

private theorem moved314 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,9,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved363

private theorem moved315 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,8,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved363

private def entry364 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,6,4)], [0, 4, 5, 6, 7], 552271872⟩

private def earlier364 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved364 : Receipt (catalogue 1) cutLedger ranks entry364.count entry364.edges :=
  earlier364.check entry364 guidedBook 9560 (by kernel_check_true) (by kernel_check_true)

private theorem moved316 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,5,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved364

private def entry365 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,5,4)], [0, 4, 5, 6, 7], 550305792⟩

private def earlier365 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved365 : Receipt (catalogue 1) cutLedger ranks entry365.count entry365.edges :=
  earlier365.check entry365 guidedBook 9561 (by kernel_check_true) (by kernel_check_true)

private theorem moved317 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,6,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved365

private def entry366 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,7,4)], [0, 4, 5, 6, 7], 548339712⟩

private def earlier366 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved366 : Receipt (catalogue 1) cutLedger ranks entry366.count entry366.edges :=
  earlier366.check entry366 guidedBook 9562 (by kernel_check_true) (by kernel_check_true)

private theorem moved318 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,7,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved366

private def entry367 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,4),(2,0,10)], [0, 4, 5, 6, 7], 545390592⟩

private def earlier367 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved367 : Receipt (catalogue 1) cutLedger ranks entry367.count entry367.edges :=
  earlier367.check entry367 guidedBook 9563 (by kernel_check_true) (by kernel_check_true)

private theorem moved319 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,3),(2,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved367

private def entry368 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,0,4)], [0, 4, 5, 6, 7], 568983552⟩

private def earlier368 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved368 : Receipt (catalogue 1) cutLedger ranks entry368.count entry368.edges :=
  earlier368.check entry368 guidedBook 9565 (by kernel_check_true) (by kernel_check_true)

private theorem moved320 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved368

private def entry369 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,0,8)], [0, 4, 5, 6, 7], 542441472⟩

private def earlier369 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved369 : Receipt (catalogue 1) cutLedger ranks entry369.count entry369.edges :=
  earlier369.check entry369 guidedBook 9567 (by kernel_check_true) (by kernel_check_true)

private theorem moved321 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved369

private theorem moved322 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved369

private def entry370 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,0,5)], [0, 4, 5, 6, 7], 539492352⟩

private def earlier370 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved370 : Receipt (catalogue 1) cutLedger ranks entry370.count entry370.edges :=
  earlier370.check entry370 guidedBook 9568 (by kernel_check_true) (by kernel_check_true)

private theorem moved323 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved370

private def entry371 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,0,6)], [0, 4, 5, 6, 7], 539492352⟩

private def earlier371 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved371 : Receipt (catalogue 1) cutLedger ranks entry371.count entry371.edges :=
  earlier371.check entry371 guidedBook 9569 (by kernel_check_true) (by kernel_check_true)

private theorem moved324 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved371

private def entry372 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,0,7)], [0, 4, 5, 6, 7], 537526272⟩

private def earlier372 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved372 : Receipt (catalogue 1) cutLedger ranks entry372.count entry372.edges :=
  earlier372.check entry372 guidedBook 9570 (by kernel_check_true) (by kernel_check_true)

private theorem moved325 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved372

private def entry373 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,0,3)], [0, 2, 4, 5, 6, 7], 469696512⟩

private def earlier373 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10834418433 (Notebook.split 10779892481 (Notebook.split 10763115265 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved311).add moved320).add moved324)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved323).add moved325).add moved322).add moved321))
    (Notebook.split 10817641217 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved319).add moved302).add moved291)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved297).add moved295).add moved306).add moved304)))
    (Notebook.split 11153185537 (Notebook.split 10847001345 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved308).add moved300).add moved299)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved293).add moved310).add moved312).add moved316))
    (Notebook.split 11287403265 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved317).add moved318).add solved347)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved315).add moved309).add moved314).add moved313)))

private theorem solved373 : Receipt (catalogue 1) cutLedger ranks entry373.count entry373.edges :=
  earlier373.check entry373 guidedBook 2686 (by kernel_check_true) (by kernel_check_true)

private theorem moved326 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved14

private def entry374 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,3),(2,1,2),(4,1,3),(5,0,4),(7,0,8)], [0, 6], 1267924992⟩

private def earlier374 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved374 : Receipt (catalogue 1) cutLedger ranks entry374.count entry374.edges :=
  earlier374.check entry374 guidedBook 9571 (by kernel_check_true) (by kernel_check_true)

private theorem moved327 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,4),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved374

private def entry375 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,6),(2,1,2),(4,1,3),(5,0,4),(7,0,8)], [0, 6], 1266450432⟩

private def earlier375 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved375 : Receipt (catalogue 1) cutLedger ranks entry375.count entry375.edges :=
  earlier375.check entry375 guidedBook 9573 (by kernel_check_true) (by kernel_check_true)

private theorem moved328 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,4),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved375

private def entry376 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,4),(7,0,8)], [0, 6], 1263501312⟩

private def earlier376 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved376 : Receipt (catalogue 1) cutLedger ranks entry376.count entry376.edges :=
  earlier376.check entry376 guidedBook 4140 (by kernel_check_true) (by kernel_check_true)

private theorem moved329 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,4),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved376

private def entry377 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,4),(7,0,8)], [0, 6], 1264484352⟩

private def earlier377 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved377 : Receipt (catalogue 1) cutLedger ranks entry377.count entry377.edges :=
  earlier377.check entry377 guidedBook 4455 (by kernel_check_true) (by kernel_check_true)

private theorem moved330 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,4),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved377

private theorem moved331 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved37

private theorem moved332 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,2),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved42

private theorem moved333 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,9),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved51

private theorem moved334 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,8),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved52

private theorem moved335 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,7),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved70

private theorem moved336 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved59

private theorem moved337 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,5),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved76

private def entry378 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,8),(2,1,2),(4,1,3)], [0, 5, 6, 7], 909115392⟩

private def earlier378 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481334641029038849 (Notebook.split 138481281864470905601 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved327).add moved332).add moved326)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved337).add moved336).add moved335))
    (Notebook.split 138553321866322789121 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved334).add moved333).add moved331)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved329).add moved330).add moved328).add solved320))

private theorem solved378 : Receipt (catalogue 1) cutLedger ranks entry378.count entry378.edges :=
  earlier378.check entry378 guidedBook 3622 (by kernel_check_true) (by kernel_check_true)

private theorem moved338 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,8),(2,1,2),(4,1,10),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved228

private def entry379 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,3),(4,1,3),(5,0,4),(7,0,8)], [0, 6], 1267924992⟩

private def earlier379 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved379 : Receipt (catalogue 1) cutLedger ranks entry379.count entry379.edges :=
  earlier379.check entry379 guidedBook 9575 (by kernel_check_true) (by kernel_check_true)

private theorem moved339 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,2),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved379

private theorem moved340 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,9),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved245

private theorem moved341 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,8),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved246

private def entry380 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,6),(4,1,3),(5,0,4),(7,0,8)], [0, 6], 1266941952⟩

private def earlier380 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved380 : Receipt (catalogue 1) cutLedger ranks entry380.count entry380.edges :=
  earlier380.check entry380 guidedBook 9577 (by kernel_check_true) (by kernel_check_true)

private theorem moved342 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,7),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved380

private theorem moved343 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,5),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved259

private theorem moved344 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,2),(4,1,6),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved268

private def entry381 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,8),(2,1,2)], [0, 4, 5, 6, 7], 686948352⟩

private def earlier381 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481264306644599553 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved378).add moved339).add moved343).add moved344)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved342).add moved341).add moved340).add moved338)

private theorem solved381 : Receipt (catalogue 1) cutLedger ranks entry381.count entry381.edges :=
  earlier381.check entry381 guidedBook 3621 (by kernel_check_true) (by kernel_check_true)

private theorem moved345 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,8),(2,1,10),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved102

private theorem moved346 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,4),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved119

private def entry382 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,8),(2,1,4)], [0, 4, 5, 6, 7], 641728512⟩

private def earlier382 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved346

private theorem solved382 : Receipt (catalogue 1) cutLedger ranks entry382.count entry382.edges :=
  earlier382.check entry382 guidedBook 3774 (by kernel_check_true) (by kernel_check_true)

private theorem moved347 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,9),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved138

private theorem moved348 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,8),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved139

private def entry383 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,8),(2,1,8)], [0, 4, 5, 6, 7], 659423232⟩

private def earlier383 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved348

private theorem solved383 : Receipt (catalogue 1) cutLedger ranks entry383.count entry383.edges :=
  earlier383.check entry383 guidedBook 3860 (by kernel_check_true) (by kernel_check_true)

private theorem moved349 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,0),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved153

private theorem moved350 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,6),(5,0,4),(4,1,3),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved160

private def entry384 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,8),(2,1,6)], [0, 4, 5, 6, 7], 633864192⟩

private def earlier384 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved350

private theorem solved384 : Receipt (catalogue 1) cutLedger ranks entry384.count entry384.edges :=
  earlier384.check entry384 guidedBook 3979 (by kernel_check_true) (by kernel_check_true)

private theorem moved351 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,7),(5,0,4),(4,1,3),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved181

private def entry385 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,8),(2,3,2)], [0, 4, 5, 6, 7], 560136192⟩

private def earlier385 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved385 : Receipt (catalogue 1) cutLedger ranks entry385.count entry385.edges :=
  earlier385.check entry385 guidedBook 4044 (by kernel_check_true) (by kernel_check_true)

private def entry386 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,8),(2,5,2)], [0, 4, 5, 6, 7], 561119232⟩

private def earlier386 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved386 : Receipt (catalogue 1) cutLedger ranks entry386.count entry386.edges :=
  earlier386.check entry386 guidedBook 4052 (by kernel_check_true) (by kernel_check_true)

private def entry387 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,8),(2,3,8)], [0, 4, 5, 6, 7], 547356672⟩

private def earlier387 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved387 : Receipt (catalogue 1) cutLedger ranks entry387.count entry387.edges :=
  earlier387.check entry387 guidedBook 4083 (by kernel_check_true) (by kernel_check_true)

private def entry388 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,8),(2,5,8)], [0, 4, 5, 6, 7], 544407552⟩

private def earlier388 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved388 : Receipt (catalogue 1) cutLedger ranks entry388.count entry388.edges :=
  earlier388.check entry388 guidedBook 4109 (by kernel_check_true) (by kernel_check_true)

private def entry389 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,8),(2,0,4)], [0, 4, 5, 6, 7], 542441472⟩

private def earlier389 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved389 : Receipt (catalogue 1) cutLedger ranks entry389.count entry389.edges :=
  earlier389.check entry389 guidedBook 4116 (by kernel_check_true) (by kernel_check_true)

private def entry390 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,8),(2,0,5)], [0, 4, 5, 6, 7], 534577152⟩

private def earlier390 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved390 : Receipt (catalogue 1) cutLedger ranks entry390.count entry390.edges :=
  earlier390.check entry390 guidedBook 4128 (by kernel_check_true) (by kernel_check_true)

private def entry391 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,8),(2,1,10)], [0, 4, 5, 6, 7], 639762432⟩

private def earlier391 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved345

private theorem solved391 : Receipt (catalogue 1) cutLedger ranks entry391.count entry391.edges :=
  earlier391.check entry391 guidedBook 3805 (by kernel_check_true) (by kernel_check_true)

private theorem moved352 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved382

private theorem moved353 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved384

private theorem moved354 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved385

private theorem moved355 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved386

private theorem moved356 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,4,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved387

private theorem moved357 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,6,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved388

private theorem moved358 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved389

private theorem moved359 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,8),(2,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved390

private def entry392 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,0,8)], [0, 2, 4, 5, 6, 7], 466747392⟩

private def earlier392 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10947674881 (Notebook.split 10817651457 (Notebook.split 10758931201 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved358).add solved389)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved390).add moved359).add solved381))
    (Notebook.split 10830234369 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved352).add solved382).add moved353)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved384).add solved383).add solved391)))
    (Notebook.split 11107058433 (Notebook.split 11014783745 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved385).add solved387)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved354).add moved356).add solved386))
    (Notebook.split 138477026625643365121 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved388).add moved355).add moved357)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved351).add moved349).add moved347)))

private theorem solved392 : Receipt (catalogue 1) cutLedger ranks entry392.count entry392.edges :=
  earlier392.check entry392 guidedBook 3620 (by kernel_check_true) (by kernel_check_true)

private def entry393 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,1),(2,1,2),(4,1,3),(5,0,8)], [0, 6, 7], 1037893632⟩

private def earlier393 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved393 : Receipt (catalogue 1) cutLedger ranks entry393.count entry393.edges :=
  earlier393.check entry393 guidedBook 3396 (by kernel_check_true) (by kernel_check_true)

private theorem moved360 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,1),(2,1,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved393

private def entry394 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,1),(2,1,2),(4,1,8)], [0, 5, 6, 7], 821624832⟩

private def earlier394 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved394 : Receipt (catalogue 1) cutLedger ranks entry394.count entry394.edges :=
  earlier394.check entry394 guidedBook 3426 (by kernel_check_true) (by kernel_check_true)

private theorem moved361 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,1),(2,1,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved394

private def entry395 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,1),(2,1,2)], [0, 4, 5, 6, 7], 656474112⟩

private def earlier395 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 58696494169459457 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved394).add moved361)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved393).add moved360).add solved28)

private theorem solved395 : Receipt (catalogue 1) cutLedger ranks entry395.count entry395.edges :=
  earlier395.check entry395 guidedBook 3381 (by kernel_check_true) (by kernel_check_true)

private def entry396 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,1),(2,1,4)], [0, 4, 5, 6, 7], 603389952⟩

private def earlier396 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved123

private theorem solved396 : Receipt (catalogue 1) cutLedger ranks entry396.count entry396.edges :=
  earlier396.check entry396 guidedBook 3453 (by kernel_check_true) (by kernel_check_true)

private def entry397 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,1),(2,1,8)], [0, 4, 5, 6, 7], 600440832⟩

private def earlier397 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved142

private theorem solved397 : Receipt (catalogue 1) cutLedger ranks entry397.count entry397.edges :=
  earlier397.check entry397 guidedBook 3483 (by kernel_check_true) (by kernel_check_true)

private def entry398 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,1),(2,1,5)], [0, 4, 5, 6, 7], 596508672⟩

private def earlier398 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add solved171

private theorem solved398 : Receipt (catalogue 1) cutLedger ranks entry398.count entry398.edges :=
  earlier398.check entry398 guidedBook 3499 (by kernel_check_true) (by kernel_check_true)

private def entry399 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,1),(2,8,2)], [0, 4, 5, 6, 7], 562102272⟩

private def earlier399 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved399 : Receipt (catalogue 1) cutLedger ranks entry399.count entry399.edges :=
  earlier399.check entry399 guidedBook 3531 (by kernel_check_true) (by kernel_check_true)

private def entry400 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,1),(2,3,2)], [0, 4, 5, 6, 7], 562102272⟩

private def earlier400 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved400 : Receipt (catalogue 1) cutLedger ranks entry400.count entry400.edges :=
  earlier400.check entry400 guidedBook 3528 (by kernel_check_true) (by kernel_check_true)

private def entry401 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,1),(2,5,2)], [0, 4, 5, 6, 7], 559153152⟩

private def earlier401 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved401 : Receipt (catalogue 1) cutLedger ranks entry401.count entry401.edges :=
  earlier401.check entry401 guidedBook 3534 (by kernel_check_true) (by kernel_check_true)

private def entry402 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,1),(2,3,4)], [0, 4, 5, 6, 7], 522780672⟩

private def earlier402 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved402 : Receipt (catalogue 1) cutLedger ranks entry402.count entry402.edges :=
  earlier402.check entry402 guidedBook 3545 (by kernel_check_true) (by kernel_check_true)

private theorem moved362 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,1),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved396

private theorem moved363 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,1),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved397

private theorem moved364 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,1),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved398

private theorem moved365 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,1),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved399

private theorem moved366 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,1),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved400

private theorem moved367 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,1),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved401

private theorem moved368 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,1),(2,4,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved402

private def entry403 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,0,1)], [0, 2, 4, 5, 6, 7], 452984832⟩

private def earlier403 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10956049153 (Notebook.split 10830220033 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved395).add moved362).add solved396).add solved398)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved364).add solved397).add moved363).add solved400))
    (Notebook.split 11148987137 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved402).add moved366).add moved368).add solved401)
    (Notebook.split 11350313729 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved367).add solved399)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved365).add solved184).add solved105)))

private theorem solved403 : Receipt (catalogue 1) cutLedger ranks entry403.count entry403.edges :=
  earlier403.check entry403 guidedBook 3380 (by kernel_check_true) (by kernel_check_true)

private def entry404 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,4),(7,0,6)], [0, 6], 1263009792⟩

private def earlier404 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved404 : Receipt (catalogue 1) cutLedger ranks entry404.count entry404.edges :=
  earlier404.check entry404 guidedBook 4146 (by kernel_check_true) (by kernel_check_true)

private theorem moved369 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved16

private def entry405 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,3),(2,1,2),(4,1,3),(5,0,4),(7,0,5)], [0, 6], 1266941952⟩

private def earlier405 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved405 : Receipt (catalogue 1) cutLedger ranks entry405.count entry405.edges :=
  earlier405.check entry405 guidedBook 9579 (by kernel_check_true) (by kernel_check_true)

private theorem moved370 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,4),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved405

private theorem moved371 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved376

private theorem moved372 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved38

private theorem moved373 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,2),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved43

private theorem moved374 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,8),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved53

private def entry406 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,8)], [0, 6, 7], 1063944192⟩

private def earlier406 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved374

private theorem solved406 : Receipt (catalogue 1) cutLedger ranks entry406.count entry406.edges :=
  earlier406.check entry406 guidedBook 4154 (by kernel_check_true) (by kernel_check_true)

private theorem moved375 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved60

private theorem moved376 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved406

private def entry407 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,5),(2,1,2),(4,1,3)], [0, 5, 6, 7], 907149312⟩

private def earlier407 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481299456656943873 (Notebook.split 138445235475265891073 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved406).add moved376)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved370).add moved373).add moved369))
    (Notebook.split 138661408257379674881 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved375).add moved372).add solved404)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved376).add moved371).add solved322))

private theorem solved407 : Receipt (catalogue 1) cutLedger ranks entry407.count entry407.edges :=
  earlier407.check entry407 guidedBook 4135 (by kernel_check_true) (by kernel_check_true)

private theorem moved377 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,5),(2,1,2),(4,1,10),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved229

private def entry408 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,3),(4,1,3),(5,0,4),(7,0,5)], [0, 6], 1266941952⟩

private def earlier408 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved408 : Receipt (catalogue 1) cutLedger ranks entry408.count entry408.edges :=
  earlier408.check entry408 guidedBook 9581 (by kernel_check_true) (by kernel_check_true)

private theorem moved378 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,2),(4,1,2),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved408

private theorem moved379 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,2),(4,1,8),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved247

private def entry409 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,5),(2,1,2),(4,1,8)], [0, 5, 6, 7], 847183872⟩

private def earlier409 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved379

private theorem solved409 : Receipt (catalogue 1) cutLedger ranks entry409.count entry409.edges :=
  earlier409.check entry409 guidedBook 4213 (by kernel_check_true) (by kernel_check_true)

private def entry410 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,6),(4,1,3),(5,0,4),(7,0,5)], [0, 6], 1264975872⟩

private def earlier410 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved410 : Receipt (catalogue 1) cutLedger ranks entry410.count entry410.edges :=
  earlier410.check entry410 guidedBook 9583 (by kernel_check_true) (by kernel_check_true)

private theorem moved380 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,2),(4,1,7),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved410

private theorem moved381 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,2),(4,1,6),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved269

private theorem moved382 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved409

private def entry411 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,5),(2,1,2)], [0, 4, 5, 6, 7], 683999232⟩

private def earlier411 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481264263694920449 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved407).add solved409).add moved382)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved378).add moved381).add moved380).add moved377)

private theorem solved411 : Receipt (catalogue 1) cutLedger ranks entry411.count entry411.edges :=
  earlier411.check entry411 guidedBook 4134 (by kernel_check_true) (by kernel_check_true)

private theorem moved383 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,4),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved121

private theorem moved384 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,0),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved154

private theorem moved385 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,6),(5,0,4),(4,1,3),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved162

private def entry412 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,5),(2,8,2)], [0, 4, 5, 6, 7], 561119232⟩

private def earlier412 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved412 : Receipt (catalogue 1) cutLedger ranks entry412.count entry412.edges :=
  earlier412.check entry412 guidedBook 4365 (by kernel_check_true) (by kernel_check_true)

private def entry413 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,5),(2,8,5)], [0, 4, 5, 6, 7], 546373632⟩

private def earlier413 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved413 : Receipt (catalogue 1) cutLedger ranks entry413.count entry413.edges :=
  earlier413.check entry413 guidedBook 4411 (by kernel_check_true) (by kernel_check_true)

private def entry414 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,5),(2,0,8)], [0, 4, 5, 6, 7], 534577152⟩

private def earlier414 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved414 : Receipt (catalogue 1) cutLedger ranks entry414.count entry414.edges :=
  earlier414.check entry414 guidedBook 4438 (by kernel_check_true) (by kernel_check_true)

private theorem moved386 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,6),(2,1,10),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved103

private def entry415 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,0,6),(2,1,10)], [0, 4, 5, 6, 7], 636813312⟩

private def earlier415 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved386

private theorem solved415 : Receipt (catalogue 1) cutLedger ranks entry415.count entry415.edges :=
  earlier415.check entry415 guidedBook 9585 (by kernel_check_true) (by kernel_check_true)

private theorem moved387 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,5),(2,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved415

private theorem moved388 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,6),(2,1,4),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved120

private def entry416 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,6),(2,1,4)], [0, 4, 5, 6, 7], 638779392⟩

private def earlier416 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved388

private theorem solved416 : Receipt (catalogue 1) cutLedger ranks entry416.count entry416.edges :=
  earlier416.check entry416 guidedBook 9622 (by kernel_check_true) (by kernel_check_true)

private theorem moved389 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved416

private theorem moved390 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,6),(2,1,8),(5,0,4),(4,1,3),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved140

private def entry417 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,6),(2,1,8)], [0, 4, 5, 6, 7], 633864192⟩

private def earlier417 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved390

private theorem solved417 : Receipt (catalogue 1) cutLedger ranks entry417.count entry417.edges :=
  earlier417.check entry417 guidedBook 9650 (by kernel_check_true) (by kernel_check_true)

private theorem moved391 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved417

private theorem moved392 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved417

private theorem moved393 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,6),(2,1,6),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved161

private def entry418 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,6),(2,1,6),(4,1,3),(5,0,8)], [0, 6, 7], 1032978432⟩

private def earlier418 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved418 : Receipt (catalogue 1) cutLedger ranks entry418.count entry418.edges :=
  earlier418.check entry418 guidedBook 9681 (by kernel_check_true) (by kernel_check_true)

private theorem moved394 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,6),(2,1,6),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved418

private def entry419 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,6),(2,1,6),(4,1,8)], [0, 5, 6, 7], 822607872⟩

private def earlier419 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved419 : Receipt (catalogue 1) cutLedger ranks entry419.count entry419.edges :=
  earlier419.check entry419 guidedBook 9683 (by kernel_check_true) (by kernel_check_true)

private theorem moved395 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,6),(2,1,6),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved419

private def entry420 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,6),(2,1,6)], [0, 4, 5, 6, 7], 653524992⟩

private def earlier420 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 58696494186246913 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved419).add moved395)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved418).add moved394).add moved393)

private theorem solved420 : Receipt (catalogue 1) cutLedger ranks entry420.count entry420.edges :=
  earlier420.check entry420 guidedBook 9686 (by kernel_check_true) (by kernel_check_true)

private theorem moved396 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved420

private theorem moved397 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,6),(2,1,7),(5,0,4),(4,1,3),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved182

private def entry421 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,6),(2,1,7)], [0, 4, 5, 6, 7], 627965952⟩

private def earlier421 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved397

private theorem solved421 : Receipt (catalogue 1) cutLedger ranks entry421.count entry421.edges :=
  earlier421.check entry421 guidedBook 9745 (by kernel_check_true) (by kernel_check_true)

private theorem moved398 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved421

private theorem moved399 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved412

private theorem moved400 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,9,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved413

private def entry422 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,6),(2,3,6)], [0, 4, 5, 6, 7], 544407552⟩

private def earlier422 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved422 : Receipt (catalogue 1) cutLedger ranks entry422.count entry422.edges :=
  earlier422.check entry422 guidedBook 9774 (by kernel_check_true) (by kernel_check_true)

private theorem moved401 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,4,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved422

private def entry423 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,6),(2,0,4)], [0, 4, 5, 6, 7], 539492352⟩

private def earlier423 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved423 : Receipt (catalogue 1) cutLedger ranks entry423.count entry423.edges :=
  earlier423.check entry423 guidedBook 9776 (by kernel_check_true) (by kernel_check_true)

private theorem moved402 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved423

private def entry424 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,6),(2,7,6)], [0, 4, 5, 6, 7], 536543232⟩

private def earlier424 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved424 : Receipt (catalogue 1) cutLedger ranks entry424.count entry424.edges :=
  earlier424.check entry424 guidedBook 9777 (by kernel_check_true) (by kernel_check_true)

private theorem moved403 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,7,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved424

private theorem moved404 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved414

private def entry425 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,0,5)], [0, 2, 4, 5, 6, 7], 462815232⟩

private def earlier425 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10847005441 (Notebook.split 10817645313 (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved402).add solved414).add moved404).add solved411)
    (Notebook.split 10834422529 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved389).add moved396)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved398).add moved392).add moved391)))
    (Notebook.split 11350321921 (Notebook.split 11228687105 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved387).add moved401)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved403).add solved412).add solved413))
    (Notebook.split 138477026625639164673 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved399).add moved400)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved385).add moved384).add moved383)))

private theorem solved425 : Receipt (catalogue 1) cutLedger ranks entry425.count entry425.edges :=
  earlier425.check entry425 guidedBook 4133 (by kernel_check_true) (by kernel_check_true)

private theorem moved405 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved18

private theorem moved406 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved377

private theorem moved407 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,4),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved404

private theorem moved408 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved39

private theorem moved409 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,8),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved54

private def entry426 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,8)], [0, 6, 7], 1062961152⟩

private def earlier426 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved409

private theorem solved426 : Receipt (catalogue 1) cutLedger ranks entry426.count entry426.edges :=
  earlier426.check entry426 guidedBook 4469 (by kernel_check_true) (by kernel_check_true)

private theorem moved410 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved61

private theorem moved411 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved426

private theorem moved412 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,7),(2,1,2),(4,1,10),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved230

private theorem moved413 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,2),(4,1,8),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved248

private def entry427 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,7),(2,1,2),(4,1,8)], [0, 5, 6, 7], 845217792⟩

private def earlier427 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved413

private theorem solved427 : Receipt (catalogue 1) cutLedger ranks entry427.count entry427.edges :=
  earlier427.check entry427 guidedBook 4530 (by kernel_check_true) (by kernel_check_true)

private theorem moved414 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,2),(4,1,5),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved260

private theorem moved415 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved427

private def entry428 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,7),(2,1,2)], [0, 4, 5, 6, 7], 682033152⟩

private def earlier428 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 138481264332414401281 (Notebook.split 58714086355516161 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved427).add moved415).add solved426)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved411).add moved405).add moved414))
    (Notebook.split 138553321866322787073 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved412).add moved410).add moved408)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved407).add solved377).add moved406).add solved323))

private theorem solved428 : Receipt (catalogue 1) cutLedger ranks entry428.count entry428.edges :=
  earlier428.check entry428 guidedBook 4448 (by kernel_check_true) (by kernel_check_true)

private theorem moved416 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,0,7),(2,1,10),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved104

private theorem moved417 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,4),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved122

private def entry429 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,7),(2,1,4)], [0, 4, 5, 6, 7], 636813312⟩

private def earlier429 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved417

private theorem solved429 : Receipt (catalogue 1) cutLedger ranks entry429.count entry429.edges :=
  earlier429.check entry429 guidedBook 4599 (by kernel_check_true) (by kernel_check_true)

private theorem moved418 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,8),(5,0,4),(4,1,3),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved141

private def entry430 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,7),(2,1,8)], [0, 4, 5, 6, 7], 633864192⟩

private def earlier430 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved418

private theorem solved430 : Receipt (catalogue 1) cutLedger ranks entry430.count entry430.edges :=
  earlier430.check entry430 guidedBook 4677 (by kernel_check_true) (by kernel_check_true)

private theorem moved419 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,0),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved155

private theorem moved420 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,6),(5,0,4),(4,1,3),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved163

private def entry431 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,7),(2,1,6)], [0, 4, 5, 6, 7], 627965952⟩

private def earlier431 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved420

private theorem solved431 : Receipt (catalogue 1) cutLedger ranks entry431.count entry431.edges :=
  earlier431.check entry431 guidedBook 4708 (by kernel_check_true) (by kernel_check_true)

private theorem moved421 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,7),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved183

private def entry432 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,7),(2,1,7),(4,1,3),(5,0,8)], [0, 6, 7], 1031995392⟩

private def earlier432 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved432 : Receipt (catalogue 1) cutLedger ranks entry432.count entry432.edges :=
  earlier432.check entry432 guidedBook 4746 (by kernel_check_true) (by kernel_check_true)

private theorem moved422 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,7),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved432

private def entry433 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,7),(2,1,7),(4,1,8)], [0, 5, 6, 7], 821624832⟩

private def earlier433 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved433 : Receipt (catalogue 1) cutLedger ranks entry433.count entry433.edges :=
  earlier433.check entry433 guidedBook 4773 (by kernel_check_true) (by kernel_check_true)

private theorem moved423 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,7),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved433

private def entry434 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,7),(2,1,7)], [0, 4, 5, 6, 7], 653524992⟩

private def earlier434 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 58696494190443265 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved433).add moved423)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved432).add moved422).add moved421)

private theorem solved434 : Receipt (catalogue 1) cutLedger ranks entry434.count entry434.edges :=
  earlier434.check entry434 guidedBook 4737 (by kernel_check_true) (by kernel_check_true)

private def entry435 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,7),(2,8,2)], [0, 4, 5, 6, 7], 565051392⟩

private def earlier435 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved435 : Receipt (catalogue 1) cutLedger ranks entry435.count entry435.edges :=
  earlier435.check entry435 guidedBook 4801 (by kernel_check_true) (by kernel_check_true)

private def entry436 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,7),(2,3,2)], [0, 4, 5, 6, 7], 559153152⟩

private def earlier436 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved436 : Receipt (catalogue 1) cutLedger ranks entry436.count entry436.edges :=
  earlier436.check entry436 guidedBook 4798 (by kernel_check_true) (by kernel_check_true)

private def entry437 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,7),(2,5,2)], [0, 4, 5, 6, 7], 558170112⟩

private def earlier437 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved437 : Receipt (catalogue 1) cutLedger ranks entry437.count entry437.edges :=
  earlier437.check entry437 guidedBook 4804 (by kernel_check_true) (by kernel_check_true)

private def entry438 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,7),(2,8,7)], [0, 4, 5, 6, 7], 551288832⟩

private def earlier438 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved438 : Receipt (catalogue 1) cutLedger ranks entry438.count entry438.edges :=
  earlier438.check entry438 guidedBook 4819 (by kernel_check_true) (by kernel_check_true)

private def entry439 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,7),(2,3,7)], [0, 4, 5, 6, 7], 546373632⟩

private def earlier439 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved439 : Receipt (catalogue 1) cutLedger ranks entry439.count entry439.edges :=
  earlier439.check entry439 guidedBook 4837 (by kernel_check_true) (by kernel_check_true)

private def entry440 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,7),(2,0,4)], [0, 4, 5, 6, 7], 537526272⟩

private def earlier440 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved440 : Receipt (catalogue 1) cutLedger ranks entry440.count entry440.edges :=
  earlier440.check entry440 guidedBook 4866 (by kernel_check_true) (by kernel_check_true)

private def entry441 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,7),(2,5,7)], [0, 4, 5, 6, 7], 540475392⟩

private def earlier441 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved441 : Receipt (catalogue 1) cutLedger ranks entry441.count entry441.edges :=
  earlier441.check entry441 guidedBook 4869 (by kernel_check_true) (by kernel_check_true)

private def entry442 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,7),(2,0,8)], [0, 4, 5, 6, 7], 533594112⟩

private def earlier442 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved442 : Receipt (catalogue 1) cutLedger ranks entry442.count entry442.edges :=
  earlier442.check entry442 guidedBook 4871 (by kernel_check_true) (by kernel_check_true)

private def entry443 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,7),(2,0,5)], [0, 4, 5, 6, 7], 528678912⟩

private def earlier443 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved443 : Receipt (catalogue 1) cutLedger ranks entry443.count entry443.edges :=
  earlier443.check entry443 guidedBook 4873 (by kernel_check_true) (by kernel_check_true)

private theorem moved424 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved429

private theorem moved425 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved430

private theorem moved426 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved431

private theorem moved427 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved435

private theorem moved428 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved436

private theorem moved429 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved437

private theorem moved430 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,9,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved438

private theorem moved431 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,4,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved439

private theorem moved432 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved440

private theorem moved433 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,6,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved441

private theorem moved434 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved442

private theorem moved435 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,7),(2,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved443

private def entry444 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,0,7)], [0, 2, 4, 5, 6, 7], 460849152⟩

private def earlier444 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10947672833 (Notebook.split 10817649409 (Notebook.split 10763123457 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved432).add solved440).add solved443)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved435).add solved442).add moved434).add solved428))
    (Notebook.split 10830232321 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved424).add solved429).add moved426)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved431).add solved434).add solved430).add moved425)))
    (Notebook.split 11169970945 (Notebook.split 11035753217 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved436).add solved439).add moved428)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved431).add solved437).add solved441).add moved429))
    (Notebook.split 11350326017 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved433).add solved435).add solved438)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved427).add moved430).add moved419).add moved416)))

private theorem solved444 : Receipt (catalogue 1) cutLedger ranks entry444.count entry444.edges :=
  earlier444.check entry444 guidedBook 4447 (by kernel_check_true) (by kernel_check_true)

private theorem moved436 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,10,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved20

private def entry445 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(1,10,2),(2,1,2),(4,1,3),(5,0,8)], [0, 6, 7], 1039859712⟩

private def earlier445 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved445 : Receipt (catalogue 1) cutLedger ranks entry445.count entry445.edges :=
  earlier445.check entry445 guidedBook 4890 (by kernel_check_true) (by kernel_check_true)

private theorem moved437 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,10,2),(2,1,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved445

private def entry446 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(1,10,2),(2,1,2),(4,1,8)], [0, 5, 6, 7], 820150272⟩

private def earlier446 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved446 : Receipt (catalogue 1) cutLedger ranks entry446.count entry446.edges :=
  earlier446.check entry446 guidedBook 4919 (by kernel_check_true) (by kernel_check_true)

private theorem moved438 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,10,2),(2,1,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved446

private def entry447 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,10,2),(2,1,2)], [0, 4, 5, 6, 7], 653033472⟩

private def earlier447 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 58696494169789185 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved446).add moved438)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved445).add moved437).add moved436)

private theorem solved447 : Receipt (catalogue 1) cutLedger ranks entry447.count entry447.edges :=
  earlier447.check entry447 guidedBook 4878 (by kernel_check_true) (by kernel_check_true)

private def entry448 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,10,2),(2,1,3)], [0, 4, 5, 6, 7], 566034432⟩

private def earlier448 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved448 : Receipt (catalogue 1) cutLedger ranks entry448.count entry448.edges :=
  earlier448.check entry448 guidedBook 4943 (by kernel_check_true) (by kernel_check_true)

private def entry449 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,10,2),(2,1,8)], [0, 4, 5, 6, 7], 564559872⟩

private def earlier449 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved449 : Receipt (catalogue 1) cutLedger ranks entry449.count entry449.edges :=
  earlier449.check entry449 guidedBook 4954 (by kernel_check_true) (by kernel_check_true)

private def entry450 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,10,2),(2,1,5)], [0, 4, 5, 6, 7], 564068352⟩

private def earlier450 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved450 : Receipt (catalogue 1) cutLedger ranks entry450.count entry450.edges :=
  earlier450.check entry450 guidedBook 4957 (by kernel_check_true) (by kernel_check_true)

private def entry451 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,10,2),(2,8,2)], [0, 4, 5, 6, 7], 547848192⟩

private def earlier451 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved451 : Receipt (catalogue 1) cutLedger ranks entry451.count entry451.edges :=
  earlier451.check entry451 guidedBook 4971 (by kernel_check_true) (by kernel_check_true)

private def entry452 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,10,2),(2,3,2)], [0, 4, 5, 6, 7], 548831232⟩

private def earlier452 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved452 : Receipt (catalogue 1) cutLedger ranks entry452.count entry452.edges :=
  earlier452.check entry452 guidedBook 4969 (by kernel_check_true) (by kernel_check_true)

private def entry453 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,10,2),(2,5,2)], [0, 4, 5, 6, 7], 542441472⟩

private def earlier453 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved453 : Receipt (catalogue 1) cutLedger ranks entry453.count entry453.edges :=
  earlier453.check entry453 guidedBook 4974 (by kernel_check_true) (by kernel_check_true)

private theorem moved439 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,10,2),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved448

private theorem moved440 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,10,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved449

private theorem moved441 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,10,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved450

private theorem moved442 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,10,2),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved451

private theorem moved443 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,10,2),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved452

private theorem moved444 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,10,2),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved453

private def entry454 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(1,10,2)], [0, 2, 4, 5, 6, 7], 415137792⟩

private def earlier454 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10843132673 (Notebook.split 10826355457 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved447).add solved448).add moved439)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved450).add moved441).add solved449))
    (Notebook.split 11082208001 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved440).add solved452).add moved443)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved453).add moved444).add solved451).add moved442))

private theorem solved454 : Receipt (catalogue 1) cutLedger ranks entry454.count entry454.edges :=
  earlier454.check entry454 guidedBook 4877 (by kernel_check_true) (by kernel_check_true)

private theorem moved445 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,8,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved21

private def entry455 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,8,2),(2,1,2)], [0, 4, 5, 6, 7], 648609792⟩

private def earlier455 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved445

private theorem solved455 : Receipt (catalogue 1) cutLedger ranks entry455.count entry455.edges :=
  earlier455.check entry455 guidedBook 5082 (by kernel_check_true) (by kernel_check_true)

private def entry456 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,8,2),(2,1,3)], [0, 4, 5, 6, 7], 564068352⟩

private def earlier456 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved456 : Receipt (catalogue 1) cutLedger ranks entry456.count entry456.edges :=
  earlier456.check entry456 guidedBook 5135 (by kernel_check_true) (by kernel_check_true)

private def entry457 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,8,2),(2,1,5)], [0, 4, 5, 6, 7], 561119232⟩

private def earlier457 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved457 : Receipt (catalogue 1) cutLedger ranks entry457.count entry457.edges :=
  earlier457.check entry457 guidedBook 5149 (by kernel_check_true) (by kernel_check_true)

private def entry458 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,8,2),(2,3,2)], [0, 4, 5, 6, 7], 543424512⟩

private def earlier458 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved458 : Receipt (catalogue 1) cutLedger ranks entry458.count entry458.edges :=
  earlier458.check entry458 guidedBook 5158 (by kernel_check_true) (by kernel_check_true)

private def entry459 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,8,2),(2,5,2)], [0, 4, 5, 6, 7], 537526272⟩

private def earlier459 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved459 : Receipt (catalogue 1) cutLedger ranks entry459.count entry459.edges :=
  earlier459.check entry459 guidedBook 5165 (by kernel_check_true) (by kernel_check_true)

private theorem moved446 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,8,2),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved456

private theorem moved447 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,8,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved457

private theorem moved448 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,8,2),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved458

private theorem moved449 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,8,2),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved459

private def entry460 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,8,2)], [0, 2, 4, 5, 6, 7], 410714112⟩

private def earlier460 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10830484225 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved455).add solved456).add moved446).add solved457)
    (Notebook.split 11015033601 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved447).add solved458)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved448).add solved459).add moved449))

private theorem solved460 : Receipt (catalogue 1) cutLedger ranks entry460.count entry460.edges :=
  earlier460.check entry460 guidedBook 5081 (by kernel_check_true) (by kernel_check_true)

private theorem moved450 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,3,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved23

private def entry461 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,3,2),(2,1,2),(4,1,3),(5,0,8)], [0, 6, 7], 1030029312⟩

private def earlier461 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved461 : Receipt (catalogue 1) cutLedger ranks entry461.count entry461.edges :=
  earlier461.check entry461 guidedBook 4998 (by kernel_check_true) (by kernel_check_true)

private theorem moved451 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,3,2),(2,1,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved461

private def entry462 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,3,2),(2,1,2),(4,1,8)], [0, 5, 6, 7], 817692672⟩

private def earlier462 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved462 : Receipt (catalogue 1) cutLedger ranks entry462.count entry462.edges :=
  earlier462.check entry462 guidedBook 5016 (by kernel_check_true) (by kernel_check_true)

private theorem moved452 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,3,2),(2,1,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved462

private def entry463 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,3,2),(2,1,2)], [0, 4, 5, 6, 7], 647626752⟩

private def earlier463 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 58696494169559809 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved462).add moved452)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved461).add moved451).add moved450)

private theorem solved463 : Receipt (catalogue 1) cutLedger ranks entry463.count entry463.edges :=
  earlier463.check entry463 guidedBook 4990 (by kernel_check_true) (by kernel_check_true)

private def entry464 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,3,2),(2,1,8)], [0, 4, 5, 6, 7], 560136192⟩

private def earlier464 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved464 : Receipt (catalogue 1) cutLedger ranks entry464.count entry464.edges :=
  earlier464.check entry464 guidedBook 5044 (by kernel_check_true) (by kernel_check_true)

private def entry465 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,3,2),(2,8,2)], [0, 4, 5, 6, 7], 543424512⟩

private def earlier465 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved465 : Receipt (catalogue 1) cutLedger ranks entry465.count entry465.edges :=
  earlier465.check entry465 guidedBook 5063 (by kernel_check_true) (by kernel_check_true)

private theorem moved453 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,3,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved464

private theorem moved454 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,3,2),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved465

private def entry466 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,3,2)], [0, 2, 4, 5, 6, 7], 410714112⟩

private def earlier466 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10842903297 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved463).add solved464)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved453).add solved465).add moved454)

private theorem solved466 : Receipt (catalogue 1) cutLedger ranks entry466.count entry466.edges :=
  earlier466.check entry466 guidedBook 4989 (by kernel_check_true) (by kernel_check_true)

private theorem moved455 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,5,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved24

private def entry467 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,5,2),(2,1,2),(4,1,3),(5,0,8)], [0, 6, 7], 1035927552⟩

private def earlier467 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved467 : Receipt (catalogue 1) cutLedger ranks entry467.count entry467.edges :=
  earlier467.check entry467 guidedBook 5190 (by kernel_check_true) (by kernel_check_true)

private theorem moved456 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,5,2),(2,1,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved467

private def entry468 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,5,2),(2,1,2),(4,1,8)], [0, 5, 6, 7], 808845312⟩

private def earlier468 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved468 : Receipt (catalogue 1) cutLedger ranks entry468.count entry468.edges :=
  earlier468.check entry468 guidedBook 5209 (by kernel_check_true) (by kernel_check_true)

private theorem moved457 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,5,2),(2,1,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved468

private def entry469 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,5,2),(2,1,2)], [0, 4, 5, 6, 7], 644677632⟩

private def earlier469 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 58696494169625345 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved468).add moved457)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved467).add moved456).add moved455)

private theorem solved469 : Receipt (catalogue 1) cutLedger ranks entry469.count entry469.edges :=
  earlier469.check entry469 guidedBook 5180 (by kernel_check_true) (by kernel_check_true)

private def entry470 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,5,2),(2,1,8)], [0, 4, 5, 6, 7], 561119232⟩

private def earlier470 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved470 : Receipt (catalogue 1) cutLedger ranks entry470.count entry470.edges :=
  earlier470.check entry470 guidedBook 5238 (by kernel_check_true) (by kernel_check_true)

private def entry471 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,5,2),(2,8,2)], [0, 4, 5, 6, 7], 537526272⟩

private def earlier471 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved471 : Receipt (catalogue 1) cutLedger ranks entry471.count entry471.edges :=
  earlier471.check entry471 guidedBook 5255 (by kernel_check_true) (by kernel_check_true)

private theorem moved458 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,5,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved470

private theorem moved459 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,5,2),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved471

private def entry472 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,5,2)], [0, 2, 4, 5, 6, 7], 407764992⟩

private def earlier472 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10842968833 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved469).add solved470)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved458).add solved471).add moved459)

private theorem solved472 : Receipt (catalogue 1) cutLedger ranks entry472.count entry472.edges :=
  earlier472.check entry472 guidedBook 5179 (by kernel_check_true) (by kernel_check_true)

private theorem moved460 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,7,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved25

private def entry473 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,7,2),(2,1,2),(4,1,3),(5,0,8)], [0, 6, 7], 1031995392⟩

private def earlier473 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved473 : Receipt (catalogue 1) cutLedger ranks entry473.count entry473.edges :=
  earlier473.check entry473 guidedBook 5281 (by kernel_check_true) (by kernel_check_true)

private theorem moved461 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,7,2),(2,1,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved473

private def entry474 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,7,2),(2,1,2),(4,1,8)], [0, 5, 6, 7], 811794432⟩

private def earlier474 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved474 : Receipt (catalogue 1) cutLedger ranks entry474.count entry474.edges :=
  earlier474.check entry474 guidedBook 5299 (by kernel_check_true) (by kernel_check_true)

private theorem moved462 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,7,2),(2,1,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved474

private def entry475 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,7,2),(2,1,2)], [0, 4, 5, 6, 7], 640745472⟩

private def earlier475 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 58696494169690881 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved474).add moved462)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved473).add moved461).add moved460)

private theorem solved475 : Receipt (catalogue 1) cutLedger ranks entry475.count entry475.edges :=
  earlier475.check entry475 guidedBook 5272 (by kernel_check_true) (by kernel_check_true)

private def entry476 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,7,2),(2,1,3)], [0, 4, 5, 6, 7], 561119232⟩

private def earlier476 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved476 : Receipt (catalogue 1) cutLedger ranks entry476.count entry476.edges :=
  earlier476.check entry476 guidedBook 5315 (by kernel_check_true) (by kernel_check_true)

private def entry477 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,7,2),(2,1,8)], [0, 4, 5, 6, 7], 567017472⟩

private def earlier477 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved477 : Receipt (catalogue 1) cutLedger ranks entry477.count entry477.edges :=
  earlier477.check entry477 guidedBook 5324 (by kernel_check_true) (by kernel_check_true)

private def entry478 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,7,2),(2,1,5)], [0, 4, 5, 6, 7], 556204032⟩

private def earlier478 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved478 : Receipt (catalogue 1) cutLedger ranks entry478.count entry478.edges :=
  earlier478.check entry478 guidedBook 5327 (by kernel_check_true) (by kernel_check_true)

private def entry479 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,7,2),(2,8,2)], [0, 4, 5, 6, 7], 537526272⟩

private def earlier479 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved479 : Receipt (catalogue 1) cutLedger ranks entry479.count entry479.edges :=
  earlier479.check entry479 guidedBook 5336 (by kernel_check_true) (by kernel_check_true)

private def entry480 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,7,2),(2,3,2)], [0, 4, 5, 6, 7], 535560192⟩

private def earlier480 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved480 : Receipt (catalogue 1) cutLedger ranks entry480.count entry480.edges :=
  earlier480.check entry480 guidedBook 5334 (by kernel_check_true) (by kernel_check_true)

private def entry481 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,7,2),(2,5,2)], [0, 4, 5, 6, 7], 529661952⟩

private def earlier481 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved481 : Receipt (catalogue 1) cutLedger ranks entry481.count entry481.edges :=
  earlier481.check entry481 guidedBook 5338 (by kernel_check_true) (by kernel_check_true)

private theorem moved463 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,7,2),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved476

private theorem moved464 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,7,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved477

private theorem moved465 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,7,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved478

private theorem moved466 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,7,2),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved479

private theorem moved467 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,7,2),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved480

private theorem moved468 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,7,2),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved481

private def entry482 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,7,2)], [0, 2, 4, 5, 6, 7], 403832832⟩

private def earlier482 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10843034369 (Notebook.split 10826257153 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved475).add solved476).add moved463)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved478).add moved465).add solved477))
    (Notebook.split 11082109697 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved464).add solved480).add moved467)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved481).add moved468).add solved479).add moved466))

private theorem solved482 : Receipt (catalogue 1) cutLedger ranks entry482.count entry482.edges :=
  earlier482.check entry482 guidedBook 5271 (by kernel_check_true) (by kernel_check_true)

private theorem moved469 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,1,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved26

private def entry483 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,1,2),(2,1,2),(4,1,3),(5,0,8)], [0, 6, 7], 1035927552⟩

private def earlier483 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved483 : Receipt (catalogue 1) cutLedger ranks entry483.count entry483.edges :=
  earlier483.check entry483 guidedBook 5361 (by kernel_check_true) (by kernel_check_true)

private theorem moved470 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,1,2),(2,1,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved483

private def entry484 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,1,2),(2,1,2),(4,1,8)], [0, 5, 6, 7], 812777472⟩

private def earlier484 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved484 : Receipt (catalogue 1) cutLedger ranks entry484.count entry484.edges :=
  earlier484.check entry484 guidedBook 5380 (by kernel_check_true) (by kernel_check_true)

private theorem moved471 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,1,2),(2,1,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved484

private def entry485 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,1,2),(2,1,2)], [0, 4, 5, 6, 7], 641728512⟩

private def earlier485 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 58696494169494273 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved484).add moved471)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved483).add moved470).add moved469)

private theorem solved485 : Receipt (catalogue 1) cutLedger ranks entry485.count entry485.edges :=
  earlier485.check entry485 guidedBook 5351 (by kernel_check_true) (by kernel_check_true)

private def entry486 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,1,2),(2,1,4)], [0, 4, 5, 6, 7], 582746112⟩

private def earlier486 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved486 : Receipt (catalogue 1) cutLedger ranks entry486.count entry486.edges :=
  earlier486.check entry486 guidedBook 5398 (by kernel_check_true) (by kernel_check_true)

private def entry487 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,1,2),(2,1,8)], [0, 4, 5, 6, 7], 578813952⟩

private def earlier487 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved487 : Receipt (catalogue 1) cutLedger ranks entry487.count entry487.edges :=
  earlier487.check entry487 guidedBook 5410 (by kernel_check_true) (by kernel_check_true)

private def entry488 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,1,2),(2,1,5)], [0, 4, 5, 6, 7], 575864832⟩

private def earlier488 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved488 : Receipt (catalogue 1) cutLedger ranks entry488.count entry488.edges :=
  earlier488.check entry488 guidedBook 5413 (by kernel_check_true) (by kernel_check_true)

private theorem moved472 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,1,2),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved486

private theorem moved473 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,1,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved487

private theorem moved474 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,1,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved488

private def entry489 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,3,1)], [0, 2, 4, 5, 6, 7], 360579072⟩

private def earlier489 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved489 : Receipt (catalogue 1) cutLedger ranks entry489.count entry489.edges :=
  earlier489.check entry489 guidedBook 5454 (by kernel_check_true) (by kernel_check_true)

private def entry490 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(1,10,5)], [0, 2, 4, 5, 6, 7], 357629952⟩

private def earlier490 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved490 : Receipt (catalogue 1) cutLedger ranks entry490.count entry490.edges :=
  earlier490.check entry490 guidedBook 5484 (by kernel_check_true) (by kernel_check_true)

private def entry491 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,8,1)], [0, 2, 4, 5, 6, 7], 358612992⟩

private def earlier491 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved491 : Receipt (catalogue 1) cutLedger ranks entry491.count entry491.edges :=
  earlier491.check entry491 guidedBook 5501 (by kernel_check_true) (by kernel_check_true)

private def entry492 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(1,10,3)], [0, 2, 4, 5, 6, 7], 356155392⟩

private def earlier492 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved492 : Receipt (catalogue 1) cutLedger ranks entry492.count entry492.edges :=
  earlier492.check entry492 guidedBook 5513 (by kernel_check_true) (by kernel_check_true)

private def entry493 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(1,10,8)], [0, 2, 4, 5, 6, 7], 355663872⟩

private def earlier493 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved493 : Receipt (catalogue 1) cutLedger ranks entry493.count entry493.edges :=
  earlier493.check entry493 guidedBook 5558 (by kernel_check_true) (by kernel_check_true)

private def entry494 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,8,7)], [0, 2, 4, 5, 6, 7], 356646912⟩

private def earlier494 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved494 : Receipt (catalogue 1) cutLedger ranks entry494.count entry494.edges :=
  earlier494.check entry494 guidedBook 5544 (by kernel_check_true) (by kernel_check_true)

private def entry495 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,3,4)], [0, 2, 4, 5, 6, 7], 357629952⟩

private def earlier495 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved495 : Receipt (catalogue 1) cutLedger ranks entry495.count entry495.edges :=
  earlier495.check entry495 guidedBook 5530 (by kernel_check_true) (by kernel_check_true)

private def entry496 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,4,6)], [0, 2, 4, 5, 6, 7], 354680832⟩

private def earlier496 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved496 : Receipt (catalogue 1) cutLedger ranks entry496.count entry496.edges :=
  earlier496.check entry496 guidedBook 5575 (by kernel_check_true) (by kernel_check_true)

private def entry497 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,8,3)], [0, 2, 4, 5, 6, 7], 353697792⟩

private def earlier497 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved497 : Receipt (catalogue 1) cutLedger ranks entry497.count entry497.edges :=
  earlier497.check entry497 guidedBook 5607 (by kernel_check_true) (by kernel_check_true)

private def entry498 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(1,8,10)], [0, 2, 4, 5, 6, 7], 352714752⟩

private def earlier498 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved498 : Receipt (catalogue 1) cutLedger ranks entry498.count entry498.edges :=
  earlier498.check entry498 guidedBook 5692 (by kernel_check_true) (by kernel_check_true)

private def entry499 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,8,9)], [0, 2, 4, 5, 6, 7], 342884352⟩

private def earlier499 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved499 : Receipt (catalogue 1) cutLedger ranks entry499.count entry499.edges :=
  earlier499.check entry499 guidedBook 5678 (by kernel_check_true) (by kernel_check_true)

private def entry500 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,8,5)], [0, 2, 4, 5, 6, 7], 352714752⟩

private def earlier500 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved500 : Receipt (catalogue 1) cutLedger ranks entry500.count entry500.edges :=
  earlier500.check entry500 guidedBook 5664 (by kernel_check_true) (by kernel_check_true)

private def entry501 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,3,8)], [0, 2, 4, 5, 6, 7], 352714752⟩

private def earlier501 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved501 : Receipt (catalogue 1) cutLedger ranks entry501.count entry501.edges :=
  earlier501.check entry501 guidedBook 5650 (by kernel_check_true) (by kernel_check_true)

private def entry502 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,3,7)], [0, 2, 4, 5, 6, 7], 352714752⟩

private def earlier502 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved502 : Receipt (catalogue 1) cutLedger ranks entry502.count entry502.edges :=
  earlier502.check entry502 guidedBook 5636 (by kernel_check_true) (by kernel_check_true)

private def entry503 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,3,6)], [0, 2, 4, 5, 6, 7], 352714752⟩

private def earlier503 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved503 : Receipt (catalogue 1) cutLedger ranks entry503.count entry503.edges :=
  earlier503.check entry503 guidedBook 5622 (by kernel_check_true) (by kernel_check_true)

private def entry504 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(1,3,10)], [0, 2, 4, 5, 6, 7], 352223232⟩

private def earlier504 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved504 : Receipt (catalogue 1) cutLedger ranks entry504.count entry504.edges :=
  earlier504.check entry504 guidedBook 5708 (by kernel_check_true) (by kernel_check_true)

private def entry505 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,5,3),(2,1,2)], [0, 4, 5, 6, 7], 565051392⟩

private def earlier505 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved505 : Receipt (catalogue 1) cutLedger ranks entry505.count entry505.edges :=
  earlier505.check entry505 guidedBook 9779 (by kernel_check_true) (by kernel_check_true)

private theorem moved475 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,6,4),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved505

private def entry506 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,6,4)], [0, 2, 4, 5, 6, 7], 351731712⟩

private def earlier506 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved475

private theorem solved506 : Receipt (catalogue 1) cutLedger ranks entry506.count entry506.edges :=
  earlier506.check entry506 guidedBook 5724 (by kernel_check_true) (by kernel_check_true)

private def entry507 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(1,5,10)], [0, 2, 4, 5, 6, 7], 350748672⟩

private def earlier507 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved507 : Receipt (catalogue 1) cutLedger ranks entry507.count entry507.edges :=
  earlier507.check entry507 guidedBook 5734 (by kernel_check_true) (by kernel_check_true)

private def entry508 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,7,8)], [0, 2, 4, 5, 6, 7], 350748672⟩

private def earlier508 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved508 : Receipt (catalogue 1) cutLedger ranks entry508.count entry508.edges :=
  earlier508.check entry508 guidedBook 5763 (by kernel_check_true) (by kernel_check_true)

private def entry509 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,5,4)], [0, 2, 4, 5, 6, 7], 349765632⟩

private def earlier509 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved509 : Receipt (catalogue 1) cutLedger ranks entry509.count entry509.edges :=
  earlier509.check entry509 guidedBook 5750 (by kernel_check_true) (by kernel_check_true)

private def entry510 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,5,8)], [0, 2, 4, 5, 6, 7], 348782592⟩

private def earlier510 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved510 : Receipt (catalogue 1) cutLedger ranks entry510.count entry510.edges :=
  earlier510.check entry510 guidedBook 5804 (by kernel_check_true) (by kernel_check_true)

private def entry511 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,5,1)], [0, 2, 4, 5, 6, 7], 350748672⟩

private def earlier511 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved511 : Receipt (catalogue 1) cutLedger ranks entry511.count entry511.edges :=
  earlier511.check entry511 guidedBook 5792 (by kernel_check_true) (by kernel_check_true)

private def entry512 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,7,3),(2,1,2)], [0, 4, 5, 6, 7], 561119232⟩

private def earlier512 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved512 : Receipt (catalogue 1) cutLedger ranks entry512.count entry512.edges :=
  earlier512.check entry512 guidedBook 9782 (by kernel_check_true) (by kernel_check_true)

private theorem moved476 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,7,4),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved512

private def entry513 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,7,4)], [0, 2, 4, 5, 6, 7], 347799552⟩

private def earlier513 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved476

private theorem solved513 : Receipt (catalogue 1) cutLedger ranks entry513.count entry513.edges :=
  earlier513.check entry513 guidedBook 5831 (by kernel_check_true) (by kernel_check_true)

private def entry514 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,5,6)], [0, 2, 4, 5, 6, 7], 349765632⟩

private def earlier514 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved514 : Receipt (catalogue 1) cutLedger ranks entry514.count entry514.edges :=
  earlier514.check entry514 guidedBook 5817 (by kernel_check_true) (by kernel_check_true)

private def entry515 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,1,10),(2,1,4)], [0, 4, 5, 6, 7], 545390592⟩

private def earlier515 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved515 : Receipt (catalogue 1) cutLedger ranks entry515.count entry515.edges :=
  earlier515.check entry515 guidedBook 5859 (by kernel_check_true) (by kernel_check_true)

private def entry516 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,1,10),(2,1,8)], [0, 4, 5, 6, 7], 540475392⟩

private def earlier516 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved516 : Receipt (catalogue 1) cutLedger ranks entry516.count entry516.edges :=
  earlier516.check entry516 guidedBook 5868 (by kernel_check_true) (by kernel_check_true)

private def entry517 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,1,10),(2,1,5)], [0, 4, 5, 6, 7], 537526272⟩

private def earlier517 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved517 : Receipt (catalogue 1) cutLedger ranks entry517.count entry517.edges :=
  earlier517.check entry517 guidedBook 5870 (by kernel_check_true) (by kernel_check_true)

private theorem moved477 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,1,10),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved515

private theorem moved478 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,1,10),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved516

private theorem moved479 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,1,10),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved517

private def entry518 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,1,4),(2,1,2)], [0, 4, 5, 6, 7], 582746112⟩

private def earlier518 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved518 : Receipt (catalogue 1) cutLedger ranks entry518.count entry518.edges :=
  earlier518.check entry518 guidedBook 9785 (by kernel_check_true) (by kernel_check_true)

private theorem moved480 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,1,3),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved518

private def entry519 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(1,1,4),(2,1,10)], [0, 4, 5, 6, 7], 545390592⟩

private def earlier519 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved519 : Receipt (catalogue 1) cutLedger ranks entry519.count entry519.edges :=
  earlier519.check entry519 guidedBook 9789 (by kernel_check_true) (by kernel_check_true)

private theorem moved481 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,1,3),(2,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved519

private def entry520 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,1,4),(2,1,8)], [0, 4, 5, 6, 7], 542441472⟩

private def earlier520 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved520 : Receipt (catalogue 1) cutLedger ranks entry520.count entry520.edges :=
  earlier520.check entry520 guidedBook 9791 (by kernel_check_true) (by kernel_check_true)

private theorem moved482 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,1,3),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved520

private theorem moved483 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,1,3),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved520

private def entry521 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,1,3)], [0, 2, 4, 5, 6, 7], 343867392⟩

private def earlier521 : Notebook (catalogue 1) cutLedger ranks :=
  ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved480).add moved483).add moved482).add moved481

private theorem solved521 : Receipt (catalogue 1) cutLedger ranks entry521.count entry521.edges :=
  earlier521.check entry521 guidedBook 5841 (by kernel_check_true) (by kernel_check_true)

private def entry522 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,5,7)], [0, 2, 4, 5, 6, 7], 344850432⟩

private def earlier522 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved522 : Receipt (catalogue 1) cutLedger ranks entry522.count entry522.edges :=
  earlier522.check entry522 guidedBook 5874 (by kernel_check_true) (by kernel_check_true)

private def entry523 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,7,5),(2,1,2)], [0, 4, 5, 6, 7], 556204032⟩

private def earlier523 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved523 : Receipt (catalogue 1) cutLedger ranks entry523.count entry523.edges :=
  earlier523.check entry523 guidedBook 9792 (by kernel_check_true) (by kernel_check_true)

private theorem moved484 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,7,6),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved523

private def entry524 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,7,6)], [0, 2, 4, 5, 6, 7], 342884352⟩

private def earlier524 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved484

private theorem solved524 : Receipt (catalogue 1) cutLedger ranks entry524.count entry524.edges :=
  earlier524.check entry524 guidedBook 5914 (by kernel_check_true) (by kernel_check_true)

private def entry525 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,1,8),(2,1,4)], [0, 4, 5, 6, 7], 542441472⟩

private def earlier525 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved525 : Receipt (catalogue 1) cutLedger ranks entry525.count entry525.edges :=
  earlier525.check entry525 guidedBook 5901 (by kernel_check_true) (by kernel_check_true)

private def entry526 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,1,8),(2,1,5)], [0, 4, 5, 6, 7], 534577152⟩

private def earlier526 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved526 : Receipt (catalogue 1) cutLedger ranks entry526.count entry526.edges :=
  earlier526.check entry526 guidedBook 5910 (by kernel_check_true) (by kernel_check_true)

private theorem moved485 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,1,8),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved525

private theorem moved486 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,1,8),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved526

private def entry527 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,1,8)], [0, 2, 4, 5, 6, 7], 340918272⟩

private def earlier527 : Notebook (catalogue 1) cutLedger ranks :=
  ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved485).add solved525).add solved526).add moved486

private theorem solved527 : Receipt (catalogue 1) cutLedger ranks entry527.count entry527.edges :=
  earlier527.check entry527 guidedBook 5897 (by kernel_check_true) (by kernel_check_true)

private def entry528 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,1,5),(2,1,8)], [0, 4, 5, 6, 7], 534577152⟩

private def earlier528 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved528 : Receipt (catalogue 1) cutLedger ranks entry528.count entry528.edges :=
  earlier528.check entry528 guidedBook 5934 (by kernel_check_true) (by kernel_check_true)

private theorem moved487 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,1,5),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved528

private def entry529 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,1,5)], [0, 2, 4, 5, 6, 7], 336986112⟩

private def earlier529 : Notebook (catalogue 1) cutLedger ranks :=
  ((Notebook.empty (catalogue 1) cutLedger ranks).add solved528).add moved487

private theorem solved529 : Receipt (catalogue 1) cutLedger ranks entry529.count entry529.edges :=
  earlier529.check entry529 guidedBook 5924 (by kernel_check_true) (by kernel_check_true)

private def entry530 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,1,7),(2,1,8)], [0, 4, 5, 6, 7], 535560192⟩

private def earlier530 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved530 : Receipt (catalogue 1) cutLedger ranks entry530.count entry530.edges :=
  earlier530.check entry530 guidedBook 5951 (by kernel_check_true) (by kernel_check_true)

private theorem moved488 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,1,7),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved530

private def entry531 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,1,2)], [0, 2, 4, 5, 6, 7], 396951552⟩

private def earlier531 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10826060545 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved485).add moved472).add solved486)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved488).add moved474).add solved487).add moved473)

private theorem solved531 : Receipt (catalogue 1) cutLedger ranks entry531.count entry531.edges :=
  earlier531.check entry531 guidedBook 5350 (by kernel_check_true) (by kernel_check_true)

private def entry532 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(1,10,1)], [0, 2, 4, 5, 6, 7], 364511232⟩

private def earlier532 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved532 : Receipt (catalogue 1) cutLedger ranks entry532.count entry532.edges :=
  earlier532.check entry532 guidedBook 5435 (by kernel_check_true) (by kernel_check_true)

private theorem moved489 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved373

private theorem moved490 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved392

private theorem moved491 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved425

private theorem moved492 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved460

private theorem moved493 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved466

private theorem moved494 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved472

private theorem moved495 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,4,1)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved489

private theorem moved496 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,10,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved490

private theorem moved497 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,9,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved491

private theorem moved498 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,10,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved492

private theorem moved499 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,10,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved493

private theorem moved500 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,9,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved494

private theorem moved501 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,4,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved495

private theorem moved502 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,3,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved496

private theorem moved503 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,9,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved497

private theorem moved504 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,9,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved497

private theorem moved505 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved497

private theorem moved506 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,9,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved498

private theorem moved507 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,9,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved499

private theorem moved508 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,9,6)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved500

private theorem moved509 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,9,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved500

private theorem moved510 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,8,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved500

private theorem moved511 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,4,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved501

private theorem moved512 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,4,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved501

private theorem moved513 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,3,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved501

private theorem moved514 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,4,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved502

private theorem moved515 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,4,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved503

private theorem moved516 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,4,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved504

private theorem moved517 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,5,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved506

private theorem moved518 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,1),(1,6,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved507

private theorem moved519 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,7,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved508

private theorem moved520 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,6,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved509

private theorem moved521 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,6,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved510

private theorem moved522 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,6,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved510

private theorem moved523 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,5,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved510

private theorem moved524 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,6,1)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved511

private theorem moved525 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,7,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved513

private theorem moved526 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,6,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved514

private theorem moved527 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved521

private theorem moved528 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,6,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved522

private theorem moved529 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,7,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved524

private theorem moved530 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved527

private theorem moved531 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,1),(1,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved529

private def entry533 : SearchPosition :=
  ⟨7, 10, [(3,0,1)], [0, 1, 2, 4, 5, 6, 7], 291766272⟩

private def earlier533 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 4924161 (Notebook.split 4834049 (Notebook.split 4758273 (Notebook.split 4731649 (Notebook.split 4725505 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved403).add solved318)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved373).add moved489).add solved425))
    (Notebook.split 4737793 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved491).add solved444).add solved392)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved490).add solved346).add solved531)))
    (Notebook.split 4819713 (Notebook.split 4764417 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved521).add moved527).add solved529)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved531).add solved527).add moved530))
    (Notebook.split 4827905 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved489).add solved466).add solved495)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved502).add solved503).add solved502))))
    (Notebook.split 4885249 (Notebook.split 4860673 (Notebook.split 4852481 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved501).add moved513).add solved504)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved495).add moved493).add moved501))
    (Notebook.split 4866817 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved515).add solved496).add moved514)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved512).add moved511).add moved516)))
    (Notebook.split 4899585 (Notebook.split 4891393 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved511).add solved472).add moved517)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved509).add solved514).add solved522))
    (Notebook.split 4918017 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved510).add moved523).add solved507)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved524).add moved494).add moved520)))))
    (Notebook.split 5018369 (Notebook.split 4965121 (Notebook.split 4936449 (Notebook.split 4930305 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved506).add moved526)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved528).add moved522).add moved521))
    (Notebook.split 4956929 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved518).add solved482).add moved525)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved513).add moved529).add solved524)))
    (Notebook.split 4991745 (Notebook.split 4985601 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved508).add moved519).add solved491)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved460).add solved497).add moved505))
    (Notebook.split 4999937 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved500).add moved510).add solved494)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved499).add solved498).add moved497))))
    (Notebook.split 5057281 (Notebook.split 5030657 (Notebook.split 5024513 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved492).add moved504).add moved503)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved509).add moved508).add moved500))
    (Notebook.split 5051137 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved507).add moved506).add solved532)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved454).add solved492).add moved498)))
    (Notebook.split 10826076929 (Notebook.split 5065473 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved490).add moved496).add solved493)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved499).add moved477).add solved515))
    (Notebook.split 10838659841 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved517).add moved479).add solved530)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved516).add moved488).add moved478)))))

private theorem solved533 : Receipt (catalogue 1) cutLedger ranks entry533.count entry533.edges :=
  earlier533.check entry533 guidedBook 1 (by kernel_check_true) (by kernel_check_true)

private def entry534 : SearchPosition :=
  ⟨5, 10, [(3,0,2),(1,0,2),(2,1,2)], [0, 4, 5, 6, 7], 645660672⟩

private def earlier534 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved534 : Receipt (catalogue 1) cutLedger ranks entry534.count entry534.edges :=
  earlier534.check entry534 guidedBook 5977 (by kernel_check_true) (by kernel_check_true)

private def entry535 : SearchPosition :=
  ⟨5, 10, [(3,0,2),(1,0,2),(2,1,4)], [0, 4, 5, 6, 7], 576847872⟩

private def earlier535 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved535 : Receipt (catalogue 1) cutLedger ranks entry535.count entry535.edges :=
  earlier535.check entry535 guidedBook 6022 (by kernel_check_true) (by kernel_check_true)

private def entry536 : SearchPosition :=
  ⟨5, 10, [(3,0,2),(1,0,2),(2,1,8)], [0, 4, 5, 6, 7], 571932672⟩

private def earlier536 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved536 : Receipt (catalogue 1) cutLedger ranks entry536.count entry536.edges :=
  earlier536.check entry536 guidedBook 6030 (by kernel_check_true) (by kernel_check_true)

private def entry537 : SearchPosition :=
  ⟨5, 10, [(3,0,2),(1,0,2),(2,1,5)], [0, 4, 5, 6, 7], 568983552⟩

private def earlier537 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved537 : Receipt (catalogue 1) cutLedger ranks entry537.count entry537.edges :=
  earlier537.check entry537 guidedBook 6033 (by kernel_check_true) (by kernel_check_true)

private def entry538 : SearchPosition :=
  ⟨5, 10, [(3,0,2),(1,0,2),(2,8,2)], [0, 4, 5, 6, 7], 533594112⟩

private def earlier538 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved538 : Receipt (catalogue 1) cutLedger ranks entry538.count entry538.edges :=
  earlier538.check entry538 guidedBook 6045 (by kernel_check_true) (by kernel_check_true)

private theorem moved532 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,2),(1,0,2),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved535

private theorem moved533 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,2),(1,0,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved536

private theorem moved534 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,2),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved537

private theorem moved535 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,2),(1,0,2),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved538

private def entry539 : SearchPosition :=
  ⟨5, 11, [(3,0,2),(1,0,10),(2,1,4)], [0, 4, 5, 6, 7], 549814272⟩

private def earlier539 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved539 : Receipt (catalogue 1) cutLedger ranks entry539.count entry539.edges :=
  earlier539.check entry539 guidedBook 6088 (by kernel_check_true) (by kernel_check_true)

private theorem moved536 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,2),(1,0,10),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved539

private def entry540 : SearchPosition :=
  ⟨6, 10, [(3,0,2),(1,0,4)], [0, 2, 4, 5, 6, 7], 394002432⟩

private def earlier540 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved540 : Receipt (catalogue 1) cutLedger ranks entry540.count entry540.edges :=
  earlier540.check entry540 guidedBook 6060 (by kernel_check_true) (by kernel_check_true)

private def entry541 : SearchPosition :=
  ⟨6, 10, [(3,0,2),(1,0,8)], [0, 2, 4, 5, 6, 7], 385155072⟩

private def earlier541 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved541 : Receipt (catalogue 1) cutLedger ranks entry541.count entry541.edges :=
  earlier541.check entry541 guidedBook 6136 (by kernel_check_true) (by kernel_check_true)

private def entry542 : SearchPosition :=
  ⟨6, 10, [(3,0,2),(1,0,5)], [0, 2, 4, 5, 6, 7], 382205952⟩

private def earlier542 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved542 : Receipt (catalogue 1) cutLedger ranks entry542.count entry542.edges :=
  earlier542.check entry542 guidedBook 6161 (by kernel_check_true) (by kernel_check_true)

private def entry543 : SearchPosition :=
  ⟨6, 10, [(3,0,2),(1,8,2)], [0, 2, 4, 5, 6, 7], 318308352⟩

private def earlier543 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved543 : Receipt (catalogue 1) cutLedger ranks entry543.count entry543.edges :=
  earlier543.check entry543 guidedBook 6206 (by kernel_check_true) (by kernel_check_true)

private def entry544 : SearchPosition :=
  ⟨6, 10, [(3,0,2),(1,3,2)], [0, 2, 4, 5, 6, 7], 312410112⟩

private def earlier544 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved544 : Receipt (catalogue 1) cutLedger ranks entry544.count entry544.edges :=
  earlier544.check entry544 guidedBook 6203 (by kernel_check_true) (by kernel_check_true)

private def entry545 : SearchPosition :=
  ⟨6, 10, [(3,0,2),(1,5,2)], [0, 2, 4, 5, 6, 7], 314376192⟩

private def earlier545 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved545 : Receipt (catalogue 1) cutLedger ranks entry545.count entry545.edges :=
  earlier545.check entry545 guidedBook 6209 (by kernel_check_true) (by kernel_check_true)

private def entry546 : SearchPosition :=
  ⟨6, 11, [(3,0,2),(1,0,10)], [0, 2, 4, 5, 6, 7], 387612672⟩

private def earlier546 : Notebook (catalogue 1) cutLedger ranks :=
  ((Notebook.empty (catalogue 1) cutLedger ranks).add moved536).add solved539

private theorem solved546 : Receipt (catalogue 1) cutLedger ranks entry546.count entry546.edges :=
  earlier546.check entry546 guidedBook 6084 (by kernel_check_true) (by kernel_check_true)

private def entry547 : SearchPosition :=
  ⟨6, 10, [(3,0,2),(1,0,2)], [0, 2, 4, 5, 6, 7], 406781952⟩

private def earlier547 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10830222082 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved534).add moved532).add solved535).add solved537)
    (Notebook.split 10842804994 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved534).add solved536)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved533).add solved538).add moved535))

private theorem solved547 : Receipt (catalogue 1) cutLedger ranks entry547.count entry547.edges :=
  earlier547.check entry547 guidedBook 5976 (by kernel_check_true) (by kernel_check_true)

private def entry548 : SearchPosition :=
  ⟨6, 10, [(3,0,2),(1,0,7)], [0, 2, 4, 5, 6, 7], 380239872⟩

private def earlier548 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved548 : Receipt (catalogue 1) cutLedger ranks entry548.count entry548.edges :=
  earlier548.check entry548 guidedBook 6180 (by kernel_check_true) (by kernel_check_true)

private def entry549 : SearchPosition :=
  ⟨6, 10, [(3,0,2),(1,0,1)], [0, 2, 4, 5, 6, 7], 404815872⟩

private def earlier549 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved549 : Receipt (catalogue 1) cutLedger ranks entry549.count entry549.edges :=
  earlier549.check entry549 guidedBook 6116 (by kernel_check_true) (by kernel_check_true)

private theorem moved537 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,2),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved540

private theorem moved538 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,2),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved541

private theorem moved539 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,2),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved542

private theorem moved540 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,2),(1,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved543

private theorem moved541 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,2),(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved544

private theorem moved542 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,2),(1,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved545

private def entry550 : SearchPosition :=
  ⟨7, 10, [(3,0,2)], [0, 1, 2, 4, 5, 6, 7], 216072192⟩

private def earlier550 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 4737794 (Notebook.split 4729602 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved549).add solved547).add moved537).add solved540)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved542).add moved539).add solved548).add solved541))
    (Notebook.split 4887298 (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved538).add solved546).add solved544).add moved541)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved545).add moved542).add solved543).add moved540))

private theorem solved550 : Receipt (catalogue 1) cutLedger ranks entry550.count entry550.edges :=
  earlier550.check entry550 guidedBook 5975 (by kernel_check_true) (by kernel_check_true)

private def entry551 : SearchPosition :=
  ⟨3, 11, [(3,0,10),(1,0,2),(2,1,2),(4,1,3),(5,0,8)], [0, 6, 7], 1025605632⟩

private def earlier551 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved551 : Receipt (catalogue 1) cutLedger ranks entry551.count entry551.edges :=
  earlier551.check entry551 guidedBook 6326 (by kernel_check_true) (by kernel_check_true)

private theorem moved543 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,2),(2,1,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved551

private def entry552 : SearchPosition :=
  ⟨4, 11, [(3,0,10),(1,0,2),(2,1,2),(4,1,8)], [0, 5, 6, 7], 822607872⟩

private def earlier552 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved552 : Receipt (catalogue 1) cutLedger ranks entry552.count entry552.edges :=
  earlier552.check entry552 guidedBook 6357 (by kernel_check_true) (by kernel_check_true)

private theorem moved544 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,2),(2,1,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved552

private def entry553 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,2),(2,1,2)], [0, 4, 5, 6, 7], 658931712⟩

private def earlier553 : Notebook (catalogue 1) cutLedger ranks :=
  ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved552).add moved544).add solved551).add moved543

private theorem solved553 : Receipt (catalogue 1) cutLedger ranks entry553.count entry553.edges :=
  earlier553.check entry553 guidedBook 6314 (by kernel_check_true) (by kernel_check_true)

private def entry554 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,2),(2,1,4)], [0, 4, 5, 6, 7], 598966272⟩

private def earlier554 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved554 : Receipt (catalogue 1) cutLedger ranks entry554.count entry554.edges :=
  earlier554.check entry554 guidedBook 6380 (by kernel_check_true) (by kernel_check_true)

private def entry555 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,2),(2,1,8)], [0, 4, 5, 6, 7], 592084992⟩

private def earlier555 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved555 : Receipt (catalogue 1) cutLedger ranks entry555.count entry555.edges :=
  earlier555.check entry555 guidedBook 6411 (by kernel_check_true) (by kernel_check_true)

private def entry556 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,2),(2,1,5)], [0, 4, 5, 6, 7], 589627392⟩

private def earlier556 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved556 : Receipt (catalogue 1) cutLedger ranks entry556.count entry556.edges :=
  earlier556.check entry556 guidedBook 6422 (by kernel_check_true) (by kernel_check_true)

private def entry557 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,2),(2,8,2)], [0, 4, 5, 6, 7], 546373632⟩

private def earlier557 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved557 : Receipt (catalogue 1) cutLedger ranks entry557.count entry557.edges :=
  earlier557.check entry557 guidedBook 6449 (by kernel_check_true) (by kernel_check_true)

private def entry558 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,2),(2,3,2)], [0, 4, 5, 6, 7], 539492352⟩

private def earlier558 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved558 : Receipt (catalogue 1) cutLedger ranks entry558.count entry558.edges :=
  earlier558.check entry558 guidedBook 6447 (by kernel_check_true) (by kernel_check_true)

private def entry559 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,2),(2,5,2)], [0, 4, 5, 6, 7], 542932992⟩

private def earlier559 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved559 : Receipt (catalogue 1) cutLedger ranks entry559.count entry559.edges :=
  earlier559.check entry559 guidedBook 6451 (by kernel_check_true) (by kernel_check_true)

private theorem moved545 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,2),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved554

private theorem moved546 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved555

private theorem moved547 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved556

private theorem moved548 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,2),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved557

private theorem moved549 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,2),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved558

private theorem moved550 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,2),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved559

private def entry560 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,0,2)], [0, 2, 4, 5, 6, 7], 421036032⟩

private def earlier560 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10842805002 (Notebook.split 10826027786 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved553).add moved545).add solved554)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved556).add moved547).add solved555))
    (Notebook.split 11081880330 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved546).add solved558).add moved549)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved559).add moved550).add solved557).add moved548))

private theorem solved560 : Receipt (catalogue 1) cutLedger ranks entry560.count entry560.edges :=
  earlier560.check entry560 guidedBook 6313 (by kernel_check_true) (by kernel_check_true)

private def entry561 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,10),(2,1,3)], [0, 4, 5, 6, 7], 566034432⟩

private def earlier561 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved561 : Receipt (catalogue 1) cutLedger ranks entry561.count entry561.edges :=
  earlier561.check entry561 guidedBook 6519 (by kernel_check_true) (by kernel_check_true)

private def entry562 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,10),(2,1,8)], [0, 4, 5, 6, 7], 561610752⟩

private def earlier562 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved562 : Receipt (catalogue 1) cutLedger ranks entry562.count entry562.edges :=
  earlier562.check entry562 guidedBook 6535 (by kernel_check_true) (by kernel_check_true)

private def entry563 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,10),(2,1,5)], [0, 4, 5, 6, 7], 559153152⟩

private def earlier563 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved563 : Receipt (catalogue 1) cutLedger ranks entry563.count entry563.edges :=
  earlier563.check entry563 guidedBook 6537 (by kernel_check_true) (by kernel_check_true)

private theorem moved551 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,10),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved561

private theorem moved552 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,10),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved562

private theorem moved553 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,10),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved563

private def entry564 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,0,10)], [0, 2, 4, 5, 6, 7], 380731392⟩

private def earlier564 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10830238474 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved561).add moved551).add solved563)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved553).add solved562).add moved552)

private theorem solved564 : Receipt (catalogue 1) cutLedger ranks entry564.count entry564.edges :=
  earlier564.check entry564 guidedBook 6507 (by kernel_check_true) (by kernel_check_true)

private def entry565 : SearchPosition :=
  ⟨5, 12, [(3,0,10),(1,0,11),(2,1,4)], [0, 4, 5, 6, 7], 568983552⟩

private def earlier565 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved565 : Receipt (catalogue 1) cutLedger ranks entry565.count entry565.edges :=
  earlier565.check entry565 guidedBook 6556 (by kernel_check_true) (by kernel_check_true)

private def entry566 : SearchPosition :=
  ⟨5, 12, [(3,0,10),(1,0,11),(2,1,8)], [0, 4, 5, 6, 7], 561610752⟩

private def earlier566 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved566 : Receipt (catalogue 1) cutLedger ranks entry566.count entry566.edges :=
  earlier566.check entry566 guidedBook 6575 (by kernel_check_true) (by kernel_check_true)

private def entry567 : SearchPosition :=
  ⟨5, 12, [(3,0,10),(1,0,11),(2,1,5)], [0, 4, 5, 6, 7], 559398912⟩

private def earlier567 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved567 : Receipt (catalogue 1) cutLedger ranks entry567.count entry567.edges :=
  earlier567.check entry567 guidedBook 6577 (by kernel_check_true) (by kernel_check_true)

private theorem moved554 : Receipt (catalogue 1) cutLedger ranks 12 [(3,0,10),(1,0,11),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved565

private theorem moved555 : Receipt (catalogue 1) cutLedger ranks 12 [(3,0,10),(1,0,11),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved566

private theorem moved556 : Receipt (catalogue 1) cutLedger ranks 12 [(3,0,10),(1,0,11),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved567

private def entry568 : SearchPosition :=
  ⟨6, 12, [(3,0,10),(1,0,11)], [0, 2, 4, 5, 6, 7], 391299072⟩

private def earlier568 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10830240522 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved554).add solved565).add solved567)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved556).add solved566).add moved555)

private theorem solved568 : Receipt (catalogue 1) cutLedger ranks entry568.count entry568.edges :=
  earlier568.check entry568 guidedBook 6543 (by kernel_check_true) (by kernel_check_true)

private def entry569 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,4),(2,1,2)], [0, 4, 5, 6, 7], 598966272⟩

private def earlier569 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved569 : Receipt (catalogue 1) cutLedger ranks entry569.count entry569.edges :=
  earlier569.check entry569 guidedBook 9795 (by kernel_check_true) (by kernel_check_true)

private theorem moved557 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,3),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved569

private def entry570 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,4),(2,1,10)], [0, 4, 5, 6, 7], 566034432⟩

private def earlier570 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved570 : Receipt (catalogue 1) cutLedger ranks entry570.count entry570.edges :=
  earlier570.check entry570 guidedBook 9800 (by kernel_check_true) (by kernel_check_true)

private theorem moved558 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,3),(2,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved570

private def entry571 : SearchPosition :=
  ⟨5, 12, [(3,0,10),(1,0,4),(2,1,11)], [0, 4, 5, 6, 7], 568983552⟩

private def earlier571 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved571 : Receipt (catalogue 1) cutLedger ranks entry571.count entry571.edges :=
  earlier571.check entry571 guidedBook 9802 (by kernel_check_true) (by kernel_check_true)

private theorem moved559 : Receipt (catalogue 1) cutLedger ranks 12 [(3,0,10),(1,0,3),(2,1,11)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved571

private def entry572 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,4),(2,1,3)], [0, 4, 5, 6, 7], 572915712⟩

private def earlier572 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved572 : Receipt (catalogue 1) cutLedger ranks entry572.count entry572.edges :=
  earlier572.check entry572 guidedBook 9804 (by kernel_check_true) (by kernel_check_true)

private theorem moved560 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,3),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved572

private def entry573 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,4),(2,1,4)], [0, 4, 5, 6, 7], 606830592⟩

private def earlier573 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved573 : Receipt (catalogue 1) cutLedger ranks entry573.count entry573.edges :=
  earlier573.check entry573 guidedBook 9806 (by kernel_check_true) (by kernel_check_true)

private theorem moved561 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,3),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved573

private def entry574 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,4),(2,1,8)], [0, 4, 5, 6, 7], 566525952⟩

private def earlier574 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved574 : Receipt (catalogue 1) cutLedger ranks entry574.count entry574.edges :=
  earlier574.check entry574 guidedBook 9808 (by kernel_check_true) (by kernel_check_true)

private theorem moved562 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,3),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved574

private theorem moved563 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,3),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved574

private def entry575 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,4),(2,1,5)], [0, 4, 5, 6, 7], 564068352⟩

private def earlier575 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved575 : Receipt (catalogue 1) cutLedger ranks entry575.count entry575.edges :=
  earlier575.check entry575 guidedBook 9809 (by kernel_check_true) (by kernel_check_true)

private theorem moved564 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,3),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved575

private def entry576 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,4),(2,1,6)], [0, 4, 5, 6, 7], 564068352⟩

private def earlier576 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved576 : Receipt (catalogue 1) cutLedger ranks entry576.count entry576.edges :=
  earlier576.check entry576 guidedBook 9810 (by kernel_check_true) (by kernel_check_true)

private theorem moved565 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,3),(2,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved576

private def entry577 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,4),(2,1,7)], [0, 4, 5, 6, 7], 563085312⟩

private def earlier577 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved577 : Receipt (catalogue 1) cutLedger ranks entry577.count entry577.edges :=
  earlier577.check entry577 guidedBook 9811 (by kernel_check_true) (by kernel_check_true)

private theorem moved566 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,3),(2,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved577

private def entry578 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,0,3)], [0, 2, 4, 5, 6, 7], 396951552⟩

private def earlier578 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10834418442 (Notebook.split 10821835530 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved557).add moved561)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved560).add moved565).add moved564))
    (Notebook.split 10842807050 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved566).add moved563)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved562).add moved558).add moved559))

private theorem solved578 : Receipt (catalogue 1) cutLedger ranks entry578.count entry578.edges :=
  earlier578.check entry578 guidedBook 6486 (by kernel_check_true) (by kernel_check_true)

private def entry579 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,8),(2,1,4)], [0, 4, 5, 6, 7], 566525952⟩

private def earlier579 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved579 : Receipt (catalogue 1) cutLedger ranks entry579.count entry579.edges :=
  earlier579.check entry579 guidedBook 6623 (by kernel_check_true) (by kernel_check_true)

private def entry580 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,8),(2,1,5)], [0, 4, 5, 6, 7], 555712512⟩

private def earlier580 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved580 : Receipt (catalogue 1) cutLedger ranks entry580.count entry580.edges :=
  earlier580.check entry580 guidedBook 6641 (by kernel_check_true) (by kernel_check_true)

private theorem moved567 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,8),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved579

private theorem moved568 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,8),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved580

private def entry581 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,0,8)], [0, 2, 4, 5, 6, 7], 388595712⟩

private def earlier581 : Notebook (catalogue 1) cutLedger ranks :=
  ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved567).add solved579).add solved580).add moved568

private theorem solved581 : Receipt (catalogue 1) cutLedger ranks entry581.count entry581.edges :=
  earlier581.check entry581 guidedBook 6611 (by kernel_check_true) (by kernel_check_true)

private def entry582 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,5),(2,1,8)], [0, 4, 5, 6, 7], 555712512⟩

private def earlier582 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved582 : Receipt (catalogue 1) cutLedger ranks entry582.count entry582.edges :=
  earlier582.check entry582 guidedBook 6673 (by kernel_check_true) (by kernel_check_true)

private def entry583 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,6),(2,1,4)], [0, 4, 5, 6, 7], 564068352⟩

private def earlier583 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved583 : Receipt (catalogue 1) cutLedger ranks entry583.count entry583.edges :=
  earlier583.check entry583 guidedBook 9812 (by kernel_check_true) (by kernel_check_true)

private theorem moved569 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,5),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved583

private theorem moved570 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,5),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved582

private def entry584 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,0,5)], [0, 2, 4, 5, 6, 7], 385646592⟩

private def earlier584 : Notebook (catalogue 1) cutLedger ranks :=
  (((Notebook.empty (catalogue 1) cutLedger ranks).add moved569).add solved582).add moved570

private theorem solved584 : Receipt (catalogue 1) cutLedger ranks entry584.count entry584.edges :=
  earlier584.check entry584 guidedBook 6656 (by kernel_check_true) (by kernel_check_true)

private def entry585 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,7),(2,1,4)], [0, 4, 5, 6, 7], 563085312⟩

private def earlier585 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved585 : Receipt (catalogue 1) cutLedger ranks entry585.count entry585.edges :=
  earlier585.check entry585 guidedBook 6707 (by kernel_check_true) (by kernel_check_true)

private def entry586 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,7),(2,1,8)], [0, 4, 5, 6, 7], 559153152⟩

private def earlier586 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved586 : Receipt (catalogue 1) cutLedger ranks entry586.count entry586.edges :=
  earlier586.check entry586 guidedBook 6713 (by kernel_check_true) (by kernel_check_true)

private def entry587 : SearchPosition :=
  ⟨5, 11, [(3,0,10),(1,0,7),(2,1,5)], [0, 4, 5, 6, 7], 551780352⟩

private def earlier587 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved587 : Receipt (catalogue 1) cutLedger ranks entry587.count entry587.edges :=
  earlier587.check entry587 guidedBook 6715 (by kernel_check_true) (by kernel_check_true)

private theorem moved571 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,7),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved585

private theorem moved572 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,7),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved586

private theorem moved573 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,7),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved587

private def entry588 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,0,7)], [0, 2, 4, 5, 6, 7], 384663552⟩

private def earlier588 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10830232330 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved571).add solved585).add solved587)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved573).add solved586).add moved572)

private theorem solved588 : Receipt (catalogue 1) cutLedger ranks entry588.count entry588.edges :=
  earlier588.check entry588 guidedBook 6695 (by kernel_check_true) (by kernel_check_true)

private def entry589 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,8,2)], [0, 2, 4, 5, 6, 7], 317816832⟩

private def earlier589 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved589 : Receipt (catalogue 1) cutLedger ranks entry589.count entry589.edges :=
  earlier589.check entry589 guidedBook 6752 (by kernel_check_true) (by kernel_check_true)

private def entry590 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,3,2)], [0, 2, 4, 5, 6, 7], 309460992⟩

private def earlier590 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved590 : Receipt (catalogue 1) cutLedger ranks entry590.count entry590.edges :=
  earlier590.check entry590 guidedBook 6748 (by kernel_check_true) (by kernel_check_true)

private def entry591 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,5,2)], [0, 2, 4, 5, 6, 7], 314867712⟩

private def earlier591 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved591 : Receipt (catalogue 1) cutLedger ranks entry591.count entry591.edges :=
  earlier591.check entry591 guidedBook 6759 (by kernel_check_true) (by kernel_check_true)

private def entry592 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,1,3)], [0, 2, 4, 5, 6, 7], 273088512⟩

private def earlier592 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved592 : Receipt (catalogue 1) cutLedger ranks entry592.count entry592.edges :=
  earlier592.check entry592 guidedBook 6934 (by kernel_check_true) (by kernel_check_true)

private def entry593 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,0,1)], [0, 2, 4, 5, 6, 7], 385155072⟩

private def earlier593 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved593 : Receipt (catalogue 1) cutLedger ranks entry593.count entry593.edges :=
  earlier593.check entry593 guidedBook 6595 (by kernel_check_true) (by kernel_check_true)

private def entry594 : SearchPosition :=
  ⟨6, 12, [(3,0,10),(1,11,2)], [0, 2, 4, 5, 6, 7], 322240512⟩

private def earlier594 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved594 : Receipt (catalogue 1) cutLedger ranks entry594.count entry594.edges :=
  earlier594.check entry594 guidedBook 6740 (by kernel_check_true) (by kernel_check_true)

private def entry595 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,10,2)], [0, 2, 4, 5, 6, 7], 327155712⟩

private def earlier595 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved595 : Receipt (catalogue 1) cutLedger ranks entry595.count entry595.edges :=
  earlier595.check entry595 guidedBook 6733 (by kernel_check_true) (by kernel_check_true)

private def entry596 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,1,2)], [0, 2, 4, 5, 6, 7], 299139072⟩

private def earlier596 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved596 : Receipt (catalogue 1) cutLedger ranks entry596.count entry596.edges :=
  earlier596.check entry596 guidedBook 6768 (by kernel_check_true) (by kernel_check_true)

private def entry597 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,7,2)], [0, 2, 4, 5, 6, 7], 310935552⟩

private def earlier597 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved597 : Receipt (catalogue 1) cutLedger ranks entry597.count entry597.edges :=
  earlier597.check entry597 guidedBook 6765 (by kernel_check_true) (by kernel_check_true)

private def entry598 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,1,10)], [0, 2, 4, 5, 6, 7], 272596992⟩

private def earlier598 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved598 : Receipt (catalogue 1) cutLedger ranks entry598.count entry598.edges :=
  earlier598.check entry598 guidedBook 6940 (by kernel_check_true) (by kernel_check_true)

private def entry599 : SearchPosition :=
  ⟨6, 12, [(3,0,10),(1,1,11)], [0, 2, 4, 5, 6, 7], 267436032⟩

private def earlier599 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved599 : Receipt (catalogue 1) cutLedger ranks entry599.count entry599.edges :=
  earlier599.check entry599 guidedBook 6948 (by kernel_check_true) (by kernel_check_true)

private def entry600 : SearchPosition :=
  ⟨6, 12, [(3,0,10),(1,11,4)], [0, 2, 4, 5, 6, 7], 288817152⟩

private def earlier600 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved600 : Receipt (catalogue 1) cutLedger ranks entry600.count entry600.edges :=
  earlier600.check entry600 guidedBook 6808 (by kernel_check_true) (by kernel_check_true)

private def entry601 : SearchPosition :=
  ⟨6, 12, [(3,0,10),(1,11,3)], [0, 2, 4, 5, 6, 7], 288817152⟩

private def earlier601 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved601 : Receipt (catalogue 1) cutLedger ranks entry601.count entry601.edges :=
  earlier601.check entry601 guidedBook 6802 (by kernel_check_true) (by kernel_check_true)

private def entry602 : SearchPosition :=
  ⟨6, 12, [(3,0,10),(1,11,10)], [0, 2, 4, 5, 6, 7], 277757952⟩

private def earlier602 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved602 : Receipt (catalogue 1) cutLedger ranks entry602.count entry602.edges :=
  earlier602.check entry602 guidedBook 6833 (by kernel_check_true) (by kernel_check_true)

private def entry603 : SearchPosition :=
  ⟨6, 13, [(3,0,10),(1,11,12)], [0, 2, 4, 5, 6, 7], 280952832⟩

private def earlier603 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved603 : Receipt (catalogue 1) cutLedger ranks entry603.count entry603.edges :=
  earlier603.check entry603 guidedBook 6836 (by kernel_check_true) (by kernel_check_true)

private def entry604 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,1,9)], [0, 2, 4, 5, 6, 7], 264732672⟩

private def earlier604 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved604 : Receipt (catalogue 1) cutLedger ranks entry604.count entry604.edges :=
  earlier604.check entry604 guidedBook 6963 (by kernel_check_true) (by kernel_check_true)

private def entry605 : SearchPosition :=
  ⟨6, 11, [(3,0,10),(1,1,8)], [0, 2, 4, 5, 6, 7], 264732672⟩

private def earlier605 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved605 : Receipt (catalogue 1) cutLedger ranks entry605.count entry605.edges :=
  earlier605.check entry605 guidedBook 6959 (by kernel_check_true) (by kernel_check_true)

private def entry606 : SearchPosition :=
  ⟨6, 12, [(3,0,10),(1,11,7)], [0, 2, 4, 5, 6, 7], 284884992⟩

private def earlier606 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved606 : Receipt (catalogue 1) cutLedger ranks entry606.count entry606.edges :=
  earlier606.check entry606 guidedBook 6787 (by kernel_check_true) (by kernel_check_true)

private theorem moved574 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved578

private theorem moved575 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved581

private theorem moved576 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved584

private theorem moved577 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved589

private theorem moved578 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved590

private theorem moved579 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved591

private theorem moved580 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,10),(1,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved592

private def entry607 : SearchPosition :=
  ⟨7, 11, [(3,0,10)], [0, 1, 2, 4, 5, 6, 7], 210173952⟩

private def earlier607 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 4772618 (Notebook.split 4737802 (Notebook.split 4729610 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved593).add solved560).add solved578).add moved574)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved584).add moved576).add solved588).add solved581))
    (Notebook.split 4758282 (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved575).add solved564).add solved568).add solved596)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved592).add moved580).add solved605).add solved604)))
    (Notebook.split 5018378 (Notebook.split 4887306 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved598).add solved599).add solved590).add moved578)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved591).add moved579).add solved597).add solved589))
    (Notebook.split 5088010 (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved577).add solved595).add solved594).add solved601)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved600).add solved606).add solved602).add solved603)))

private theorem solved607 : Receipt (catalogue 1) cutLedger ranks entry607.count entry607.edges :=
  earlier607.check entry607 guidedBook 6312 (by kernel_check_true) (by kernel_check_true)

private def entry608 : SearchPosition :=
  ⟨5, 10, [(3,0,8),(1,0,2),(2,1,2)], [0, 4, 5, 6, 7], 657457152⟩

private def earlier608 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved608 : Receipt (catalogue 1) cutLedger ranks entry608.count entry608.edges :=
  earlier608.check entry608 guidedBook 6980 (by kernel_check_true) (by kernel_check_true)

private def entry609 : SearchPosition :=
  ⟨5, 10, [(3,0,8),(1,0,2),(2,1,4)], [0, 4, 5, 6, 7], 597491712⟩

private def earlier609 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved609 : Receipt (catalogue 1) cutLedger ranks entry609.count entry609.edges :=
  earlier609.check entry609 guidedBook 7034 (by kernel_check_true) (by kernel_check_true)

private def entry610 : SearchPosition :=
  ⟨5, 10, [(3,0,8),(1,0,2),(2,1,5)], [0, 4, 5, 6, 7], 587661312⟩

private def earlier610 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved610 : Receipt (catalogue 1) cutLedger ranks entry610.count entry610.edges :=
  earlier610.check entry610 guidedBook 7068 (by kernel_check_true) (by kernel_check_true)

private def entry611 : SearchPosition :=
  ⟨5, 10, [(3,0,8),(1,0,2),(2,3,2)], [0, 4, 5, 6, 7], 538509312⟩

private def earlier611 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved611 : Receipt (catalogue 1) cutLedger ranks entry611.count entry611.edges :=
  earlier611.check entry611 guidedBook 7083 (by kernel_check_true) (by kernel_check_true)

private def entry612 : SearchPosition :=
  ⟨5, 10, [(3,0,8),(1,0,2),(2,5,2)], [0, 4, 5, 6, 7], 541458432⟩

private def earlier612 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved612 : Receipt (catalogue 1) cutLedger ranks entry612.count entry612.edges :=
  earlier612.check entry612 guidedBook 7089 (by kernel_check_true) (by kernel_check_true)

private theorem moved581 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,8),(1,0,2),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved609

private theorem moved582 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,8),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved610

private theorem moved583 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,8),(1,0,2),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved611

private theorem moved584 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,8),(1,0,2),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved612

private def entry613 : SearchPosition :=
  ⟨6, 10, [(3,0,8),(1,0,2)], [0, 2, 4, 5, 6, 7], 419561472⟩

private def earlier613 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10830222088 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved608).add moved581).add solved609).add solved610)
    (Notebook.split 11014771464 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved582).add solved611)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved583).add solved612).add moved584))

private theorem solved613 : Receipt (catalogue 1) cutLedger ranks entry613.count entry613.edges :=
  earlier613.check entry613 guidedBook 6979 (by kernel_check_true) (by kernel_check_true)

private def entry614 : SearchPosition :=
  ⟨5, 11, [(3,0,8),(1,0,10),(2,1,4)], [0, 4, 5, 6, 7], 567508992⟩

private def earlier614 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved614 : Receipt (catalogue 1) cutLedger ranks entry614.count entry614.edges :=
  earlier614.check entry614 guidedBook 7156 (by kernel_check_true) (by kernel_check_true)

private def entry615 : SearchPosition :=
  ⟨5, 11, [(3,0,8),(1,0,10),(2,1,5)], [0, 4, 5, 6, 7], 557187072⟩

private def earlier615 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved615 : Receipt (catalogue 1) cutLedger ranks entry615.count entry615.edges :=
  earlier615.check entry615 guidedBook 7176 (by kernel_check_true) (by kernel_check_true)

private theorem moved585 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,8),(1,0,10),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved614

private theorem moved586 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,8),(1,0,10),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved615

private def entry616 : SearchPosition :=
  ⟨6, 11, [(3,0,8),(1,0,10)], [0, 2, 4, 5, 6, 7], 389578752⟩

private def earlier616 : Notebook (catalogue 1) cutLedger ranks :=
  ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved585).add solved614).add solved615).add moved586

private theorem solved616 : Receipt (catalogue 1) cutLedger ranks entry616.count entry616.edges :=
  earlier616.check entry616 guidedBook 7144 (by kernel_check_true) (by kernel_check_true)

private def entry617 : SearchPosition :=
  ⟨5, 10, [(3,0,8),(1,0,3),(2,1,4)], [0, 4, 5, 6, 7], 570949632⟩

private def earlier617 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved617 : Receipt (catalogue 1) cutLedger ranks entry617.count entry617.edges :=
  earlier617.check entry617 guidedBook 9813 (by kernel_check_true) (by kernel_check_true)

private theorem moved587 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,8),(1,0,4),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved617

private def entry618 : SearchPosition :=
  ⟨6, 10, [(3,0,8),(1,0,4)], [0, 2, 4, 5, 6, 7], 394985472⟩

private def earlier618 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved587

private theorem solved618 : Receipt (catalogue 1) cutLedger ranks entry618.count entry618.edges :=
  earlier618.check entry618 guidedBook 7113 (by kernel_check_true) (by kernel_check_true)

private def entry619 : SearchPosition :=
  ⟨5, 10, [(3,0,8),(1,0,9),(2,1,4)], [0, 4, 5, 6, 7], 567017472⟩

private def earlier619 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved619 : Receipt (catalogue 1) cutLedger ranks entry619.count entry619.edges :=
  earlier619.check entry619 guidedBook 7246 (by kernel_check_true) (by kernel_check_true)

private def entry620 : SearchPosition :=
  ⟨5, 10, [(3,0,8),(1,0,9),(2,1,5)], [0, 4, 5, 6, 7], 555220992⟩

private def earlier620 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved620 : Receipt (catalogue 1) cutLedger ranks entry620.count entry620.edges :=
  earlier620.check entry620 guidedBook 7261 (by kernel_check_true) (by kernel_check_true)

private theorem moved588 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,8),(1,0,9),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved619

private theorem moved589 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,8),(1,0,9),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved620

private def entry621 : SearchPosition :=
  ⟨6, 10, [(3,0,8),(1,0,9)], [0, 2, 4, 5, 6, 7], 392036352⟩

private def earlier621 : Notebook (catalogue 1) cutLedger ranks :=
  ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved588).add solved619).add solved620).add moved589

private theorem solved621 : Receipt (catalogue 1) cutLedger ranks entry621.count entry621.edges :=
  earlier621.check entry621 guidedBook 7235 (by kernel_check_true) (by kernel_check_true)

private def entry622 : SearchPosition :=
  ⟨5, 10, [(3,0,8),(1,0,8),(2,1,5)], [0, 4, 5, 6, 7], 553254912⟩

private def earlier622 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved622 : Receipt (catalogue 1) cutLedger ranks entry622.count entry622.edges :=
  earlier622.check entry622 guidedBook 7229 (by kernel_check_true) (by kernel_check_true)

private theorem moved590 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,8),(1,0,8),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved622

private def entry623 : SearchPosition :=
  ⟨6, 10, [(3,0,8),(1,0,8)], [0, 2, 4, 5, 6, 7], 376307712⟩

private def earlier623 : Notebook (catalogue 1) cutLedger ranks :=
  ((Notebook.empty (catalogue 1) cutLedger ranks).add solved622).add moved590

private theorem solved623 : Receipt (catalogue 1) cutLedger ranks entry623.count entry623.edges :=
  earlier623.check entry623 guidedBook 7205 (by kernel_check_true) (by kernel_check_true)

private def entry624 : SearchPosition :=
  ⟨5, 10, [(3,0,8),(1,0,6),(2,1,4)], [0, 4, 5, 6, 7], 561119232⟩

private def earlier624 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved624 : Receipt (catalogue 1) cutLedger ranks entry624.count entry624.edges :=
  earlier624.check entry624 guidedBook 9815 (by kernel_check_true) (by kernel_check_true)

private theorem moved591 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,8),(1,0,5),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved624

private def entry625 : SearchPosition :=
  ⟨6, 10, [(3,0,8),(1,0,5)], [0, 2, 4, 5, 6, 7], 384172032⟩

private def earlier625 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved591

private theorem solved625 : Receipt (catalogue 1) cutLedger ranks entry625.count entry625.edges :=
  earlier625.check entry625 guidedBook 7278 (by kernel_check_true) (by kernel_check_true)

private def entry626 : SearchPosition :=
  ⟨5, 10, [(3,0,8),(1,0,7),(2,1,4)], [0, 4, 5, 6, 7], 563085312⟩

private def earlier626 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved626 : Receipt (catalogue 1) cutLedger ranks entry626.count entry626.edges :=
  earlier626.check entry626 guidedBook 7316 (by kernel_check_true) (by kernel_check_true)

private theorem moved592 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,8),(1,0,7),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved626

private def entry627 : SearchPosition :=
  ⟨6, 10, [(3,0,8),(1,3,2)], [0, 2, 4, 5, 6, 7], 308477952⟩

private def earlier627 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved627 : Receipt (catalogue 1) cutLedger ranks entry627.count entry627.edges :=
  earlier627.check entry627 guidedBook 7350 (by kernel_check_true) (by kernel_check_true)

private def entry628 : SearchPosition :=
  ⟨6, 10, [(3,0,8),(1,5,2)], [0, 2, 4, 5, 6, 7], 312410112⟩

private def earlier628 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved628 : Receipt (catalogue 1) cutLedger ranks entry628.count entry628.edges :=
  earlier628.check entry628 guidedBook 7363 (by kernel_check_true) (by kernel_check_true)

private def entry629 : SearchPosition :=
  ⟨6, 10, [(3,0,8),(1,0,7)], [0, 2, 4, 5, 6, 7], 382205952⟩

private def earlier629 : Notebook (catalogue 1) cutLedger ranks :=
  ((Notebook.empty (catalogue 1) cutLedger ranks).add moved592).add solved626

private theorem solved629 : Receipt (catalogue 1) cutLedger ranks entry629.count entry629.edges :=
  earlier629.check entry629 guidedBook 7309 (by kernel_check_true) (by kernel_check_true)

private def entry630 : SearchPosition :=
  ⟨6, 10, [(3,0,8),(1,0,1)], [0, 2, 4, 5, 6, 7], 383188992⟩

private def earlier630 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved630 : Receipt (catalogue 1) cutLedger ranks entry630.count entry630.edges :=
  earlier630.check entry630 guidedBook 7191 (by kernel_check_true) (by kernel_check_true)

private def entry631 : SearchPosition :=
  ⟨6, 11, [(3,0,8),(1,10,2)], [0, 2, 4, 5, 6, 7], 320765952⟩

private def earlier631 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved631 : Receipt (catalogue 1) cutLedger ranks entry631.count entry631.edges :=
  earlier631.check entry631 guidedBook 7343 (by kernel_check_true) (by kernel_check_true)

private theorem moved593 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,8),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved618

private theorem moved594 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,8),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved625

private theorem moved595 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,8),(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved627

private theorem moved596 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,8),(1,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved628

private def entry632 : SearchPosition :=
  ⟨7, 10, [(3,0,8)], [0, 1, 2, 4, 5, 6, 7], 208207872⟩

private def earlier632 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 4735752 (Notebook.split 4727560 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved630).add solved613).add moved593)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved618).add solved625).add moved594).add solved629))
    (Notebook.split 4854536 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved623).add solved621).add solved616).add solved627)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved595).add solved628).add moved596).add solved631))

private theorem solved632 : Receipt (catalogue 1) cutLedger ranks entry632.count entry632.edges :=
  earlier632.check entry632 guidedBook 6978 (by kernel_check_true) (by kernel_check_true)

private def entry633 : SearchPosition :=
  ⟨3, 10, [(3,0,7),(1,0,2),(2,1,2),(4,1,3),(5,0,8)], [0, 6, 7], 1023148032⟩

private def earlier633 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved633 : Receipt (catalogue 1) cutLedger ranks entry633.count entry633.edges :=
  earlier633.check entry633 guidedBook 7539 (by kernel_check_true) (by kernel_check_true)

private theorem moved597 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,2),(2,1,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved633

private def entry634 : SearchPosition :=
  ⟨4, 10, [(3,0,7),(1,0,2),(2,1,2),(4,1,8)], [0, 5, 6, 7], 818675712⟩

private def earlier634 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved634 : Receipt (catalogue 1) cutLedger ranks entry634.count entry634.edges :=
  earlier634.check entry634 guidedBook 7557 (by kernel_check_true) (by kernel_check_true)

private theorem moved598 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,2),(2,1,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved634

private def entry635 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,2),(2,1,2)], [0, 4, 5, 6, 7], 654508032⟩

private def earlier635 : Notebook (catalogue 1) cutLedger ranks :=
  ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved634).add moved598).add solved633).add moved597

private theorem solved635 : Receipt (catalogue 1) cutLedger ranks entry635.count entry635.edges :=
  earlier635.check entry635 guidedBook 7529 (by kernel_check_true) (by kernel_check_true)

private def entry636 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,2),(2,1,4)], [0, 4, 5, 6, 7], 595525632⟩

private def earlier636 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved636 : Receipt (catalogue 1) cutLedger ranks entry636.count entry636.edges :=
  earlier636.check entry636 guidedBook 7573 (by kernel_check_true) (by kernel_check_true)

private def entry637 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,2),(2,1,8)], [0, 4, 5, 6, 7], 589627392⟩

private def earlier637 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved637 : Receipt (catalogue 1) cutLedger ranks entry637.count entry637.edges :=
  earlier637.check entry637 guidedBook 7591 (by kernel_check_true) (by kernel_check_true)

private def entry638 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,2),(2,1,6)], [0, 4, 5, 6, 7], 583729152⟩

private def earlier638 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved638 : Receipt (catalogue 1) cutLedger ranks entry638.count entry638.edges :=
  earlier638.check entry638 guidedBook 7598 (by kernel_check_true) (by kernel_check_true)

private def entry639 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,2),(2,8,2)], [0, 4, 5, 6, 7], 541458432⟩

private def earlier639 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved639 : Receipt (catalogue 1) cutLedger ranks entry639.count entry639.edges :=
  earlier639.check entry639 guidedBook 7617 (by kernel_check_true) (by kernel_check_true)

private def entry640 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,2),(2,3,2)], [0, 4, 5, 6, 7], 536543232⟩

private def earlier640 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved640 : Receipt (catalogue 1) cutLedger ranks entry640.count entry640.edges :=
  earlier640.check entry640 guidedBook 7615 (by kernel_check_true) (by kernel_check_true)

private def entry641 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,2),(2,6,2)], [0, 4, 5, 6, 7], 537526272⟩

private def earlier641 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved641 : Receipt (catalogue 1) cutLedger ranks entry641.count entry641.edges :=
  earlier641.check entry641 guidedBook 7619 (by kernel_check_true) (by kernel_check_true)

private theorem moved599 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,2),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved636

private theorem moved600 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved637

private theorem moved601 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,2),(2,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved638

private theorem moved602 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,2),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved639

private theorem moved603 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,2),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved640

private theorem moved604 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,2),(2,5,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved641

private def entry642 : SearchPosition :=
  ⟨6, 10, [(3,0,7),(1,0,2)], [0, 2, 4, 5, 6, 7], 416612352⟩

private def earlier642 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10842804999 (Notebook.split 10826027783 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved635).add moved599).add solved636)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved601).add solved638).add solved637))
    (Notebook.split 11081880327 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved600).add solved640).add moved603)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved604).add solved641).add solved639).add moved602))

private theorem solved642 : Receipt (catalogue 1) cutLedger ranks entry642.count entry642.edges :=
  earlier642.check entry642 guidedBook 7528 (by kernel_check_true) (by kernel_check_true)

private def entry643 : SearchPosition :=
  ⟨5, 11, [(3,0,7),(1,0,10),(2,1,4)], [0, 4, 5, 6, 7], 566034432⟩

private def earlier643 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved643 : Receipt (catalogue 1) cutLedger ranks entry643.count entry643.edges :=
  earlier643.check entry643 guidedBook 7666 (by kernel_check_true) (by kernel_check_true)

private def entry644 : SearchPosition :=
  ⟨5, 11, [(3,0,7),(1,0,10),(2,1,8)], [0, 4, 5, 6, 7], 560627712⟩

private def earlier644 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved644 : Receipt (catalogue 1) cutLedger ranks entry644.count entry644.edges :=
  earlier644.check entry644 guidedBook 7680 (by kernel_check_true) (by kernel_check_true)

private def entry645 : SearchPosition :=
  ⟨5, 11, [(3,0,7),(1,0,10),(2,1,6)], [0, 4, 5, 6, 7], 554237952⟩

private def earlier645 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved645 : Receipt (catalogue 1) cutLedger ranks entry645.count entry645.edges :=
  earlier645.check entry645 guidedBook 7682 (by kernel_check_true) (by kernel_check_true)

private theorem moved605 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,7),(1,0,10),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved643

private theorem moved606 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,7),(1,0,10),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved644

private theorem moved607 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,7),(1,0,10),(2,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved645

private def entry646 : SearchPosition :=
  ⟨6, 11, [(3,0,7),(1,0,10)], [0, 2, 4, 5, 6, 7], 387612672⟩

private def earlier646 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10830238471 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved605).add solved643).add moved607)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved645).add solved644).add moved606)

private theorem solved646 : Receipt (catalogue 1) cutLedger ranks entry646.count entry646.edges :=
  earlier646.check entry646 guidedBook 7654 (by kernel_check_true) (by kernel_check_true)

private def entry647 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,4),(2,1,2)], [0, 4, 5, 6, 7], 595525632⟩

private def earlier647 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved647 : Receipt (catalogue 1) cutLedger ranks entry647.count entry647.edges :=
  earlier647.check entry647 guidedBook 9816 (by kernel_check_true) (by kernel_check_true)

private theorem moved608 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,3),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved647

private def entry648 : SearchPosition :=
  ⟨5, 11, [(3,0,7),(1,0,4),(2,1,10)], [0, 4, 5, 6, 7], 566034432⟩

private def earlier648 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved648 : Receipt (catalogue 1) cutLedger ranks entry648.count entry648.edges :=
  earlier648.check entry648 guidedBook 9820 (by kernel_check_true) (by kernel_check_true)

private theorem moved609 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,7),(1,0,3),(2,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved648

private def entry649 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,4),(2,1,3)], [0, 4, 5, 6, 7], 568983552⟩

private def earlier649 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved649 : Receipt (catalogue 1) cutLedger ranks entry649.count entry649.edges :=
  earlier649.check entry649 guidedBook 9821 (by kernel_check_true) (by kernel_check_true)

private theorem moved610 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,3),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved649

private def entry650 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,4),(2,1,4)], [0, 4, 5, 6, 7], 602406912⟩

private def earlier650 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved650 : Receipt (catalogue 1) cutLedger ranks entry650.count entry650.edges :=
  earlier650.check entry650 guidedBook 9823 (by kernel_check_true) (by kernel_check_true)

private theorem moved611 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,3),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved650

private def entry651 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,4),(2,1,8)], [0, 4, 5, 6, 7], 565051392⟩

private def earlier651 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved651 : Receipt (catalogue 1) cutLedger ranks entry651.count entry651.edges :=
  earlier651.check entry651 guidedBook 9825 (by kernel_check_true) (by kernel_check_true)

private theorem moved612 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,3),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved651

private theorem moved613 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,3),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved651

private def entry652 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,4),(2,1,6)], [0, 4, 5, 6, 7], 564068352⟩

private def earlier652 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved652 : Receipt (catalogue 1) cutLedger ranks entry652.count entry652.edges :=
  earlier652.check entry652 guidedBook 9826 (by kernel_check_true) (by kernel_check_true)

private theorem moved614 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,3),(2,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved652

private def entry653 : SearchPosition :=
  ⟨6, 10, [(3,0,7),(1,0,3)], [0, 2, 4, 5, 6, 7], 392036352⟩

private def earlier653 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10826029831 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved608).add moved611).add moved610)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved614).add moved613).add moved612).add moved609)

private theorem solved653 : Receipt (catalogue 1) cutLedger ranks entry653.count entry653.edges :=
  earlier653.check entry653 guidedBook 7637 (by kernel_check_true) (by kernel_check_true)

private def entry654 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,8),(2,1,4)], [0, 4, 5, 6, 7], 565051392⟩

private def earlier654 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved654 : Receipt (catalogue 1) cutLedger ranks entry654.count entry654.edges :=
  earlier654.check entry654 guidedBook 7717 (by kernel_check_true) (by kernel_check_true)

private def entry655 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,8),(2,1,6)], [0, 4, 5, 6, 7], 552271872⟩

private def earlier655 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved655 : Receipt (catalogue 1) cutLedger ranks entry655.count entry655.edges :=
  earlier655.check entry655 guidedBook 7729 (by kernel_check_true) (by kernel_check_true)

private theorem moved615 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,8),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved654

private theorem moved616 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,8),(2,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved655

private def entry656 : SearchPosition :=
  ⟨6, 10, [(3,0,7),(1,0,8)], [0, 2, 4, 5, 6, 7], 384172032⟩

private def earlier656 : Notebook (catalogue 1) cutLedger ranks :=
  ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved615).add solved654).add moved616).add solved655

private theorem solved656 : Receipt (catalogue 1) cutLedger ranks entry656.count entry656.edges :=
  earlier656.check entry656 guidedBook 7709 (by kernel_check_true) (by kernel_check_true)

private def entry657 : SearchPosition :=
  ⟨5, 11, [(3,0,7),(1,0,5),(2,1,10)], [0, 4, 5, 6, 7], 554237952⟩

private def earlier657 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved657 : Receipt (catalogue 1) cutLedger ranks entry657.count entry657.edges :=
  earlier657.check entry657 guidedBook 9827 (by kernel_check_true) (by kernel_check_true)

private theorem moved617 : Receipt (catalogue 1) cutLedger ranks 11 [(3,0,7),(1,0,6),(2,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved657

private def entry658 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,5),(2,1,5)], [0, 4, 5, 6, 7], 578813952⟩

private def earlier658 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved658 : Receipt (catalogue 1) cutLedger ranks entry658.count entry658.edges :=
  earlier658.check entry658 guidedBook 9829 (by kernel_check_true) (by kernel_check_true)

private theorem moved618 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,6),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved658

private def entry659 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,5),(2,1,6)], [0, 4, 5, 6, 7], 552271872⟩

private def earlier659 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved659 : Receipt (catalogue 1) cutLedger ranks entry659.count entry659.edges :=
  earlier659.check entry659 guidedBook 9832 (by kernel_check_true) (by kernel_check_true)

private theorem moved619 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,6),(2,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved659

private def entry660 : SearchPosition :=
  ⟨6, 10, [(3,0,7),(1,0,6)], [0, 2, 4, 5, 6, 7], 379256832⟩

private def earlier660 : Notebook (catalogue 1) cutLedger ranks :=
  (((Notebook.empty (catalogue 1) cutLedger ranks).add moved619).add moved618).add moved617

private theorem solved660 : Receipt (catalogue 1) cutLedger ranks entry660.count entry660.edges :=
  earlier660.check entry660 guidedBook 7741 (by kernel_check_true) (by kernel_check_true)

private def entry661 : SearchPosition :=
  ⟨5, 10, [(3,0,7),(1,0,7),(2,1,8)], [0, 4, 5, 6, 7], 558170112⟩

private def earlier661 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved661 : Receipt (catalogue 1) cutLedger ranks entry661.count entry661.edges :=
  earlier661.check entry661 guidedBook 7770 (by kernel_check_true) (by kernel_check_true)

private theorem moved620 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,7),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved661

private def entry662 : SearchPosition :=
  ⟨6, 10, [(3,0,7),(1,8,2)], [0, 2, 4, 5, 6, 7], 314376192⟩

private def earlier662 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved662 : Receipt (catalogue 1) cutLedger ranks entry662.count entry662.edges :=
  earlier662.check entry662 guidedBook 7787 (by kernel_check_true) (by kernel_check_true)

private def entry663 : SearchPosition :=
  ⟨6, 10, [(3,0,7),(1,3,2)], [0, 2, 4, 5, 6, 7], 306511872⟩

private def earlier663 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved663 : Receipt (catalogue 1) cutLedger ranks entry663.count entry663.edges :=
  earlier663.check entry663 guidedBook 7784 (by kernel_check_true) (by kernel_check_true)

private def entry664 : SearchPosition :=
  ⟨6, 10, [(3,0,7),(1,6,2)], [0, 2, 4, 5, 6, 7], 308477952⟩

private def earlier664 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved664 : Receipt (catalogue 1) cutLedger ranks entry664.count entry664.edges :=
  earlier664.check entry664 guidedBook 7791 (by kernel_check_true) (by kernel_check_true)

private def entry665 : SearchPosition :=
  ⟨6, 10, [(3,0,7),(1,0,7)], [0, 2, 4, 5, 6, 7], 370409472⟩

private def earlier665 : Notebook (catalogue 1) cutLedger ranks :=
  ((Notebook.empty (catalogue 1) cutLedger ranks).add solved661).add moved620

private theorem solved665 : Receipt (catalogue 1) cutLedger ranks entry665.count entry665.edges :=
  earlier665.check entry665 guidedBook 7756 (by kernel_check_true) (by kernel_check_true)

private def entry666 : SearchPosition :=
  ⟨6, 10, [(3,0,7),(1,0,1)], [0, 2, 4, 5, 6, 7], 379256832⟩

private def earlier666 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved666 : Receipt (catalogue 1) cutLedger ranks entry666.count entry666.edges :=
  earlier666.check entry666 guidedBook 7696 (by kernel_check_true) (by kernel_check_true)

private theorem moved621 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved653

private theorem moved622 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved656

private theorem moved623 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved660

private theorem moved624 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved662

private theorem moved625 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved663

private theorem moved626 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,7),(1,5,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved664

private def entry667 : SearchPosition :=
  ⟨7, 10, [(3,0,7)], [0, 1, 2, 4, 5, 6, 7], 204275712⟩

private def earlier667 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 4737799 (Notebook.split 4729607 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved666).add solved642).add solved653).add moved621)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved623).add solved660).add solved665).add solved656))
    (Notebook.split 4887303 (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved622).add solved646).add solved663).add moved625)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved626).add solved664).add solved662).add moved624))

private theorem solved667 : Receipt (catalogue 1) cutLedger ranks entry667.count entry667.edges :=
  earlier667.check entry667 guidedBook 7527 (by kernel_check_true) (by kernel_check_true)

private def entry668 : SearchPosition :=
  ⟨3, 11, [(3,10,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)], [0, 6, 7], 1023639552⟩

private def earlier668 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved668 : Receipt (catalogue 1) cutLedger ranks entry668.count entry668.edges :=
  earlier668.check entry668 guidedBook 8154 (by kernel_check_true) (by kernel_check_true)

private theorem moved627 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved668

private def entry669 : SearchPosition :=
  ⟨4, 11, [(3,10,1),(1,0,2),(2,1,2),(4,1,8)], [0, 5, 6, 7], 809828352⟩

private def earlier669 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved669 : Receipt (catalogue 1) cutLedger ranks entry669.count entry669.edges :=
  earlier669.check entry669 guidedBook 8174 (by kernel_check_true) (by kernel_check_true)

private theorem moved628 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,1),(1,0,2),(2,1,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved669

private def entry670 : SearchPosition :=
  ⟨5, 11, [(3,10,1),(1,0,2),(2,1,2)], [0, 4, 5, 6, 7], 639762432⟩

private def earlier670 : Notebook (catalogue 1) cutLedger ranks :=
  ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved669).add moved628).add solved668).add moved627

private theorem solved670 : Receipt (catalogue 1) cutLedger ranks entry670.count entry670.edges :=
  earlier670.check entry670 guidedBook 8142 (by kernel_check_true) (by kernel_check_true)

private def entry671 : SearchPosition :=
  ⟨5, 11, [(3,10,1),(1,0,2),(2,1,3)], [0, 4, 5, 6, 7], 562593792⟩

private def earlier671 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved671 : Receipt (catalogue 1) cutLedger ranks entry671.count entry671.edges :=
  earlier671.check entry671 guidedBook 8191 (by kernel_check_true) (by kernel_check_true)

private def entry672 : SearchPosition :=
  ⟨5, 11, [(3,10,1),(1,0,2),(2,1,8)], [0, 4, 5, 6, 7], 563085312⟩

private def earlier672 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved672 : Receipt (catalogue 1) cutLedger ranks entry672.count entry672.edges :=
  earlier672.check entry672 guidedBook 8202 (by kernel_check_true) (by kernel_check_true)

private def entry673 : SearchPosition :=
  ⟨5, 11, [(3,10,1),(1,0,2),(2,1,5)], [0, 4, 5, 6, 7], 560627712⟩

private def earlier673 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved673 : Receipt (catalogue 1) cutLedger ranks entry673.count entry673.edges :=
  earlier673.check entry673 guidedBook 8205 (by kernel_check_true) (by kernel_check_true)

private def entry674 : SearchPosition :=
  ⟨5, 11, [(3,10,1),(1,0,2),(2,8,2)], [0, 4, 5, 6, 7], 535068672⟩

private def earlier674 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved674 : Receipt (catalogue 1) cutLedger ranks entry674.count entry674.edges :=
  earlier674.check entry674 guidedBook 8217 (by kernel_check_true) (by kernel_check_true)

private def entry675 : SearchPosition :=
  ⟨5, 11, [(3,10,1),(1,0,2),(2,3,2)], [0, 4, 5, 6, 7], 536543232⟩

private def earlier675 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved675 : Receipt (catalogue 1) cutLedger ranks entry675.count entry675.edges :=
  earlier675.check entry675 guidedBook 8215 (by kernel_check_true) (by kernel_check_true)

private def entry676 : SearchPosition :=
  ⟨5, 11, [(3,10,1),(1,0,2),(2,5,2)], [0, 4, 5, 6, 7], 529170432⟩

private def earlier676 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved676 : Receipt (catalogue 1) cutLedger ranks entry676.count entry676.edges :=
  earlier676.check entry676 guidedBook 8219 (by kernel_check_true) (by kernel_check_true)

private theorem moved629 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,1),(1,0,2),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved671

private theorem moved630 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,1),(1,0,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved672

private theorem moved631 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,1),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved673

private theorem moved632 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,1),(1,0,2),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved674

private theorem moved633 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,1),(1,0,2),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved675

private theorem moved634 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,1),(1,0,2),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved676

private def entry677 : SearchPosition :=
  ⟨6, 11, [(3,10,1),(1,0,2)], [0, 2, 4, 5, 6, 7], 402849792⟩

private def earlier677 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10842805153 (Notebook.split 10826027937 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved670).add solved671).add moved629)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved673).add moved631).add solved672))
    (Notebook.split 11081880481 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved630).add solved675).add moved633)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved676).add moved634).add solved674).add moved632))

private theorem solved677 : Receipt (catalogue 1) cutLedger ranks entry677.count entry677.edges :=
  earlier677.check entry677 guidedBook 8141 (by kernel_check_true) (by kernel_check_true)

private def entry678 : SearchPosition :=
  ⟨5, 11, [(3,10,1),(1,0,3),(2,1,2)], [0, 4, 5, 6, 7], 562593792⟩

private def earlier678 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved678 : Receipt (catalogue 1) cutLedger ranks entry678.count entry678.edges :=
  earlier678.check entry678 guidedBook 9834 (by kernel_check_true) (by kernel_check_true)

private theorem moved635 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,1),(1,0,4),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved678

private def entry679 : SearchPosition :=
  ⟨6, 11, [(3,10,1),(1,0,4)], [0, 2, 4, 5, 6, 7], 351240192⟩

private def earlier679 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved635

private theorem solved679 : Receipt (catalogue 1) cutLedger ranks entry679.count entry679.edges :=
  earlier679.check entry679 guidedBook 8225 (by kernel_check_true) (by kernel_check_true)

private def entry680 : SearchPosition :=
  ⟨6, 11, [(3,10,1),(1,0,8)], [0, 2, 4, 5, 6, 7], 353697792⟩

private def earlier680 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved680 : Receipt (catalogue 1) cutLedger ranks entry680.count entry680.edges :=
  earlier680.check entry680 guidedBook 8281 (by kernel_check_true) (by kernel_check_true)

private def entry681 : SearchPosition :=
  ⟨6, 11, [(3,10,1),(1,0,5)], [0, 2, 4, 5, 6, 7], 352223232⟩

private def earlier681 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved681 : Receipt (catalogue 1) cutLedger ranks entry681.count entry681.edges :=
  earlier681.check entry681 guidedBook 8297 (by kernel_check_true) (by kernel_check_true)

private def entry682 : SearchPosition :=
  ⟨6, 11, [(3,10,1),(1,8,2)], [0, 2, 4, 5, 6, 7], 299139072⟩

private def earlier682 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved682 : Receipt (catalogue 1) cutLedger ranks entry682.count entry682.edges :=
  earlier682.check entry682 guidedBook 8337 (by kernel_check_true) (by kernel_check_true)

private def entry683 : SearchPosition :=
  ⟨6, 11, [(3,10,1),(1,3,2)], [0, 2, 4, 5, 6, 7], 302579712⟩

private def earlier683 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved683 : Receipt (catalogue 1) cutLedger ranks entry683.count entry683.edges :=
  earlier683.check entry683 guidedBook 8334 (by kernel_check_true) (by kernel_check_true)

private def entry684 : SearchPosition :=
  ⟨6, 11, [(3,10,1),(1,5,2)], [0, 2, 4, 5, 6, 7], 292257792⟩

private def earlier684 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved684 : Receipt (catalogue 1) cutLedger ranks entry684.count entry684.edges :=
  earlier684.check entry684 guidedBook 8340 (by kernel_check_true) (by kernel_check_true)

private def entry685 : SearchPosition :=
  ⟨6, 12, [(3,10,1),(1,0,11)], [0, 2, 4, 5, 6, 7], 355418112⟩

private def earlier685 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved685 : Receipt (catalogue 1) cutLedger ranks entry685.count entry685.edges :=
  earlier685.check entry685 guidedBook 8252 (by kernel_check_true) (by kernel_check_true)

private theorem moved636 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,1),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved679

private theorem moved637 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,1),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved680

private theorem moved638 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,1),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved681

private theorem moved639 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,1),(1,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved682

private theorem moved640 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,1),(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved683

private theorem moved641 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,1),(1,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved684

private def entry686 : SearchPosition :=
  ⟨7, 11, [(3,10,1)], [0, 1, 2, 4, 5, 6, 7], 177733632⟩

private def earlier686 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 4742049 (Notebook.split 4729761 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved677).add moved636).add solved679)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved681).add moved638).add solved680).add moved637))
    (Notebook.split 4887457 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved685).add solved683).add moved640)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved684).add moved641).add solved682).add moved639))

private theorem solved686 : Receipt (catalogue 1) cutLedger ranks entry686.count entry686.edges :=
  earlier686.check entry686 guidedBook 8140 (by kernel_check_true) (by kernel_check_true)

private def entry687 : SearchPosition :=
  ⟨4, 10, [(3,2,1),(1,0,2),(2,1,2),(5,0,8)], [0, 4, 6, 7], 804913152⟩

private def earlier687 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved687 : Receipt (catalogue 1) cutLedger ranks entry687.count entry687.edges :=
  earlier687.check entry687 guidedBook 7968 (by kernel_check_true) (by kernel_check_true)

private theorem moved642 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,1),(1,0,2),(2,1,2),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved687

private def entry688 : SearchPosition :=
  ⟨5, 10, [(3,2,1),(1,0,2),(2,1,2)], [0, 4, 5, 6, 7], 633864192⟩

private def earlier688 : Notebook (catalogue 1) cutLedger ranks :=
  ((Notebook.empty (catalogue 1) cutLedger ranks).add solved687).add moved642

private theorem solved688 : Receipt (catalogue 1) cutLedger ranks entry688.count entry688.edges :=
  earlier688.check entry688 guidedBook 7945 (by kernel_check_true) (by kernel_check_true)

private def entry689 : SearchPosition :=
  ⟨5, 10, [(3,2,1),(1,0,2),(2,1,3)], [0, 4, 5, 6, 7], 565051392⟩

private def earlier689 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved689 : Receipt (catalogue 1) cutLedger ranks entry689.count entry689.edges :=
  earlier689.check entry689 guidedBook 7985 (by kernel_check_true) (by kernel_check_true)

private def entry690 : SearchPosition :=
  ⟨5, 10, [(3,2,1),(1,0,2),(2,1,8)], [0, 4, 5, 6, 7], 561119232⟩

private def earlier690 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved690 : Receipt (catalogue 1) cutLedger ranks entry690.count entry690.edges :=
  earlier690.check entry690 guidedBook 7993 (by kernel_check_true) (by kernel_check_true)

private def entry691 : SearchPosition :=
  ⟨5, 10, [(3,2,1),(1,0,2),(2,1,5)], [0, 4, 5, 6, 7], 558170112⟩

private def earlier691 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved691 : Receipt (catalogue 1) cutLedger ranks entry691.count entry691.edges :=
  earlier691.check entry691 guidedBook 7996 (by kernel_check_true) (by kernel_check_true)

private def entry692 : SearchPosition :=
  ⟨5, 10, [(3,2,1),(1,0,2),(2,8,2)], [0, 4, 5, 6, 7], 526712832⟩

private def earlier692 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved692 : Receipt (catalogue 1) cutLedger ranks entry692.count entry692.edges :=
  earlier692.check entry692 guidedBook 8006 (by kernel_check_true) (by kernel_check_true)

private def entry693 : SearchPosition :=
  ⟨5, 10, [(3,2,1),(1,0,2),(2,3,2)], [0, 4, 5, 6, 7], 525729792⟩

private def earlier693 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved693 : Receipt (catalogue 1) cutLedger ranks entry693.count entry693.edges :=
  earlier693.check entry693 guidedBook 8004 (by kernel_check_true) (by kernel_check_true)

private theorem moved643 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,1),(1,0,2),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved689

private theorem moved644 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,1),(1,0,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved690

private theorem moved645 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,1),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved691

private theorem moved646 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,1),(1,0,2),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved692

private theorem moved647 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,1),(1,0,2),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved693

private def entry694 : SearchPosition :=
  ⟨6, 10, [(3,2,1),(1,0,2)], [0, 2, 4, 5, 6, 7], 396951552⟩

private def earlier694 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10838610721 (Notebook.split 10821833505 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved688).add solved689)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved643).add solved691).add moved645))
    (Notebook.split 11014771489 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved690).add moved644).add solved693)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved647).add solved692).add moved646))

private theorem solved694 : Receipt (catalogue 1) cutLedger ranks entry694.count entry694.edges :=
  earlier694.check entry694 guidedBook 7944 (by kernel_check_true) (by kernel_check_true)

private def entry695 : SearchPosition :=
  ⟨6, 10, [(3,2,1),(1,0,4)], [0, 2, 4, 5, 6, 7], 349765632⟩

private def earlier695 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved695 : Receipt (catalogue 1) cutLedger ranks entry695.count entry695.edges :=
  earlier695.check entry695 guidedBook 8016 (by kernel_check_true) (by kernel_check_true)

private def entry696 : SearchPosition :=
  ⟨6, 10, [(3,2,1),(1,0,8)], [0, 2, 4, 5, 6, 7], 348782592⟩

private def earlier696 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved696 : Receipt (catalogue 1) cutLedger ranks entry696.count entry696.edges :=
  earlier696.check entry696 guidedBook 8054 (by kernel_check_true) (by kernel_check_true)

private def entry697 : SearchPosition :=
  ⟨6, 10, [(3,2,1),(1,0,5)], [0, 2, 4, 5, 6, 7], 348782592⟩

private def earlier697 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved697 : Receipt (catalogue 1) cutLedger ranks entry697.count entry697.edges :=
  earlier697.check entry697 guidedBook 8068 (by kernel_check_true) (by kernel_check_true)

private def entry698 : SearchPosition :=
  ⟨6, 10, [(3,2,1),(1,8,2)], [0, 2, 4, 5, 6, 7], 288817152⟩

private def earlier698 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved698 : Receipt (catalogue 1) cutLedger ranks entry698.count entry698.edges :=
  earlier698.check entry698 guidedBook 8102 (by kernel_check_true) (by kernel_check_true)

private def entry699 : SearchPosition :=
  ⟨6, 10, [(3,2,1),(1,3,2)], [0, 2, 4, 5, 6, 7], 290783232⟩

private def earlier699 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved699 : Receipt (catalogue 1) cutLedger ranks entry699.count entry699.edges :=
  earlier699.check entry699 guidedBook 8099 (by kernel_check_true) (by kernel_check_true)

private def entry700 : SearchPosition :=
  ⟨6, 10, [(3,2,1),(1,5,2)], [0, 2, 4, 5, 6, 7], 281935872⟩

private def earlier700 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved700 : Receipt (catalogue 1) cutLedger ranks entry700.count entry700.edges :=
  earlier700.check entry700 guidedBook 8105 (by kernel_check_true) (by kernel_check_true)

private theorem moved648 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,1),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved695

private theorem moved649 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,1),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved696

private theorem moved650 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,1),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved697

private theorem moved651 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,1),(1,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved698

private theorem moved652 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,1),(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved699

private theorem moved653 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,1),(1,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved700

private def entry701 : SearchPosition :=
  ⟨7, 10, [(3,2,1)], [0, 1, 2, 4, 5, 6, 7], 177733632⟩

private def earlier701 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 4737825 (Notebook.split 4729633 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved694).add moved648).add solved695)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved697).add moved650).add solved696))
    (Notebook.split 4887329 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved649).add solved699).add moved652)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved700).add moved653).add solved698).add moved651))

private theorem solved701 : Receipt (catalogue 1) cutLedger ranks entry701.count entry701.edges :=
  earlier701.check entry701 guidedBook 7943 (by kernel_check_true) (by kernel_check_true)

private def entry702 : SearchPosition :=
  ⟨5, 10, [(3,8,1),(1,0,2),(2,1,2)], [0, 4, 5, 6, 7], 637796352⟩

private def earlier702 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved702 : Receipt (catalogue 1) cutLedger ranks entry702.count entry702.edges :=
  earlier702.check entry702 guidedBook 8395 (by kernel_check_true) (by kernel_check_true)

private def entry703 : SearchPosition :=
  ⟨5, 10, [(3,8,1),(1,0,2),(2,1,3)], [0, 4, 5, 6, 7], 561119232⟩

private def earlier703 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved703 : Receipt (catalogue 1) cutLedger ranks entry703.count entry703.edges :=
  earlier703.check entry703 guidedBook 8442 (by kernel_check_true) (by kernel_check_true)

private def entry704 : SearchPosition :=
  ⟨5, 10, [(3,8,1),(1,0,2),(2,1,5)], [0, 4, 5, 6, 7], 558170112⟩

private def earlier704 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved704 : Receipt (catalogue 1) cutLedger ranks entry704.count entry704.edges :=
  earlier704.check entry704 guidedBook 8456 (by kernel_check_true) (by kernel_check_true)

private def entry705 : SearchPosition :=
  ⟨5, 10, [(3,8,1),(1,0,2),(2,3,2)], [0, 4, 5, 6, 7], 533594112⟩

private def earlier705 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved705 : Receipt (catalogue 1) cutLedger ranks entry705.count entry705.edges :=
  earlier705.check entry705 guidedBook 8464 (by kernel_check_true) (by kernel_check_true)

private def entry706 : SearchPosition :=
  ⟨5, 10, [(3,8,1),(1,0,2),(2,5,2)], [0, 4, 5, 6, 7], 526712832⟩

private def earlier706 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved706 : Receipt (catalogue 1) cutLedger ranks entry706.count entry706.edges :=
  earlier706.check entry706 guidedBook 8470 (by kernel_check_true) (by kernel_check_true)

private theorem moved654 : Receipt (catalogue 1) cutLedger ranks 10 [(3,8,1),(1,0,2),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved703

private theorem moved655 : Receipt (catalogue 1) cutLedger ranks 10 [(3,8,1),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved704

private theorem moved656 : Receipt (catalogue 1) cutLedger ranks 10 [(3,8,1),(1,0,2),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved705

private theorem moved657 : Receipt (catalogue 1) cutLedger ranks 10 [(3,8,1),(1,0,2),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved706

private def entry707 : SearchPosition :=
  ⟨5, 10, [(3,8,1),(1,0,3),(2,1,2)], [0, 4, 5, 6, 7], 561119232⟩

private def earlier707 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved707 : Receipt (catalogue 1) cutLedger ranks entry707.count entry707.edges :=
  earlier707.check entry707 guidedBook 9837 (by kernel_check_true) (by kernel_check_true)

private theorem moved658 : Receipt (catalogue 1) cutLedger ranks 10 [(3,8,1),(1,0,4),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved707

private def entry708 : SearchPosition :=
  ⟨6, 10, [(3,8,1),(1,0,4)], [0, 2, 4, 5, 6, 7], 348782592⟩

private def earlier708 : Notebook (catalogue 1) cutLedger ranks :=
  (Notebook.empty (catalogue 1) cutLedger ranks).add moved658

private theorem solved708 : Receipt (catalogue 1) cutLedger ranks entry708.count entry708.edges :=
  earlier708.check entry708 guidedBook 8476 (by kernel_check_true) (by kernel_check_true)

private def entry709 : SearchPosition :=
  ⟨6, 10, [(3,8,1),(1,0,5)], [0, 2, 4, 5, 6, 7], 347799552⟩

private def earlier709 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved709 : Receipt (catalogue 1) cutLedger ranks entry709.count entry709.edges :=
  earlier709.check entry709 guidedBook 8539 (by kernel_check_true) (by kernel_check_true)

private def entry710 : SearchPosition :=
  ⟨6, 10, [(3,8,1),(1,3,2)], [0, 2, 4, 5, 6, 7], 298647552⟩

private def earlier710 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved710 : Receipt (catalogue 1) cutLedger ranks entry710.count entry710.edges :=
  earlier710.check entry710 guidedBook 8570 (by kernel_check_true) (by kernel_check_true)

private def entry711 : SearchPosition :=
  ⟨6, 10, [(3,8,1),(1,5,2)], [0, 2, 4, 5, 6, 7], 289800192⟩

private def earlier711 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved711 : Receipt (catalogue 1) cutLedger ranks entry711.count entry711.edges :=
  earlier711.check entry711 guidedBook 8579 (by kernel_check_true) (by kernel_check_true)

private theorem moved659 : Receipt (catalogue 1) cutLedger ranks 10 [(3,8,1),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved708

private theorem moved660 : Receipt (catalogue 1) cutLedger ranks 10 [(3,8,1),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved709

private theorem moved661 : Receipt (catalogue 1) cutLedger ranks 10 [(3,8,1),(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved710

private theorem moved662 : Receipt (catalogue 1) cutLedger ranks 10 [(3,8,1),(1,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved711

private def entry712 : SearchPosition :=
  ⟨7, 10, [(3,8,1)], [0, 1, 2, 4, 5, 6, 7], 173801472⟩

private def earlier712 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10813444993 (Notebook.split 4821889 (((((Notebook.empty (catalogue 1) cutLedger ranks).add moved659).add solved708).add solved709).add moved660)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved710).add moved661).add solved711).add moved662))
    (Notebook.split 10830222209 (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved702).add solved703).add moved654).add solved704)
    (Notebook.split 11014771585 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved655).add solved705)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved656).add solved706).add moved657)))

private theorem solved712 : Receipt (catalogue 1) cutLedger ranks entry712.count entry712.edges :=
  earlier712.check entry712 guidedBook 8393 (by kernel_check_true) (by kernel_check_true)

private def entry713 : SearchPosition :=
  ⟨4, 10, [(3,7,1),(1,0,2),(2,1,2),(5,0,8)], [0, 4, 6, 7], 804913152⟩

private def earlier713 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved713 : Receipt (catalogue 1) cutLedger ranks entry713.count entry713.edges :=
  earlier713.check entry713 guidedBook 8637 (by kernel_check_true) (by kernel_check_true)

private theorem moved663 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,1),(1,0,2),(2,1,2),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved713

private def entry714 : SearchPosition :=
  ⟨5, 10, [(3,7,1),(1,0,2),(2,1,2)], [0, 4, 5, 6, 7], 633864192⟩

private def earlier714 : Notebook (catalogue 1) cutLedger ranks :=
  ((Notebook.empty (catalogue 1) cutLedger ranks).add solved713).add moved663

private theorem solved714 : Receipt (catalogue 1) cutLedger ranks entry714.count entry714.edges :=
  earlier714.check entry714 guidedBook 8613 (by kernel_check_true) (by kernel_check_true)

private def entry715 : SearchPosition :=
  ⟨5, 10, [(3,7,1),(1,0,2),(2,1,3)], [0, 4, 5, 6, 7], 558170112⟩

private def earlier715 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved715 : Receipt (catalogue 1) cutLedger ranks entry715.count entry715.edges :=
  earlier715.check entry715 guidedBook 8654 (by kernel_check_true) (by kernel_check_true)

private def entry716 : SearchPosition :=
  ⟨5, 10, [(3,7,1),(1,0,2),(2,1,8)], [0, 4, 5, 6, 7], 557187072⟩

private def earlier716 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved716 : Receipt (catalogue 1) cutLedger ranks entry716.count entry716.edges :=
  earlier716.check entry716 guidedBook 8662 (by kernel_check_true) (by kernel_check_true)

private def entry717 : SearchPosition :=
  ⟨5, 10, [(3,7,1),(1,0,2),(2,1,5)], [0, 4, 5, 6, 7], 553254912⟩

private def earlier717 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved717 : Receipt (catalogue 1) cutLedger ranks entry717.count entry717.edges :=
  earlier717.check entry717 guidedBook 8665 (by kernel_check_true) (by kernel_check_true)

private def entry718 : SearchPosition :=
  ⟨5, 10, [(3,7,1),(1,0,2),(2,8,2)], [0, 4, 5, 6, 7], 529661952⟩

private def earlier718 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved718 : Receipt (catalogue 1) cutLedger ranks entry718.count entry718.edges :=
  earlier718.check entry718 guidedBook 8675 (by kernel_check_true) (by kernel_check_true)

private def entry719 : SearchPosition :=
  ⟨5, 10, [(3,7,1),(1,0,2),(2,3,2)], [0, 4, 5, 6, 7], 528678912⟩

private def earlier719 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved719 : Receipt (catalogue 1) cutLedger ranks entry719.count entry719.edges :=
  earlier719.check entry719 guidedBook 8673 (by kernel_check_true) (by kernel_check_true)

private theorem moved664 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,1),(1,0,2),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved715

private theorem moved665 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,1),(1,0,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved716

private theorem moved666 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,1),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved717

private theorem moved667 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,1),(1,0,2),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved718

private theorem moved668 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,1),(1,0,2),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved719

private def entry720 : SearchPosition :=
  ⟨6, 10, [(3,7,1),(1,0,2)], [0, 2, 4, 5, 6, 7], 396951552⟩

private def earlier720 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 10838610801 (Notebook.split 10821833585 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved714).add solved715)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved664).add solved717).add moved666))
    (Notebook.split 11014771569 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved716).add moved665).add solved719)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved668).add solved718).add moved667))

private theorem solved720 : Receipt (catalogue 1) cutLedger ranks entry720.count entry720.edges :=
  earlier720.check entry720 guidedBook 8612 (by kernel_check_true) (by kernel_check_true)

private def entry721 : SearchPosition :=
  ⟨6, 10, [(3,7,1),(1,0,4)], [0, 2, 4, 5, 6, 7], 343867392⟩

private def earlier721 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved721 : Receipt (catalogue 1) cutLedger ranks entry721.count entry721.edges :=
  earlier721.check entry721 guidedBook 8685 (by kernel_check_true) (by kernel_check_true)

private def entry722 : SearchPosition :=
  ⟨6, 10, [(3,7,1),(1,0,8)], [0, 2, 4, 5, 6, 7], 342884352⟩

private def earlier722 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved722 : Receipt (catalogue 1) cutLedger ranks entry722.count entry722.edges :=
  earlier722.check entry722 guidedBook 8718 (by kernel_check_true) (by kernel_check_true)

private def entry723 : SearchPosition :=
  ⟨6, 10, [(3,7,1),(1,0,5)], [0, 2, 4, 5, 6, 7], 338952192⟩

private def earlier723 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved723 : Receipt (catalogue 1) cutLedger ranks entry723.count entry723.edges :=
  earlier723.check entry723 guidedBook 8731 (by kernel_check_true) (by kernel_check_true)

private def entry724 : SearchPosition :=
  ⟨6, 10, [(3,7,1),(1,8,2)], [0, 2, 4, 5, 6, 7], 291766272⟩

private def earlier724 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved724 : Receipt (catalogue 1) cutLedger ranks entry724.count entry724.edges :=
  earlier724.check entry724 guidedBook 8763 (by kernel_check_true) (by kernel_check_true)

private def entry725 : SearchPosition :=
  ⟨6, 10, [(3,7,1),(1,3,2)], [0, 2, 4, 5, 6, 7], 291766272⟩

private def earlier725 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved725 : Receipt (catalogue 1) cutLedger ranks entry725.count entry725.edges :=
  earlier725.check entry725 guidedBook 8760 (by kernel_check_true) (by kernel_check_true)

private def entry726 : SearchPosition :=
  ⟨6, 10, [(3,7,1),(1,5,2)], [0, 2, 4, 5, 6, 7], 283901952⟩

private def earlier726 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved726 : Receipt (catalogue 1) cutLedger ranks entry726.count entry726.edges :=
  earlier726.check entry726 guidedBook 8766 (by kernel_check_true) (by kernel_check_true)

private theorem moved669 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,1),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved721

private theorem moved670 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,1),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved722

private theorem moved671 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,1),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved723

private theorem moved672 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,1),(1,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved724

private theorem moved673 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,1),(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved725

private theorem moved674 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,1),(1,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved726

private def entry727 : SearchPosition :=
  ⟨7, 10, [(3,7,1)], [0, 1, 2, 4, 5, 6, 7], 165937152⟩

private def earlier727 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 4737905 (Notebook.split 4729713 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved720).add moved669).add solved721)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved723).add moved671).add solved722))
    (Notebook.split 4887409 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved670).add solved725).add moved673)
    (((((Notebook.empty (catalogue 1) cutLedger ranks).add solved726).add moved674).add solved724).add moved672))

private theorem solved727 : Receipt (catalogue 1) cutLedger ranks entry727.count entry727.edges :=
  earlier727.check entry727 guidedBook 8611 (by kernel_check_true) (by kernel_check_true)

private def entry728 : SearchPosition :=
  ⟨7, 10, [(3,8,9)], [0, 1, 2, 4, 5, 6, 7], 112852992⟩

private def earlier728 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved728 : Receipt (catalogue 1) cutLedger ranks entry728.count entry728.edges :=
  earlier728.check entry728 guidedBook 8778 (by kernel_check_true) (by kernel_check_true)

private def entry729 : SearchPosition :=
  ⟨7, 10, [(3,3,2)], [0, 1, 2, 4, 5, 6, 7], 100073472⟩

private def earlier729 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved729 : Receipt (catalogue 1) cutLedger ranks entry729.count entry729.edges :=
  earlier729.check entry729 guidedBook 8814 (by kernel_check_true) (by kernel_check_true)

private def entry730 : SearchPosition :=
  ⟨7, 11, [(3,10,5)], [0, 1, 2, 4, 5, 6, 7], 98598912⟩

private def earlier730 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved730 : Receipt (catalogue 1) cutLedger ranks entry730.count entry730.edges :=
  earlier730.check entry730 guidedBook 8847 (by kernel_check_true) (by kernel_check_true)

private def entry731 : SearchPosition :=
  ⟨7, 11, [(3,10,2)], [0, 1, 2, 4, 5, 6, 7], 98598912⟩

private def earlier731 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved731 : Receipt (catalogue 1) cutLedger ranks entry731.count entry731.edges :=
  earlier731.check entry731 guidedBook 8828 (by kernel_check_true) (by kernel_check_true)

private def entry732 : SearchPosition :=
  ⟨7, 10, [(3,8,2)], [0, 1, 2, 4, 5, 6, 7], 97124352⟩

private def earlier732 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved732 : Receipt (catalogue 1) cutLedger ranks entry732.count entry732.edges :=
  earlier732.check entry732 guidedBook 8877 (by kernel_check_true) (by kernel_check_true)

private def entry733 : SearchPosition :=
  ⟨7, 11, [(3,10,8)], [0, 1, 2, 4, 5, 6, 7], 96632832⟩

private def earlier733 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved733 : Receipt (catalogue 1) cutLedger ranks entry733.count entry733.edges :=
  earlier733.check entry733 guidedBook 8891 (by kernel_check_true) (by kernel_check_true)

private def entry734 : SearchPosition :=
  ⟨7, 11, [(3,8,10)], [0, 1, 2, 4, 5, 6, 7], 94666752⟩

private def earlier734 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved734 : Receipt (catalogue 1) cutLedger ranks entry734.count entry734.edges :=
  earlier734.check entry734 guidedBook 8955 (by kernel_check_true) (by kernel_check_true)

private def entry735 : SearchPosition :=
  ⟨7, 10, [(3,8,5)], [0, 1, 2, 4, 5, 6, 7], 94175232⟩

private def earlier735 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved735 : Receipt (catalogue 1) cutLedger ranks entry735.count entry735.edges :=
  earlier735.check entry735 guidedBook 9037 (by kernel_check_true) (by kernel_check_true)

private def entry736 : SearchPosition :=
  ⟨7, 10, [(3,5,2)], [0, 1, 2, 4, 5, 6, 7], 94175232⟩

private def earlier736 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved736 : Receipt (catalogue 1) cutLedger ranks entry736.count entry736.edges :=
  earlier736.check entry736 guidedBook 9011 (by kernel_check_true) (by kernel_check_true)

private def entry737 : SearchPosition :=
  ⟨7, 10, [(3,7,2)], [0, 1, 2, 4, 5, 6, 7], 94175232⟩

private def earlier737 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved737 : Receipt (catalogue 1) cutLedger ranks entry737.count entry737.edges :=
  earlier737.check entry737 guidedBook 9024 (by kernel_check_true) (by kernel_check_true)

private def entry738 : SearchPosition :=
  ⟨7, 10, [(3,3,5)], [0, 1, 2, 4, 5, 6, 7], 94175232⟩

private def earlier738 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved738 : Receipt (catalogue 1) cutLedger ranks entry738.count entry738.edges :=
  earlier738.check entry738 guidedBook 8983 (by kernel_check_true) (by kernel_check_true)

private def entry739 : SearchPosition :=
  ⟨7, 10, [(3,3,6)], [0, 1, 2, 4, 5, 6, 7], 94175232⟩

private def earlier739 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved739 : Receipt (catalogue 1) cutLedger ranks entry739.count entry739.edges :=
  earlier739.check entry739 guidedBook 8997 (by kernel_check_true) (by kernel_check_true)

private def entry740 : SearchPosition :=
  ⟨7, 10, [(3,4,8)], [0, 1, 2, 4, 5, 6, 7], 93192192⟩

private def earlier740 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved740 : Receipt (catalogue 1) cutLedger ranks entry740.count entry740.edges :=
  earlier740.check entry740 guidedBook 9058 (by kernel_check_true) (by kernel_check_true)

private def entry741 : SearchPosition :=
  ⟨7, 11, [(3,7,10)], [0, 1, 2, 4, 5, 6, 7], 92700672⟩

private def earlier741 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved741 : Receipt (catalogue 1) cutLedger ranks entry741.count entry741.edges :=
  earlier741.check entry741 guidedBook 9087 (by kernel_check_true) (by kernel_check_true)

private def entry742 : SearchPosition :=
  ⟨7, 11, [(3,4,10)], [0, 1, 2, 4, 5, 6, 7], 92700672⟩

private def earlier742 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved742 : Receipt (catalogue 1) cutLedger ranks entry742.count entry742.edges :=
  earlier742.check entry742 guidedBook 9072 (by kernel_check_true) (by kernel_check_true)

private def entry743 : SearchPosition :=
  ⟨7, 10, [(3,5,8)], [0, 1, 2, 4, 5, 6, 7], 90243072⟩

private def earlier743 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved743 : Receipt (catalogue 1) cutLedger ranks entry743.count entry743.edges :=
  earlier743.check entry743 guidedBook 9111 (by kernel_check_true) (by kernel_check_true)

private def entry744 : SearchPosition :=
  ⟨7, 10, [(3,5,7)], [0, 1, 2, 4, 5, 6, 7], 85327872⟩

private def earlier744 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.empty (catalogue 1) cutLedger ranks

private theorem solved744 : Receipt (catalogue 1) cutLedger ranks entry744.count entry744.edges :=
  earlier744.check entry744 guidedBook 9130 (by kernel_check_true) (by kernel_check_true)

private theorem moved675 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved550

private theorem moved676 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved550

private theorem moved677 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved632

private theorem moved678 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved667

private theorem moved679 : Receipt (catalogue 1) cutLedger ranks 10 [(3,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved667

private theorem moved680 : Receipt (catalogue 1) cutLedger ranks 10 [(3,4,1)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved701

private theorem moved681 : Receipt (catalogue 1) cutLedger ranks 10 [(3,3,1)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved701

private theorem moved682 : Receipt (catalogue 1) cutLedger ranks 10 [(3,9,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved712

private theorem moved683 : Receipt (catalogue 1) cutLedger ranks 10 [(3,6,1)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved727

private theorem moved684 : Receipt (catalogue 1) cutLedger ranks 10 [(3,5,1)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved727

private theorem moved685 : Receipt (catalogue 1) cutLedger ranks 10 [(3,9,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved728

private theorem moved686 : Receipt (catalogue 1) cutLedger ranks 10 [(3,4,3)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved729

private theorem moved687 : Receipt (catalogue 1) cutLedger ranks 10 [(3,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved729

private theorem moved688 : Receipt (catalogue 1) cutLedger ranks 10 [(3,3,4)] :=
  Receipt.movePerm (orbitPlan.actions[10]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved729

private theorem moved689 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved729

private theorem moved690 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved729

private theorem moved691 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,7)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved730

private theorem moved692 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved730

private theorem moved693 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved731

private theorem moved694 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved731

private theorem moved695 : Receipt (catalogue 1) cutLedger ranks 10 [(3,9,4)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved732

private theorem moved696 : Receipt (catalogue 1) cutLedger ranks 10 [(3,9,3)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved732

private theorem moved697 : Receipt (catalogue 1) cutLedger ranks 10 [(3,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved732

private theorem moved698 : Receipt (catalogue 1) cutLedger ranks 10 [(3,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved732

private theorem moved699 : Receipt (catalogue 1) cutLedger ranks 10 [(3,8,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved732

private theorem moved700 : Receipt (catalogue 1) cutLedger ranks 11 [(3,10,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved733

private theorem moved701 : Receipt (catalogue 1) cutLedger ranks 11 [(3,9,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved734

private theorem moved702 : Receipt (catalogue 1) cutLedger ranks 10 [(3,9,7)] :=
  Receipt.movePerm (orbitPlan.actions[9]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved735

private theorem moved703 : Receipt (catalogue 1) cutLedger ranks 10 [(3,9,6)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved735

private theorem moved704 : Receipt (catalogue 1) cutLedger ranks 10 [(3,9,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved735

private theorem moved705 : Receipt (catalogue 1) cutLedger ranks 10 [(3,8,7)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved735

private theorem moved706 : Receipt (catalogue 1) cutLedger ranks 10 [(3,8,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved735

private theorem moved707 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,4)] :=
  Receipt.movePerm (orbitPlan.actions[10]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved736

private theorem moved708 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,3)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved736

private theorem moved709 : Receipt (catalogue 1) cutLedger ranks 10 [(3,6,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved736

private theorem moved710 : Receipt (catalogue 1) cutLedger ranks 10 [(3,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved736

private theorem moved711 : Receipt (catalogue 1) cutLedger ranks 10 [(3,5,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved736

private theorem moved712 : Receipt (catalogue 1) cutLedger ranks 10 [(3,6,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved737

private theorem moved713 : Receipt (catalogue 1) cutLedger ranks 10 [(3,5,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved737

private theorem moved714 : Receipt (catalogue 1) cutLedger ranks 10 [(3,4,7)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved738

private theorem moved715 : Receipt (catalogue 1) cutLedger ranks 10 [(3,4,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved738

private theorem moved716 : Receipt (catalogue 1) cutLedger ranks 10 [(3,3,7)] :=
  Receipt.movePerm (orbitPlan.actions[10]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved738

private theorem moved717 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved738

private theorem moved718 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,5)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved738

private theorem moved719 : Receipt (catalogue 1) cutLedger ranks 10 [(3,4,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved739

private theorem moved720 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,7)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved739

private theorem moved721 : Receipt (catalogue 1) cutLedger ranks 10 [(3,4,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved740

private theorem moved722 : Receipt (catalogue 1) cutLedger ranks 10 [(3,3,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved740

private theorem moved723 : Receipt (catalogue 1) cutLedger ranks 10 [(3,3,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved740

private theorem moved724 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,9)] :=
  Receipt.movePerm (orbitPlan.actions[9]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved740

private theorem moved725 : Receipt (catalogue 1) cutLedger ranks 10 [(3,2,8)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved740

private theorem moved726 : Receipt (catalogue 1) cutLedger ranks 11 [(3,6,10)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved741

private theorem moved727 : Receipt (catalogue 1) cutLedger ranks 11 [(3,5,10)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved741

private theorem moved728 : Receipt (catalogue 1) cutLedger ranks 11 [(3,3,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved742

private theorem moved729 : Receipt (catalogue 1) cutLedger ranks 11 [(3,2,10)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved742

private theorem moved730 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,9)] :=
  Receipt.movePerm (orbitPlan.actions[9]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved743

private theorem moved731 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,8)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved743

private theorem moved732 : Receipt (catalogue 1) cutLedger ranks 10 [(3,6,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved743

private theorem moved733 : Receipt (catalogue 1) cutLedger ranks 10 [(3,6,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved743

private theorem moved734 : Receipt (catalogue 1) cutLedger ranks 10 [(3,5,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved743

private theorem moved735 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,6)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved744

private theorem moved736 : Receipt (catalogue 1) cutLedger ranks 10 [(3,7,5)] :=
  Receipt.movePerm (orbitPlan.actions[10]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved744

private theorem moved737 : Receipt (catalogue 1) cutLedger ranks 10 [(3,6,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved744

private theorem moved738 : Receipt (catalogue 1) cutLedger ranks 10 [(3,6,5)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved744

private theorem moved739 : Receipt (catalogue 1) cutLedger ranks 10 [(3,5,6)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved744

private def entry745 : SearchPosition :=
  ⟨8, 10, [], [0, 1, 2, 3, 4, 5, 6, 7], 0⟩

private def earlier745 : Notebook (catalogue 1) cutLedger ranks :=
  Notebook.split 2906 (Notebook.split 2869 (Notebook.split 2851 (Notebook.split 2822 (Notebook.split 2819 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved533).add solved550)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved676).add moved675).add moved679))
    (Notebook.split 2825 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved678).add solved667).add solved632)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved677).add solved607).add solved701)))
    (Notebook.split 2856 (Notebook.split 2853 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved690).add moved689)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved718).add moved717).add moved720))
    (Notebook.split 2865 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved725).add moved724).add moved729)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved681).add solved729).add moved688))))
    (Notebook.split 2887 (Notebook.split 2874 (Notebook.split 2871 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved738).add solved739)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved716).add moved723).add moved722))
    (Notebook.split 2883 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved728).add moved680).add moved687)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved686).add moved719).add moved715)))
    (Notebook.split 2899 (Notebook.split 2890 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved714).add solved740).add moved721)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved742).add moved684).add solved736))
    (Notebook.split 2903 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved711).add moved713).add moved739)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved744).add solved743).add moved734)))))
    (Notebook.split 2949 (Notebook.split 2930 (Notebook.split 2917 (Notebook.split 2914 (((Notebook.empty (catalogue 1) cutLedger ranks).add moved727).add moved683)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved710).add moved712).add moved709))
    (Notebook.split 2921 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved738).add moved737).add moved733)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved732).add moved726).add solved727)))
    (Notebook.split 2937 (Notebook.split 2933 ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved737).add moved708).add moved707)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved736).add moved735).add moved731))
    (Notebook.split 2946 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved730).add solved741).add solved712)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved732).add moved699).add moved698))))
    (Notebook.split 2967 (Notebook.split 2961 (Notebook.split 2951 (((Notebook.empty (catalogue 1) cutLedger ranks).add solved735).add moved706)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved705).add solved728).add solved734))
    (Notebook.split 2964 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved682).add moved697).add moved696)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved695).add moved704).add moved703)))
    (Notebook.split 2980 (Notebook.split 2977 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved702).add moved685).add moved701)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add solved686).add solved731).add moved694))
    (Notebook.split 2983 ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved693).add solved730).add moved692)
    ((((Notebook.empty (catalogue 1) cutLedger ranks).add moved691).add solved733).add moved700)))))

private theorem solved745 : Receipt (catalogue 1) cutLedger ranks entry745.count entry745.edges :=
  earlier745.check entry745 guidedBook 0 (by kernel_check_true) (by kernel_check_true)

theorem completeSearch : Receipt (catalogue 1) cutLedger ranks (catalogue 1).count [] :=
  solved745

#print axioms completeSearch
end Levine.BookPair.ResidualTransfers.Row0001
