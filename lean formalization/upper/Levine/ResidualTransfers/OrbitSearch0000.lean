import Levine.ResidualTransfers.OrbitData0000
import Levine.ResidualTransfers.GuideData0000
import Levine.BookPairGuidedSound

namespace Levine.BookPair.ResidualTransfers.Row0000
open PriceSearch PriceSearch.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def entry0 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,9)], [0], 1571684352⟩

private def earlier0 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved0 : Receipt (catalogue 0) cutLedger ranks entry0.count entry0.edges :=
  earlier0.check entry0 guidedBook 8 (by kernel_check_true) (by kernel_check_true)

private def entry1 : SearchPosition :=
  ⟨1, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,5)], [0], 1567752192⟩

private def earlier1 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved1 : Receipt (catalogue 0) cutLedger ranks entry1.count entry1.edges :=
  earlier1.check entry1 guidedBook 9 (by kernel_check_true) (by kernel_check_true)

private def entry2 : SearchPosition :=
  ⟨1, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2),(6,1,4),(7,0,3)], [0], 1552023552⟩

private def earlier2 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved2 : Receipt (catalogue 0) cutLedger ranks entry2.count entry2.edges :=
  earlier2.check entry2 guidedBook 65 (by kernel_check_true) (by kernel_check_true)

private theorem moved0 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[12]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved2

private theorem moved1 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved2

private theorem moved2 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private theorem moved3 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private theorem moved4 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private def entry3 : SearchPosition :=
  ⟨1, 9, [(3,0,1),(1,0,1),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,3)], [0], 1548091392⟩

private def earlier3 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved3 : Receipt (catalogue 0) cutLedger ranks entry3.count entry3.edges :=
  earlier3.check entry3 guidedBook 1514 (by kernel_check_true) (by kernel_check_true)

private theorem moved5 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved3

private def entry4 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,9),(7,0,3)], [0], 1571684352⟩

private def earlier4 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved4 : Receipt (catalogue 0) cutLedger ranks entry4.count entry4.edges :=
  earlier4.check entry4 guidedBook 19 (by kernel_check_true) (by kernel_check_true)

private def entry5 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,9)], [0, 7], 1362296832⟩

private def earlier5 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add solved4

private theorem solved5 : Receipt (catalogue 0) cutLedger ranks entry5.count entry5.edges :=
  earlier5.check entry5 guidedBook 18 (by kernel_check_true) (by kernel_check_true)

private def entry6 : SearchPosition :=
  ⟨1, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4),(6,1,4),(7,0,3)], [0], 1552023552⟩

private def earlier6 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved6 : Receipt (catalogue 0) cutLedger ranks entry6.count entry6.edges :=
  earlier6.check entry6 guidedBook 230 (by kernel_check_true) (by kernel_check_true)

private theorem moved6 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,3),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved6

private theorem moved7 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,2),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved6

private def entry7 : SearchPosition :=
  ⟨2, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,2)], [0, 7], 1333788672⟩

private def earlier7 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add moved7

private theorem solved7 : Receipt (catalogue 0) cutLedger ranks entry7.count entry7.edges :=
  earlier7.check entry7 guidedBook 25 (by kernel_check_true) (by kernel_check_true)

private def entry8 : SearchPosition :=
  ⟨1, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,5),(7,0,3)], [0], 1567752192⟩

private def earlier8 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved8 : Receipt (catalogue 0) cutLedger ranks entry8.count entry8.edges :=
  earlier8.check entry8 guidedBook 28 (by kernel_check_true) (by kernel_check_true)

private def entry9 : SearchPosition :=
  ⟨2, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,5)], [0, 7], 1357381632⟩

private def earlier9 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add solved8

private theorem solved9 : Receipt (catalogue 0) cutLedger ranks entry9.count entry9.edges :=
  earlier9.check entry9 guidedBook 27 (by kernel_check_true) (by kernel_check_true)

private def entry10 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,9,4)], [0, 7], 1327890432⟩

private def earlier10 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved10 : Receipt (catalogue 0) cutLedger ranks entry10.count entry10.edges :=
  earlier10.check entry10 guidedBook 30 (by kernel_check_true) (by kernel_check_true)

private def entry11 : SearchPosition :=
  ⟨2, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,3,4)], [0, 7], 1329856512⟩

private def earlier11 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved11 : Receipt (catalogue 0) cutLedger ranks entry11.count entry11.edges :=
  earlier11.check entry11 guidedBook 34 (by kernel_check_true) (by kernel_check_true)

private def entry12 : SearchPosition :=
  ⟨2, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,5,4)], [0, 7], 1320026112⟩

private def earlier12 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved12 : Receipt (catalogue 0) cutLedger ranks entry12.count entry12.edges :=
  earlier12.check entry12 guidedBook 36 (by kernel_check_true) (by kernel_check_true)

private theorem moved8 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved9

private theorem moved9 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved9

private theorem moved10 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved9

private def entry13 : SearchPosition :=
  ⟨1, 9, [(3,0,1),(1,0,2),(2,1,0),(4,1,3),(5,0,4),(6,1,4),(7,0,3)], [0], 1548091392⟩

private def earlier13 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved13 : Receipt (catalogue 0) cutLedger ranks entry13.count entry13.edges :=
  earlier13.check entry13 guidedBook 739 (by kernel_check_true) (by kernel_check_true)

private def entry14 : SearchPosition :=
  ⟨2, 9, [(3,0,1),(1,0,2),(2,1,0),(4,1,3),(5,0,4),(6,1,4)], [0, 7], 1329856512⟩

private def earlier14 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add solved13

private theorem solved14 : Receipt (catalogue 0) cutLedger ranks entry14.count entry14.edges :=
  earlier14.check entry14 guidedBook 738 (by kernel_check_true) (by kernel_check_true)

private theorem moved11 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,0)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved14

private theorem moved12 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved12

private theorem moved13 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,7,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved12

private theorem moved14 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,6,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved12

private def entry15 : SearchPosition :=
  ⟨2, 9, [(3,0,1),(1,0,2),(2,0,2),(4,1,3),(5,0,4),(6,1,4)], [0, 7], 1316093952⟩

private def earlier15 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved15 : Receipt (catalogue 0) cutLedger ranks entry15.count entry15.edges :=
  earlier15.check entry15 guidedBook 998 (by kernel_check_true) (by kernel_check_true)

private theorem moved15 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved15

private def entry16 : SearchPosition :=
  ⟨3, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)], [0, 6, 7], 1204027392⟩

private def earlier16 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 133329146298573001473 (Notebook.split 129978468175809352449 (Notebook.split 129798324190714532609 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved15).add moved11)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved7).add solved9).add moved10))
    (Notebook.split 131023303289359307521 ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved9).add moved8).add solved5)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved11).add solved12).add moved14)))
    (Notebook.split 283693220282847979901697 (Notebook.split 283471859353963465282305 ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved13).add moved12).add solved10)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved5).add moved1).add moved6))
    (Notebook.split 283914581211732494521089 ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved0).add solved1).add moved4)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved3).add moved2).add solved0)))

private theorem solved16 : Receipt (catalogue 0) cutLedger ranks entry16.count entry16.edges :=
  earlier16.check entry16 guidedBook 5 (by kernel_check_true) (by kernel_check_true)

private def entry17 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,9)], [0], 1542193152⟩

private def earlier17 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved17 : Receipt (catalogue 0) cutLedger ranks entry17.count entry17.edges :=
  earlier17.check entry17 guidedBook 40 (by kernel_check_true) (by kernel_check_true)

private def entry18 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,10)], [0], 1542193152⟩

private def earlier18 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved18 : Receipt (catalogue 0) cutLedger ranks entry18.count entry18.edges :=
  earlier18.check entry18 guidedBook 41 (by kernel_check_true) (by kernel_check_true)

private def entry19 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,5)], [0], 1538260992⟩

private def earlier19 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved19 : Receipt (catalogue 0) cutLedger ranks entry19.count entry19.edges :=
  earlier19.check entry19 guidedBook 45 (by kernel_check_true) (by kernel_check_true)

private theorem moved16 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved0

private theorem moved17 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved19

private theorem moved18 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved19

private theorem moved19 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved19

private theorem moved20 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved2

private def entry20 : SearchPosition :=
  ⟨2, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3),(6,1,5)], [0, 7], 1302331392⟩

private def earlier20 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved20 : Receipt (catalogue 0) cutLedger ranks entry20.count entry20.edges :=
  earlier20.check entry20 guidedBook 78 (by kernel_check_true) (by kernel_check_true)

private theorem moved21 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved20

private theorem moved22 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved20

private theorem moved23 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved20

private def entry21 : SearchPosition :=
  ⟨2, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2),(6,1,4)], [0, 7], 1333788672⟩

private def earlier21 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add solved2

private theorem solved21 : Receipt (catalogue 0) cutLedger ranks entry21.count entry21.edges :=
  earlier21.check entry21 guidedBook 64 (by kernel_check_true) (by kernel_check_true)

private def entry22 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2),(6,1,9)], [0, 7], 1295450112⟩

private def earlier22 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved22 : Receipt (catalogue 0) cutLedger ranks entry22.count entry22.edges :=
  earlier22.check entry22 guidedBook 66 (by kernel_check_true) (by kernel_check_true)

private def entry23 : SearchPosition :=
  ⟨2, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2),(6,1,5)], [0, 7], 1290534912⟩

private def earlier23 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved23 : Receipt (catalogue 0) cutLedger ranks entry23.count entry23.edges :=
  earlier23.check entry23 guidedBook 70 (by kernel_check_true) (by kernel_check_true)

private theorem moved24 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved23

private theorem moved25 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved23

private theorem moved26 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved23

private def entry24 : SearchPosition :=
  ⟨1, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,9)], [0], 1538260992⟩

private def earlier24 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved24 : Receipt (catalogue 0) cutLedger ranks entry24.count entry24.edges :=
  earlier24.check entry24 guidedBook 83 (by kernel_check_true) (by kernel_check_true)

private def entry25 : SearchPosition :=
  ⟨1, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,8)], [0], 1534328832⟩

private def earlier25 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved25 : Receipt (catalogue 0) cutLedger ranks entry25.count entry25.edges :=
  earlier25.check entry25 guidedBook 89 (by kernel_check_true) (by kernel_check_true)

private def entry26 : SearchPosition :=
  ⟨1, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,6)], [0], 1534328832⟩

private def earlier26 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved26 : Receipt (catalogue 0) cutLedger ranks entry26.count entry26.edges :=
  earlier26.check entry26 guidedBook 88 (by kernel_check_true) (by kernel_check_true)

private def entry27 : SearchPosition :=
  ⟨1, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,5)], [0], 1534328832⟩

private def earlier27 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved27 : Receipt (catalogue 0) cutLedger ranks entry27.count entry27.edges :=
  earlier27.check entry27 guidedBook 87 (by kernel_check_true) (by kernel_check_true)

private theorem moved27 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private theorem moved28 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved26

private def entry28 : SearchPosition :=
  ⟨3, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5)], [0, 6, 7], 1160773632⟩

private def earlier28 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 266214317801051043402497 ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved27).add solved27).add solved26)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved28).add solved25).add solved24)

private theorem solved28 : Receipt (catalogue 0) cutLedger ranks entry28.count entry28.edges :=
  earlier28.check entry28 guidedBook 81 (by kernel_check_true) (by kernel_check_true)

private def entry29 : SearchPosition :=
  ⟨2, 9, [(3,0,1),(1,0,1),(2,1,2),(4,1,3),(5,0,4),(6,1,4)], [0, 7], 1329856512⟩

private def earlier29 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add solved3

private theorem solved29 : Receipt (catalogue 0) cutLedger ranks entry29.count entry29.edges :=
  earlier29.check entry29 guidedBook 1513 (by kernel_check_true) (by kernel_check_true)

private theorem moved29 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved29

private def entry30 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,1),(2,1,9),(4,1,3),(5,0,4),(6,1,4)], [0, 7], 1291517952⟩

private def earlier30 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved30 : Receipt (catalogue 0) cutLedger ranks entry30.count entry30.edges :=
  earlier30.check entry30 guidedBook 1551 (by kernel_check_true) (by kernel_check_true)

private theorem moved30 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1),(6,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved30

private def entry31 : SearchPosition :=
  ⟨2, 9, [(3,0,1),(1,0,1),(2,1,5),(4,1,3),(5,0,4),(6,1,4)], [0, 7], 1286602752⟩

private def earlier31 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved31 : Receipt (catalogue 0) cutLedger ranks entry31.count entry31.edges :=
  earlier31.check entry31 guidedBook 1572 (by kernel_check_true) (by kernel_check_true)

private theorem moved31 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved31

private theorem moved32 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved31

private theorem moved33 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved31

private theorem moved34 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved31

private def entry32 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,4),(6,1,4)], [0, 7], 1327890432⟩

private def earlier32 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved32 : Receipt (catalogue 0) cutLedger ranks entry32.count entry32.edges :=
  earlier32.check entry32 guidedBook 102 (by kernel_check_true) (by kernel_check_true)

private def entry33 : SearchPosition :=
  ⟨2, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,3,4),(6,1,4)], [0, 7], 1310195712⟩

private def earlier33 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved33 : Receipt (catalogue 0) cutLedger ranks entry33.count entry33.edges :=
  earlier33.check entry33 guidedBook 108 (by kernel_check_true) (by kernel_check_true)

private def entry34 : SearchPosition :=
  ⟨2, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,5,4),(6,1,4)], [0, 7], 1320026112⟩

private def earlier34 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved34 : Receipt (catalogue 0) cutLedger ranks entry34.count entry34.edges :=
  earlier34.check entry34 guidedBook 111 (by kernel_check_true) (by kernel_check_true)

private def entry35 : SearchPosition :=
  ⟨3, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,5,4)], [0, 6, 7], 1101791232⟩

private def earlier35 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add solved34

private theorem solved35 : Receipt (catalogue 0) cutLedger ranks entry35.count entry35.edges :=
  earlier35.check entry35 guidedBook 110 (by kernel_check_true) (by kernel_check_true)

private def entry36 : SearchPosition :=
  ⟨2, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,1,4),(6,1,4)], [0, 7], 1316093952⟩

private def earlier36 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved36 : Receipt (catalogue 0) cutLedger ranks entry36.count entry36.edges :=
  earlier36.check entry36 guidedBook 114 (by kernel_check_true) (by kernel_check_true)

private theorem moved35 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved28

private theorem moved36 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved28

private theorem moved37 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved28

private theorem moved38 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved35

private theorem moved39 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,7,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved35

private theorem moved40 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,6,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved35

private def entry37 : SearchPosition :=
  ⟨4, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,3)], [0, 5, 6, 7], 1005453312⟩

private def earlier37 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 129942404194418299649 (Notebook.split 129870329008194327297 (Notebook.split 58696494169461505 (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved16).add solved28).add moved37).add moved36)
    (Notebook.split 60314975285547777 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved35).add solved35)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved40).add moved39).add moved38)))
    (Notebook.split 129872915059542856449 (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved29).add solved21).add solved36).add solved33)
    (Notebook.split 129906375397399335681 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved32).add moved34)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved23).add solved20).add moved33))))
    (Notebook.split 130050490585475191553 (Notebook.split 129978450583623308033 (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved26).add moved23).add moved32).add moved25)
    (Notebook.split 130014461788456227585 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved22).add moved31)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved24).add moved21).add moved30)))
    (Notebook.split 266214317871419787580161 (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved22).add moved16).add solved19).add moved19)
    (Notebook.split 266361891824009463993089 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved18).add moved17)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved17).add solved18).add moved20))))

private theorem solved37 : Receipt (catalogue 0) cutLedger ranks entry37.count entry37.edges :=
  earlier37.check entry37 guidedBook 4 (by kernel_check_true) (by kernel_check_true)

private theorem moved41 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved4

private theorem moved42 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,9),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved17

private theorem moved43 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,5),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved24

private def entry38 : SearchPosition :=
  ⟨2, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,5)], [0, 6], 1316093952⟩

private def earlier38 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add moved43

private theorem solved38 : Receipt (catalogue 0) cutLedger ranks entry38.count entry38.edges :=
  earlier38.check entry38 guidedBook 190 (by kernel_check_true) (by kernel_check_true)

private theorem moved44 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved38

private theorem moved45 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved38

private theorem moved46 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved38

private def entry39 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,5)], [0, 6, 7], 1105723392⟩

private def earlier39 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved39 : Receipt (catalogue 0) cutLedger ranks entry39.count entry39.edges :=
  earlier39.check entry39 guidedBook 203 (by kernel_check_true) (by kernel_check_true)

private theorem moved47 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved39

private theorem moved48 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved39

private theorem moved49 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved39

private def entry40 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,1,9)], [0, 5, 6, 7], 951386112⟩

private def earlier40 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 138589350714881348353 (Notebook.split 58678953523024641 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved39).add moved49)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved48).add moved47).add solved38))
    (Notebook.split 138661408308919276289 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved46).add moved45)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved44).add moved41).add moved42))

private theorem solved40 : Receipt (catalogue 0) cutLedger ranks entry40.count entry40.edges :=
  earlier40.check entry40 guidedBook 173 (by kernel_check_true) (by kernel_check_true)

private def entry41 : SearchPosition :=
  ⟨2, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4),(6,1,4)], [0, 7], 1373110272⟩

private def earlier41 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add solved6

private theorem solved41 : Receipt (catalogue 0) cutLedger ranks entry41.count entry41.edges :=
  earlier41.check entry41 guidedBook 229 (by kernel_check_true) (by kernel_check_true)

private theorem moved50 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved41

private def entry42 : SearchPosition :=
  ⟨3, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,5)], [0, 6, 7], 1097859072⟩

private def earlier42 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved42 : Receipt (catalogue 0) cutLedger ranks entry42.count entry42.edges :=
  earlier42.check entry42 guidedBook 278 (by kernel_check_true) (by kernel_check_true)

private theorem moved51 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved42

private theorem moved52 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved42

private theorem moved53 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved42

private def entry43 : SearchPosition :=
  ⟨3, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,5)], [0, 6, 7], 1097859072⟩

private def earlier43 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved43 : Receipt (catalogue 0) cutLedger ranks entry43.count entry43.edges :=
  earlier43.check entry43 guidedBook 249 (by kernel_check_true) (by kernel_check_true)

private theorem moved54 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved43

private theorem moved55 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved43

private theorem moved56 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved43

private theorem moved57 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved8

private theorem moved58 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,9),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved19

private theorem moved59 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,8),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[13]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved26

private theorem moved60 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,7),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved25

private theorem moved61 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,6),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved26

private theorem moved62 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,5),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved27

private def entry44 : SearchPosition :=
  ⟨4, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,5)], [0, 5, 6, 7], 946470912⟩

private def earlier44 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 265993100969779598463745 ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved57).add moved62).add moved61)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved60).add moved59).add moved58)

private theorem solved44 : Receipt (catalogue 0) cutLedger ranks entry44.count entry44.edges :=
  earlier44.check entry44 guidedBook 324 (by kernel_check_true) (by kernel_check_true)

private theorem moved63 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved13

private def entry45 : SearchPosition :=
  ⟨3, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,5)], [0, 6, 7], 1095892992⟩

private def earlier45 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved45 : Receipt (catalogue 0) cutLedger ranks entry45.count entry45.edges :=
  earlier45.check entry45 guidedBook 313 (by kernel_check_true) (by kernel_check_true)

private theorem moved64 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved45

private theorem moved65 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved45

private theorem moved66 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved45

private def entry46 : SearchPosition :=
  ⟨4, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,0)], [0, 5, 6, 7], 940572672⟩

private def earlier46 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 58678876213613313 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved45).add moved66)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved65).add moved64).add moved63)

private theorem solved46 : Receipt (catalogue 0) cutLedger ranks entry46.count entry46.edges :=
  earlier46.check entry46 guidedBook 290 (by kernel_check_true) (by kernel_check_true)

private def entry47 : SearchPosition :=
  ⟨2, 9, [(3,0,1),(1,0,2),(2,1,2),(4,2,3),(5,0,4),(6,1,4)], [0, 7], 1329856512⟩

private def earlier47 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved47 : Receipt (catalogue 0) cutLedger ranks entry47.count entry47.edges :=
  earlier47.check entry47 guidedBook 387 (by kernel_check_true) (by kernel_check_true)

private theorem moved67 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,4,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved47

private def entry48 : SearchPosition :=
  ⟨4, 9, [(3,0,1),(1,0,2),(2,1,2),(4,5,3)], [0, 5, 6, 7], 893386752⟩

private def earlier48 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved48 : Receipt (catalogue 0) cutLedger ranks entry48.count entry48.edges :=
  earlier48.check entry48 guidedBook 409 (by kernel_check_true) (by kernel_check_true)

private def entry49 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,9,5)], [0, 5, 6, 7], 835387392⟩

private def earlier49 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved49 : Receipt (catalogue 0) cutLedger ranks entry49.count entry49.edges :=
  earlier49.check entry49 guidedBook 451 (by kernel_check_true) (by kernel_check_true)

private def entry50 : SearchPosition :=
  ⟨4, 9, [(3,0,1),(1,0,2),(2,1,2),(4,4,5)], [0, 5, 6, 7], 838336512⟩

private def earlier50 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved50 : Receipt (catalogue 0) cutLedger ranks entry50.count entry50.edges :=
  earlier50.check entry50 guidedBook 456 (by kernel_check_true) (by kernel_check_true)

private def entry51 : SearchPosition :=
  ⟨4, 9, [(3,0,1),(1,0,2),(2,1,2),(4,2,5)], [0, 5, 6, 7], 830472192⟩

private def earlier51 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved51 : Receipt (catalogue 0) cutLedger ranks entry51.count entry51.edges :=
  earlier51.check entry51 guidedBook 453 (by kernel_check_true) (by kernel_check_true)

private def entry52 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,5,9)], [0, 5, 6, 7], 831455232⟩

private def earlier52 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved52 : Receipt (catalogue 0) cutLedger ranks entry52.count entry52.edges :=
  earlier52.check entry52 guidedBook 480 (by kernel_check_true) (by kernel_check_true)

private def entry53 : SearchPosition :=
  ⟨4, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,4)], [0, 5, 6, 7], 942538752⟩

private def earlier53 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 58678910573351681 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved42).add moved53)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved52).add moved51).add moved50)

private theorem solved53 : Receipt (catalogue 0) cutLedger ranks entry53.count entry53.edges :=
  earlier53.check entry53 guidedBook 261 (by kernel_check_true) (by kernel_check_true)

private def entry54 : SearchPosition :=
  ⟨4, 9, [(3,0,1),(1,0,2),(2,1,2),(4,1,2)], [0, 5, 6, 7], 944504832⟩

private def earlier54 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 58678893393482497 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved43).add moved56)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved55).add moved54).add solved41)

private theorem solved54 : Receipt (catalogue 0) cutLedger ranks entry54.count entry54.edges :=
  earlier54.check entry54 guidedBook 227 (by kernel_check_true) (by kernel_check_true)

private def entry55 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,2),(4,9,3)], [0, 5, 6, 7], 901251072⟩

private def earlier55 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved55 : Receipt (catalogue 0) cutLedger ranks entry55.count entry55.edges :=
  earlier55.check entry55 guidedBook 370 (by kernel_check_true) (by kernel_check_true)

private theorem moved68 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved44

private theorem moved69 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved44

private theorem moved70 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved44

private theorem moved71 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,8,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved48

private theorem moved72 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,7,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved48

private theorem moved73 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,6,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved48

private theorem moved74 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,9,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved49

private theorem moved75 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,9,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved49

private theorem moved76 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,9,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved49

private theorem moved77 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,4,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved50

private theorem moved78 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,4,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved50

private theorem moved79 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,4,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved50

private theorem moved80 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,2,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved51

private theorem moved81 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,2,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved51

private theorem moved82 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,2),(4,2,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved51

private theorem moved83 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,8,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved52

private theorem moved84 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,7,9)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved52

private theorem moved85 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,2),(4,6,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved52

private def entry56 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,2),(2,1,2)], [0, 4, 5, 6, 7], 767557632⟩

private def earlier56 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 27008977867521 (Notebook.split 26605250941697 (Notebook.split 26570891203329 (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved46).add solved54).add solved37).add solved53)
    (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved44).add moved70).add moved69).add moved68))
    (Notebook.split 26734099960577 (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved40).add solved51).add moved82).add moved81)
    (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved80).add solved50).add moved79).add moved78)))
    (Notebook.split 27567323616001 (Notebook.split 27292445709057 (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved77).add solved48).add solved52).add moved73)
    (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved85).add moved72).add moved84).add moved71))
    (Notebook.split 27687582700289 (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved83).add solved55).add solved49).add moved76)
    (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved75).add moved74).add solved47).add moved67)))

private theorem solved56 : Receipt (catalogue 0) cutLedger ranks entry56.count entry56.edges :=
  earlier56.check entry56 guidedBook 3 (by kernel_check_true) (by kernel_check_true)

private theorem moved86 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,9),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved5

private def entry57 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,1,9),(4,1,5)], [0, 5, 6, 7], 868810752⟩

private def earlier57 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved57 : Receipt (catalogue 0) cutLedger ranks entry57.count entry57.edges :=
  earlier57.check entry57 guidedBook 628 (by kernel_check_true) (by kernel_check_true)

private theorem moved87 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,9),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved57

private theorem moved88 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,9),(4,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved57

private theorem moved89 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,1,9),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved57

private def entry58 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,1,9)], [0, 4, 5, 6, 7], 696778752⟩

private def earlier58 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 26588100432641 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved57).add moved89)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved88).add moved87).add moved86)

private theorem solved58 : Receipt (catalogue 0) cutLedger ranks entry58.count entry58.edges :=
  earlier58.check entry58 guidedBook 536 (by kernel_check_true) (by kernel_check_true)

private theorem moved90 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,4),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved7

private def entry59 : SearchPosition :=
  ⟨4, 9, [(3,0,1),(1,0,2),(2,1,4),(4,1,5)], [0, 5, 6, 7], 856031232⟩

private def earlier59 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved59 : Receipt (catalogue 0) cutLedger ranks entry59.count entry59.edges :=
  earlier59.check entry59 guidedBook 711 (by kernel_check_true) (by kernel_check_true)

private theorem moved91 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,4),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved59

private theorem moved92 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,4),(4,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved59

private theorem moved93 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,4),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved59

private def entry60 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,2),(2,1,4)], [0, 4, 5, 6, 7], 692846592⟩

private def earlier60 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 26588079461121 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved59).add moved93)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved92).add moved91).add moved90)

private theorem solved60 : Receipt (catalogue 0) cutLedger ranks entry60.count entry60.edges :=
  earlier60.check entry60 guidedBook 661 (by kernel_check_true) (by kernel_check_true)

private theorem moved94 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved9

private def entry61 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,2),(2,1,5)], [0, 4, 5, 6, 7], 690880512⟩

private def earlier61 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add moved94

private theorem solved61 : Receipt (catalogue 0) cutLedger ranks entry61.count entry61.edges :=
  earlier61.check entry61 guidedBook 775 (by kernel_check_true) (by kernel_check_true)

private def entry62 : SearchPosition :=
  ⟨4, 9, [(3,0,1),(1,0,2),(2,1,0),(4,1,5)], [0, 5, 6, 7], 838336512⟩

private def earlier62 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved62 : Receipt (catalogue 0) cutLedger ranks entry62.count entry62.edges :=
  earlier62.check entry62 guidedBook 762 (by kernel_check_true) (by kernel_check_true)

private theorem moved95 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,0),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved62

private theorem moved96 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,0),(4,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved62

private theorem moved97 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,0),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved62

private def entry63 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,2),(2,1,0)], [0, 4, 5, 6, 7], 663355392⟩

private def earlier63 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 26588062683905 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved62).add moved97)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved96).add moved95).add solved14)

private theorem solved63 : Receipt (catalogue 0) cutLedger ranks entry63.count entry63.edges :=
  earlier63.check entry63 guidedBook 735 (by kernel_check_true) (by kernel_check_true)

private theorem moved98 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,9,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved10

private def entry64 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,2),(2,9,2),(4,1,5)], [0, 5, 6, 7], 840302592⟩

private def earlier64 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved64 : Receipt (catalogue 0) cutLedger ranks entry64.count entry64.edges :=
  earlier64.check entry64 guidedBook 912 (by kernel_check_true) (by kernel_check_true)

private theorem moved99 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,9,2),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved64

private theorem moved100 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,9,2),(4,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved64

private theorem moved101 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,9,2),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved64

private def entry65 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,9,2)], [0, 4, 5, 6, 7], 664338432⟩

private def earlier65 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 26588607943425 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved64).add moved101)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved100).add moved99).add moved98)

private theorem solved65 : Receipt (catalogue 0) cutLedger ranks entry65.count entry65.edges :=
  earlier65.check entry65 guidedBook 885 (by kernel_check_true) (by kernel_check_true)

private theorem moved102 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,3,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved11

private def entry66 : SearchPosition :=
  ⟨4, 9, [(3,0,1),(1,0,2),(2,3,2),(4,1,5)], [0, 5, 6, 7], 836370432⟩

private def earlier66 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved66 : Receipt (catalogue 0) cutLedger ranks entry66.count entry66.edges :=
  earlier66.check entry66 guidedBook 948 (by kernel_check_true) (by kernel_check_true)

private theorem moved103 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,3,2),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved66

private theorem moved104 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,3,2),(4,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved66

private theorem moved105 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,3,2),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved66

private def entry67 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,2),(2,3,2)], [0, 4, 5, 6, 7], 657457152⟩

private def earlier67 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 26588205290241 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved66).add moved105)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved104).add moved103).add moved102)

private theorem solved67 : Receipt (catalogue 0) cutLedger ranks entry67.count entry67.edges :=
  earlier67.check entry67 guidedBook 926 (by kernel_check_true) (by kernel_check_true)

private theorem moved106 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,5,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved12

private def entry68 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,2),(2,5,2)], [0, 4, 5, 6, 7], 655491072⟩

private def earlier68 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add moved106

private theorem solved68 : Receipt (catalogue 0) cutLedger ranks entry68.count entry68.edges :=
  earlier68.check entry68 guidedBook 958 (by kernel_check_true) (by kernel_check_true)

private def entry69 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,2),(2,3,4)], [0, 4, 5, 6, 7], 576847872⟩

private def earlier69 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved69 : Receipt (catalogue 0) cutLedger ranks entry69.count entry69.edges :=
  earlier69.check entry69 guidedBook 1034 (by kernel_check_true) (by kernel_check_true)

private def entry70 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,9,5)], [0, 4, 5, 6, 7], 576847872⟩

private def earlier70 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved70 : Receipt (catalogue 0) cutLedger ranks entry70.count entry70.edges :=
  earlier70.check entry70 guidedBook 1038 (by kernel_check_true) (by kernel_check_true)

private def entry71 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,2),(2,3,0)], [0, 4, 5, 6, 7], 549322752⟩

private def earlier71 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved71 : Receipt (catalogue 0) cutLedger ranks entry71.count entry71.edges :=
  earlier71.check entry71 guidedBook 1036 (by kernel_check_true) (by kernel_check_true)

private def entry72 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,2),(2,5,6)], [0, 4, 5, 6, 7], 576847872⟩

private def earlier72 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved72 : Receipt (catalogue 0) cutLedger ranks entry72.count entry72.edges :=
  earlier72.check entry72 guidedBook 1044 (by kernel_check_true) (by kernel_check_true)

private def entry73 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,2),(2,3,5)], [0, 4, 5, 6, 7], 572915712⟩

private def earlier73 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved73 : Receipt (catalogue 0) cutLedger ranks entry73.count entry73.edges :=
  earlier73.check entry73 guidedBook 1041 (by kernel_check_true) (by kernel_check_true)

private def entry74 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,9,4)], [0, 4, 5, 6, 7], 576847872⟩

private def earlier74 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved74 : Receipt (catalogue 0) cutLedger ranks entry74.count entry74.edges :=
  earlier74.check entry74 guidedBook 1050 (by kernel_check_true) (by kernel_check_true)

private def entry75 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,3,9)], [0, 4, 5, 6, 7], 573898752⟩

private def earlier75 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved75 : Receipt (catalogue 0) cutLedger ranks entry75.count entry75.edges :=
  earlier75.check entry75 guidedBook 1047 (by kernel_check_true) (by kernel_check_true)

private def entry76 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,2),(2,5,9)], [0, 4, 5, 6, 7], 573898752⟩

private def earlier76 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved76 : Receipt (catalogue 0) cutLedger ranks entry76.count entry76.edges :=
  earlier76.check entry76 guidedBook 1055 (by kernel_check_true) (by kernel_check_true)

private def entry77 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,2),(2,5,4)], [0, 4, 5, 6, 7], 572915712⟩

private def earlier77 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved77 : Receipt (catalogue 0) cutLedger ranks entry77.count entry77.edges :=
  earlier77.check entry77 guidedBook 1060 (by kernel_check_true) (by kernel_check_true)

private def entry78 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,2),(2,5,0)], [0, 4, 5, 6, 7], 547356672⟩

private def earlier78 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved78 : Receipt (catalogue 0) cutLedger ranks entry78.count entry78.edges :=
  earlier78.check entry78 guidedBook 1058 (by kernel_check_true) (by kernel_check_true)

private def entry79 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,2),(2,5,7)], [0, 4, 5, 6, 7], 570949632⟩

private def earlier79 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved79 : Receipt (catalogue 0) cutLedger ranks entry79.count entry79.edges :=
  earlier79.check entry79 guidedBook 1066 (by kernel_check_true) (by kernel_check_true)

private def entry80 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,2),(2,0,3)], [0, 4, 5, 6, 7], 590610432⟩

private def earlier80 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved80 : Receipt (catalogue 0) cutLedger ranks entry80.count entry80.edges :=
  earlier80.check entry80 guidedBook 1069 (by kernel_check_true) (by kernel_check_true)

private def entry81 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,2),(2,0,5)], [0, 4, 5, 6, 7], 588644352⟩

private def earlier81 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved81 : Receipt (catalogue 0) cutLedger ranks entry81.count entry81.edges :=
  earlier81.check entry81 guidedBook 1072 (by kernel_check_true) (by kernel_check_true)

private theorem moved107 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved60

private theorem moved108 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved61

private theorem moved109 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved61

private theorem moved110 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved61

private theorem moved111 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved67

private theorem moved112 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved68

private theorem moved113 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,7,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved68

private theorem moved114 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved68

private theorem moved115 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,4,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved69

private theorem moved116 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,9,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved70

private theorem moved117 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,9,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved70

private theorem moved118 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,9,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved70

private theorem moved119 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,4,0)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved71

private theorem moved120 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,8,7)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved72

private theorem moved121 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,7,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved72

private theorem moved122 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,6,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved72

private theorem moved123 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,4,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved73

private theorem moved124 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,4,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved73

private theorem moved125 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,4,6)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved73

private theorem moved126 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,4,5)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved73

private theorem moved127 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,3,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved73

private theorem moved128 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,3,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved73

private theorem moved129 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,3,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved73

private theorem moved130 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,9,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved74

private theorem moved131 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,4,9)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved75

private theorem moved132 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,8,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved76

private theorem moved133 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,7,9)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved76

private theorem moved134 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,2),(2,6,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved76

private theorem moved135 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved77

private theorem moved136 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,8,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved77

private theorem moved137 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,7,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved77

private theorem moved138 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,7,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved77

private theorem moved139 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,6,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved77

private theorem moved140 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,6,3)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved77

private theorem moved141 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,5,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved77

private theorem moved142 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,8,0)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved78

private theorem moved143 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,7,0)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved78

private theorem moved144 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,6,0)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved78

private theorem moved145 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,8,6)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved79

private theorem moved146 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,8,5)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved79

private theorem moved147 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,7,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved79

private theorem moved148 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,7,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved79

private theorem moved149 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,6,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved79

private theorem moved150 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,6,7)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved79

private theorem moved151 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,5,8)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved79

private theorem moved152 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved80

private theorem moved153 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved81

private theorem moved154 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved81

private theorem moved155 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,2),(2,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved81

private def entry82 : SearchPosition :=
  ⟨6, 9, [(3,0,1),(1,0,2)], [0, 2, 4, 5, 6, 7], 529661952⟩

private def earlier82 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 11098657537 (Notebook.split 10956051201 (Notebook.split 10817639169 (Notebook.split 10767307521 (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved80).add moved152).add solved81).add moved155)
    (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved154).add moved153).add solved63).add solved56))
    (Notebook.split 10834416385 (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved107).add solved60).add solved61).add moved110)
    (Notebook.split 10842804993 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved109).add moved108)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved58).add solved71).add solved67))))
    (Notebook.split 11027354369 (Notebook.split 10972828417 (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved69).add solved73).add moved129).add moved128)
    (Notebook.split 11006382849 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved127).add solved75)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved119).add moved111).add moved115)))
    (Notebook.split 11044131585 (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved126).add moved125).add moved124).add moved123)
    (Notebook.split 11081880321 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved131).add solved78)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved68).add moved141).add solved77)))))
    (Notebook.split 11241263873 (Notebook.split 11169960705 (Notebook.split 11140600577 (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved72).add solved79).add moved151).add solved76)
    (Notebook.split 11153183489 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved144).add moved114)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved140).add moved139).add moved122)))
    (Notebook.split 11216098049 (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved150).add moved149).add moved134).add moved143)
    (Notebook.split 11224486657 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved113).add moved138)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved137).add moved148).add moved147))))
    (Notebook.split 11312567041 (Notebook.split 11287401217 (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved121).add moved133).add moved142).add moved112)
    (Notebook.split 11295789825 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved136).add moved135)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved146).add moved145).add moved120)))
    (Notebook.split 11362898689 (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved132).add solved65).add moved130).add solved74)
    (Notebook.split 11371287297 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved70).add moved118)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved117).add moved116).add solved15)))))

private theorem solved82 : Receipt (catalogue 0) cutLedger ranks entry82.count entry82.edges :=
  earlier82.check entry82 guidedBook 2 (by kernel_check_true) (by kernel_check_true)

private theorem moved156 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved0

private def entry83 : SearchPosition :=
  ⟨3, 10, [(3,0,1),(1,0,9),(2,1,2),(4,1,3),(5,0,5)], [0, 6, 7], 1083113472⟩

private def earlier83 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved83 : Receipt (catalogue 0) cutLedger ranks entry83.count entry83.edges :=
  earlier83.check entry83 guidedBook 1094 (by kernel_check_true) (by kernel_check_true)

private theorem moved157 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,2),(4,1,3),(5,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved83

private theorem moved158 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,2),(4,1,3),(5,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved83

private theorem moved159 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,2),(4,1,3),(5,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved83

private def entry84 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,9),(2,1,2),(4,1,5)], [0, 5, 6, 7], 868810752⟩

private def earlier84 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved84 : Receipt (catalogue 0) cutLedger ranks entry84.count entry84.edges :=
  earlier84.check entry84 guidedBook 1165 (by kernel_check_true) (by kernel_check_true)

private theorem moved160 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,2),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved84

private theorem moved161 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,2),(4,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved84

private theorem moved162 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,2),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved84

private def entry85 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,9),(2,1,2)], [0, 4, 5, 6, 7], 696778752⟩

private def earlier85 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 58643717611342593 (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved84).add moved162).add moved161).add moved160)
    (Notebook.split 58678901983431425 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved83).add moved159)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved158).add moved157).add moved156))

private theorem solved85 : Receipt (catalogue 0) cutLedger ranks entry85.count entry85.edges :=
  earlier85.check entry85 guidedBook 1076 (by kernel_check_true) (by kernel_check_true)

private theorem moved163 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,9),(4,1,3),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved17

private def entry86 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,0,9),(2,1,9),(4,1,5)], [0, 5, 6, 7], 847183872⟩

private def earlier86 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved86 : Receipt (catalogue 0) cutLedger ranks entry86.count entry86.edges :=
  earlier86.check entry86 guidedBook 1230 (by kernel_check_true) (by kernel_check_true)

private theorem moved164 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,9),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved86

private theorem moved165 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,9),(4,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved86

private theorem moved166 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,9),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved86

private def entry87 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,9),(2,1,9)], [0, 4, 5, 6, 7], 681050112⟩

private def earlier87 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 26588100446977 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved86).add moved166)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved165).add moved164).add moved163)

private theorem solved87 : Receipt (catalogue 0) cutLedger ranks entry87.count entry87.edges :=
  earlier87.check entry87 guidedBook 1197 (by kernel_check_true) (by kernel_check_true)

private theorem moved167 : Receipt (catalogue 0) cutLedger ranks 11 [(3,0,1),(1,0,9),(2,1,10),(4,1,3),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved18

private def entry88 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,9),(2,1,4)], [0, 4, 5, 6, 7], 653524992⟩

private def earlier88 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved88 : Receipt (catalogue 0) cutLedger ranks entry88.count entry88.edges :=
  earlier88.check entry88 guidedBook 1285 (by kernel_check_true) (by kernel_check_true)

private theorem moved168 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,5),(5,0,4),(4,1,3),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved19

private def entry89 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,9),(2,1,5)], [0, 4, 5, 6, 7], 647626752⟩

private def earlier89 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add moved168

private theorem solved89 : Receipt (catalogue 0) cutLedger ranks entry89.count entry89.edges :=
  earlier89.check entry89 guidedBook 1333 (by kernel_check_true) (by kernel_check_true)

private def entry90 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,9),(2,3,2)], [0, 4, 5, 6, 7], 573898752⟩

private def earlier90 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved90 : Receipt (catalogue 0) cutLedger ranks entry90.count entry90.edges :=
  earlier90.check entry90 guidedBook 1369 (by kernel_check_true) (by kernel_check_true)

private def entry91 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,9),(2,5,2)], [0, 4, 5, 6, 7], 573898752⟩

private def earlier91 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved91 : Receipt (catalogue 0) cutLedger ranks entry91.count entry91.edges :=
  earlier91.check entry91 guidedBook 1372 (by kernel_check_true) (by kernel_check_true)

private def entry92 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,9),(2,3,9)], [0, 4, 5, 6, 7], 558170112⟩

private def earlier92 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved92 : Receipt (catalogue 0) cutLedger ranks entry92.count entry92.edges :=
  earlier92.check entry92 guidedBook 1400 (by kernel_check_true) (by kernel_check_true)

private def entry93 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,9),(2,5,9)], [0, 4, 5, 6, 7], 559153152⟩

private def earlier93 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved93 : Receipt (catalogue 0) cutLedger ranks entry93.count entry93.edges :=
  earlier93.check entry93 guidedBook 1409 (by kernel_check_true) (by kernel_check_true)

private theorem moved169 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved88

private theorem moved170 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved89

private theorem moved171 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved89

private theorem moved172 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved89

private theorem moved173 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved90

private theorem moved174 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved91

private theorem moved175 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,7,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved91

private theorem moved176 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved91

private theorem moved177 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,4,9)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved92

private theorem moved178 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,8,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved93

private theorem moved179 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,7,9)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved93

private theorem moved180 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,9),(2,6,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved93

private def entry94 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,0,9)], [0, 2, 4, 5, 6, 7], 482476032⟩

private def earlier94 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 11014785793 (Notebook.split 10834430721 (Notebook.split 10821847809 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved85).add moved169)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved88).add solved89).add moved172))
    (Notebook.split 10842819329 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved171).add moved170)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved87).add solved90).add solved92)))
    (Notebook.split 11178363649 (Notebook.split 11081894657 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved173).add moved177)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved91).add solved93).add moved176))
    (Notebook.split 11283221249 ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved180).add moved175).add moved179)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved174).add moved178).add moved167)))

private theorem solved94 : Receipt (catalogue 0) cutLedger ranks entry94.count entry94.edges :=
  earlier94.check entry94 guidedBook 1075 (by kernel_check_true) (by kernel_check_true)

private theorem moved181 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,4),(2,1,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved21

private def entry95 : SearchPosition :=
  ⟨4, 9, [(3,0,1),(1,0,4),(2,1,2),(4,1,5)], [0, 5, 6, 7], 856031232⟩

private def earlier95 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved95 : Receipt (catalogue 0) cutLedger ranks entry95.count entry95.edges :=
  earlier95.check entry95 guidedBook 3715 (by kernel_check_true) (by kernel_check_true)

private theorem moved182 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,4),(2,1,2),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved95

private theorem moved183 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,4),(2,1,2),(4,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved95

private theorem moved184 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,4),(2,1,2),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved95

private def entry96 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,4),(2,1,2)], [0, 4, 5, 6, 7], 692846592⟩

private def earlier96 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 26588071076609 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved95).add moved184)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved183).add moved182).add moved181)

private theorem solved96 : Receipt (catalogue 0) cutLedger ranks entry96.count entry96.edges :=
  earlier96.check entry96 guidedBook 3723 (by kernel_check_true) (by kernel_check_true)

private theorem moved185 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved96

private theorem moved186 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,4),(2,1,9),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved22

private def entry97 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,1,9)], [0, 4, 5, 6, 7], 653524992⟩

private def earlier97 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add moved186

private theorem solved97 : Receipt (catalogue 0) cutLedger ranks entry97.count entry97.edges :=
  earlier97.check entry97 guidedBook 3789 (by kernel_check_true) (by kernel_check_true)

private theorem moved187 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved97

private def entry98 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,4),(2,1,3)], [0, 4, 5, 6, 7], 657457152⟩

private def earlier98 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved98 : Receipt (catalogue 0) cutLedger ranks entry98.count entry98.edges :=
  earlier98.check entry98 guidedBook 3818 (by kernel_check_true) (by kernel_check_true)

private theorem moved188 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved98

private def entry99 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,4),(2,1,4)], [0, 4, 5, 6, 7], 681050112⟩

private def earlier99 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved99 : Receipt (catalogue 0) cutLedger ranks entry99.count entry99.edges :=
  earlier99.check entry99 guidedBook 3844 (by kernel_check_true) (by kernel_check_true)

private theorem moved189 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved99

private theorem moved190 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,4),(2,1,5),(5,0,4),(4,1,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved23

private def entry100 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,4),(2,1,5)], [0, 4, 5, 6, 7], 647626752⟩

private def earlier100 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add moved190

private theorem solved100 : Receipt (catalogue 0) cutLedger ranks entry100.count entry100.edges :=
  earlier100.check entry100 guidedBook 3878 (by kernel_check_true) (by kernel_check_true)

private theorem moved191 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved100

private theorem moved192 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved100

private theorem moved193 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved100

private theorem moved194 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved100

private def entry101 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,4),(2,1,0)], [0, 4, 5, 6, 7], 612237312⟩

private def earlier101 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved101 : Receipt (catalogue 0) cutLedger ranks entry101.count entry101.edges :=
  earlier101.check entry101 guidedBook 3900 (by kernel_check_true) (by kernel_check_true)

private theorem moved195 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,1,0)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved101

private def entry102 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,9,2)], [0, 4, 5, 6, 7], 576847872⟩

private def earlier102 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved102 : Receipt (catalogue 0) cutLedger ranks entry102.count entry102.edges :=
  earlier102.check entry102 guidedBook 3905 (by kernel_check_true) (by kernel_check_true)

private theorem moved196 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved102

private def entry103 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,4),(2,3,2)], [0, 4, 5, 6, 7], 576847872⟩

private def earlier103 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved103 : Receipt (catalogue 0) cutLedger ranks entry103.count entry103.edges :=
  earlier103.check entry103 guidedBook 3907 (by kernel_check_true) (by kernel_check_true)

private theorem moved197 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved103

private def entry104 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,4),(2,5,2)], [0, 4, 5, 6, 7], 572915712⟩

private def earlier104 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved104 : Receipt (catalogue 0) cutLedger ranks entry104.count entry104.edges :=
  earlier104.check entry104 guidedBook 3909 (by kernel_check_true) (by kernel_check_true)

private theorem moved198 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved104

private theorem moved199 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,7,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved104

private theorem moved200 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved104

private theorem moved201 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,5,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved104

private def entry105 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,4),(2,3,4)], [0, 4, 5, 6, 7], 559153152⟩

private def earlier105 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved105 : Receipt (catalogue 0) cutLedger ranks entry105.count entry105.edges :=
  earlier105.check entry105 guidedBook 3911 (by kernel_check_true) (by kernel_check_true)

private theorem moved202 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,4,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved105

private def entry106 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,0,4),(2,9,4)], [0, 4, 5, 6, 7], 562102272⟩

private def earlier106 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved106 : Receipt (catalogue 0) cutLedger ranks entry106.count entry106.edges :=
  earlier106.check entry106 guidedBook 3913 (by kernel_check_true) (by kernel_check_true)

private theorem moved203 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,3),(2,9,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved106

private def entry107 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,4),(2,5,4)], [0, 4, 5, 6, 7], 557187072⟩

private def earlier107 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved107 : Receipt (catalogue 0) cutLedger ranks entry107.count entry107.edges :=
  earlier107.check entry107 guidedBook 3915 (by kernel_check_true) (by kernel_check_true)

private theorem moved204 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,8,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved107

private theorem moved205 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,7,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved107

private theorem moved206 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,6,3)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved107

private theorem moved207 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,3),(2,5,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved107

private def entry108 : SearchPosition :=
  ⟨6, 9, [(3,0,1),(1,0,3)], [0, 2, 4, 5, 6, 7], 478543872⟩

private def earlier108 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 11018967809 (Notebook.split 10830224129 (Notebook.split 10817641217 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved195).add moved185)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved189).add moved188).add moved194))
    (Notebook.split 10838612737 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved193).add moved192)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved191).add moved187).add moved197)))
    (Notebook.split 11216100097 (Notebook.split 11086076673 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved202).add moved201)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved207).add moved200).add moved206))
    (Notebook.split 11287403265 ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved199).add moved205).add moved198)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved204).add moved196).add moved203)))

private theorem solved108 : Receipt (catalogue 0) cutLedger ranks entry108.count entry108.edges :=
  earlier108.check entry108 guidedBook 1452 (by kernel_check_true) (by kernel_check_true)

private theorem moved208 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private def entry109 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,5),(2,1,2)], [0, 4, 5, 6, 7], 690880512⟩

private def earlier109 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add moved208

private theorem solved109 : Receipt (catalogue 0) cutLedger ranks entry109.count entry109.edges :=
  earlier109.check entry109 guidedBook 1653 (by kernel_check_true) (by kernel_check_true)

private theorem moved209 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,0,5),(2,1,9),(5,0,4),(4,1,3),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved24

private def entry110 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,5),(2,1,4)], [0, 4, 5, 6, 7], 647626752⟩

private def earlier110 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved110 : Receipt (catalogue 0) cutLedger ranks entry110.count entry110.edges :=
  earlier110.check entry110 guidedBook 1795 (by kernel_check_true) (by kernel_check_true)

private theorem moved210 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,5),(2,1,7),(4,1,3),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved26

private def entry111 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,5),(2,1,7)], [0, 4, 5, 6, 7], 641728512⟩

private def earlier111 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add moved210

private theorem solved111 : Receipt (catalogue 0) cutLedger ranks entry111.count entry111.edges :=
  earlier111.check entry111 guidedBook 1894 (by kernel_check_true) (by kernel_check_true)

private theorem moved211 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,5),(2,1,6),(4,1,3),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved25

private theorem moved212 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,5),(2,1,5),(4,1,3),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved27

private def entry112 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,5),(2,1,5)], [0, 4, 5, 6, 7], 669253632⟩

private def earlier112 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add moved212

private theorem solved112 : Receipt (catalogue 0) cutLedger ranks entry112.count entry112.edges :=
  earlier112.check entry112 guidedBook 1831 (by kernel_check_true) (by kernel_check_true)

private def entry113 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,5),(2,3,2)], [0, 4, 5, 6, 7], 572915712⟩

private def earlier113 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved113 : Receipt (catalogue 0) cutLedger ranks entry113.count entry113.edges :=
  earlier113.check entry113 guidedBook 1923 (by kernel_check_true) (by kernel_check_true)

private def entry114 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,5),(2,7,2)], [0, 4, 5, 6, 7], 570949632⟩

private def earlier114 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved114 : Receipt (catalogue 0) cutLedger ranks entry114.count entry114.edges :=
  earlier114.check entry114 guidedBook 1931 (by kernel_check_true) (by kernel_check_true)

private def entry115 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,5),(2,3,5)], [0, 4, 5, 6, 7], 553254912⟩

private def earlier115 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved115 : Receipt (catalogue 0) cutLedger ranks entry115.count entry115.edges :=
  earlier115.check entry115 guidedBook 1947 (by kernel_check_true) (by kernel_check_true)

private def entry116 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,5),(2,8,5)], [0, 4, 5, 6, 7], 549322752⟩

private def earlier116 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved116 : Receipt (catalogue 0) cutLedger ranks entry116.count entry116.edges :=
  earlier116.check entry116 guidedBook 1979 (by kernel_check_true) (by kernel_check_true)

private theorem moved213 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,5),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved110

private theorem moved214 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,5),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved111

private theorem moved215 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,5),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved113

private theorem moved216 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,5),(2,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved114

private theorem moved217 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,5),(2,4,5)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved115

private theorem moved218 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,5),(2,7,5)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved116

private def entry117 : SearchPosition :=
  ⟨6, 9, [(3,0,1),(1,0,5)], [0, 2, 4, 5, 6, 7], 476577792⟩

private def earlier117 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 11014777601 (Notebook.split 10834422529 (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved109).add moved213).add solved110).add solved112)
    (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved111).add moved214).add solved113).add solved115))
    (Notebook.split 11283213057 (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved215).add moved217).add solved114).add moved218)
    (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved216).add solved116).add moved209).add moved211))

private theorem solved117 : Receipt (catalogue 0) cutLedger ranks entry117.count entry117.edges :=
  earlier117.check entry117 guidedBook 1652 (by kernel_check_true) (by kernel_check_true)

private def entry118 : SearchPosition :=
  ⟨4, 9, [(3,0,1),(1,0,1),(2,1,2),(4,1,5)], [0, 5, 6, 7], 838336512⟩

private def earlier118 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved118 : Receipt (catalogue 0) cutLedger ranks entry118.count entry118.edges :=
  earlier118.check entry118 guidedBook 1536 (by kernel_check_true) (by kernel_check_true)

private theorem moved219 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,1),(2,1,2),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved118

private theorem moved220 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,1),(2,1,2),(4,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved118

private theorem moved221 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,1),(2,1,2),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved118

private def entry119 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,1),(2,1,2)], [0, 4, 5, 6, 7], 663355392⟩

private def earlier119 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 26588071070465 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved118).add moved221)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved220).add moved219).add solved29)

private theorem solved119 : Receipt (catalogue 0) cutLedger ranks entry119.count entry119.edges :=
  earlier119.check entry119 guidedBook 1510 (by kernel_check_true) (by kernel_check_true)

private def entry120 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,1),(2,1,4)], [0, 4, 5, 6, 7], 612237312⟩

private def earlier120 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved120 : Receipt (catalogue 0) cutLedger ranks entry120.count entry120.edges :=
  earlier120.check entry120 guidedBook 1562 (by kernel_check_true) (by kernel_check_true)

private def entry121 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,1),(2,1,5)], [0, 4, 5, 6, 7], 610271232⟩

private def earlier121 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add solved31

private theorem solved121 : Receipt (catalogue 0) cutLedger ranks entry121.count entry121.edges :=
  earlier121.check entry121 guidedBook 1569 (by kernel_check_true) (by kernel_check_true)

private def entry122 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,1),(2,3,2)], [0, 4, 5, 6, 7], 576847872⟩

private def earlier122 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved122 : Receipt (catalogue 0) cutLedger ranks entry122.count entry122.edges :=
  earlier122.check entry122 guidedBook 1585 (by kernel_check_true) (by kernel_check_true)

private def entry123 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,0,1),(2,5,2)], [0, 4, 5, 6, 7], 574881792⟩

private def earlier123 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved123 : Receipt (catalogue 0) cutLedger ranks entry123.count entry123.edges :=
  earlier123.check entry123 guidedBook 1588 (by kernel_check_true) (by kernel_check_true)

private theorem moved222 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,1),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved120

private theorem moved223 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,1),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved121

private theorem moved224 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,1),(2,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved121

private theorem moved225 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,1),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved121

private theorem moved226 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,1),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved122

private theorem moved227 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,1),(2,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved123

private theorem moved228 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,1),(2,7,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved123

private theorem moved229 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,1),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved123

private def entry124 : SearchPosition :=
  ⟨6, 9, [(3,0,1),(1,0,1)], [0, 2, 4, 5, 6, 7], 472645632⟩

private def earlier124 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 10947660545 (Notebook.split 10826025729 ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved119).add moved222).add solved120)
    (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved121).add moved225).add moved224).add moved223))
    (Notebook.split 11148987137 ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved122).add moved226).add solved123)
    (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved229).add moved228).add moved227).add solved30))

private theorem solved124 : Receipt (catalogue 0) cutLedger ranks entry124.count entry124.edges :=
  earlier124.check entry124 guidedBook 1509 (by kernel_check_true) (by kernel_check_true)

private theorem moved230 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,9,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved32

private def entry125 : SearchPosition :=
  ⟨4, 10, [(3,0,1),(1,9,2),(2,1,2),(4,1,5)], [0, 5, 6, 7], 840302592⟩

private def earlier125 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved125 : Receipt (catalogue 0) cutLedger ranks entry125.count entry125.edges :=
  earlier125.check entry125 guidedBook 2021 (by kernel_check_true) (by kernel_check_true)

private theorem moved231 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,9,2),(2,1,2),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved125

private theorem moved232 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,9,2),(2,1,2),(4,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved125

private theorem moved233 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,9,2),(2,1,2),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved125

private def entry126 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,9,2),(2,1,2)], [0, 4, 5, 6, 7], 664338432⟩

private def earlier126 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 26588071367425 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved125).add moved233)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved232).add moved231).add moved230)

private theorem solved126 : Receipt (catalogue 0) cutLedger ranks entry126.count entry126.edges :=
  earlier126.check entry126 guidedBook 1994 (by kernel_check_true) (by kernel_check_true)

private def entry127 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,9,2),(2,1,3)], [0, 4, 5, 6, 7], 576847872⟩

private def earlier127 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved127 : Receipt (catalogue 0) cutLedger ranks entry127.count entry127.edges :=
  earlier127.check entry127 guidedBook 2040 (by kernel_check_true) (by kernel_check_true)

private def entry128 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,9,2),(2,1,5)], [0, 4, 5, 6, 7], 576847872⟩

private def earlier128 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved128 : Receipt (catalogue 0) cutLedger ranks entry128.count entry128.edges :=
  earlier128.check entry128 guidedBook 2046 (by kernel_check_true) (by kernel_check_true)

private def entry129 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,9,2),(2,3,2)], [0, 4, 5, 6, 7], 558170112⟩

private def earlier129 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved129 : Receipt (catalogue 0) cutLedger ranks entry129.count entry129.edges :=
  earlier129.check entry129 guidedBook 2054 (by kernel_check_true) (by kernel_check_true)

private def entry130 : SearchPosition :=
  ⟨5, 10, [(3,0,1),(1,9,2),(2,5,2)], [0, 4, 5, 6, 7], 553254912⟩

private def earlier130 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved130 : Receipt (catalogue 0) cutLedger ranks entry130.count entry130.edges :=
  earlier130.check entry130 guidedBook 2056 (by kernel_check_true) (by kernel_check_true)

private theorem moved234 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,9,2),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved127

private theorem moved235 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,9,2),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved128

private theorem moved236 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,9,2),(2,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved128

private theorem moved237 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,9,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved128

private theorem moved238 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,9,2),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved129

private theorem moved239 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,9,2),(2,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved240 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,9,2),(2,7,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved241 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,9,2),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private def entry131 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,9,2)], [0, 2, 4, 5, 6, 7], 426442752⟩

private def earlier131 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 10838905601 (Notebook.split 10826322689 ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved126).add solved127).add moved234)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved128).add moved237).add moved236))
    (Notebook.split 11082175233 ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved235).add solved129).add moved238)
    (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved130).add moved241).add moved240).add moved239))

private theorem solved131 : Receipt (catalogue 0) cutLedger ranks entry131.count entry131.edges :=
  earlier131.check entry131 guidedBook 1993 (by kernel_check_true) (by kernel_check_true)

private theorem moved242 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,3,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved33

private def entry132 : SearchPosition :=
  ⟨4, 9, [(3,0,1),(1,3,2),(2,1,2),(4,1,5)], [0, 5, 6, 7], 840302592⟩

private def earlier132 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved132 : Receipt (catalogue 0) cutLedger ranks entry132.count entry132.edges :=
  earlier132.check entry132 guidedBook 2091 (by kernel_check_true) (by kernel_check_true)

private theorem moved243 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,3,2),(2,1,2),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved132

private theorem moved244 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,3,2),(2,1,2),(4,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved132

private theorem moved245 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,3,2),(2,1,2),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved132

private def entry133 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,3,2),(2,1,5)], [0, 4, 5, 6, 7], 572915712⟩

private def earlier133 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved133 : Receipt (catalogue 0) cutLedger ranks entry133.count entry133.edges :=
  earlier133.check entry133 guidedBook 2111 (by kernel_check_true) (by kernel_check_true)

private def entry134 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,3,2),(2,5,2)], [0, 4, 5, 6, 7], 547356672⟩

private def earlier134 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved134 : Receipt (catalogue 0) cutLedger ranks entry134.count entry134.edges :=
  earlier134.check entry134 guidedBook 2120 (by kernel_check_true) (by kernel_check_true)

private theorem moved246 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,3,2),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved133

private theorem moved247 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,3,2),(2,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved133

private theorem moved248 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,3,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved133

private theorem moved249 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,3,2),(2,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved134

private theorem moved250 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,3,2),(2,7,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved134

private theorem moved251 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,3,2),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved134

private def entry135 : SearchPosition :=
  ⟨6, 9, [(3,0,1),(1,3,2)], [0, 2, 4, 5, 6, 7], 419561472⟩

private def earlier135 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 11216196353 (Notebook.split 10838708993 ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved133).add moved248).add moved247)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved246).add solved134).add moved251))
    (Notebook.split 26579481236225 ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved250).add moved249).add solved132)
    (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved245).add moved244).add moved243).add moved242))

private theorem solved135 : Receipt (catalogue 0) cutLedger ranks entry135.count entry135.edges :=
  earlier135.check entry135 guidedBook 2068 (by kernel_check_true) (by kernel_check_true)

private theorem moved252 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,5,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved34

private def entry136 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,5,2),(2,1,2)], [0, 4, 5, 6, 7], 655491072⟩

private def earlier136 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add moved252

private theorem solved136 : Receipt (catalogue 0) cutLedger ranks entry136.count entry136.edges :=
  earlier136.check entry136 guidedBook 2131 (by kernel_check_true) (by kernel_check_true)

private def entry137 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,5,2),(2,1,3)], [0, 4, 5, 6, 7], 572915712⟩

private def earlier137 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved137 : Receipt (catalogue 0) cutLedger ranks entry137.count entry137.edges :=
  earlier137.check entry137 guidedBook 2171 (by kernel_check_true) (by kernel_check_true)

private def entry138 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,5,2),(2,1,7)], [0, 4, 5, 6, 7], 570949632⟩

private def earlier138 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved138 : Receipt (catalogue 0) cutLedger ranks entry138.count entry138.edges :=
  earlier138.check entry138 guidedBook 2182 (by kernel_check_true) (by kernel_check_true)

private def entry139 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,5,2),(2,3,2)], [0, 4, 5, 6, 7], 547356672⟩

private def earlier139 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved139 : Receipt (catalogue 0) cutLedger ranks entry139.count entry139.edges :=
  earlier139.check entry139 guidedBook 2187 (by kernel_check_true) (by kernel_check_true)

private def entry140 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,5,2),(2,7,2)], [0, 4, 5, 6, 7], 543424512⟩

private def earlier140 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved140 : Receipt (catalogue 0) cutLedger ranks entry140.count entry140.edges :=
  earlier140.check entry140 guidedBook 2193 (by kernel_check_true) (by kernel_check_true)

private theorem moved253 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,5,2),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved137

private theorem moved254 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,5,2),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved138

private theorem moved255 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,5,2),(2,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved139

private theorem moved256 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,5,2),(2,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved140

private def entry141 : SearchPosition :=
  ⟨6, 9, [(3,0,1),(1,5,2)], [0, 2, 4, 5, 6, 7], 417595392⟩

private def earlier141 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 10838774529 (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved136).add solved137).add moved253).add solved138)
    (Notebook.split 11014935297 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved254).add solved139)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved255).add solved140).add moved256))

private theorem solved141 : Receipt (catalogue 0) cutLedger ranks entry141.count entry141.edges :=
  earlier141.check entry141 guidedBook 2130 (by kernel_check_true) (by kernel_check_true)

private theorem moved257 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,1,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved36

private def entry142 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,1,2),(2,1,4)], [0, 4, 5, 6, 7], 590610432⟩

private def earlier142 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved142 : Receipt (catalogue 0) cutLedger ranks entry142.count entry142.edges :=
  earlier142.check entry142 guidedBook 2237 (by kernel_check_true) (by kernel_check_true)

private def entry143 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,1,2),(2,1,5)], [0, 4, 5, 6, 7], 588644352⟩

private def earlier143 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved143 : Receipt (catalogue 0) cutLedger ranks entry143.count entry143.edges :=
  earlier143.check entry143 guidedBook 2243 (by kernel_check_true) (by kernel_check_true)

private theorem moved258 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,1,2),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved142

private theorem moved259 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,1,2),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved143

private theorem moved260 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,1,2),(2,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved143

private theorem moved261 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,1,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved143

private def entry144 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,9,5)], [0, 2, 4, 5, 6, 7], 368443392⟩

private def earlier144 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved144 : Receipt (catalogue 0) cutLedger ranks entry144.count entry144.edges :=
  earlier144.check entry144 guidedBook 2283 (by kernel_check_true) (by kernel_check_true)

private def entry145 : SearchPosition :=
  ⟨6, 9, [(3,0,1),(1,4,1)], [0, 2, 4, 5, 6, 7], 370409472⟩

private def earlier145 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved145 : Receipt (catalogue 0) cutLedger ranks entry145.count entry145.edges :=
  earlier145.check entry145 guidedBook 2269 (by kernel_check_true) (by kernel_check_true)

private def entry146 : SearchPosition :=
  ⟨6, 9, [(3,0,1),(1,4,5)], [0, 2, 4, 5, 6, 7], 366477312⟩

private def earlier146 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved146 : Receipt (catalogue 0) cutLedger ranks entry146.count entry146.edges :=
  earlier146.check entry146 guidedBook 2314 (by kernel_check_true) (by kernel_check_true)

private def entry147 : SearchPosition :=
  ⟨6, 9, [(3,0,1),(1,4,3)], [0, 2, 4, 5, 6, 7], 368443392⟩

private def earlier147 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved147 : Receipt (catalogue 0) cutLedger ranks entry147.count entry147.edges :=
  earlier147.check entry147 guidedBook 2300 (by kernel_check_true) (by kernel_check_true)

private def entry148 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,9,3)], [0, 2, 4, 5, 6, 7], 365494272⟩

private def earlier148 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved148 : Receipt (catalogue 0) cutLedger ranks entry148.count entry148.edges :=
  earlier148.check entry148 guidedBook 2345 (by kernel_check_true) (by kernel_check_true)

private def entry149 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,4,9)], [0, 2, 4, 5, 6, 7], 365494272⟩

private def earlier149 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved149 : Receipt (catalogue 0) cutLedger ranks entry149.count entry149.edges :=
  earlier149.check entry149 guidedBook 2329 (by kernel_check_true) (by kernel_check_true)

private def entry150 : SearchPosition :=
  ⟨6, 10, [(3,0,1),(1,5,9)], [0, 2, 4, 5, 6, 7], 362545152⟩

private def earlier150 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved150 : Receipt (catalogue 0) cutLedger ranks entry150.count entry150.edges :=
  earlier150.check entry150 guidedBook 2391 (by kernel_check_true) (by kernel_check_true)

private def entry151 : SearchPosition :=
  ⟨6, 9, [(3,0,1),(1,5,6)], [0, 2, 4, 5, 6, 7], 364511232⟩

private def earlier151 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved151 : Receipt (catalogue 0) cutLedger ranks entry151.count entry151.edges :=
  earlier151.check entry151 guidedBook 2378 (by kernel_check_true) (by kernel_check_true)

private def entry152 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,5,3),(2,1,2)], [0, 4, 5, 6, 7], 572915712⟩

private def earlier152 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved152 : Receipt (catalogue 0) cutLedger ranks entry152.count entry152.edges :=
  earlier152.check entry152 guidedBook 3916 (by kernel_check_true) (by kernel_check_true)

private theorem moved262 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,5,4),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved152

private def entry153 : SearchPosition :=
  ⟨6, 9, [(3,0,1),(1,5,4)], [0, 2, 4, 5, 6, 7], 360579072⟩

private def earlier153 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add moved262

private theorem solved153 : Receipt (catalogue 0) cutLedger ranks entry153.count entry153.edges :=
  earlier153.check entry153 guidedBook 2413 (by kernel_check_true) (by kernel_check_true)

private def entry154 : SearchPosition :=
  ⟨6, 9, [(3,0,1),(1,5,1)], [0, 2, 4, 5, 6, 7], 362545152⟩

private def earlier154 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved154 : Receipt (catalogue 0) cutLedger ranks entry154.count entry154.edges :=
  earlier154.check entry154 guidedBook 2404 (by kernel_check_true) (by kernel_check_true)

private def entry155 : SearchPosition :=
  ⟨5, 9, [(3,0,1),(1,5,7),(2,1,2)], [0, 4, 5, 6, 7], 570949632⟩

private def earlier155 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved155 : Receipt (catalogue 0) cutLedger ranks entry155.count entry155.edges :=
  earlier155.check entry155 guidedBook 3919 (by kernel_check_true) (by kernel_check_true)

private theorem moved263 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,5,8),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved155

private def entry156 : SearchPosition :=
  ⟨6, 9, [(3,0,1),(1,5,8)], [0, 2, 4, 5, 6, 7], 358612992⟩

private def earlier156 : Notebook (catalogue 0) cutLedger ranks :=
  (Notebook.empty (catalogue 0) cutLedger ranks).add moved263

private theorem solved156 : Receipt (catalogue 0) cutLedger ranks entry156.count entry156.edges :=
  earlier156.check entry156 guidedBook 2446 (by kernel_check_true) (by kernel_check_true)

private def entry157 : SearchPosition :=
  ⟨6, 9, [(3,0,1),(1,1,4)], [0, 2, 4, 5, 6, 7], 352714752⟩

private def earlier157 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved157 : Receipt (catalogue 0) cutLedger ranks entry157.count entry157.edges :=
  earlier157.check entry157 guidedBook 2455 (by kernel_check_true) (by kernel_check_true)

private def entry158 : SearchPosition :=
  ⟨6, 9, [(3,0,1),(1,1,5)], [0, 2, 4, 5, 6, 7], 350748672⟩

private def earlier158 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved158 : Receipt (catalogue 0) cutLedger ranks entry158.count entry158.edges :=
  earlier158.check entry158 guidedBook 2468 (by kernel_check_true) (by kernel_check_true)

private theorem moved264 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved108

private theorem moved265 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved117

private theorem moved266 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved117

private theorem moved267 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved117

private theorem moved268 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved135

private theorem moved269 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved141

private theorem moved270 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,7,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved141

private theorem moved271 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved141

private theorem moved272 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,9,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved144

private theorem moved273 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,9,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved144

private theorem moved274 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,9,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved144

private theorem moved275 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,3,1)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved145

private theorem moved276 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,4,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved146

private theorem moved277 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,4,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved146

private theorem moved278 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,4,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved146

private theorem moved279 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,3,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved146

private theorem moved280 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,3,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved146

private theorem moved281 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,3,6)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved146

private theorem moved282 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,3,5)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved146

private theorem moved283 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,3,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved147

private theorem moved284 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,9,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved148

private theorem moved285 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,3,9)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved149

private theorem moved286 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,8,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved150

private theorem moved287 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,7,9)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved150

private theorem moved288 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,1),(1,6,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved150

private theorem moved289 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,8,7)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved151

private theorem moved290 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,7,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved151

private theorem moved291 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,6,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved151

private theorem moved292 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved153

private theorem moved293 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,8,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved153

private theorem moved294 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,7,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved153

private theorem moved295 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,7,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved153

private theorem moved296 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,6,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved153

private theorem moved297 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,6,3)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved153

private theorem moved298 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,5,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved153

private theorem moved299 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,8,1)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved154

private theorem moved300 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,7,1)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved154

private theorem moved301 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,6,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved154

private theorem moved302 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,8,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved156

private theorem moved303 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,8,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved156

private theorem moved304 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,7,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved156

private theorem moved305 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,7,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved156

private theorem moved306 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,6,8)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved156

private theorem moved307 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,6,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved156

private theorem moved308 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,5,7)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved156

private theorem moved309 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved157

private theorem moved310 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved158

private theorem moved311 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved158

private theorem moved312 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,1),(1,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved158

private def entry159 : SearchPosition :=
  ⟨7, 9, [(3,0,1)], [0, 1, 2, 4, 5, 6, 7], 291766272⟩

private def earlier159 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 4901633 (Notebook.split 4829953 (Notebook.split 4758273 (Notebook.split 4729601 (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved124).add solved82).add solved108).add moved264)
    (Notebook.split 4733697 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved117).add moved267)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved266).add moved265).add solved94)))
    (Notebook.split 4768513 (Notebook.split 4762369 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved309).add solved157)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved158).add moved312).add moved311))
    (Notebook.split 4821761 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved310).add moved275)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved135).add moved283).add moved282))))
    (Notebook.split 4864769 (Notebook.split 4852481 (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved281).add moved280).add moved279).add moved285)
    (Notebook.split 4856577 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved145).add moved268)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved147).add solved146).add moved278)))
    (Notebook.split 4889345 (Notebook.split 4868865 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved277).add moved276)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved149).add solved154).add solved141))
    (Notebook.split 4895489 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved298).add solved153)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved151).add moved308).add solved156)))))
    (Notebook.split 4987649 (Notebook.split 4950785 (Notebook.split 4924161 (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved150).add moved301).add moved271).add moved297)
    (Notebook.split 4930305 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved296).add moved291)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved307).add moved306).add moved288)))
    (Notebook.split 4961025 (Notebook.split 4954881 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved300).add moved270)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved295).add moved294).add moved305))
    (Notebook.split 4967169 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved304).add moved290)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved287).add moved299).add moved269))))
    (Notebook.split 5026561 (Notebook.split 4999937 (Notebook.split 4991745 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved293).add moved292)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved303).add moved302).add moved289))
    (Notebook.split 5020417 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved286).add solved131)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved148).add moved284).add solved144)))
    (Notebook.split 10826060545 (Notebook.split 5030657 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved274).add moved273)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved272).add moved258).add solved142))
    (Notebook.split 10834449153 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved143).add moved261)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved260).add moved259).add moved257)))))

private theorem solved159 : Receipt (catalogue 0) cutLedger ranks entry159.count entry159.edges :=
  earlier159.check entry159 guidedBook 1 (by kernel_check_true) (by kernel_check_true)

private def entry160 : SearchPosition :=
  ⟨5, 9, [(3,0,2),(1,0,2),(2,1,4)], [0, 4, 5, 6, 7], 574881792⟩

private def earlier160 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved160 : Receipt (catalogue 0) cutLedger ranks entry160.count entry160.edges :=
  earlier160.check entry160 guidedBook 2539 (by kernel_check_true) (by kernel_check_true)

private def entry161 : SearchPosition :=
  ⟨5, 9, [(3,0,2),(1,0,2),(2,1,5)], [0, 4, 5, 6, 7], 570949632⟩

private def earlier161 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved161 : Receipt (catalogue 0) cutLedger ranks entry161.count entry161.edges :=
  earlier161.check entry161 guidedBook 2543 (by kernel_check_true) (by kernel_check_true)

private theorem moved313 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,2),(1,0,2),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved160

private theorem moved314 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,2),(1,0,2),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved161

private theorem moved315 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,2),(1,0,2),(2,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved161

private theorem moved316 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,2),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved161

private def entry162 : SearchPosition :=
  ⟨6, 9, [(3,0,2),(1,0,2)], [0, 2, 4, 5, 6, 7], 407764992⟩

private def earlier162 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 10830222082 ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved313).add solved160).add solved161)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved316).add moved315).add moved314)

private theorem solved162 : Receipt (catalogue 0) cutLedger ranks entry162.count entry162.edges :=
  earlier162.check entry162 guidedBook 2500 (by kernel_check_true) (by kernel_check_true)

private def entry163 : SearchPosition :=
  ⟨6, 9, [(3,0,2),(1,0,4)], [0, 2, 4, 5, 6, 7], 378273792⟩

private def earlier163 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved163 : Receipt (catalogue 0) cutLedger ranks entry163.count entry163.edges :=
  earlier163.check entry163 guidedBook 2568 (by kernel_check_true) (by kernel_check_true)

private def entry164 : SearchPosition :=
  ⟨6, 9, [(3,0,2),(1,0,5)], [0, 2, 4, 5, 6, 7], 374341632⟩

private def earlier164 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved164 : Receipt (catalogue 0) cutLedger ranks entry164.count entry164.edges :=
  earlier164.check entry164 guidedBook 2589 (by kernel_check_true) (by kernel_check_true)

private def entry165 : SearchPosition :=
  ⟨6, 9, [(3,0,2),(1,3,2)], [0, 2, 4, 5, 6, 7], 313393152⟩

private def earlier165 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved165 : Receipt (catalogue 0) cutLedger ranks entry165.count entry165.edges :=
  earlier165.check entry165 guidedBook 2605 (by kernel_check_true) (by kernel_check_true)

private def entry166 : SearchPosition :=
  ⟨6, 9, [(3,0,2),(1,5,2)], [0, 2, 4, 5, 6, 7], 313393152⟩

private def earlier166 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved166 : Receipt (catalogue 0) cutLedger ranks entry166.count entry166.edges :=
  earlier166.check entry166 guidedBook 2608 (by kernel_check_true) (by kernel_check_true)

private theorem moved317 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,2),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved163

private theorem moved318 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,2),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved164

private theorem moved319 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,2),(1,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved164

private theorem moved320 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,2),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved164

private theorem moved321 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,2),(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved165

private theorem moved322 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,2),(1,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved166

private theorem moved323 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,2),(1,7,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved166

private theorem moved324 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,2),(1,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved166

private def entry167 : SearchPosition :=
  ⟨7, 9, [(3,0,2)], [0, 1, 2, 4, 5, 6, 7], 199360512⟩

private def earlier167 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 4735746 (Notebook.split 4729602 ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved162).add moved317).add solved163)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved164).add moved320).add moved319))
    (Notebook.split 4887298 ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved318).add solved165).add moved321)
    (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved166).add moved324).add moved323).add moved322))

private theorem solved167 : Receipt (catalogue 0) cutLedger ranks entry167.count entry167.edges :=
  earlier167.check entry167 guidedBook 2499 (by kernel_check_true) (by kernel_check_true)

private def entry168 : SearchPosition :=
  ⟨5, 10, [(3,0,9),(1,0,2),(2,1,2)], [0, 4, 5, 6, 7], 658440192⟩

private def earlier168 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved168 : Receipt (catalogue 0) cutLedger ranks entry168.count entry168.edges :=
  earlier168.check entry168 guidedBook 2668 (by kernel_check_true) (by kernel_check_true)

private def entry169 : SearchPosition :=
  ⟨5, 10, [(3,0,9),(1,0,2),(2,1,4)], [0, 4, 5, 6, 7], 591593472⟩

private def earlier169 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved169 : Receipt (catalogue 0) cutLedger ranks entry169.count entry169.edges :=
  earlier169.check entry169 guidedBook 2718 (by kernel_check_true) (by kernel_check_true)

private def entry170 : SearchPosition :=
  ⟨5, 10, [(3,0,9),(1,0,2),(2,1,5)], [0, 4, 5, 6, 7], 584712192⟩

private def earlier170 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved170 : Receipt (catalogue 0) cutLedger ranks entry170.count entry170.edges :=
  earlier170.check entry170 guidedBook 2722 (by kernel_check_true) (by kernel_check_true)

private theorem moved325 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,9),(1,0,2),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved169

private theorem moved326 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,9),(1,0,2),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved170

private theorem moved327 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,9),(1,0,2),(2,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved170

private theorem moved328 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,9),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved170

private def entry171 : SearchPosition :=
  ⟨6, 10, [(3,0,9),(1,0,4)], [0, 2, 4, 5, 6, 7], 386138112⟩

private def earlier171 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved171 : Receipt (catalogue 0) cutLedger ranks entry171.count entry171.edges :=
  earlier171.check entry171 guidedBook 2778 (by kernel_check_true) (by kernel_check_true)

private def entry172 : SearchPosition :=
  ⟨6, 10, [(3,0,9),(1,0,5)], [0, 2, 4, 5, 6, 7], 379256832⟩

private def earlier172 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved172 : Receipt (catalogue 0) cutLedger ranks entry172.count entry172.edges :=
  earlier172.check entry172 guidedBook 2803 (by kernel_check_true) (by kernel_check_true)

private def entry173 : SearchPosition :=
  ⟨6, 10, [(3,0,9),(1,3,2)], [0, 2, 4, 5, 6, 7], 309460992⟩

private def earlier173 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved173 : Receipt (catalogue 0) cutLedger ranks entry173.count entry173.edges :=
  earlier173.check entry173 guidedBook 2822 (by kernel_check_true) (by kernel_check_true)

private def entry174 : SearchPosition :=
  ⟨6, 10, [(3,0,9),(1,5,2)], [0, 2, 4, 5, 6, 7], 312410112⟩

private def earlier174 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved174 : Receipt (catalogue 0) cutLedger ranks entry174.count entry174.edges :=
  earlier174.check entry174 guidedBook 2825 (by kernel_check_true) (by kernel_check_true)

private def entry175 : SearchPosition :=
  ⟨6, 10, [(3,0,9),(1,0,2)], [0, 2, 4, 5, 6, 7], 418578432⟩

private def earlier175 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 10826027785 ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved168).add moved325).add solved169)
    (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved170).add moved328).add moved327).add moved326)

private theorem solved175 : Receipt (catalogue 0) cutLedger ranks entry175.count entry175.edges :=
  earlier175.check entry175 guidedBook 2667 (by kernel_check_true) (by kernel_check_true)

private def entry176 : SearchPosition :=
  ⟨6, 11, [(3,0,9),(1,0,10)], [0, 2, 4, 5, 6, 7], 384663552⟩

private def earlier176 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved176 : Receipt (catalogue 0) cutLedger ranks entry176.count entry176.edges :=
  earlier176.check entry176 guidedBook 2761 (by kernel_check_true) (by kernel_check_true)

private def entry177 : SearchPosition :=
  ⟨6, 10, [(3,0,9),(1,0,9)], [0, 2, 4, 5, 6, 7], 379256832⟩

private def earlier177 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved177 : Receipt (catalogue 0) cutLedger ranks entry177.count entry177.edges :=
  earlier177.check entry177 guidedBook 2745 (by kernel_check_true) (by kernel_check_true)

private theorem moved329 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,9),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved171

private theorem moved330 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,9),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved172

private theorem moved331 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,9),(1,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved172

private theorem moved332 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,9),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved172

private theorem moved333 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,9),(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved173

private theorem moved334 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,9),(1,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved174

private theorem moved335 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,9),(1,7,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved174

private theorem moved336 : Receipt (catalogue 0) cutLedger ranks 10 [(3,0,9),(1,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved174

private def entry178 : SearchPosition :=
  ⟨7, 10, [(3,0,9)], [0, 1, 2, 4, 5, 6, 7], 195428352⟩

private def earlier178 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 4737801 (Notebook.split 4729609 ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved175).add moved329).add solved171)
    (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved172).add moved332).add moved331).add moved330))
    (Notebook.split 4887305 (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved177).add solved176).add solved173).add moved333)
    (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved174).add moved336).add moved335).add moved334))

private theorem solved178 : Receipt (catalogue 0) cutLedger ranks entry178.count entry178.edges :=
  earlier178.check entry178 guidedBook 2666 (by kernel_check_true) (by kernel_check_true)

private def entry179 : SearchPosition :=
  ⟨5, 9, [(3,0,5),(1,0,2),(2,1,4)], [0, 4, 5, 6, 7], 588644352⟩

private def earlier179 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved179 : Receipt (catalogue 0) cutLedger ranks entry179.count entry179.edges :=
  earlier179.check entry179 guidedBook 2952 (by kernel_check_true) (by kernel_check_true)

private def entry180 : SearchPosition :=
  ⟨5, 9, [(3,0,5),(1,0,2),(2,1,7)], [0, 4, 5, 6, 7], 580780032⟩

private def earlier180 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved180 : Receipt (catalogue 0) cutLedger ranks entry180.count entry180.edges :=
  earlier180.check entry180 guidedBook 2960 (by kernel_check_true) (by kernel_check_true)

private theorem moved337 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,5),(1,0,2),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved179

private theorem moved338 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,5),(1,0,2),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved180

private def entry181 : SearchPosition :=
  ⟨6, 9, [(3,0,5),(1,0,2)], [0, 2, 4, 5, 6, 7], 415629312⟩

private def earlier181 : Notebook (catalogue 0) cutLedger ranks :=
  ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved337).add solved179).add solved180).add moved338

private theorem solved181 : Receipt (catalogue 0) cutLedger ranks entry181.count entry181.edges :=
  earlier181.check entry181 guidedBook 2912 (by kernel_check_true) (by kernel_check_true)

private def entry182 : SearchPosition :=
  ⟨6, 9, [(3,0,5),(1,0,4)], [0, 2, 4, 5, 6, 7], 382205952⟩

private def earlier182 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved182 : Receipt (catalogue 0) cutLedger ranks entry182.count entry182.edges :=
  earlier182.check entry182 guidedBook 2994 (by kernel_check_true) (by kernel_check_true)

private def entry183 : SearchPosition :=
  ⟨6, 9, [(3,0,5),(1,0,7)], [0, 2, 4, 5, 6, 7], 376307712⟩

private def earlier183 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved183 : Receipt (catalogue 0) cutLedger ranks entry183.count entry183.edges :=
  earlier183.check entry183 guidedBook 3043 (by kernel_check_true) (by kernel_check_true)

private def entry184 : SearchPosition :=
  ⟨6, 9, [(3,0,5),(1,3,2)], [0, 2, 4, 5, 6, 7], 307494912⟩

private def earlier184 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved184 : Receipt (catalogue 0) cutLedger ranks entry184.count entry184.edges :=
  earlier184.check entry184 guidedBook 3058 (by kernel_check_true) (by kernel_check_true)

private def entry185 : SearchPosition :=
  ⟨6, 9, [(3,0,5),(1,7,2)], [0, 2, 4, 5, 6, 7], 307494912⟩

private def earlier185 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved185 : Receipt (catalogue 0) cutLedger ranks entry185.count entry185.edges :=
  earlier185.check entry185 guidedBook 3067 (by kernel_check_true) (by kernel_check_true)

private def entry186 : SearchPosition :=
  ⟨6, 10, [(3,0,5),(1,0,9)], [0, 2, 4, 5, 6, 7], 381222912⟩

private def earlier186 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved186 : Receipt (catalogue 0) cutLedger ranks entry186.count entry186.edges :=
  earlier186.check entry186 guidedBook 2979 (by kernel_check_true) (by kernel_check_true)

private theorem moved339 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,5),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved182

private theorem moved340 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,5),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved183

private theorem moved341 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,5),(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved184

private theorem moved342 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,5),(1,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved185

private def entry187 : SearchPosition :=
  ⟨7, 9, [(3,0,5)], [0, 1, 2, 4, 5, 6, 7], 191496192⟩

private def earlier187 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 4737797 (Notebook.split 4727557 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved181).add moved339)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved182).add solved183).add moved340))
    (Notebook.split 4854533 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved186).add solved184)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved341).add solved185).add moved342))

private theorem solved187 : Receipt (catalogue 0) cutLedger ranks entry187.count entry187.edges :=
  earlier187.check entry187 guidedBook 2911 (by kernel_check_true) (by kernel_check_true)

private def entry188 : SearchPosition :=
  ⟨5, 10, [(3,9,1),(1,0,2),(2,1,4)], [0, 4, 5, 6, 7], 568000512⟩

private def earlier188 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved188 : Receipt (catalogue 0) cutLedger ranks entry188.count entry188.edges :=
  earlier188.check entry188 guidedBook 3327 (by kernel_check_true) (by kernel_check_true)

private def entry189 : SearchPosition :=
  ⟨5, 10, [(3,9,1),(1,0,2),(2,1,5)], [0, 4, 5, 6, 7], 568000512⟩

private def earlier189 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved189 : Receipt (catalogue 0) cutLedger ranks entry189.count entry189.edges :=
  earlier189.check entry189 guidedBook 3331 (by kernel_check_true) (by kernel_check_true)

private theorem moved343 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,1),(1,0,2),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved188

private theorem moved344 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,1),(1,0,2),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved189

private theorem moved345 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,1),(1,0,2),(2,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved189

private theorem moved346 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,1),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved189

private def entry190 : SearchPosition :=
  ⟨6, 10, [(3,9,1),(1,0,2)], [0, 2, 4, 5, 6, 7], 407764992⟩

private def earlier190 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 10830222225 ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved343).add solved188).add solved189)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved346).add moved345).add moved344)

private theorem solved190 : Receipt (catalogue 0) cutLedger ranks entry190.count entry190.edges :=
  earlier190.check entry190 guidedBook 3280 (by kernel_check_true) (by kernel_check_true)

private def entry191 : SearchPosition :=
  ⟨6, 10, [(3,9,1),(1,0,4)], [0, 2, 4, 5, 6, 7], 357629952⟩

private def earlier191 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved191 : Receipt (catalogue 0) cutLedger ranks entry191.count entry191.edges :=
  earlier191.check entry191 guidedBook 3379 (by kernel_check_true) (by kernel_check_true)

private def entry192 : SearchPosition :=
  ⟨6, 10, [(3,9,1),(1,0,5)], [0, 2, 4, 5, 6, 7], 359596032⟩

private def earlier192 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved192 : Receipt (catalogue 0) cutLedger ranks entry192.count entry192.edges :=
  earlier192.check entry192 guidedBook 3402 (by kernel_check_true) (by kernel_check_true)

private def entry193 : SearchPosition :=
  ⟨6, 10, [(3,9,1),(1,3,2)], [0, 2, 4, 5, 6, 7], 305528832⟩

private def earlier193 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved193 : Receipt (catalogue 0) cutLedger ranks entry193.count entry193.edges :=
  earlier193.check entry193 guidedBook 3421 (by kernel_check_true) (by kernel_check_true)

private def entry194 : SearchPosition :=
  ⟨6, 10, [(3,9,1),(1,5,2)], [0, 2, 4, 5, 6, 7], 298647552⟩

private def earlier194 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved194 : Receipt (catalogue 0) cutLedger ranks entry194.count entry194.edges :=
  earlier194.check entry194 guidedBook 3424 (by kernel_check_true) (by kernel_check_true)

private theorem moved347 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,1),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved191

private theorem moved348 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,1),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved192

private theorem moved349 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,1),(1,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved192

private theorem moved350 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,1),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved192

private theorem moved351 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,1),(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved193

private theorem moved352 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,1),(1,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved194

private theorem moved353 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,1),(1,7,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved194

private theorem moved354 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,1),(1,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved194

private def entry195 : SearchPosition :=
  ⟨7, 10, [(3,9,1)], [0, 1, 2, 4, 5, 6, 7], 173801472⟩

private def earlier195 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 4735889 (Notebook.split 4729745 ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved190).add moved347).add solved191)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved192).add moved350).add moved349))
    (Notebook.split 4887441 ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved348).add solved193).add moved351)
    (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved194).add moved354).add moved353).add moved352))

private theorem solved195 : Receipt (catalogue 0) cutLedger ranks entry195.count entry195.edges :=
  earlier195.check entry195 guidedBook 3279 (by kernel_check_true) (by kernel_check_true)

private def entry196 : SearchPosition :=
  ⟨5, 9, [(3,2,1),(1,0,2),(2,1,4)], [0, 4, 5, 6, 7], 567017472⟩

private def earlier196 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved196 : Receipt (catalogue 0) cutLedger ranks entry196.count entry196.edges :=
  earlier196.check entry196 guidedBook 3176 (by kernel_check_true) (by kernel_check_true)

private def entry197 : SearchPosition :=
  ⟨5, 9, [(3,2,1),(1,0,2),(2,1,5)], [0, 4, 5, 6, 7], 565051392⟩

private def earlier197 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved197 : Receipt (catalogue 0) cutLedger ranks entry197.count entry197.edges :=
  earlier197.check entry197 guidedBook 3180 (by kernel_check_true) (by kernel_check_true)

private theorem moved355 : Receipt (catalogue 0) cutLedger ranks 9 [(3,2,1),(1,0,2),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved196

private theorem moved356 : Receipt (catalogue 0) cutLedger ranks 9 [(3,2,1),(1,0,2),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved197

private theorem moved357 : Receipt (catalogue 0) cutLedger ranks 9 [(3,2,1),(1,0,2),(2,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved197

private theorem moved358 : Receipt (catalogue 0) cutLedger ranks 9 [(3,2,1),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved197

private def entry198 : SearchPosition :=
  ⟨6, 9, [(3,2,1),(1,0,4)], [0, 2, 4, 5, 6, 7], 356646912⟩

private def earlier198 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved198 : Receipt (catalogue 0) cutLedger ranks entry198.count entry198.edges :=
  earlier198.check entry198 guidedBook 3211 (by kernel_check_true) (by kernel_check_true)

private def entry199 : SearchPosition :=
  ⟨6, 9, [(3,2,1),(1,0,5)], [0, 2, 4, 5, 6, 7], 358612992⟩

private def earlier199 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved199 : Receipt (catalogue 0) cutLedger ranks entry199.count entry199.edges :=
  earlier199.check entry199 guidedBook 3232 (by kernel_check_true) (by kernel_check_true)

private theorem moved359 : Receipt (catalogue 0) cutLedger ranks 9 [(3,2,1),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved198

private theorem moved360 : Receipt (catalogue 0) cutLedger ranks 9 [(3,2,1),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved199

private theorem moved361 : Receipt (catalogue 0) cutLedger ranks 9 [(3,2,1),(1,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved199

private theorem moved362 : Receipt (catalogue 0) cutLedger ranks 9 [(3,2,1),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved199

private def entry200 : SearchPosition :=
  ⟨7, 9, [(3,2,1)], [0, 1, 2, 4, 5, 6, 7], 173801472⟩

private def earlier200 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 10817639201 (Notebook.split 4731681 ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved359).add solved198).add solved199)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved362).add moved361).add moved360))
    (Notebook.split 10830222113 ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved355).add solved196).add solved197)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved358).add moved357).add moved356))

private theorem solved200 : Receipt (catalogue 0) cutLedger ranks entry200.count entry200.edges :=
  earlier200.check entry200 guidedBook 3136 (by kernel_check_true) (by kernel_check_true)

private def entry201 : SearchPosition :=
  ⟨5, 9, [(3,5,1),(1,0,2),(2,1,4)], [0, 4, 5, 6, 7], 565051392⟩

private def earlier201 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved201 : Receipt (catalogue 0) cutLedger ranks entry201.count entry201.edges :=
  earlier201.check entry201 guidedBook 3497 (by kernel_check_true) (by kernel_check_true)

private def entry202 : SearchPosition :=
  ⟨5, 9, [(3,5,1),(1,0,2),(2,1,7)], [0, 4, 5, 6, 7], 563085312⟩

private def earlier202 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved202 : Receipt (catalogue 0) cutLedger ranks entry202.count entry202.edges :=
  earlier202.check entry202 guidedBook 3505 (by kernel_check_true) (by kernel_check_true)

private theorem moved363 : Receipt (catalogue 0) cutLedger ranks 9 [(3,5,1),(1,0,2),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved201

private theorem moved364 : Receipt (catalogue 0) cutLedger ranks 9 [(3,5,1),(1,0,2),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved202

private def entry203 : SearchPosition :=
  ⟨6, 9, [(3,5,1),(1,0,2)], [0, 2, 4, 5, 6, 7], 403832832⟩

private def earlier203 : Notebook (catalogue 0) cutLedger ranks :=
  ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved363).add solved201).add solved202).add moved364

private theorem solved203 : Receipt (catalogue 0) cutLedger ranks entry203.count entry203.edges :=
  earlier203.check entry203 guidedBook 3458 (by kernel_check_true) (by kernel_check_true)

private def entry204 : SearchPosition :=
  ⟨6, 9, [(3,5,1),(1,0,4)], [0, 2, 4, 5, 6, 7], 352714752⟩

private def earlier204 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved204 : Receipt (catalogue 0) cutLedger ranks entry204.count entry204.edges :=
  earlier204.check entry204 guidedBook 3535 (by kernel_check_true) (by kernel_check_true)

private def entry205 : SearchPosition :=
  ⟨6, 9, [(3,5,1),(1,0,7)], [0, 2, 4, 5, 6, 7], 350748672⟩

private def earlier205 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved205 : Receipt (catalogue 0) cutLedger ranks entry205.count entry205.edges :=
  earlier205.check entry205 guidedBook 3569 (by kernel_check_true) (by kernel_check_true)

private theorem moved365 : Receipt (catalogue 0) cutLedger ranks 9 [(3,5,1),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved204

private theorem moved366 : Receipt (catalogue 0) cutLedger ranks 9 [(3,5,1),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved205

private def entry206 : SearchPosition :=
  ⟨7, 9, [(3,5,1)], [0, 1, 2, 4, 5, 6, 7], 165937152⟩

private def earlier206 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 4727633 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved203).add moved365)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved204).add solved205).add moved366)

private theorem solved206 : Receipt (catalogue 0) cutLedger ranks entry206.count entry206.edges :=
  earlier206.check entry206 guidedBook 3457 (by kernel_check_true) (by kernel_check_true)

private def entry207 : SearchPosition :=
  ⟨7, 9, [(3,3,2)], [0, 1, 2, 4, 5, 6, 7], 81395712⟩

private def earlier207 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved207 : Receipt (catalogue 0) cutLedger ranks entry207.count entry207.edges :=
  earlier207.check entry207 guidedBook 3605 (by kernel_check_true) (by kernel_check_true)

private def entry208 : SearchPosition :=
  ⟨7, 10, [(3,9,5)], [0, 1, 2, 4, 5, 6, 7], 80412672⟩

private def earlier208 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved208 : Receipt (catalogue 0) cutLedger ranks entry208.count entry208.edges :=
  earlier208.check entry208 guidedBook 3627 (by kernel_check_true) (by kernel_check_true)

private def entry209 : SearchPosition :=
  ⟨7, 10, [(3,9,2)], [0, 1, 2, 4, 5, 6, 7], 80412672⟩

private def earlier209 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved209 : Receipt (catalogue 0) cutLedger ranks entry209.count entry209.edges :=
  earlier209.check entry209 guidedBook 3615 (by kernel_check_true) (by kernel_check_true)

private def entry210 : SearchPosition :=
  ⟨7, 9, [(3,5,2)], [0, 1, 2, 4, 5, 6, 7], 77463552⟩

private def earlier210 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved210 : Receipt (catalogue 0) cutLedger ranks entry210.count entry210.edges :=
  earlier210.check entry210 guidedBook 3662 (by kernel_check_true) (by kernel_check_true)

private def entry211 : SearchPosition :=
  ⟨7, 9, [(3,3,5)], [0, 1, 2, 4, 5, 6, 7], 77463552⟩

private def earlier211 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved211 : Receipt (catalogue 0) cutLedger ranks entry211.count entry211.edges :=
  earlier211.check entry211 guidedBook 3652 (by kernel_check_true) (by kernel_check_true)

private def entry212 : SearchPosition :=
  ⟨7, 10, [(3,5,9)], [0, 1, 2, 4, 5, 6, 7], 76480512⟩

private def earlier212 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved212 : Receipt (catalogue 0) cutLedger ranks entry212.count entry212.edges :=
  earlier212.check entry212 guidedBook 3684 (by kernel_check_true) (by kernel_check_true)

private def entry213 : SearchPosition :=
  ⟨7, 10, [(3,3,9)], [0, 1, 2, 4, 5, 6, 7], 76480512⟩

private def earlier213 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved213 : Receipt (catalogue 0) cutLedger ranks entry213.count entry213.edges :=
  earlier213.check entry213 guidedBook 3673 (by kernel_check_true) (by kernel_check_true)

private def entry214 : SearchPosition :=
  ⟨7, 9, [(3,5,7)], [0, 1, 2, 4, 5, 6, 7], 71565312⟩

private def earlier214 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.empty (catalogue 0) cutLedger ranks

private theorem solved214 : Receipt (catalogue 0) cutLedger ranks entry214.count entry214.edges :=
  earlier214.check entry214 guidedBook 3696 (by kernel_check_true) (by kernel_check_true)

private theorem moved367 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[12]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved167

private theorem moved368 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved167

private theorem moved369 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved187

private theorem moved370 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved187

private theorem moved371 : Receipt (catalogue 0) cutLedger ranks 9 [(3,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved187

private theorem moved372 : Receipt (catalogue 0) cutLedger ranks 9 [(3,4,1)] :=
  Receipt.movePerm (orbitPlan.actions[12]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved200

private theorem moved373 : Receipt (catalogue 0) cutLedger ranks 9 [(3,3,1)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved200

private theorem moved374 : Receipt (catalogue 0) cutLedger ranks 9 [(3,8,1)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved206

private theorem moved375 : Receipt (catalogue 0) cutLedger ranks 9 [(3,7,1)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved206

private theorem moved376 : Receipt (catalogue 0) cutLedger ranks 9 [(3,6,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved206

private theorem moved377 : Receipt (catalogue 0) cutLedger ranks 9 [(3,4,3)] :=
  Receipt.movePerm (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved207

private theorem moved378 : Receipt (catalogue 0) cutLedger ranks 9 [(3,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved207

private theorem moved379 : Receipt (catalogue 0) cutLedger ranks 9 [(3,3,4)] :=
  Receipt.movePerm (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved207

private theorem moved380 : Receipt (catalogue 0) cutLedger ranks 9 [(3,2,4)] :=
  Receipt.movePerm (orbitPlan.actions[12]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved207

private theorem moved381 : Receipt (catalogue 0) cutLedger ranks 9 [(3,2,3)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved207

private theorem moved382 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved208

private theorem moved383 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved208

private theorem moved384 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved208

private theorem moved385 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,4)] :=
  Receipt.movePerm (orbitPlan.actions[12]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved209

private theorem moved386 : Receipt (catalogue 0) cutLedger ranks 10 [(3,9,3)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved209

private theorem moved387 : Receipt (catalogue 0) cutLedger ranks 9 [(3,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[13]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved210

private theorem moved388 : Receipt (catalogue 0) cutLedger ranks 9 [(3,8,3)] :=
  Receipt.movePerm (orbitPlan.actions[11]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved210

private theorem moved389 : Receipt (catalogue 0) cutLedger ranks 9 [(3,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved210

private theorem moved390 : Receipt (catalogue 0) cutLedger ranks 9 [(3,7,4)] :=
  Receipt.movePerm (orbitPlan.actions[15]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved210

private theorem moved391 : Receipt (catalogue 0) cutLedger ranks 9 [(3,7,3)] :=
  Receipt.movePerm (orbitPlan.actions[9]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved210

private theorem moved392 : Receipt (catalogue 0) cutLedger ranks 9 [(3,7,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved210

private theorem moved393 : Receipt (catalogue 0) cutLedger ranks 9 [(3,6,4)] :=
  Receipt.movePerm (orbitPlan.actions[14]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved210

private theorem moved394 : Receipt (catalogue 0) cutLedger ranks 9 [(3,6,3)] :=
  Receipt.movePerm (orbitPlan.actions[10]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved210

private theorem moved395 : Receipt (catalogue 0) cutLedger ranks 9 [(3,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved210

private theorem moved396 : Receipt (catalogue 0) cutLedger ranks 9 [(3,5,4)] :=
  Receipt.movePerm (orbitPlan.actions[12]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved210

private theorem moved397 : Receipt (catalogue 0) cutLedger ranks 9 [(3,5,3)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved210

private theorem moved398 : Receipt (catalogue 0) cutLedger ranks 9 [(3,4,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved211

private theorem moved399 : Receipt (catalogue 0) cutLedger ranks 9 [(3,4,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved211

private theorem moved400 : Receipt (catalogue 0) cutLedger ranks 9 [(3,4,6)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved211

private theorem moved401 : Receipt (catalogue 0) cutLedger ranks 9 [(3,4,5)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved211

private theorem moved402 : Receipt (catalogue 0) cutLedger ranks 9 [(3,3,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved211

private theorem moved403 : Receipt (catalogue 0) cutLedger ranks 9 [(3,3,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved211

private theorem moved404 : Receipt (catalogue 0) cutLedger ranks 9 [(3,3,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved211

private theorem moved405 : Receipt (catalogue 0) cutLedger ranks 9 [(3,2,8)] :=
  Receipt.movePerm (orbitPlan.actions[11]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved211

private theorem moved406 : Receipt (catalogue 0) cutLedger ranks 9 [(3,2,7)] :=
  Receipt.movePerm (orbitPlan.actions[9]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved211

private theorem moved407 : Receipt (catalogue 0) cutLedger ranks 9 [(3,2,6)] :=
  Receipt.movePerm (orbitPlan.actions[10]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved211

private theorem moved408 : Receipt (catalogue 0) cutLedger ranks 9 [(3,2,5)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved211

private theorem moved409 : Receipt (catalogue 0) cutLedger ranks 10 [(3,8,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved212

private theorem moved410 : Receipt (catalogue 0) cutLedger ranks 10 [(3,7,9)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved212

private theorem moved411 : Receipt (catalogue 0) cutLedger ranks 10 [(3,6,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved212

private theorem moved412 : Receipt (catalogue 0) cutLedger ranks 10 [(3,4,9)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved213

private theorem moved413 : Receipt (catalogue 0) cutLedger ranks 10 [(3,2,9)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved213

private theorem moved414 : Receipt (catalogue 0) cutLedger ranks 9 [(3,8,7)] :=
  Receipt.movePerm (orbitPlan.actions[11]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private theorem moved415 : Receipt (catalogue 0) cutLedger ranks 9 [(3,8,6)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private theorem moved416 : Receipt (catalogue 0) cutLedger ranks 9 [(3,8,5)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private theorem moved417 : Receipt (catalogue 0) cutLedger ranks 9 [(3,7,8)] :=
  Receipt.movePerm (orbitPlan.actions[9]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private theorem moved418 : Receipt (catalogue 0) cutLedger ranks 9 [(3,7,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private theorem moved419 : Receipt (catalogue 0) cutLedger ranks 9 [(3,7,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private theorem moved420 : Receipt (catalogue 0) cutLedger ranks 9 [(3,6,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private theorem moved421 : Receipt (catalogue 0) cutLedger ranks 9 [(3,6,7)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private theorem moved422 : Receipt (catalogue 0) cutLedger ranks 9 [(3,6,5)] :=
  Receipt.movePerm (orbitPlan.actions[10]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private theorem moved423 : Receipt (catalogue 0) cutLedger ranks 9 [(3,5,8)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private theorem moved424 : Receipt (catalogue 0) cutLedger ranks 9 [(3,5,6)] :=
  Receipt.movePerm (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private def entry215 : SearchPosition :=
  ⟨8, 9, [], [0, 1, 2, 3, 4, 5, 6, 7], 0⟩

private def earlier215 : Notebook (catalogue 0) cutLedger ranks :=
  Notebook.split 2900 (Notebook.split 2866 (Notebook.split 2849 (Notebook.split 2821 (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved159).add solved167).add moved368).add moved367)
    (Notebook.split 2823 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved187).add moved371)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved370).add moved369).add solved178)))
    (Notebook.split 2854 (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved200).add moved381).add moved380).add moved408)
    (Notebook.split 2856 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved407).add moved406)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved405).add moved413).add moved373))))
    (Notebook.split 2883 (Notebook.split 2871 (((((Notebook.empty (catalogue 0) cutLedger ranks).add solved207).add moved379).add solved211).add moved404)
    (Notebook.split 2873 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved403).add moved402)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved213).add moved372).add moved378)))
    (Notebook.split 2888 (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved377).add moved401).add moved400).add moved399)
    (Notebook.split 2897 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved398).add moved412)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved206).add solved210).add moved397)))))
    (Notebook.split 2934 (Notebook.split 2917 (Notebook.split 2905 (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved396).add moved424).add solved214).add moved423)
    (Notebook.split 2914 (((Notebook.empty (catalogue 0) cutLedger ranks).add solved212).add moved376)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved395).add moved394).add moved393)))
    (Notebook.split 2929 (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved422).add moved421).add moved420).add moved411)
    (Notebook.split 2931 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved375).add moved392)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved391).add moved390).add moved419))))
    (Notebook.split 2951 (Notebook.split 2946 (((((Notebook.empty (catalogue 0) cutLedger ranks).add moved418).add moved417).add moved410).add moved374)
    (Notebook.split 2948 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved389).add moved388)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved387).add moved416).add moved415)))
    (Notebook.split 2964 (Notebook.split 2961 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved414).add moved409)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add solved195).add solved209).add moved386))
    (Notebook.split 2966 (((Notebook.empty (catalogue 0) cutLedger ranks).add moved385).add solved208)
    ((((Notebook.empty (catalogue 0) cutLedger ranks).add moved384).add moved383).add moved382)))))

private theorem solved215 : Receipt (catalogue 0) cutLedger ranks entry215.count entry215.edges :=
  earlier215.check entry215 guidedBook 0 (by kernel_check_true) (by kernel_check_true)

theorem completeSearch : Receipt (catalogue 0) cutLedger ranks (catalogue 0).count [] :=
  solved215

#print axioms completeSearch
end Levine.BookPair.ResidualTransfers.Row0000
