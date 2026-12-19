import Levine.ResidualTransfers.OrbitData0004
import Levine.ResidualTransfers.GuideData0004
import Levine.BookPairGuidedSound

namespace Levine.BookPair.ResidualTransfers.Row0004
open PriceSearch PriceSearch.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def entry0 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,3)], [0], 1506312192⟩

private def earlier0 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved0 : Receipt (catalogue 4) cutLedger ranks entry0.count entry0.edges :=
  earlier0.check entry0 guidedBook 8 (by kernel_check_true) (by kernel_check_true)

private def entry1 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,7)], [0], 1518108672⟩

private def earlier1 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved1 : Receipt (catalogue 4) cutLedger ranks entry1.count entry1.edges :=
  earlier1.check entry1 guidedBook 11 (by kernel_check_true) (by kernel_check_true)

private def entry2 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,5)], [0], 1518108672⟩

private def earlier2 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved2 : Receipt (catalogue 4) cutLedger ranks entry2.count entry2.edges :=
  earlier2.check entry2 guidedBook 12 (by kernel_check_true) (by kernel_check_true)

private theorem moved0 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved0

private theorem moved1 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private theorem moved2 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private theorem moved3 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private theorem moved4 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved2

private def entry3 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2)], [0, 2], 1375567872⟩

private def earlier3 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 190601086790543255575297 (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved0).add moved0).add solved2).add moved4)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved1).add moved3).add moved2).add moved1)

private theorem solved3 : Receipt (catalogue 4) cutLedger ranks entry3.count entry3.edges :=
  earlier3.check entry3 guidedBook 6 (by kernel_check_true) (by kernel_check_true)

private def entry4 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,3)], [0, 2], 1321304064⟩

private def earlier4 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved4 : Receipt (catalogue 4) cutLedger ranks entry4.count entry4.edges :=
  earlier4.check entry4 guidedBook 23 (by kernel_check_true) (by kernel_check_true)

private def entry5 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,7)], [0, 2], 1329659904⟩

private def earlier5 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved5 : Receipt (catalogue 4) cutLedger ranks entry5.count entry5.edges :=
  earlier5.check entry5 guidedBook 56 (by kernel_check_true) (by kernel_check_true)

private def entry6 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,5)], [0, 2], 1328676864⟩

private def earlier6 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved6 : Receipt (catalogue 4) cutLedger ranks entry6.count entry6.edges :=
  earlier6.check entry6 guidedBook 68 (by kernel_check_true) (by kernel_check_true)

private def entry7 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,3,2)], [0, 2], 1274609664⟩

private def earlier7 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved7 : Receipt (catalogue 4) cutLedger ranks entry7.count entry7.edges :=
  earlier7.check entry7 guidedBook 82 (by kernel_check_true) (by kernel_check_true)

private def entry8 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,7,2)], [0, 2], 1266450432⟩

private def earlier8 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved8 : Receipt (catalogue 4) cutLedger ranks entry8.count entry8.edges :=
  earlier8.check entry8 guidedBook 84 (by kernel_check_true) (by kernel_check_true)

private def entry9 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,5,2)], [0, 2], 1267433472⟩

private def earlier9 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved9 : Receipt (catalogue 4) cutLedger ranks entry9.count entry9.edges :=
  earlier9.check entry9 guidedBook 86 (by kernel_check_true) (by kernel_check_true)

private theorem moved5 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved4

private theorem moved6 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved5

private theorem moved7 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved5

private theorem moved8 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved5

private theorem moved9 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved6

private theorem moved10 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved7

private theorem moved11 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,10,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved8

private theorem moved12 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved8

private theorem moved13 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved8

private theorem moved14 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved9

private def entry10 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3)], [0, 1, 2], 1191051264⟩

private def earlier10 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 83402227647158196993 (Notebook.split 83258112459082341121 (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved3).add solved4).add moved5).add solved6)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved9).add solved5).add moved8).add moved7))
    (Notebook.split 86572761784827026177 (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved6).add solved7).add moved10).add solved9)
    (Notebook.split 87725683289433873153 (((Notebook.empty (catalogue 4) cutLedger ranks).add moved14).add solved8)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved13).add moved12).add moved11)))

private theorem solved10 : Receipt (catalogue 4) cutLedger ranks entry10.count entry10.edges :=
  earlier10.check entry10 guidedBook 5 (by kernel_check_true) (by kernel_check_true)

private def entry11 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(4,1,3),(5,0,2),(1,0,2),(7,0,3),(2,1,2),(6,1,4)], [0], 1510244352⟩

private def earlier11 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved11 : Receipt (catalogue 4) cutLedger ranks entry11.count entry11.edges :=
  earlier11.check entry11 guidedBook 565 (by kernel_check_true) (by kernel_check_true)

private theorem moved15 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,2),(1,0,2),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved11

private def entry12 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(4,1,3),(5,0,3),(1,0,2),(2,1,2),(7,0,3),(6,1,4)], [0], 1506312192⟩

private def earlier12 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved12 : Receipt (catalogue 4) cutLedger ranks entry12.count entry12.edges :=
  earlier12.check entry12 guidedBook 623 (by kernel_check_true) (by kernel_check_true)

private theorem moved16 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,4),(1,0,2),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved12

private def entry13 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(4,1,3),(5,0,1),(1,0,2),(7,0,3),(2,1,2),(6,1,4)], [0], 1501396992⟩

private def earlier13 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved13 : Receipt (catalogue 4) cutLedger ranks entry13.count entry13.edges :=
  earlier13.check entry13 guidedBook 701 (by kernel_check_true) (by kernel_check_true)

private theorem moved17 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,1),(1,0,2),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved13

private def entry14 : SearchPosition :=
  ⟨1, 12, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,11),(1,0,2),(2,1,2)], [0], 1523023872⟩

private def earlier14 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved14 : Receipt (catalogue 4) cutLedger ranks entry14.count entry14.edges :=
  earlier14.check entry14 guidedBook 125 (by kernel_check_true) (by kernel_check_true)

private def entry15 : SearchPosition :=
  ⟨2, 12, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,11),(1,0,11)], [0, 2], 1259618304⟩

private def earlier15 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved15 : Receipt (catalogue 4) cutLedger ranks entry15.count entry15.edges :=
  earlier15.check entry15 guidedBook 137 (by kernel_check_true) (by kernel_check_true)

private def entry16 : SearchPosition :=
  ⟨2, 13, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,11),(1,0,12)], [0, 2], 1262690304⟩

private def earlier16 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved16 : Receipt (catalogue 4) cutLedger ranks entry16.count entry16.edges :=
  earlier16.check entry16 guidedBook 139 (by kernel_check_true) (by kernel_check_true)

private def entry17 : SearchPosition :=
  ⟨2, 12, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,11),(1,0,7)], [0, 2], 1259126784⟩

private def earlier17 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved17 : Receipt (catalogue 4) cutLedger ranks entry17.count entry17.edges :=
  earlier17.check entry17 guidedBook 141 (by kernel_check_true) (by kernel_check_true)

private def entry18 : SearchPosition :=
  ⟨2, 12, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,11),(1,0,5)], [0, 2], 1257897984⟩

private def earlier18 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved18 : Receipt (catalogue 4) cutLedger ranks entry18.count entry18.edges :=
  earlier18.check entry18 guidedBook 143 (by kernel_check_true) (by kernel_check_true)

private theorem moved18 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,11),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved17

private theorem moved19 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,11),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved17

private theorem moved20 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,11),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved17

private theorem moved21 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,11),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved18

private def entry19 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,7),(1,0,2)], [0, 2], 1309704192⟩

private def earlier19 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved19 : Receipt (catalogue 4) cutLedger ranks entry19.count entry19.edges :=
  earlier19.check entry19 guidedBook 146 (by kernel_check_true) (by kernel_check_true)

private def entry20 : SearchPosition :=
  ⟨2, 12, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,7),(1,0,11)], [0, 2], 1260109824⟩

private def earlier20 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved20 : Receipt (catalogue 4) cutLedger ranks entry20.count entry20.edges :=
  earlier20.check entry20 guidedBook 158 (by kernel_check_true) (by kernel_check_true)

private def entry21 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,7),(1,0,10)], [0, 2], 1256423424⟩

private def earlier21 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved21 : Receipt (catalogue 4) cutLedger ranks entry21.count entry21.edges :=
  earlier21.check entry21 guidedBook 166 (by kernel_check_true) (by kernel_check_true)

private def entry22 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,7),(1,0,8)], [0, 2], 1256423424⟩

private def earlier22 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved22 : Receipt (catalogue 4) cutLedger ranks entry22.count entry22.edges :=
  earlier22.check entry22 guidedBook 162 (by kernel_check_true) (by kernel_check_true)

private def entry23 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,7),(1,0,5)], [0, 2], 1257897984⟩

private def earlier23 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved23 : Receipt (catalogue 4) cutLedger ranks entry23.count entry23.edges :=
  earlier23.check entry23 guidedBook 168 (by kernel_check_true) (by kernel_check_true)

private def entry24 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,7)], [0, 1, 2], 1114079232⟩

private def earlier24 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 83330240421864446721 (((Notebook.empty (catalogue 4) cutLedger ranks).add solved19).add solved23)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved22).add solved21).add solved20)

private theorem solved24 : Receipt (catalogue 4) cutLedger ranks entry24.count entry24.edges :=
  earlier24.check entry24 guidedBook 145 (by kernel_check_true) (by kernel_check_true)

private def entry25 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,5),(1,0,2),(2,1,2)], [0], 1519091712⟩

private def earlier25 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved25 : Receipt (catalogue 4) cutLedger ranks entry25.count entry25.edges :=
  earlier25.check entry25 guidedBook 174 (by kernel_check_true) (by kernel_check_true)

private def entry26 : SearchPosition :=
  ⟨2, 12, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,5),(1,0,11)], [0, 2], 1256423424⟩

private def earlier26 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved26 : Receipt (catalogue 4) cutLedger ranks entry26.count entry26.edges :=
  earlier26.check entry26 guidedBook 181 (by kernel_check_true) (by kernel_check_true)

private def entry27 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,5)], [0, 1, 2], 1110638592⟩

private def earlier27 : Notebook (catalogue 4) cutLedger ranks :=
  ((Notebook.empty (catalogue 4) cutLedger ranks).add solved26).add solved25

private theorem solved27 : Receipt (catalogue 4) cutLedger ranks entry27.count entry27.edges :=
  earlier27.check entry27 guidedBook 172 (by kernel_check_true) (by kernel_check_true)

private def entry28 : SearchPosition :=
  ⟨3, 12, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,11,3)], [0, 1, 2], 1083408384⟩

private def earlier28 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved28 : Receipt (catalogue 4) cutLedger ranks entry28.count entry28.edges :=
  earlier28.check entry28 guidedBook 191 (by kernel_check_true) (by kernel_check_true)

private def entry29 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,2,3),(1,0,2)], [0, 2], 1275789312⟩

private def earlier29 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved29 : Receipt (catalogue 4) cutLedger ranks entry29.count entry29.edges :=
  earlier29.check entry29 guidedBook 195 (by kernel_check_true) (by kernel_check_true)

private def entry30 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,7,3)], [0, 1, 2], 1080459264⟩

private def earlier30 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved30 : Receipt (catalogue 4) cutLedger ranks entry30.count entry30.edges :=
  earlier30.check entry30 guidedBook 197 (by kernel_check_true) (by kernel_check_true)

private def entry31 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,4,3)], [0, 1, 2], 1075740672⟩

private def earlier31 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved31 : Receipt (catalogue 4) cutLedger ranks entry31.count entry31.edges :=
  earlier31.check entry31 guidedBook 200 (by kernel_check_true) (by kernel_check_true)

private def entry32 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,5,3)], [0, 1, 2], 1075544064⟩

private def earlier32 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved32 : Receipt (catalogue 4) cutLedger ranks entry32.count entry32.edges :=
  earlier32.check entry32 guidedBook 203 (by kernel_check_true) (by kernel_check_true)

private def entry33 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,1,3),(1,0,2)], [0, 2], 1270382592⟩

private def earlier33 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved33 : Receipt (catalogue 4) cutLedger ranks entry33.count entry33.edges :=
  earlier33.check entry33 guidedBook 207 (by kernel_check_true) (by kernel_check_true)

private theorem moved22 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved24

private theorem moved23 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved24

private theorem moved24 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved24

private theorem moved25 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved27

private theorem moved26 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,10,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved30

private theorem moved27 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,9,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved30

private theorem moved28 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,8,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved30

private theorem moved29 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,6,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved32

private def entry34 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,4)], [0, 1, 2, 7], 961708032⟩

private def earlier34 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 70716367038356225 (Notebook.split 68746042201381633 (Notebook.split 67690511038716673 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved10).add solved27).add moved25)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved24).add moved24).add moved23).add moved22))
    (Notebook.split 69590467131513601 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved31).add solved32).add moved29)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved30).add moved28).add moved27).add moved26)))
    (Notebook.split 83366339587627588353 (Notebook.split 83222224399551732481 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved28).add solved33).add solved29)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved18).add moved21).add solved17).add moved20))
    (Notebook.split 190232151873884692454145 (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved19).add moved18).add solved15).add solved16)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved17).add moved15).add moved16).add solved14)))

private theorem solved34 : Receipt (catalogue 4) cutLedger ranks entry34.count entry34.edges :=
  earlier34.check entry34 guidedBook 4 (by kernel_check_true) (by kernel_check_true)

private def entry35 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(4,1,2),(5,0,4),(1,0,2),(2,1,2),(7,0,3),(6,1,4)], [0], 1510244352⟩

private def earlier35 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved35 : Receipt (catalogue 4) cutLedger ranks entry35.count entry35.edges :=
  earlier35.check entry35 guidedBook 1319 (by kernel_check_true) (by kernel_check_true)

private theorem moved30 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,2),(7,0,3),(1,0,2),(2,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved35

private def entry36 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,3),(7,0,3),(1,0,2),(2,1,2)], [0], 1506312192⟩

private def earlier36 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved36 : Receipt (catalogue 4) cutLedger ranks entry36.count entry36.edges :=
  earlier36.check entry36 guidedBook 313 (by kernel_check_true) (by kernel_check_true)

private def entry37 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,0),(5,0,4),(1,0,2),(7,0,3),(6,1,4)], [0, 2], 1285619712⟩

private def earlier37 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved37 : Receipt (catalogue 4) cutLedger ranks entry37.count entry37.edges :=
  earlier37.check entry37 guidedBook 1645 (by kernel_check_true) (by kernel_check_true)

private theorem moved31 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,0),(7,0,3),(1,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved37

private def entry38 : SearchPosition :=
  ⟨1, 12, [(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,2),(7,0,3),(2,1,2)], [0], 1523023872⟩

private def earlier38 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved38 : Receipt (catalogue 4) cutLedger ranks entry38.count entry38.edges :=
  earlier38.check entry38 guidedBook 363 (by kernel_check_true) (by kernel_check_true)

private def entry39 : SearchPosition :=
  ⟨2, 12, [(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,11),(7,0,3)], [0, 2], 1259618304⟩

private def earlier39 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved39 : Receipt (catalogue 4) cutLedger ranks entry39.count entry39.edges :=
  earlier39.check entry39 guidedBook 382 (by kernel_check_true) (by kernel_check_true)

private def entry40 : SearchPosition :=
  ⟨2, 13, [(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,12),(7,0,3)], [0, 2], 1262690304⟩

private def earlier40 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved40 : Receipt (catalogue 4) cutLedger ranks entry40.count entry40.edges :=
  earlier40.check entry40 guidedBook 385 (by kernel_check_true) (by kernel_check_true)

private def entry41 : SearchPosition :=
  ⟨2, 12, [(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,7),(7,0,3)], [0, 2], 1259126784⟩

private def earlier41 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved41 : Receipt (catalogue 4) cutLedger ranks entry41.count entry41.edges :=
  earlier41.check entry41 guidedBook 388 (by kernel_check_true) (by kernel_check_true)

private def entry42 : SearchPosition :=
  ⟨3, 12, [(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,7)], [0, 2, 7], 1031012352⟩

private def earlier42 : Notebook (catalogue 4) cutLedger ranks :=
  (Notebook.empty (catalogue 4) cutLedger ranks).add solved41

private theorem solved42 : Receipt (catalogue 4) cutLedger ranks entry42.count entry42.edges :=
  earlier42.check entry42 guidedBook 387 (by kernel_check_true) (by kernel_check_true)

private def entry43 : SearchPosition :=
  ⟨2, 12, [(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,5),(7,0,3)], [0, 2], 1257897984⟩

private def earlier43 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved43 : Receipt (catalogue 4) cutLedger ranks entry43.count entry43.edges :=
  earlier43.check entry43 guidedBook 391 (by kernel_check_true) (by kernel_check_true)

private def entry44 : SearchPosition :=
  ⟨3, 12, [(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,5)], [0, 2, 7], 1030275072⟩

private def earlier44 : Notebook (catalogue 4) cutLedger ranks :=
  (Notebook.empty (catalogue 4) cutLedger ranks).add solved43

private theorem solved44 : Receipt (catalogue 4) cutLedger ranks entry44.count entry44.edges :=
  earlier44.check entry44 guidedBook 390 (by kernel_check_true) (by kernel_check_true)

private theorem moved32 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved42

private theorem moved33 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved42

private theorem moved34 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved42

private theorem moved35 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved44

private def entry45 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,7),(1,0,2),(7,0,3),(2,1,2)], [0], 1521549312⟩

private def earlier45 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved45 : Receipt (catalogue 4) cutLedger ranks entry45.count entry45.edges :=
  earlier45.check entry45 guidedBook 398 (by kernel_check_true) (by kernel_check_true)

private def entry46 : SearchPosition :=
  ⟨2, 12, [(3,0,1),(4,1,3),(5,0,4),(6,1,7),(1,0,11),(7,0,3)], [0, 2], 1260109824⟩

private def earlier46 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved46 : Receipt (catalogue 4) cutLedger ranks entry46.count entry46.edges :=
  earlier46.check entry46 guidedBook 415 (by kernel_check_true) (by kernel_check_true)

private def entry47 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,7),(1,0,10),(7,0,3)], [0, 2], 1256423424⟩

private def earlier47 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved47 : Receipt (catalogue 4) cutLedger ranks entry47.count entry47.edges :=
  earlier47.check entry47 guidedBook 427 (by kernel_check_true) (by kernel_check_true)

private def entry48 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,7),(1,0,8),(7,0,3)], [0, 2], 1256423424⟩

private def earlier48 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved48 : Receipt (catalogue 4) cutLedger ranks entry48.count entry48.edges :=
  earlier48.check entry48 guidedBook 421 (by kernel_check_true) (by kernel_check_true)

private def entry49 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,7),(1,0,6),(7,0,3)], [0, 2], 1257897984⟩

private def earlier49 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved49 : Receipt (catalogue 4) cutLedger ranks entry49.count entry49.edges :=
  earlier49.check entry49 guidedBook 433 (by kernel_check_true) (by kernel_check_true)

private def entry50 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,7)], [0, 1, 2, 7], 879624192⟩

private def earlier50 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 138463359862461995777 (((Notebook.empty (catalogue 4) cutLedger ranks).add solved49).add solved48)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved47).add solved46).add solved45)

private theorem solved50 : Receipt (catalogue 4) cutLedger ranks entry50.count entry50.edges :=
  earlier50.check entry50 guidedBook 395 (by kernel_check_true) (by kernel_check_true)

private def entry51 : SearchPosition :=
  ⟨1, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,5),(1,0,2),(7,0,3),(2,1,2)], [0], 1519091712⟩

private def earlier51 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved51 : Receipt (catalogue 4) cutLedger ranks entry51.count entry51.edges :=
  earlier51.check entry51 guidedBook 440 (by kernel_check_true) (by kernel_check_true)

private def entry52 : SearchPosition :=
  ⟨2, 12, [(3,0,1),(4,1,3),(5,0,4),(6,1,5),(1,0,11),(7,0,3)], [0, 2], 1256423424⟩

private def earlier52 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved52 : Receipt (catalogue 4) cutLedger ranks entry52.count entry52.edges :=
  earlier52.check entry52 guidedBook 451 (by kernel_check_true) (by kernel_check_true)

private def entry53 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,5),(1,0,8)], [0, 2, 7], 1025851392⟩

private def earlier53 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved53 : Receipt (catalogue 4) cutLedger ranks entry53.count entry53.edges :=
  earlier53.check entry53 guidedBook 455 (by kernel_check_true) (by kernel_check_true)

private def entry54 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,5),(1,0,7)], [0, 2, 7], 1026342912⟩

private def earlier54 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved54 : Receipt (catalogue 4) cutLedger ranks entry54.count entry54.edges :=
  earlier54.check entry54 guidedBook 453 (by kernel_check_true) (by kernel_check_true)

private theorem moved36 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,5),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved53

private theorem moved37 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,5),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved54

private def entry55 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,3),(5,0,4),(6,1,5)], [0, 1, 2, 7], 876183552⟩

private def earlier55 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 40721698422561537 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved54).add solved53).add moved37)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved36).add solved52).add solved51)

private theorem solved55 : Receipt (catalogue 4) cutLedger ranks entry55.count entry55.edges :=
  earlier55.check entry55 guidedBook 437 (by kernel_check_true) (by kernel_check_true)

private def entry56 : SearchPosition :=
  ⟨3, 12, [(3,0,1),(4,1,3),(5,0,4),(6,11,4),(7,0,3)], [0, 1, 2], 1083408384⟩

private def earlier56 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved56 : Receipt (catalogue 4) cutLedger ranks entry56.count entry56.edges :=
  earlier56.check entry56 guidedBook 464 (by kernel_check_true) (by kernel_check_true)

private def entry57 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,2,4),(1,0,2),(7,0,3)], [0, 2], 1270874112⟩

private def earlier57 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved57 : Receipt (catalogue 4) cutLedger ranks entry57.count entry57.edges :=
  earlier57.check entry57 guidedBook 479 (by kernel_check_true) (by kernel_check_true)

private def entry58 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,7,4),(7,0,3),(1,0,2)], [0, 2], 1268908032⟩

private def earlier58 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved58 : Receipt (catalogue 4) cutLedger ranks entry58.count entry58.edges :=
  earlier58.check entry58 guidedBook 493 (by kernel_check_true) (by kernel_check_true)

private def entry59 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,3),(5,0,4),(6,7,4)], [0, 1, 2, 7], 846692352⟩

private def earlier59 : Notebook (catalogue 4) cutLedger ranks :=
  (Notebook.empty (catalogue 4) cutLedger ranks).add solved58

private theorem solved59 : Receipt (catalogue 4) cutLedger ranks entry59.count entry59.edges :=
  earlier59.check entry59 guidedBook 491 (by kernel_check_true) (by kernel_check_true)

private def entry60 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,3,4),(7,0,3),(1,0,2)], [0, 2], 1261043712⟩

private def earlier60 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved60 : Receipt (catalogue 4) cutLedger ranks entry60.count entry60.edges :=
  earlier60.check entry60 guidedBook 506 (by kernel_check_true) (by kernel_check_true)

private def entry61 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,3),(5,0,4),(6,5,4),(7,0,3),(1,0,2)], [0, 2], 1263501312⟩

private def earlier61 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved61 : Receipt (catalogue 4) cutLedger ranks entry61.count entry61.edges :=
  earlier61.check entry61 guidedBook 519 (by kernel_check_true) (by kernel_check_true)

private def entry62 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,3),(5,0,4),(6,5,4)], [0, 1, 2, 7], 841285632⟩

private def earlier62 : Notebook (catalogue 4) cutLedger ranks :=
  (Notebook.empty (catalogue 4) cutLedger ranks).add solved61

private theorem solved62 : Receipt (catalogue 4) cutLedger ranks entry62.count entry62.edges :=
  earlier62.check entry62 guidedBook 517 (by kernel_check_true) (by kernel_check_true)

private def entry63 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,0,3),(1,0,2),(5,0,4),(7,0,3),(6,1,4)], [0, 2], 1270382592⟩

private def earlier63 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved63 : Receipt (catalogue 4) cutLedger ranks entry63.count entry63.edges :=
  earlier63.check entry63 guidedBook 2525 (by kernel_check_true) (by kernel_check_true)

private theorem moved38 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,0,4),(1,0,2),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved63

private theorem moved39 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved50

private theorem moved40 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved50

private theorem moved41 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved50

private theorem moved42 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved55

private theorem moved43 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,10,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved59

private theorem moved44 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,9,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved59

private theorem moved45 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved59

private theorem moved46 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,4),(6,6,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved62

private def entry64 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,3),(5,0,4)], [0, 1, 2, 6, 7], 725286912⟩

private def earlier64 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 40651381217991425 (Notebook.split 31513267706625 (Notebook.split 30989281696513 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved34).add solved55).add moved42)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved50).add moved41).add moved40).add moved39))
    (Notebook.split 31925584567041 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved62).add moved46).add solved59)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved45).add moved44).add moved43).add solved44)))
    (Notebook.split 83113997545884392193 (Notebook.split 40704157776124673 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved35).add solved42).add moved34)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved33).add moved32).add solved56).add moved31))
    (Notebook.split 138463395081193822977 (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved60).add moved38).add solved57).add solved39)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved40).add moved30).add solved36).add solved38)))

private theorem solved64 : Receipt (catalogue 4) cutLedger ranks entry64.count entry64.edges :=
  earlier64.check entry64 guidedBook 3 (by kernel_check_true) (by kernel_check_true)

private def entry65 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,3),(5,0,2),(1,0,7)], [0, 2, 6, 7], 803930112⟩

private def earlier65 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved65 : Receipt (catalogue 4) cutLedger ranks entry65.count entry65.edges :=
  earlier65.check entry65 guidedBook 611 (by kernel_check_true) (by kernel_check_true)

private def entry66 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,3),(5,0,2),(1,0,5)], [0, 2, 6, 7], 803438592⟩

private def earlier66 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved66 : Receipt (catalogue 4) cutLedger ranks entry66.count entry66.edges :=
  earlier66.check entry66 guidedBook 614 (by kernel_check_true) (by kernel_check_true)

private theorem moved47 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,2),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved65

private theorem moved48 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,2),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved65

private theorem moved49 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,2),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved65

private theorem moved50 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,2),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved66

private def entry67 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,3),(5,0,2)], [0, 1, 2, 6, 7], 651558912⟩

private def earlier67 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 19865308011265 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved66).add moved50).add solved65)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved49).add moved48).add moved47).add solved11)

private theorem solved67 : Receipt (catalogue 4) cutLedger ranks entry67.count entry67.edges :=
  earlier67.check entry67 guidedBook 561 (by kernel_check_true) (by kernel_check_true)

private def entry68 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,3),(5,0,3),(1,0,7)], [0, 2, 6, 7], 815726592⟩

private def earlier68 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved68 : Receipt (catalogue 4) cutLedger ranks entry68.count entry68.edges :=
  earlier68.check entry68 guidedBook 687 (by kernel_check_true) (by kernel_check_true)

private def entry69 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,3),(5,0,3),(1,0,5)], [0, 2, 6, 7], 814252032⟩

private def earlier69 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved69 : Receipt (catalogue 4) cutLedger ranks entry69.count entry69.edges :=
  earlier69.check entry69 guidedBook 690 (by kernel_check_true) (by kernel_check_true)

private theorem moved51 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,3),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved68

private theorem moved52 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,3),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved68

private theorem moved53 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,3),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved68

private theorem moved54 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,3),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved69

private def entry70 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,3),(5,0,3)], [0, 1, 2, 6, 7], 659423232⟩

private def earlier70 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 19865312205569 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved69).add moved54).add solved68)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved53).add moved52).add moved51).add solved12)

private theorem solved70 : Receipt (catalogue 4) cutLedger ranks entry70.count entry70.edges :=
  earlier70.check entry70 guidedBook 619 (by kernel_check_true) (by kernel_check_true)

private def entry71 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,3),(5,0,1),(1,0,7)], [0, 2, 6, 7], 815235072⟩

private def earlier71 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved71 : Receipt (catalogue 4) cutLedger ranks entry71.count entry71.edges :=
  earlier71.check entry71 guidedBook 759 (by kernel_check_true) (by kernel_check_true)

private def entry72 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,3),(5,0,1),(1,0,5)], [0, 2, 6, 7], 813760512⟩

private def earlier72 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved72 : Receipt (catalogue 4) cutLedger ranks entry72.count entry72.edges :=
  earlier72.check entry72 guidedBook 763 (by kernel_check_true) (by kernel_check_true)

private theorem moved55 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,1),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved71

private theorem moved56 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,1),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved71

private theorem moved57 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,1),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved71

private theorem moved58 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,1),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved72

private def entry73 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,3),(5,0,1)], [0, 1, 2, 6, 7], 656965632⟩

private def earlier73 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 19865303816961 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved72).add moved58).add solved71)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved57).add moved56).add moved55).add solved13)

private theorem solved73 : Receipt (catalogue 4) cutLedger ranks entry73.count entry73.edges :=
  earlier73.check entry73 guidedBook 697 (by kernel_check_true) (by kernel_check_true)

private theorem moved59 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,2),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved14

private def entry74 : SearchPosition :=
  ⟨3, 12, [(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,2)], [0, 6, 7], 1106509824⟩

private def earlier74 : Notebook (catalogue 4) cutLedger ranks :=
  (Notebook.empty (catalogue 4) cutLedger ranks).add moved59

private theorem solved74 : Receipt (catalogue 4) cutLedger ranks entry74.count entry74.edges :=
  earlier74.check entry74 guidedBook 773 (by kernel_check_true) (by kernel_check_true)

private def entry75 : SearchPosition :=
  ⟨3, 12, [(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,7)], [0, 6, 7], 1028308992⟩

private def earlier75 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved75 : Receipt (catalogue 4) cutLedger ranks entry75.count entry75.edges :=
  earlier75.check entry75 guidedBook 816 (by kernel_check_true) (by kernel_check_true)

private def entry76 : SearchPosition :=
  ⟨3, 12, [(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,5)], [0, 6, 7], 1027817472⟩

private def earlier76 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved76 : Receipt (catalogue 4) cutLedger ranks entry76.count entry76.edges :=
  earlier76.check entry76 guidedBook 819 (by kernel_check_true) (by kernel_check_true)

private theorem moved60 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved75

private theorem moved61 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved75

private theorem moved62 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved75

private theorem moved63 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved76

private theorem moved64 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,11),(1,0,11),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved15

private theorem moved65 : Receipt (catalogue 4) cutLedger ranks 13 [(3,0,1),(4,1,3),(5,0,11),(1,0,12),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved16

private theorem moved66 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,11),(1,0,7),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved17

private def entry77 : SearchPosition :=
  ⟨4, 12, [(3,0,1),(4,1,3),(5,0,11),(1,0,7)], [0, 2, 6, 7], 819167232⟩

private def earlier77 : Notebook (catalogue 4) cutLedger ranks :=
  (Notebook.empty (catalogue 4) cutLedger ranks).add moved66

private theorem solved77 : Receipt (catalogue 4) cutLedger ranks entry77.count entry77.edges :=
  earlier77.check entry77 guidedBook 847 (by kernel_check_true) (by kernel_check_true)

private theorem moved67 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,11),(1,0,5),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved18

private def entry78 : SearchPosition :=
  ⟨4, 12, [(3,0,1),(4,1,3),(5,0,11),(1,0,5)], [0, 2, 6, 7], 818184192⟩

private def earlier78 : Notebook (catalogue 4) cutLedger ranks :=
  (Notebook.empty (catalogue 4) cutLedger ranks).add moved67

private theorem solved78 : Receipt (catalogue 4) cutLedger ranks entry78.count entry78.edges :=
  earlier78.check entry78 guidedBook 849 (by kernel_check_true) (by kernel_check_true)

private theorem moved68 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,11),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved77

private theorem moved69 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,11),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved77

private theorem moved70 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,11),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved77

private theorem moved71 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,11),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved78

private def entry79 : SearchPosition :=
  ⟨5, 12, [(3,0,1),(4,1,3),(5,0,11)], [0, 1, 2, 6, 7], 665321472⟩

private def earlier79 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 45407653800745729 (Notebook.split 19865345760001 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved78).add moved71).add solved77)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved70).add moved69).add moved68).add solved74))
    (Notebook.split 45478022544923393 (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved76).add moved63).add solved75).add moved62)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved61).add moved60).add moved64).add moved65))

private theorem solved79 : Receipt (catalogue 4) cutLedger ranks entry79.count entry79.edges :=
  earlier79.check entry79 guidedBook 771 (by kernel_check_true) (by kernel_check_true)

private theorem moved72 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,7),(1,0,2),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved19

private def entry80 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,3),(5,0,7),(1,0,2)], [0, 2, 6, 7], 876183552⟩

private def earlier80 : Notebook (catalogue 4) cutLedger ranks :=
  (Notebook.empty (catalogue 4) cutLedger ranks).add moved72

private theorem solved80 : Receipt (catalogue 4) cutLedger ranks entry80.count entry80.edges :=
  earlier80.check entry80 guidedBook 872 (by kernel_check_true) (by kernel_check_true)

private theorem moved73 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,7),(1,0,11),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved20

private theorem moved74 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,7),(1,0,10),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved21

private theorem moved75 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,7),(1,0,8),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved22

private theorem moved76 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,7),(1,0,6),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved23

private def entry81 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,3),(5,0,7)], [0, 1, 2, 6, 7], 662372352⟩

private def earlier81 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 129879364703438805761 (((Notebook.empty (catalogue 4) cutLedger ranks).add solved80).add moved76)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved75).add moved74).add moved73)

private theorem solved81 : Receipt (catalogue 4) cutLedger ranks entry81.count entry81.edges :=
  earlier81.check entry81 guidedBook 871 (by kernel_check_true) (by kernel_check_true)

private theorem moved77 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,5),(1,0,2),(2,1,2),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved25

private def entry82 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(4,1,3),(5,0,5),(1,0,2),(2,1,8)], [0, 6, 7], 1025138688⟩

private def earlier82 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved82 : Receipt (catalogue 4) cutLedger ranks entry82.count entry82.edges :=
  earlier82.check entry82 guidedBook 993 (by kernel_check_true) (by kernel_check_true)

private def entry83 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(4,1,3),(5,0,5),(1,0,2),(2,1,7)], [0, 6, 7], 1022951424⟩

private def earlier83 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved83 : Receipt (catalogue 4) cutLedger ranks entry83.count entry83.edges :=
  earlier83.check entry83 guidedBook 991 (by kernel_check_true) (by kernel_check_true)

private theorem moved78 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,5),(1,0,2),(2,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved82

private theorem moved79 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,5),(1,0,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved83

private def entry84 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,3),(5,0,5),(1,0,2)], [0, 2, 6, 7], 873234432⟩

private def earlier84 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 45478022519757569 (((Notebook.empty (catalogue 4) cutLedger ranks).add solved83).add solved82)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved79).add moved78).add moved77)

private theorem solved84 : Receipt (catalogue 4) cutLedger ranks entry84.count entry84.edges :=
  earlier84.check entry84 guidedBook 959 (by kernel_check_true) (by kernel_check_true)

private theorem moved80 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,0,5),(1,0,11),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved26

private def entry85 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,3),(5,0,5),(1,0,8)], [0, 2, 6, 7], 813268992⟩

private def earlier85 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved85 : Receipt (catalogue 4) cutLedger ranks entry85.count entry85.edges :=
  earlier85.check entry85 guidedBook 1023 (by kernel_check_true) (by kernel_check_true)

private def entry86 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,3),(5,0,5),(1,0,7)], [0, 2, 6, 7], 811794432⟩

private def earlier86 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved86 : Receipt (catalogue 4) cutLedger ranks entry86.count entry86.edges :=
  earlier86.check entry86 guidedBook 1020 (by kernel_check_true) (by kernel_check_true)

private theorem moved81 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,5),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved85

private theorem moved82 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,5),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved86

private def entry87 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,3),(5,0,5)], [0, 1, 2, 6, 7], 658440192⟩

private def earlier87 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 19873910528769 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved84).add solved86).add solved85)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved82).add moved81).add moved80)

private theorem solved87 : Receipt (catalogue 4) cutLedger ranks entry87.count entry87.edges :=
  earlier87.check entry87 guidedBook 958 (by kernel_check_true) (by kernel_check_true)

private theorem moved83 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,11,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved28

private theorem moved84 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,2,4),(1,0,2),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved29

private theorem moved85 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,7,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved30

private def entry88 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,3),(5,7,4)], [0, 1, 2, 6, 7], 610762752⟩

private def earlier88 : Notebook (catalogue 4) cutLedger ranks :=
  (Notebook.empty (catalogue 4) cutLedger ranks).add moved85

private theorem solved88 : Receipt (catalogue 4) cutLedger ranks entry88.count entry88.edges :=
  earlier88.check entry88 guidedBook 1074 (by kernel_check_true) (by kernel_check_true)

private theorem moved86 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,3,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved31

private theorem moved87 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,5,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved32

private def entry89 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,3),(5,5,4)], [0, 1, 2, 6, 7], 605847552⟩

private def earlier89 : Notebook (catalogue 4) cutLedger ranks :=
  (Notebook.empty (catalogue 4) cutLedger ranks).add moved87

private theorem solved89 : Receipt (catalogue 4) cutLedger ranks entry89.count entry89.edges :=
  earlier89.check entry89 guidedBook 1093 (by kernel_check_true) (by kernel_check_true)

private theorem moved88 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,1,4),(6,1,4),(1,0,2),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved33

private def entry90 : SearchPosition :=
  ⟨5, 12, [(3,0,1),(4,1,3),(5,11,5)], [0, 1, 2, 6, 7], 553009152⟩

private def earlier90 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved90 : Receipt (catalogue 4) cutLedger ranks entry90.count entry90.edges :=
  earlier90.check entry90 guidedBook 1151 (by kernel_check_true) (by kernel_check_true)

private theorem moved89 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved81

private theorem moved90 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved81

private theorem moved91 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved81

private theorem moved92 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved87

private theorem moved93 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,10,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved88

private theorem moved94 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,9,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved88

private theorem moved95 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved88

private theorem moved96 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,3),(5,6,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved89

private theorem moved97 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,3),(5,11,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved90

private def entry91 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,1,3)], [0, 1, 2, 5, 6, 7], 500662272⟩

private def earlier91 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 14313102081 (Notebook.split 13985946369 (Notebook.split 13973363457 (((Notebook.empty (catalogue 4) cutLedger ranks).add solved73).add solved67)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved70).add solved64).add solved87))
    (Notebook.split 13998529281 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved92).add solved81).add moved91)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved90).add moved89).add solved79)))
    (Notebook.split 14719949569 (Notebook.split 14514428673 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved89).add moved96).add solved88)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved95).add moved94).add moved93))
    (Notebook.split 67620143032736513 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved90).add moved97).add moved86)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved83).add moved84).add moved88)))

private theorem solved91 : Receipt (catalogue 4) cutLedger ranks entry91.count entry91.edges :=
  earlier91.check entry91 guidedBook 2 (by kernel_check_true) (by kernel_check_true)

private def entry92 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,2),(5,0,4),(1,0,2),(2,1,2),(7,0,7)], [0, 6], 1251508224⟩

private def earlier92 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved92 : Receipt (catalogue 4) cutLedger ranks entry92.count entry92.edges :=
  earlier92.check entry92 guidedBook 1326 (by kernel_check_true) (by kernel_check_true)

private def entry93 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,2),(5,0,4),(1,0,2),(2,1,2),(7,0,5)], [0, 6], 1248067584⟩

private def earlier93 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved93 : Receipt (catalogue 4) cutLedger ranks entry93.count entry93.edges :=
  earlier93.check entry93 guidedBook 1328 (by kernel_check_true) (by kernel_check_true)

private theorem moved98 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,2),(5,0,4),(1,0,2),(2,1,2),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved92

private theorem moved99 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,2),(5,0,4),(1,0,2),(2,1,2),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved92

private theorem moved100 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,2),(5,0,4),(1,0,2),(2,1,2),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved92

private theorem moved101 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,2),(5,0,4),(1,0,2),(2,1,2),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved93

private def entry94 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(4,1,2),(5,0,4),(1,0,2),(2,1,7)], [0, 6, 7], 1024622592⟩

private def earlier94 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved94 : Receipt (catalogue 4) cutLedger ranks entry94.count entry94.edges :=
  earlier94.check entry94 guidedBook 1335 (by kernel_check_true) (by kernel_check_true)

private def entry95 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(4,1,2),(5,0,4),(1,0,2),(2,1,5)], [0, 6, 7], 1024131072⟩

private def earlier95 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved95 : Receipt (catalogue 4) cutLedger ranks entry95.count entry95.edges :=
  earlier95.check entry95 guidedBook 1337 (by kernel_check_true) (by kernel_check_true)

private theorem moved102 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,2),(5,0,4),(1,0,2),(2,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved94

private theorem moved103 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,2),(5,0,4),(1,0,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved94

private theorem moved104 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,2),(5,0,4),(1,0,2),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved94

private theorem moved105 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,2),(5,0,4),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved95

private def entry96 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,2),(5,0,4),(1,0,2)], [0, 2, 6, 7], 873234432⟩

private def earlier96 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 138540050618110743297 (Notebook.split 45460430329516801 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved95).add moved105).add solved94)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved104).add moved103).add moved102))
    (Notebook.split 138648137009167635201 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved93).add moved101).add solved92)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved100).add moved99).add moved98).add solved35))

private theorem solved96 : Receipt (catalogue 4) cutLedger ranks entry96.count entry96.edges :=
  earlier96.check entry96 guidedBook 1316 (by kernel_check_true) (by kernel_check_true)

private def entry97 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,2),(5,0,4),(1,0,7)], [0, 2, 6, 7], 818675712⟩

private def earlier97 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved97 : Receipt (catalogue 4) cutLedger ranks entry97.count entry97.edges :=
  earlier97.check entry97 guidedBook 1364 (by kernel_check_true) (by kernel_check_true)

private def entry98 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,2),(5,0,4),(1,0,5)], [0, 2, 6, 7], 818184192⟩

private def earlier98 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved98 : Receipt (catalogue 4) cutLedger ranks entry98.count entry98.edges :=
  earlier98.check entry98 guidedBook 1368 (by kernel_check_true) (by kernel_check_true)

private theorem moved106 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,2),(5,0,4),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved97

private theorem moved107 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,2),(5,0,4),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved97

private theorem moved108 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,2),(5,0,4),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved97

private theorem moved109 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,2),(5,0,4),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved98

private def entry99 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,2),(5,0,7)], [0, 1, 2, 6, 7], 606339072⟩

private def earlier99 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved99 : Receipt (catalogue 4) cutLedger ranks entry99.count entry99.edges :=
  earlier99.check entry99 guidedBook 1437 (by kernel_check_true) (by kernel_check_true)

private def entry100 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,2),(5,0,5)], [0, 1, 2, 6, 7], 602898432⟩

private def earlier100 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved100 : Receipt (catalogue 4) cutLedger ranks entry100.count entry100.edges :=
  earlier100.check entry100 guidedBook 1441 (by kernel_check_true) (by kernel_check_true)

private theorem moved110 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,2),(5,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved99

private theorem moved111 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,2),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved99

private theorem moved112 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,2),(5,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved99

private theorem moved113 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,2),(5,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved100

private def entry101 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,1,2)], [0, 1, 2, 5, 6, 7], 449544192⟩

private def earlier101 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 19813776790273 (Notebook.split 13994332929 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved100).add moved113).add solved99)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved112).add moved111).add moved110))
    (Notebook.split 19856726463233 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved96).add solved98).add moved109)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved97).add moved108).add moved107).add moved106))

private theorem solved101 : Receipt (catalogue 4) cutLedger ranks entry101.count entry101.edges :=
  earlier101.check entry101 guidedBook 1314 (by kernel_check_true) (by kernel_check_true)

private theorem moved114 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,4),(5,0,4),(1,0,2),(2,1,2),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved36

private def entry102 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,4),(5,0,4),(1,0,2),(2,1,2),(7,0,7)], [0, 6], 1240203264⟩

private def earlier102 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved102 : Receipt (catalogue 4) cutLedger ranks entry102.count entry102.edges :=
  earlier102.check entry102 guidedBook 1486 (by kernel_check_true) (by kernel_check_true)

private def entry103 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,4),(5,0,4),(1,0,2),(2,1,2),(7,0,5)], [0, 6], 1237254144⟩

private def earlier103 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved103 : Receipt (catalogue 4) cutLedger ranks entry103.count entry103.edges :=
  earlier103.check entry103 guidedBook 1488 (by kernel_check_true) (by kernel_check_true)

private theorem moved115 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,4),(5,0,4),(1,0,2),(2,1,2),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved102

private theorem moved116 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,4),(5,0,4),(1,0,2),(2,1,2),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved102

private theorem moved117 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,4),(5,0,4),(1,0,2),(2,1,2),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved102

private theorem moved118 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,4),(5,0,4),(1,0,2),(2,1,2),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved103

private def entry104 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,4),(5,0,4),(1,0,7)], [0, 2, 6, 7], 815726592⟩

private def earlier104 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved104 : Receipt (catalogue 4) cutLedger ranks entry104.count entry104.edges :=
  earlier104.check entry104 guidedBook 1532 (by kernel_check_true) (by kernel_check_true)

private def entry105 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,4),(5,0,4),(1,0,5)], [0, 2, 6, 7], 814252032⟩

private def earlier105 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved105 : Receipt (catalogue 4) cutLedger ranks entry105.count entry105.edges :=
  earlier105.check entry105 guidedBook 1536 (by kernel_check_true) (by kernel_check_true)

private theorem moved119 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,4),(5,0,4),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved104

private theorem moved120 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,4),(5,0,4),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved104

private theorem moved121 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,4),(5,0,4),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved104

private theorem moved122 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,4),(5,0,4),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved105

private def entry106 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,4),(5,0,4)], [0, 1, 2, 6, 7], 659423232⟩

private def earlier106 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 138540050618110747393 (Notebook.split 19865316401921 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved105).add moved122).add solved104)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved121).add moved120).add moved119))
    (Notebook.split 138648137009167639297 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved103).add moved118).add solved102)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved117).add moved116).add moved115).add moved114))

private theorem solved106 : Receipt (catalogue 4) cutLedger ranks entry106.count entry106.edges :=
  earlier106.check entry106 guidedBook 1477 (by kernel_check_true) (by kernel_check_true)

private def entry107 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,4),(5,0,7)], [0, 1, 2, 6, 7], 615186432⟩

private def earlier107 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved107 : Receipt (catalogue 4) cutLedger ranks entry107.count entry107.edges :=
  earlier107.check entry107 guidedBook 1587 (by kernel_check_true) (by kernel_check_true)

private def entry108 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,4),(5,0,5)], [0, 1, 2, 6, 7], 611254272⟩

private def earlier108 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved108 : Receipt (catalogue 4) cutLedger ranks entry108.count entry108.edges :=
  earlier108.check entry108 guidedBook 1601 (by kernel_check_true) (by kernel_check_true)

private def entry109 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,4),(5,7,4)], [0, 1, 2, 6, 7], 553746432⟩

private def earlier109 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved109 : Receipt (catalogue 4) cutLedger ranks entry109.count entry109.edges :=
  earlier109.check entry109 guidedBook 1620 (by kernel_check_true) (by kernel_check_true)

private theorem moved123 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,4),(5,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved107

private theorem moved124 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,4),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved107

private theorem moved125 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,4),(5,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved107

private theorem moved126 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,4),(5,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved108

private theorem moved127 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,4),(5,10,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved109

private theorem moved128 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,4),(5,9,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved109

private theorem moved129 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,4),(5,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved109

private def entry110 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,1,4)], [0, 1, 2, 5, 6, 7], 448561152⟩

private def earlier110 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 13998531329 (Notebook.split 13985948417 (((Notebook.empty (catalogue 4) cutLedger ranks).add solved106).add solved108)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved126).add solved107).add moved125))
    (Notebook.split 14514430721 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved124).add moved123).add solved109)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved129).add moved128).add moved127))

private theorem solved110 : Receipt (catalogue 4) cutLedger ranks entry110.count entry110.edges :=
  earlier110.check entry110 guidedBook 1476 (by kernel_check_true) (by kernel_check_true)

private def entry111 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,0),(5,0,4),(1,0,7)], [0, 2, 6, 7], 815235072⟩

private def earlier111 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved111 : Receipt (catalogue 4) cutLedger ranks entry111.count entry111.edges :=
  earlier111.check entry111 guidedBook 1679 (by kernel_check_true) (by kernel_check_true)

private def entry112 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,0),(5,0,4),(1,0,5)], [0, 2, 6, 7], 813760512⟩

private def earlier112 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved112 : Receipt (catalogue 4) cutLedger ranks entry112.count entry112.edges :=
  earlier112.check entry112 guidedBook 1682 (by kernel_check_true) (by kernel_check_true)

private theorem moved130 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,0),(5,0,4),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved111

private theorem moved131 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,0),(5,0,4),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved111

private theorem moved132 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,0),(5,0,4),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved111

private theorem moved133 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,0),(5,0,4),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved112

private def entry113 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,0),(5,0,7)], [0, 1, 2, 6, 7], 603881472⟩

private def earlier113 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved113 : Receipt (catalogue 4) cutLedger ranks entry113.count entry113.edges :=
  earlier113.check entry113 guidedBook 1718 (by kernel_check_true) (by kernel_check_true)

private def entry114 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,0),(5,0,5)], [0, 1, 2, 6, 7], 599457792⟩

private def earlier114 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved114 : Receipt (catalogue 4) cutLedger ranks entry114.count entry114.edges :=
  earlier114.check entry114 guidedBook 1729 (by kernel_check_true) (by kernel_check_true)

private theorem moved134 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,0),(5,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved113

private theorem moved135 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,0),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved113

private theorem moved136 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,0),(5,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved113

private theorem moved137 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,0),(5,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved114

private def entry115 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,1,0)], [0, 1, 2, 5, 6, 7], 429391872⟩

private def earlier115 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 19839546589953 (Notebook.split 13994328833 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved114).add moved137).add solved113)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved136).add moved135).add moved134))
    (Notebook.split 19865316393729 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved112).add moved133).add solved111)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved132).add moved131).add moved130).add solved37))

private theorem solved115 : Receipt (catalogue 4) cutLedger ranks entry115.count entry115.edges :=
  earlier115.check entry115 guidedBook 1641 (by kernel_check_true) (by kernel_check_true)

private theorem moved138 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved38

private def entry116 : SearchPosition :=
  ⟨2, 12, [(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,4),(7,0,7)], [0, 6], 1252737024⟩

private def earlier116 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved116 : Receipt (catalogue 4) cutLedger ranks entry116.count entry116.edges :=
  earlier116.check entry116 guidedBook 1782 (by kernel_check_true) (by kernel_check_true)

private def entry117 : SearchPosition :=
  ⟨2, 12, [(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,4),(7,0,5)], [0, 6], 1249542144⟩

private def earlier117 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved117 : Receipt (catalogue 4) cutLedger ranks entry117.count entry117.edges :=
  earlier117.check entry117 guidedBook 1784 (by kernel_check_true) (by kernel_check_true)

private theorem moved139 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,4),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved116

private theorem moved140 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved116

private theorem moved141 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,4),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved116

private theorem moved142 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,4),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved117

private def entry118 : SearchPosition :=
  ⟨3, 12, [(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,7)], [0, 6, 7], 1040646144⟩

private def earlier118 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved118 : Receipt (catalogue 4) cutLedger ranks entry118.count entry118.edges :=
  earlier118.check entry118 guidedBook 1797 (by kernel_check_true) (by kernel_check_true)

private def entry119 : SearchPosition :=
  ⟨3, 12, [(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,5)], [0, 6, 7], 1037205504⟩

private def earlier119 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved119 : Receipt (catalogue 4) cutLedger ranks entry119.count entry119.edges :=
  earlier119.check entry119 guidedBook 1800 (by kernel_check_true) (by kernel_check_true)

private theorem moved143 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved118

private theorem moved144 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved118

private theorem moved145 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved118

private theorem moved146 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved119

private def entry120 : SearchPosition :=
  ⟨4, 12, [(3,0,1),(4,1,11),(1,0,2),(2,1,2)], [0, 5, 6, 7], 893140992⟩

private def earlier120 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 138553317458547104513 (Notebook.split 58692086393789185 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved119).add moved146).add solved118)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved145).add moved144).add moved143))
    (Notebook.split 138661403849603996417 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved117).add moved142).add solved116)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved141).add moved140).add moved139).add moved138))

private theorem solved120 : Receipt (catalogue 4) cutLedger ranks entry120.count entry120.edges :=
  earlier120.check entry120 guidedBook 1762 (by kernel_check_true) (by kernel_check_true)

private def entry121 : SearchPosition :=
  ⟨4, 12, [(3,0,1),(4,1,11),(1,0,2),(2,1,7)], [0, 5, 6, 7], 813760512⟩

private def earlier121 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved121 : Receipt (catalogue 4) cutLedger ranks entry121.count entry121.edges :=
  earlier121.check entry121 guidedBook 1829 (by kernel_check_true) (by kernel_check_true)

private def entry122 : SearchPosition :=
  ⟨4, 12, [(3,0,1),(4,1,11),(1,0,2),(2,1,5)], [0, 5, 6, 7], 813023232⟩

private def earlier122 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved122 : Receipt (catalogue 4) cutLedger ranks entry122.count entry122.edges :=
  earlier122.check entry122 guidedBook 1831 (by kernel_check_true) (by kernel_check_true)

private theorem moved147 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,2),(2,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved121

private theorem moved148 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved121

private theorem moved149 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,2),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved121

private theorem moved150 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,2),(2,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved122

private def entry123 : SearchPosition :=
  ⟨5, 12, [(3,0,1),(4,1,11),(1,0,2)], [0, 2, 5, 6, 7], 658931712⟩

private def earlier123 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 22188885334785 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved120).add solved122).add moved150)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved121).add moved149).add moved148).add moved147)

private theorem solved123 : Receipt (catalogue 4) cutLedger ranks entry123.count entry123.edges :=
  earlier123.check entry123 guidedBook 1761 (by kernel_check_true) (by kernel_check_true)

private theorem moved151 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,11),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved39

private theorem moved152 : Receipt (catalogue 4) cutLedger ranks 13 [(3,0,1),(4,1,11),(1,0,12),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved40

private theorem moved153 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,7),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved41

private def entry124 : SearchPosition :=
  ⟨5, 12, [(3,0,1),(4,1,11),(1,0,7)], [0, 2, 5, 6, 7], 604618752⟩

private def earlier124 : Notebook (catalogue 4) cutLedger ranks :=
  (Notebook.empty (catalogue 4) cutLedger ranks).add moved153

private theorem solved124 : Receipt (catalogue 4) cutLedger ranks entry124.count entry124.edges :=
  earlier124.check entry124 guidedBook 1910 (by kernel_check_true) (by kernel_check_true)

private theorem moved154 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,5),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved43

private def entry125 : SearchPosition :=
  ⟨5, 12, [(3,0,1),(4,1,11),(1,0,5)], [0, 2, 5, 6, 7], 603389952⟩

private def earlier125 : Notebook (catalogue 4) cutLedger ranks :=
  (Notebook.empty (catalogue 4) cutLedger ranks).add moved154

private theorem solved125 : Receipt (catalogue 4) cutLedger ranks entry125.count entry125.edges :=
  earlier125.check entry125 guidedBook 1919 (by kernel_check_true) (by kernel_check_true)

private def entry126 : SearchPosition :=
  ⟨5, 12, [(3,0,1),(4,1,11),(1,7,2)], [0, 2, 5, 6, 7], 545390592⟩

private def earlier126 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved126 : Receipt (catalogue 4) cutLedger ranks entry126.count entry126.edges :=
  earlier126.check entry126 guidedBook 1934 (by kernel_check_true) (by kernel_check_true)

private def entry127 : SearchPosition :=
  ⟨5, 12, [(3,0,1),(4,1,11),(1,5,2)], [0, 2, 5, 6, 7], 544407552⟩

private def earlier127 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved127 : Receipt (catalogue 4) cutLedger ranks entry127.count entry127.edges :=
  earlier127.check entry127 guidedBook 1937 (by kernel_check_true) (by kernel_check_true)

private theorem moved155 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved124

private theorem moved156 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved124

private theorem moved157 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved124

private theorem moved158 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved125

private theorem moved159 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,10,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved126

private theorem moved160 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved126

private theorem moved161 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved126

private theorem moved162 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,11),(1,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved127

private def entry128 : SearchPosition :=
  ⟨6, 12, [(3,0,1),(4,1,11)], [0, 1, 2, 5, 6, 7], 446103552⟩

private def earlier128 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 10009762561 (Notebook.split 9695189761 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved123).add solved125).add moved158)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved124).add moved157).add moved156).add moved155))
    (Notebook.split 10278198017 (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved127).add moved162).add solved126).add moved161)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved160).add moved159).add moved151).add moved152))

private theorem solved128 : Receipt (catalogue 4) cutLedger ranks entry128.count entry128.edges :=
  earlier128.check entry128 guidedBook 1760 (by kernel_check_true) (by kernel_check_true)

private theorem moved163 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,7),(1,0,2),(2,1,2),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved45

private def entry129 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,7),(1,0,2),(2,1,2)], [0, 5, 6, 7], 890339328⟩

private def earlier129 : Notebook (catalogue 4) cutLedger ranks :=
  (Notebook.empty (catalogue 4) cutLedger ranks).add moved163

private theorem solved129 : Receipt (catalogue 4) cutLedger ranks entry129.count entry129.edges :=
  earlier129.check entry129 guidedBook 1953 (by kernel_check_true) (by kernel_check_true)

private def entry130 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,7),(1,0,2)], [0, 2, 5, 6, 7], 655982592⟩

private def earlier130 : Notebook (catalogue 4) cutLedger ranks :=
  (Notebook.empty (catalogue 4) cutLedger ranks).add solved129

private theorem solved130 : Receipt (catalogue 4) cutLedger ranks entry130.count entry130.edges :=
  earlier130.check entry130 guidedBook 1952 (by kernel_check_true) (by kernel_check_true)

private theorem moved164 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,7),(1,0,11),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved46

private theorem moved165 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,7),(1,0,10),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved47

private theorem moved166 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,7),(1,0,8),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved48

private theorem moved167 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,7),(1,0,5),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved49

private def entry131 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,1,7)], [0, 1, 2, 5, 6, 7], 442662912⟩

private def earlier131 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 129879373460881324801 (((Notebook.empty (catalogue 4) cutLedger ranks).add solved130).add moved167)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved166).add moved165).add moved164)

private theorem solved131 : Receipt (catalogue 4) cutLedger ranks entry131.count entry131.edges :=
  earlier131.check entry131 guidedBook 1951 (by kernel_check_true) (by kernel_check_true)

private theorem moved168 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,5),(1,0,2),(2,1,2),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved51

private def entry132 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,5),(1,0,2),(2,1,2),(5,0,4),(7,0,8)], [0, 6], 1250033664⟩

private def earlier132 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved132 : Receipt (catalogue 4) cutLedger ranks entry132.count entry132.edges :=
  earlier132.check entry132 guidedBook 2182 (by kernel_check_true) (by kernel_check_true)

private def entry133 : SearchPosition :=
  ⟨2, 11, [(3,0,1),(4,1,5),(1,0,2),(2,1,2),(5,0,4),(7,0,7)], [0, 6], 1247576064⟩

private def earlier133 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved133 : Receipt (catalogue 4) cutLedger ranks entry133.count entry133.edges :=
  earlier133.check entry133 guidedBook 2180 (by kernel_check_true) (by kernel_check_true)

private theorem moved169 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,5),(1,0,2),(2,1,2),(5,0,4),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved132

private theorem moved170 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,5),(1,0,2),(2,1,2),(5,0,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved133

private def entry134 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(4,1,5),(1,0,2),(2,1,2),(5,0,8)], [0, 6, 7], 1033764864⟩

private def earlier134 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved134 : Receipt (catalogue 4) cutLedger ranks entry134.count entry134.edges :=
  earlier134.check entry134 guidedBook 2198 (by kernel_check_true) (by kernel_check_true)

private def entry135 : SearchPosition :=
  ⟨3, 11, [(3,0,1),(4,1,5),(1,0,2),(2,1,2),(5,0,7)], [0, 6, 7], 1033764864⟩

private def earlier135 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved135 : Receipt (catalogue 4) cutLedger ranks entry135.count entry135.edges :=
  earlier135.check entry135 guidedBook 2196 (by kernel_check_true) (by kernel_check_true)

private theorem moved171 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,5),(1,0,2),(2,1,2),(5,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved134

private theorem moved172 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,5),(1,0,2),(2,1,2),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved135

private def entry136 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,5),(1,0,2),(2,1,2)], [0, 5, 6, 7], 886898688⟩

private def earlier136 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 138625375052585020161 (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved135).add solved134).add moved172).add moved171)
    (Notebook.split 138697432646622948097 (((Notebook.empty (catalogue 4) cutLedger ranks).add solved133).add solved132)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved170).add moved169).add moved168))

private theorem solved136 : Receipt (catalogue 4) cutLedger ranks entry136.count entry136.edges :=
  earlier136.check entry136 guidedBook 2170 (by kernel_check_true) (by kernel_check_true)

private def entry137 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,5),(1,0,2),(2,1,8)], [0, 5, 6, 7], 809336832⟩

private def earlier137 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved137 : Receipt (catalogue 4) cutLedger ranks entry137.count entry137.edges :=
  earlier137.check entry137 guidedBook 2224 (by kernel_check_true) (by kernel_check_true)

private def entry138 : SearchPosition :=
  ⟨4, 11, [(3,0,1),(4,1,5),(1,0,2),(2,1,7)], [0, 5, 6, 7], 807862272⟩

private def earlier138 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved138 : Receipt (catalogue 4) cutLedger ranks entry138.count entry138.edges :=
  earlier138.check entry138 guidedBook 2222 (by kernel_check_true) (by kernel_check_true)

private theorem moved173 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,5),(1,0,2),(2,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved137

private theorem moved174 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,5),(1,0,2),(2,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved138

private theorem moved175 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,1,5),(1,0,11),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved52

private def entry139 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,5),(1,0,8)], [0, 2, 5, 6, 7], 597983232⟩

private def earlier139 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved139 : Receipt (catalogue 4) cutLedger ranks entry139.count entry139.edges :=
  earlier139.check entry139 guidedBook 2283 (by kernel_check_true) (by kernel_check_true)

private def entry140 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,5),(1,0,7)], [0, 2, 5, 6, 7], 597491712⟩

private def earlier140 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved140 : Receipt (catalogue 4) cutLedger ranks entry140.count entry140.edges :=
  earlier140.check entry140 guidedBook 2278 (by kernel_check_true) (by kernel_check_true)

private def entry141 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,1,5),(1,7,2)], [0, 2, 5, 6, 7], 540966912⟩

private def earlier141 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved141 : Receipt (catalogue 4) cutLedger ranks entry141.count entry141.edges :=
  earlier141.check entry141 guidedBook 2303 (by kernel_check_true) (by kernel_check_true)

private theorem moved176 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,5),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved139

private theorem moved177 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,5),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved140

private theorem moved178 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,5),(1,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved141

private def entry142 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,1,5)], [0, 1, 2, 5, 6, 7], 438239232⟩

private def earlier142 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 22145935649537 (Notebook.split 9707760385 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved140).add solved139).add moved177)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved176).add solved141).add moved178))
    (Notebook.split 22206065191681 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved136).add solved138).add solved137)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved174).add moved173).add moved175))

private theorem solved142 : Receipt (catalogue 4) cutLedger ranks entry142.count entry142.edges :=
  earlier142.check entry142 guidedBook 2168 (by kernel_check_true) (by kernel_check_true)

private theorem moved179 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,11,3),(5,0,4),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved56

private def entry143 : SearchPosition :=
  ⟨5, 12, [(3,0,1),(4,11,3),(5,0,7)], [0, 1, 2, 6, 7], 552763392⟩

private def earlier143 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved143 : Receipt (catalogue 4) cutLedger ranks entry143.count entry143.edges :=
  earlier143.check entry143 guidedBook 2372 (by kernel_check_true) (by kernel_check_true)

private def entry144 : SearchPosition :=
  ⟨5, 12, [(3,0,1),(4,11,3),(5,0,5)], [0, 1, 2, 6, 7], 552517632⟩

private def earlier144 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved144 : Receipt (catalogue 4) cutLedger ranks entry144.count entry144.edges :=
  earlier144.check entry144 guidedBook 2375 (by kernel_check_true) (by kernel_check_true)

private theorem moved180 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,11,3),(5,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved143

private theorem moved181 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,11,3),(5,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved143

private theorem moved182 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,11,3),(5,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved143

private theorem moved183 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,11,3),(5,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved144

private theorem moved184 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,2,3),(1,0,2),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved57

private theorem moved185 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,7,3),(1,0,2),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved58

private def entry145 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,7,3)], [0, 1, 2, 5, 6, 7], 387121152⟩

private def earlier145 : Notebook (catalogue 4) cutLedger ranks :=
  (Notebook.empty (catalogue 4) cutLedger ranks).add moved185

private theorem solved145 : Receipt (catalogue 4) cutLedger ranks entry145.count entry145.edges :=
  earlier145.check entry145 guidedBook 2418 (by kernel_check_true) (by kernel_check_true)

private theorem moved186 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,4,3),(1,0,2),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved60

private def entry146 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,4,3),(1,0,7)], [0, 2, 5, 6, 7], 548339712⟩

private def earlier146 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved146 : Receipt (catalogue 4) cutLedger ranks entry146.count entry146.edges :=
  earlier146.check entry146 guidedBook 2486 (by kernel_check_true) (by kernel_check_true)

private def entry147 : SearchPosition :=
  ⟨5, 11, [(3,0,1),(4,4,3),(1,0,5)], [0, 2, 5, 6, 7], 547848192⟩

private def earlier147 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved147 : Receipt (catalogue 4) cutLedger ranks entry147.count entry147.edges :=
  earlier147.check entry147 guidedBook 2488 (by kernel_check_true) (by kernel_check_true)

private theorem moved187 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,4,3),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved146

private theorem moved188 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,4,3),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved146

private theorem moved189 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,4,3),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved146

private theorem moved190 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,4,3),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved147

private theorem moved191 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,5,3),(1,0,2),(5,0,4),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved61

private def entry148 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,5,3)], [0, 1, 2, 5, 6, 7], 381222912⟩

private def earlier148 : Notebook (catalogue 4) cutLedger ranks :=
  (Notebook.empty (catalogue 4) cutLedger ranks).add moved191

private theorem solved148 : Receipt (catalogue 4) cutLedger ranks entry148.count entry148.edges :=
  earlier148.check entry148 guidedBook 2490 (by kernel_check_true) (by kernel_check_true)

private def entry149 : SearchPosition :=
  ⟨6, 12, [(3,0,1),(4,11,5)], [0, 1, 2, 5, 6, 7], 337969152⟩

private def earlier149 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved149 : Receipt (catalogue 4) cutLedger ranks entry149.count entry149.edges :=
  earlier149.check entry149 guidedBook 2549 (by kernel_check_true) (by kernel_check_true)

private def entry150 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,7,9)], [0, 1, 2, 5, 6, 7], 333545472⟩

private def earlier150 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved150 : Receipt (catalogue 4) cutLedger ranks entry150.count entry150.edges :=
  earlier150.check entry150 guidedBook 2546 (by kernel_check_true) (by kernel_check_true)

private def entry151 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,7,0)], [0, 1, 2, 5, 6, 7], 338952192⟩

private def earlier151 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved151 : Receipt (catalogue 4) cutLedger ranks entry151.count entry151.edges :=
  earlier151.check entry151 guidedBook 2552 (by kernel_check_true) (by kernel_check_true)

private def entry152 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,7,5)], [0, 1, 2, 5, 6, 7], 334036992⟩

private def earlier152 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved152 : Receipt (catalogue 4) cutLedger ranks entry152.count entry152.edges :=
  earlier152.check entry152 guidedBook 2576 (by kernel_check_true) (by kernel_check_true)

private def entry153 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,7,4)], [0, 1, 2, 5, 6, 7], 335020032⟩

private def earlier153 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved153 : Receipt (catalogue 4) cutLedger ranks entry153.count entry153.edges :=
  earlier153.check entry153 guidedBook 2572 (by kernel_check_true) (by kernel_check_true)

private def entry154 : SearchPosition :=
  ⟨6, 12, [(3,0,1),(4,11,7)], [0, 1, 2, 5, 6, 7], 334774272⟩

private def earlier154 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved154 : Receipt (catalogue 4) cutLedger ranks entry154.count entry154.edges :=
  earlier154.check entry154 guidedBook 2579 (by kernel_check_true) (by kernel_check_true)

private def entry155 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,7,2)], [0, 1, 2, 5, 6, 7], 333545472⟩

private def earlier155 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved155 : Receipt (catalogue 4) cutLedger ranks entry155.count entry155.edges :=
  earlier155.check entry155 guidedBook 2582 (by kernel_check_true) (by kernel_check_true)

private def entry156 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,7,10)], [0, 1, 2, 5, 6, 7], 332070912⟩

private def earlier156 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved156 : Receipt (catalogue 4) cutLedger ranks entry156.count entry156.edges :=
  earlier156.check entry156 guidedBook 2590 (by kernel_check_true) (by kernel_check_true)

private def entry157 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,2,5)], [0, 1, 2, 5, 6, 7], 332070912⟩

private def earlier157 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved157 : Receipt (catalogue 4) cutLedger ranks entry157.count entry157.edges :=
  earlier157.check entry157 guidedBook 2588 (by kernel_check_true) (by kernel_check_true)

private def entry158 : SearchPosition :=
  ⟨6, 12, [(3,0,1),(4,7,11)], [0, 1, 2, 5, 6, 7], 331333632⟩

private def earlier158 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved158 : Receipt (catalogue 4) cutLedger ranks entry158.count entry158.edges :=
  earlier158.check entry158 guidedBook 2593 (by kernel_check_true) (by kernel_check_true)

private def entry159 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,7,6)], [0, 1, 2, 5, 6, 7], 331087872⟩

private def earlier159 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved159 : Receipt (catalogue 4) cutLedger ranks entry159.count entry159.edges :=
  earlier159.check entry159 guidedBook 2596 (by kernel_check_true) (by kernel_check_true)

private def entry160 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,7,8)], [0, 1, 2, 5, 6, 7], 330596352⟩

private def earlier160 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved160 : Receipt (catalogue 4) cutLedger ranks entry160.count entry160.edges :=
  earlier160.check entry160 guidedBook 2599 (by kernel_check_true) (by kernel_check_true)

private def entry161 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,2,7)], [0, 1, 2, 5, 6, 7], 329613312⟩

private def earlier161 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved161 : Receipt (catalogue 4) cutLedger ranks entry161.count entry161.edges :=
  earlier161.check entry161 guidedBook 2610 (by kernel_check_true) (by kernel_check_true)

private def entry162 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,4,5)], [0, 1, 2, 5, 6, 7], 329121792⟩

private def earlier162 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved162 : Receipt (catalogue 4) cutLedger ranks entry162.count entry162.edges :=
  earlier162.check entry162 guidedBook 2619 (by kernel_check_true) (by kernel_check_true)

private def entry163 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,5,7)], [0, 1, 2, 5, 6, 7], 327647232⟩

private def earlier163 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved163 : Receipt (catalogue 4) cutLedger ranks entry163.count entry163.edges :=
  earlier163.check entry163 guidedBook 2624 (by kernel_check_true) (by kernel_check_true)

private def entry164 : SearchPosition :=
  ⟨6, 12, [(3,0,1),(4,5,11)], [0, 1, 2, 5, 6, 7], 328138752⟩

private def earlier164 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved164 : Receipt (catalogue 4) cutLedger ranks entry164.count entry164.edges :=
  earlier164.check entry164 guidedBook 2627 (by kernel_check_true) (by kernel_check_true)

private def entry165 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,5,4)], [0, 1, 2, 5, 6, 7], 327647232⟩

private def earlier165 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved165 : Receipt (catalogue 4) cutLedger ranks entry165.count entry165.edges :=
  earlier165.check entry165 guidedBook 2629 (by kernel_check_true) (by kernel_check_true)

private def entry166 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,5,0)], [0, 1, 2, 5, 6, 7], 328138752⟩

private def earlier166 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved166 : Receipt (catalogue 4) cutLedger ranks entry166.count entry166.edges :=
  earlier166.check entry166 guidedBook 2631 (by kernel_check_true) (by kernel_check_true)

private def entry167 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,5,8)], [0, 1, 2, 5, 6, 7], 324698112⟩

private def earlier167 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved167 : Receipt (catalogue 4) cutLedger ranks entry167.count entry167.edges :=
  earlier167.check entry167 guidedBook 2637 (by kernel_check_true) (by kernel_check_true)

private def entry168 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,0,7)], [0, 1, 2, 5, 6, 7], 316833792⟩

private def earlier168 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved168 : Receipt (catalogue 4) cutLedger ranks entry168.count entry168.edges :=
  earlier168.check entry168 guidedBook 2649 (by kernel_check_true) (by kernel_check_true)

private def entry169 : SearchPosition :=
  ⟨6, 11, [(3,0,1),(4,0,5)], [0, 1, 2, 5, 6, 7], 312410112⟩

private def earlier169 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved169 : Receipt (catalogue 4) cutLedger ranks entry169.count entry169.edges :=
  earlier169.check entry169 guidedBook 2653 (by kernel_check_true) (by kernel_check_true)

private def entry170 : SearchPosition :=
  ⟨6, 12, [(3,0,1),(4,11,3)], [0, 1, 2, 5, 6, 7], 390807552⟩

private def earlier170 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 13994662657 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved144).add moved183).add solved143)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved182).add moved181).add moved180).add moved179)

private theorem solved170 : Receipt (catalogue 4) cutLedger ranks entry170.count entry170.edges :=
  earlier170.check entry170 guidedBook 2324 (by kernel_check_true) (by kernel_check_true)

private theorem moved192 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved131

private theorem moved193 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved131

private theorem moved194 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved131

private theorem moved195 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved142

private theorem moved196 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,10,3)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved145

private theorem moved197 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,9,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved145

private theorem moved198 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,8,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved145

private theorem moved199 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,6,3)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved148

private theorem moved200 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,11,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved149

private theorem moved201 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,10,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved150

private theorem moved202 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,9,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved150

private theorem moved203 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,8,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved150

private theorem moved204 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,10,0)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved151

private theorem moved205 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,9,0)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved151

private theorem moved206 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,8,0)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved151

private theorem moved207 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,10,6)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved152

private theorem moved208 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,9,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved152

private theorem moved209 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,8,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved152

private theorem moved210 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,10,4)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved153

private theorem moved211 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,9,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved153

private theorem moved212 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved153

private theorem moved213 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,11,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved154

private theorem moved214 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,11,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved154

private theorem moved215 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,11,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved154

private theorem moved216 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,10,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved155

private theorem moved217 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved155

private theorem moved218 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved155

private theorem moved219 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,10,7)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved156

private theorem moved220 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,9,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved156

private theorem moved221 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,8,9)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved156

private theorem moved222 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,2,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved157

private theorem moved223 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,10,11)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved158

private theorem moved224 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,9,11)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved158

private theorem moved225 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,8,11)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved158

private theorem moved226 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,10,5)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved159

private theorem moved227 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,9,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved159

private theorem moved228 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,8,5)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved159

private theorem moved229 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,10,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved160

private theorem moved230 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,9,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved160

private theorem moved231 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,8,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved160

private theorem moved232 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,2,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved161

private theorem moved233 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,2,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved161

private theorem moved234 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,2,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved161

private theorem moved235 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,4,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved162

private theorem moved236 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,6,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved163

private theorem moved237 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,6,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved163

private theorem moved238 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,5,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved163

private theorem moved239 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,1),(4,6,11)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved164

private theorem moved240 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,6,4)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved165

private theorem moved241 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,6,0)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved166

private theorem moved242 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,6,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved167

private theorem moved243 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,6,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved167

private theorem moved244 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,5,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved167

private theorem moved245 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved168

private theorem moved246 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved168

private theorem moved247 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved168

private theorem moved248 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,1),(4,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved169

private def entry171 : SearchPosition :=
  ⟨7, 11, [(3,0,1)], [0, 1, 2, 4, 5, 6, 7], 270139392⟩

private def earlier171 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 6540033 (Notebook.split 6435585 (Notebook.split 6339329 (Notebook.split 6324993 (Notebook.split 6308609 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved169).add moved248).add solved168)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved247).add moved246).add moved245))
    (Notebook.split 6333185 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved115).add solved101).add solved91)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved110).add solved142).add moved195)))
    (Notebook.split 6370049 (Notebook.split 6345473 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved131).add moved194).add moved193)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved192).add solved128).add solved157))
    (Notebook.split 6376193 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved222).add solved161).add moved234)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved233).add moved232).add solved162))))
    (Notebook.split 6503169 (Notebook.split 6474497 (Notebook.split 6464257 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved235).add solved166).add solved148)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved165).add solved163).add solved167))
    (Notebook.split 6488833 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved238).add moved244).add solved164)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved241).add moved199).add moved240)))
    (Notebook.split 6525697 (Notebook.split 6509313 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved243).add moved237).add moved242)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved236).add moved239).add solved151))
    (Notebook.split 6531841 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved155).add solved145).add solved153)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved152).add solved159).add solved160)))))
    (Notebook.split 6624001 (Notebook.split 6576897 (Notebook.split 6562561 (Notebook.split 6554369 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved150).add solved156).add solved158)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved206).add moved218).add moved198))
    (Notebook.split 6568705 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved212).add moved228).add moved209)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved231).add moved221).add moved203)))
    (Notebook.split 6599425 (Notebook.split 6593281 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved225).add moved205).add moved217)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved197).add moved211).add moved208))
    (Notebook.split 6607617 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved227).add moved202).add moved220)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved230).add moved224).add moved204))))
    (Notebook.split 6667009 (Notebook.split 6636289 (Notebook.split 6630145 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved216).add moved196).add moved210)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved226).add moved207).add moved219))
    (Notebook.split 6658817 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved201).add moved229).add moved223)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved170).add solved149).add moved200)))
    (Notebook.split 9695271681 (Notebook.split 6673153 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved154).add moved215).add moved214)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved213).add solved147).add moved190))
    (Notebook.split 9707854593 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved146).add moved189).add moved188)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved187).add solved63).add moved184).add moved186)))))

private theorem solved171 : Receipt (catalogue 4) cutLedger ranks entry171.count entry171.edges :=
  earlier171.check entry171 guidedBook 1 (by kernel_check_true) (by kernel_check_true)

private def entry172 : SearchPosition :=
  ⟨6, 11, [(3,0,3),(1,0,7)], [0, 2, 4, 5, 6, 7], 390070272⟩

private def earlier172 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved172 : Receipt (catalogue 4) cutLedger ranks entry172.count entry172.edges :=
  earlier172.check entry172 guidedBook 2720 (by kernel_check_true) (by kernel_check_true)

private def entry173 : SearchPosition :=
  ⟨6, 11, [(3,0,3),(1,0,5)], [0, 2, 4, 5, 6, 7], 388595712⟩

private def earlier173 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved173 : Receipt (catalogue 4) cutLedger ranks entry173.count entry173.edges :=
  earlier173.check entry173 guidedBook 2732 (by kernel_check_true) (by kernel_check_true)

private def entry174 : SearchPosition :=
  ⟨6, 11, [(3,0,4),(1,0,4)], [0, 2, 4, 5, 6, 7], 387121152⟩

private def earlier174 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved174 : Receipt (catalogue 4) cutLedger ranks entry174.count entry174.edges :=
  earlier174.check entry174 guidedBook 3692 (by kernel_check_true) (by kernel_check_true)

private theorem moved249 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,3),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved174

private theorem moved250 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,3),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved172

private theorem moved251 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,3),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved172

private theorem moved252 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,3),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved172

private theorem moved253 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,3),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved173

private def entry175 : SearchPosition :=
  ⟨7, 11, [(3,0,3)], [0, 1, 2, 4, 5, 6, 7], 217546752⟩

private def earlier175 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 4733699 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved249).add solved173).add moved253)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved172).add moved252).add moved251).add moved250)

private theorem solved175 : Receipt (catalogue 4) cutLedger ranks entry175.count entry175.edges :=
  earlier175.check entry175 guidedBook 2657 (by kernel_check_true) (by kernel_check_true)

private def entry176 : SearchPosition :=
  ⟨5, 11, [(3,0,2),(1,0,2),(4,1,7)], [0, 2, 5, 6, 7], 566525952⟩

private def earlier176 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved176 : Receipt (catalogue 4) cutLedger ranks entry176.count entry176.edges :=
  earlier176.check entry176 guidedBook 2797 (by kernel_check_true) (by kernel_check_true)

private def entry177 : SearchPosition :=
  ⟨5, 11, [(3,0,2),(1,0,2),(4,1,5)], [0, 2, 5, 6, 7], 563085312⟩

private def earlier177 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved177 : Receipt (catalogue 4) cutLedger ranks entry177.count entry177.edges :=
  earlier177.check entry177 guidedBook 2799 (by kernel_check_true) (by kernel_check_true)

private theorem moved254 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,2),(1,0,2),(4,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved176

private theorem moved255 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,2),(1,0,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved176

private theorem moved256 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,2),(1,0,2),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved176

private theorem moved257 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,2),(1,0,2),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved177

private def entry178 : SearchPosition :=
  ⟨6, 11, [(3,0,2),(1,0,4)], [0, 2, 4, 5, 6, 7], 389087232⟩

private def earlier178 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved178 : Receipt (catalogue 4) cutLedger ranks entry178.count entry178.edges :=
  earlier178.check entry178 guidedBook 2801 (by kernel_check_true) (by kernel_check_true)

private def entry179 : SearchPosition :=
  ⟨6, 11, [(3,0,2),(1,0,7)], [0, 2, 4, 5, 6, 7], 375324672⟩

private def earlier179 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved179 : Receipt (catalogue 4) cutLedger ranks entry179.count entry179.edges :=
  earlier179.check entry179 guidedBook 2839 (by kernel_check_true) (by kernel_check_true)

private def entry180 : SearchPosition :=
  ⟨6, 11, [(3,0,2),(1,0,5)], [0, 2, 4, 5, 6, 7], 374341632⟩

private def earlier180 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved180 : Receipt (catalogue 4) cutLedger ranks entry180.count entry180.edges :=
  earlier180.check entry180 guidedBook 2853 (by kernel_check_true) (by kernel_check_true)

private theorem moved258 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,2),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved178

private theorem moved259 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,2),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved179

private theorem moved260 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,2),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved179

private theorem moved261 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,2),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved179

private theorem moved262 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,2),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved180

private def entry181 : SearchPosition :=
  ⟨7, 11, [(3,0,2)], [0, 1, 2, 4, 5, 6, 7], 214597632⟩

private def earlier181 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 4739842 (Notebook.split 4731650 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved258).add solved178).add solved180)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved262).add solved179).add moved261).add moved260))
    (Notebook.split 12981900034 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved259).add solved177).add moved257)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved176).add moved256).add moved255).add moved254))

private theorem solved181 : Receipt (catalogue 4) cutLedger ranks entry181.count entry181.edges :=
  earlier181.check entry181 guidedBook 2765 (by kernel_check_true) (by kernel_check_true)

private def entry182 : SearchPosition :=
  ⟨5, 12, [(3,0,11),(1,0,2),(4,1,7)], [0, 2, 5, 6, 7], 572424192⟩

private def earlier182 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved182 : Receipt (catalogue 4) cutLedger ranks entry182.count entry182.edges :=
  earlier182.check entry182 guidedBook 2926 (by kernel_check_true) (by kernel_check_true)

private def entry183 : SearchPosition :=
  ⟨5, 12, [(3,0,11),(1,0,2),(4,1,5)], [0, 2, 5, 6, 7], 569720832⟩

private def earlier183 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved183 : Receipt (catalogue 4) cutLedger ranks entry183.count entry183.edges :=
  earlier183.check entry183 guidedBook 2928 (by kernel_check_true) (by kernel_check_true)

private theorem moved263 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,11),(1,0,2),(4,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved182

private theorem moved264 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,11),(1,0,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved182

private theorem moved265 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,11),(1,0,2),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved182

private theorem moved266 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,11),(1,0,2),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved183

private def entry184 : SearchPosition :=
  ⟨6, 12, [(3,0,11),(1,0,2)], [0, 2, 4, 5, 6, 7], 404078592⟩

private def earlier184 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 12986094347 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved183).add moved266).add solved182)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved265).add moved264).add moved263)

private theorem solved184 : Receipt (catalogue 4) cutLedger ranks entry184.count entry184.edges :=
  earlier184.check entry184 guidedBook 2889 (by kernel_check_true) (by kernel_check_true)

private def entry185 : SearchPosition :=
  ⟨6, 12, [(3,0,11),(1,0,4)], [0, 2, 4, 5, 6, 7], 389578752⟩

private def earlier185 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved185 : Receipt (catalogue 4) cutLedger ranks entry185.count entry185.edges :=
  earlier185.check entry185 guidedBook 2931 (by kernel_check_true) (by kernel_check_true)

private def entry186 : SearchPosition :=
  ⟨6, 12, [(3,0,11),(1,0,7)], [0, 2, 4, 5, 6, 7], 377782272⟩

private def earlier186 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved186 : Receipt (catalogue 4) cutLedger ranks entry186.count entry186.edges :=
  earlier186.check entry186 guidedBook 2993 (by kernel_check_true) (by kernel_check_true)

private def entry187 : SearchPosition :=
  ⟨6, 12, [(3,0,11),(1,0,5)], [0, 2, 4, 5, 6, 7], 376061952⟩

private def earlier187 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved187 : Receipt (catalogue 4) cutLedger ranks entry187.count entry187.edges :=
  earlier187.check entry187 guidedBook 3008 (by kernel_check_true) (by kernel_check_true)

private theorem moved267 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,11),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved185

private theorem moved268 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,11),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved186

private theorem moved269 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,11),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved186

private theorem moved270 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,11),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved186

private theorem moved271 : Receipt (catalogue 4) cutLedger ranks 12 [(3,0,11),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved187

private def entry188 : SearchPosition :=
  ⟨7, 12, [(3,0,11)], [0, 1, 2, 4, 5, 6, 7], 209190912⟩

private def earlier188 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 4731659 (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved184).add moved267).add solved185).add solved187)
    (Notebook.split 4735755 (((Notebook.empty (catalogue 4) cutLedger ranks).add moved271).add solved186)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved270).add moved269).add moved268))

private theorem solved188 : Receipt (catalogue 4) cutLedger ranks entry188.count entry188.edges :=
  earlier188.check entry188 guidedBook 2888 (by kernel_check_true) (by kernel_check_true)

private def entry189 : SearchPosition :=
  ⟨6, 11, [(3,0,7),(4,1,3)], [0, 1, 2, 5, 6, 7], 409239552⟩

private def earlier189 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved189 : Receipt (catalogue 4) cutLedger ranks entry189.count entry189.edges :=
  earlier189.check entry189 guidedBook 3038 (by kernel_check_true) (by kernel_check_true)

private def entry190 : SearchPosition :=
  ⟨6, 11, [(3,0,7),(4,1,4)], [0, 1, 2, 5, 6, 7], 392036352⟩

private def earlier190 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved190 : Receipt (catalogue 4) cutLedger ranks entry190.count entry190.edges :=
  earlier190.check entry190 guidedBook 3100 (by kernel_check_true) (by kernel_check_true)

private def entry191 : SearchPosition :=
  ⟨7, 11, [(3,0,7)], [0, 1, 2, 4, 5, 6, 7], 206241792⟩

private def earlier191 : Notebook (catalogue 4) cutLedger ranks :=
  ((Notebook.empty (catalogue 4) cutLedger ranks).add solved189).add solved190

private theorem solved191 : Receipt (catalogue 4) cutLedger ranks entry191.count entry191.edges :=
  earlier191.check entry191 guidedBook 3037 (by kernel_check_true) (by kernel_check_true)

private def entry192 : SearchPosition :=
  ⟨6, 11, [(3,0,5),(4,1,8)], [0, 1, 2, 5, 6, 7], 379256832⟩

private def earlier192 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved192 : Receipt (catalogue 4) cutLedger ranks entry192.count entry192.edges :=
  earlier192.check entry192 guidedBook 3352 (by kernel_check_true) (by kernel_check_true)

private def entry193 : SearchPosition :=
  ⟨6, 11, [(3,0,5),(4,1,7)], [0, 1, 2, 5, 6, 7], 380239872⟩

private def earlier193 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved193 : Receipt (catalogue 4) cutLedger ranks entry193.count entry193.edges :=
  earlier193.check entry193 guidedBook 3339 (by kernel_check_true) (by kernel_check_true)

private theorem moved272 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,5),(4,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved192

private theorem moved273 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,5),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved193

private def entry194 : SearchPosition :=
  ⟨7, 11, [(3,0,5)], [0, 1, 2, 4, 5, 6, 7], 202801152⟩

private def earlier194 : Notebook (catalogue 4) cutLedger ranks :=
  ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved193).add solved192).add moved273).add moved272

private theorem solved194 : Receipt (catalogue 4) cutLedger ranks entry194.count entry194.edges :=
  earlier194.check entry194 guidedBook 3236 (by kernel_check_true) (by kernel_check_true)

private def entry195 : SearchPosition :=
  ⟨5, 12, [(3,11,1),(1,0,2),(4,1,7)], [0, 2, 5, 6, 7], 543670272⟩

private def earlier195 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved195 : Receipt (catalogue 4) cutLedger ranks entry195.count entry195.edges :=
  earlier195.check entry195 guidedBook 3428 (by kernel_check_true) (by kernel_check_true)

private def entry196 : SearchPosition :=
  ⟨5, 12, [(3,11,1),(1,0,2),(4,1,5)], [0, 2, 5, 6, 7], 541704192⟩

private def earlier196 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved196 : Receipt (catalogue 4) cutLedger ranks entry196.count entry196.edges :=
  earlier196.check entry196 guidedBook 3431 (by kernel_check_true) (by kernel_check_true)

private theorem moved274 : Receipt (catalogue 4) cutLedger ranks 12 [(3,11,1),(1,0,2),(4,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved195

private theorem moved275 : Receipt (catalogue 4) cutLedger ranks 12 [(3,11,1),(1,0,2),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved195

private theorem moved276 : Receipt (catalogue 4) cutLedger ranks 12 [(3,11,1),(1,0,2),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved195

private theorem moved277 : Receipt (catalogue 4) cutLedger ranks 12 [(3,11,1),(1,0,2),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved196

private def entry197 : SearchPosition :=
  ⟨6, 12, [(3,11,1),(1,0,4)], [0, 2, 4, 5, 6, 7], 326909952⟩

private def earlier197 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved197 : Receipt (catalogue 4) cutLedger ranks entry197.count entry197.edges :=
  earlier197.check entry197 guidedBook 3434 (by kernel_check_true) (by kernel_check_true)

private def entry198 : SearchPosition :=
  ⟨6, 12, [(3,11,1),(1,0,7)], [0, 2, 4, 5, 6, 7], 325681152⟩

private def earlier198 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved198 : Receipt (catalogue 4) cutLedger ranks entry198.count entry198.edges :=
  earlier198.check entry198 guidedBook 3447 (by kernel_check_true) (by kernel_check_true)

private def entry199 : SearchPosition :=
  ⟨6, 12, [(3,11,1),(1,0,5)], [0, 2, 4, 5, 6, 7], 326909952⟩

private def earlier199 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved199 : Receipt (catalogue 4) cutLedger ranks entry199.count entry199.edges :=
  earlier199.check entry199 guidedBook 3449 (by kernel_check_true) (by kernel_check_true)

private theorem moved278 : Receipt (catalogue 4) cutLedger ranks 12 [(3,11,1),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved197

private theorem moved279 : Receipt (catalogue 4) cutLedger ranks 12 [(3,11,1),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved198

private theorem moved280 : Receipt (catalogue 4) cutLedger ranks 12 [(3,11,1),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved198

private theorem moved281 : Receipt (catalogue 4) cutLedger ranks 12 [(3,11,1),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved198

private theorem moved282 : Receipt (catalogue 4) cutLedger ranks 12 [(3,11,1),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved199

private def entry200 : SearchPosition :=
  ⟨7, 12, [(3,11,1)], [0, 1, 2, 4, 5, 6, 7], 160038912⟩

private def earlier200 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 4740017 (Notebook.split 4731825 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved278).add solved197).add solved199)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add moved282).add solved198).add moved281).add moved280))
    (Notebook.split 12981900209 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved279).add solved196).add moved277)
    (((((Notebook.empty (catalogue 4) cutLedger ranks).add solved195).add moved276).add moved275).add moved274))

private theorem solved200 : Receipt (catalogue 4) cutLedger ranks entry200.count entry200.edges :=
  earlier200.check entry200 guidedBook 3401 (by kernel_check_true) (by kernel_check_true)

private def entry201 : SearchPosition :=
  ⟨6, 11, [(3,4,1),(1,0,2)], [0, 2, 4, 5, 6, 7], 369917952⟩

private def earlier201 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved201 : Receipt (catalogue 4) cutLedger ranks entry201.count entry201.edges :=
  earlier201.check entry201 guidedBook 3705 (by kernel_check_true) (by kernel_check_true)

private theorem moved283 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,1),(1,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved201

private def entry202 : SearchPosition :=
  ⟨6, 11, [(3,4,1),(1,0,4)], [0, 2, 4, 5, 6, 7], 320274432⟩

private def earlier202 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved202 : Receipt (catalogue 4) cutLedger ranks entry202.count entry202.edges :=
  earlier202.check entry202 guidedBook 3741 (by kernel_check_true) (by kernel_check_true)

private theorem moved284 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,1),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved202

private def entry203 : SearchPosition :=
  ⟨6, 11, [(3,4,1),(1,0,1)], [0, 2, 4, 5, 6, 7], 329121792⟩

private def earlier203 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved203 : Receipt (catalogue 4) cutLedger ranks entry203.count entry203.edges :=
  earlier203.check entry203 guidedBook 3743 (by kernel_check_true) (by kernel_check_true)

private theorem moved285 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,1),(1,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved203

private def entry204 : SearchPosition :=
  ⟨6, 12, [(3,4,1),(1,0,11)], [0, 2, 4, 5, 6, 7], 321994752⟩

private def earlier204 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved204 : Receipt (catalogue 4) cutLedger ranks entry204.count entry204.edges :=
  earlier204.check entry204 guidedBook 3745 (by kernel_check_true) (by kernel_check_true)

private theorem moved286 : Receipt (catalogue 4) cutLedger ranks 12 [(3,3,1),(1,0,11)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved204

private def entry205 : SearchPosition :=
  ⟨6, 11, [(3,4,1),(1,0,7)], [0, 2, 4, 5, 6, 7], 319782912⟩

private def earlier205 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved205 : Receipt (catalogue 4) cutLedger ranks entry205.count entry205.edges :=
  earlier205.check entry205 guidedBook 3747 (by kernel_check_true) (by kernel_check_true)

private theorem moved287 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,1),(1,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved205

private theorem moved288 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,1),(1,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved205

private theorem moved289 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,1),(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved205

private theorem moved290 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,1),(1,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved205

private def entry206 : SearchPosition :=
  ⟨6, 11, [(3,4,1),(1,0,5)], [0, 2, 4, 5, 6, 7], 321257472⟩

private def earlier206 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved206 : Receipt (catalogue 4) cutLedger ranks entry206.count entry206.edges :=
  earlier206.check entry206 guidedBook 3749 (by kernel_check_true) (by kernel_check_true)

private theorem moved291 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,1),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved206

private theorem moved292 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,1),(1,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved206

private def entry207 : SearchPosition :=
  ⟨7, 11, [(3,3,1)], [0, 1, 2, 4, 5, 6, 7], 159055872⟩

private def earlier207 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 4733745 (Notebook.split 4725553 (((Notebook.empty (catalogue 4) cutLedger ranks).add moved285).add moved283)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved284).add moved292).add moved291))
    (Notebook.split 4737841 (((Notebook.empty (catalogue 4) cutLedger ranks).add moved290).add moved289)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved288).add moved287).add moved286))

private theorem solved207 : Receipt (catalogue 4) cutLedger ranks entry207.count entry207.edges :=
  earlier207.check entry207 guidedBook 3451 (by kernel_check_true) (by kernel_check_true)

private def entry208 : SearchPosition :=
  ⟨6, 11, [(3,7,1),(1,0,4)], [0, 2, 4, 5, 6, 7], 323223552⟩

private def earlier208 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved208 : Receipt (catalogue 4) cutLedger ranks entry208.count entry208.edges :=
  earlier208.check entry208 guidedBook 3535 (by kernel_check_true) (by kernel_check_true)

private def entry209 : SearchPosition :=
  ⟨6, 11, [(3,7,1),(1,0,5)], [0, 2, 4, 5, 6, 7], 320274432⟩

private def earlier209 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved209 : Receipt (catalogue 4) cutLedger ranks entry209.count entry209.edges :=
  earlier209.check entry209 guidedBook 3550 (by kernel_check_true) (by kernel_check_true)

private theorem moved293 : Receipt (catalogue 4) cutLedger ranks 11 [(3,7,1),(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved208

private theorem moved294 : Receipt (catalogue 4) cutLedger ranks 11 [(3,7,1),(1,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved209

private def entry210 : SearchPosition :=
  ⟨7, 11, [(3,7,1)], [0, 1, 2, 4, 5, 6, 7], 154140672⟩

private def earlier210 : Notebook (catalogue 4) cutLedger ranks :=
  ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved293).add solved208).add solved209).add moved294

private theorem solved210 : Receipt (catalogue 4) cutLedger ranks entry210.count entry210.edges :=
  earlier210.check entry210 guidedBook 3492 (by kernel_check_true) (by kernel_check_true)

private def entry211 : SearchPosition :=
  ⟨7, 11, [(3,5,1)], [0, 1, 2, 4, 5, 6, 7], 145293312⟩

private def earlier211 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved211 : Receipt (catalogue 4) cutLedger ranks entry211.count entry211.edges :=
  earlier211.check entry211 guidedBook 3552 (by kernel_check_true) (by kernel_check_true)

private def entry212 : SearchPosition :=
  ⟨7, 11, [(3,7,9)], [0, 1, 2, 4, 5, 6, 7], 112361472⟩

private def earlier212 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved212 : Receipt (catalogue 4) cutLedger ranks entry212.count entry212.edges :=
  earlier212.check entry212 guidedBook 3599 (by kernel_check_true) (by kernel_check_true)

private def entry213 : SearchPosition :=
  ⟨7, 11, [(3,4,3)], [0, 1, 2, 4, 5, 6, 7], 102531072⟩

private def earlier213 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved213 : Receipt (catalogue 4) cutLedger ranks entry213.count entry213.edges :=
  earlier213.check entry213 guidedBook 3603 (by kernel_check_true) (by kernel_check_true)

private def entry214 : SearchPosition :=
  ⟨7, 12, [(3,11,3)], [0, 1, 2, 4, 5, 6, 7], 101793792⟩

private def earlier214 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved214 : Receipt (catalogue 4) cutLedger ranks entry214.count entry214.edges :=
  earlier214.check entry214 guidedBook 3604 (by kernel_check_true) (by kernel_check_true)

private def entry215 : SearchPosition :=
  ⟨7, 12, [(3,11,5)], [0, 1, 2, 4, 5, 6, 7], 101302272⟩

private def earlier215 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved215 : Receipt (catalogue 4) cutLedger ranks entry215.count entry215.edges :=
  earlier215.check entry215 guidedBook 3609 (by kernel_check_true) (by kernel_check_true)

private def entry216 : SearchPosition :=
  ⟨7, 11, [(3,7,3)], [0, 1, 2, 4, 5, 6, 7], 99581952⟩

private def earlier216 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved216 : Receipt (catalogue 4) cutLedger ranks entry216.count entry216.edges :=
  earlier216.check entry216 guidedBook 3617 (by kernel_check_true) (by kernel_check_true)

private def entry217 : SearchPosition :=
  ⟨7, 11, [(3,4,2)], [0, 1, 2, 4, 5, 6, 7], 99581952⟩

private def earlier217 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved217 : Receipt (catalogue 4) cutLedger ranks entry217.count entry217.edges :=
  earlier217.check entry217 guidedBook 3615 (by kernel_check_true) (by kernel_check_true)

private def entry218 : SearchPosition :=
  ⟨7, 11, [(3,7,2)], [0, 1, 2, 4, 5, 6, 7], 99090432⟩

private def earlier218 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved218 : Receipt (catalogue 4) cutLedger ranks entry218.count entry218.edges :=
  earlier218.check entry218 guidedBook 3621 (by kernel_check_true) (by kernel_check_true)

private def entry219 : SearchPosition :=
  ⟨7, 12, [(3,11,7)], [0, 1, 2, 4, 5, 6, 7], 98598912⟩

private def earlier219 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved219 : Receipt (catalogue 4) cutLedger ranks entry219.count entry219.edges :=
  earlier219.check entry219 guidedBook 3625 (by kernel_check_true) (by kernel_check_true)

private def entry220 : SearchPosition :=
  ⟨7, 11, [(3,7,10)], [0, 1, 2, 4, 5, 6, 7], 96141312⟩

private def earlier220 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved220 : Receipt (catalogue 4) cutLedger ranks entry220.count entry220.edges :=
  earlier220.check entry220 guidedBook 3629 (by kernel_check_true) (by kernel_check_true)

private def entry221 : SearchPosition :=
  ⟨7, 12, [(3,7,11)], [0, 1, 2, 4, 5, 6, 7], 95649792⟩

private def earlier221 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved221 : Receipt (catalogue 4) cutLedger ranks entry221.count entry221.edges :=
  earlier221.check entry221 guidedBook 3633 (by kernel_check_true) (by kernel_check_true)

private def entry222 : SearchPosition :=
  ⟨7, 11, [(3,5,3)], [0, 1, 2, 4, 5, 6, 7], 95649792⟩

private def earlier222 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved222 : Receipt (catalogue 4) cutLedger ranks entry222.count entry222.edges :=
  earlier222.check entry222 guidedBook 3631 (by kernel_check_true) (by kernel_check_true)

private def entry223 : SearchPosition :=
  ⟨7, 11, [(3,7,8)], [0, 1, 2, 4, 5, 6, 7], 94666752⟩

private def earlier223 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved223 : Receipt (catalogue 4) cutLedger ranks entry223.count entry223.edges :=
  earlier223.check entry223 guidedBook 3648 (by kernel_check_true) (by kernel_check_true)

private def entry224 : SearchPosition :=
  ⟨7, 11, [(3,7,6)], [0, 1, 2, 4, 5, 6, 7], 94666752⟩

private def earlier224 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved224 : Receipt (catalogue 4) cutLedger ranks entry224.count entry224.edges :=
  earlier224.check entry224 guidedBook 3646 (by kernel_check_true) (by kernel_check_true)

private def entry225 : SearchPosition :=
  ⟨7, 11, [(3,5,2)], [0, 1, 2, 4, 5, 6, 7], 94666752⟩

private def earlier225 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved225 : Receipt (catalogue 4) cutLedger ranks entry225.count entry225.edges :=
  earlier225.check entry225 guidedBook 3643 (by kernel_check_true) (by kernel_check_true)

private def entry226 : SearchPosition :=
  ⟨7, 11, [(3,4,5)], [0, 1, 2, 4, 5, 6, 7], 94666752⟩

private def earlier226 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved226 : Receipt (catalogue 4) cutLedger ranks entry226.count entry226.edges :=
  earlier226.check entry226 guidedBook 3639 (by kernel_check_true) (by kernel_check_true)

private def entry227 : SearchPosition :=
  ⟨7, 11, [(3,4,7)], [0, 1, 2, 4, 5, 6, 7], 93192192⟩

private def earlier227 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved227 : Receipt (catalogue 4) cutLedger ranks entry227.count entry227.edges :=
  earlier227.check entry227 guidedBook 3664 (by kernel_check_true) (by kernel_check_true)

private def entry228 : SearchPosition :=
  ⟨7, 12, [(3,5,11)], [0, 1, 2, 4, 5, 6, 7], 92946432⟩

private def earlier228 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved228 : Receipt (catalogue 4) cutLedger ranks entry228.count entry228.edges :=
  earlier228.check entry228 guidedBook 3674 (by kernel_check_true) (by kernel_check_true)

private def entry229 : SearchPosition :=
  ⟨7, 12, [(3,4,11)], [0, 1, 2, 4, 5, 6, 7], 92454912⟩

private def earlier229 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved229 : Receipt (catalogue 4) cutLedger ranks entry229.count entry229.edges :=
  earlier229.check entry229 guidedBook 3676 (by kernel_check_true) (by kernel_check_true)

private def entry230 : SearchPosition :=
  ⟨7, 11, [(3,5,8)], [0, 1, 2, 4, 5, 6, 7], 89260032⟩

private def earlier230 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.empty (catalogue 4) cutLedger ranks

private theorem solved230 : Receipt (catalogue 4) cutLedger ranks entry230.count entry230.edges :=
  earlier230.check entry230 guidedBook 3678 (by kernel_check_true) (by kernel_check_true)

private theorem moved295 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved175

private theorem moved296 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved191

private theorem moved297 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved191

private theorem moved298 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved191

private theorem moved299 : Receipt (catalogue 4) cutLedger ranks 11 [(3,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved194

private theorem moved300 : Receipt (catalogue 4) cutLedger ranks 11 [(3,4,1)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved207

private theorem moved301 : Receipt (catalogue 4) cutLedger ranks 11 [(3,10,1)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved210

private theorem moved302 : Receipt (catalogue 4) cutLedger ranks 11 [(3,9,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved210

private theorem moved303 : Receipt (catalogue 4) cutLedger ranks 11 [(3,8,1)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved210

private theorem moved304 : Receipt (catalogue 4) cutLedger ranks 11 [(3,6,1)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved211

private theorem moved305 : Receipt (catalogue 4) cutLedger ranks 11 [(3,10,8)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved212

private theorem moved306 : Receipt (catalogue 4) cutLedger ranks 11 [(3,9,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved212

private theorem moved307 : Receipt (catalogue 4) cutLedger ranks 11 [(3,8,10)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved212

private theorem moved308 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved213

private theorem moved309 : Receipt (catalogue 4) cutLedger ranks 12 [(3,11,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private theorem moved310 : Receipt (catalogue 4) cutLedger ranks 12 [(3,11,6)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved215

private theorem moved311 : Receipt (catalogue 4) cutLedger ranks 11 [(3,10,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved216

private theorem moved312 : Receipt (catalogue 4) cutLedger ranks 11 [(3,9,4)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved216

private theorem moved313 : Receipt (catalogue 4) cutLedger ranks 11 [(3,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved216

private theorem moved314 : Receipt (catalogue 4) cutLedger ranks 11 [(3,7,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved216

private theorem moved315 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,2)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved217

private theorem moved316 : Receipt (catalogue 4) cutLedger ranks 11 [(3,10,2)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved218

private theorem moved317 : Receipt (catalogue 4) cutLedger ranks 11 [(3,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved218

private theorem moved318 : Receipt (catalogue 4) cutLedger ranks 11 [(3,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved218

private theorem moved319 : Receipt (catalogue 4) cutLedger ranks 12 [(3,11,10)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved219

private theorem moved320 : Receipt (catalogue 4) cutLedger ranks 12 [(3,11,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved219

private theorem moved321 : Receipt (catalogue 4) cutLedger ranks 12 [(3,11,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved219

private theorem moved322 : Receipt (catalogue 4) cutLedger ranks 11 [(3,10,7)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved220

private theorem moved323 : Receipt (catalogue 4) cutLedger ranks 11 [(3,9,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved220

private theorem moved324 : Receipt (catalogue 4) cutLedger ranks 11 [(3,8,9)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved220

private theorem moved325 : Receipt (catalogue 4) cutLedger ranks 12 [(3,10,11)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved221

private theorem moved326 : Receipt (catalogue 4) cutLedger ranks 12 [(3,9,11)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved221

private theorem moved327 : Receipt (catalogue 4) cutLedger ranks 12 [(3,8,11)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved221

private theorem moved328 : Receipt (catalogue 4) cutLedger ranks 11 [(3,6,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved222

private theorem moved329 : Receipt (catalogue 4) cutLedger ranks 11 [(3,5,4)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved222

private theorem moved330 : Receipt (catalogue 4) cutLedger ranks 11 [(3,10,9)] :=
  Receipt.movePerm (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved223

private theorem moved331 : Receipt (catalogue 4) cutLedger ranks 11 [(3,9,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved223

private theorem moved332 : Receipt (catalogue 4) cutLedger ranks 11 [(3,8,7)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved223

private theorem moved333 : Receipt (catalogue 4) cutLedger ranks 11 [(3,10,6)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved224

private theorem moved334 : Receipt (catalogue 4) cutLedger ranks 11 [(3,9,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved224

private theorem moved335 : Receipt (catalogue 4) cutLedger ranks 11 [(3,8,6)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved224

private theorem moved336 : Receipt (catalogue 4) cutLedger ranks 11 [(3,7,5)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved224

private theorem moved337 : Receipt (catalogue 4) cutLedger ranks 11 [(3,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved225

private theorem moved338 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved226

private theorem moved339 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,5)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved226

private theorem moved340 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,10)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved227

private theorem moved341 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved227

private theorem moved342 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,8)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved227

private theorem moved343 : Receipt (catalogue 4) cutLedger ranks 11 [(3,3,7)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved227

private theorem moved344 : Receipt (catalogue 4) cutLedger ranks 12 [(3,6,11)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved228

private theorem moved345 : Receipt (catalogue 4) cutLedger ranks 12 [(3,3,11)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved229

private theorem moved346 : Receipt (catalogue 4) cutLedger ranks 11 [(3,6,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved230

private theorem moved347 : Receipt (catalogue 4) cutLedger ranks 11 [(3,6,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved230

private theorem moved348 : Receipt (catalogue 4) cutLedger ranks 11 [(3,5,9)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved230

private theorem moved349 : Receipt (catalogue 4) cutLedger ranks 11 [(3,5,7)] :=
  Receipt.movePerm (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved230

private def entry231 : SearchPosition :=
  ⟨8, 11, [], [0, 1, 2, 3, 4, 5, 6, 7], 0⟩

private def earlier231 : Notebook (catalogue 4) cutLedger ranks :=
  Notebook.split 2930 (Notebook.split 2881 (Notebook.split 2827 (Notebook.split 2822 (Notebook.split 2819 (((Notebook.empty (catalogue 4) cutLedger ranks).add solved171).add solved181)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved175).add moved295).add solved194))
    (Notebook.split 2824 (((Notebook.empty (catalogue 4) cutLedger ranks).add moved299).add solved191)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved298).add moved297).add moved296)))
    (Notebook.split 2870 (Notebook.split 2866 (((Notebook.empty (catalogue 4) cutLedger ranks).add solved188).add solved207)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved315).add moved308).add moved339))
    (Notebook.split 2873 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved338).add moved343).add moved342)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved341).add moved340).add moved345))))
    (Notebook.split 2903 (Notebook.split 2891 (Notebook.split 2883 (((Notebook.empty (catalogue 4) cutLedger ranks).add moved300).add solved217)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved213).add solved226).add solved227))
    (Notebook.split 2898 (((Notebook.empty (catalogue 4) cutLedger ranks).add solved229).add solved211)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved225).add solved222).add moved329)))
    (Notebook.split 2914 (Notebook.split 2905 (((Notebook.empty (catalogue 4) cutLedger ranks).add moved349).add solved230)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved348).add solved228).add moved304))
    (Notebook.split 2922 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved337).add moved328).add moved347)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved346).add moved344).add solved210)))))
    (Notebook.split 2967 (Notebook.split 2946 (Notebook.split 2936 (Notebook.split 2932 (((Notebook.empty (catalogue 4) cutLedger ranks).add solved218).add solved216)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved314).add moved336).add solved224))
    (Notebook.split 2938 (((Notebook.empty (catalogue 4) cutLedger ranks).add solved223).add solved212)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved220).add solved221).add moved303)))
    (Notebook.split 2954 (Notebook.split 2950 (((Notebook.empty (catalogue 4) cutLedger ranks).add moved318).add moved313)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved335).add moved332).add moved324))
    (Notebook.split 2962 ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved307).add moved327).add moved302)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved317).add moved312).add moved334))))
    (Notebook.split 2985 (Notebook.split 2978 (Notebook.split 2970 (((Notebook.empty (catalogue 4) cutLedger ranks).add moved306).add moved323)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved331).add moved326).add moved301))
    (Notebook.split 2982 (((Notebook.empty (catalogue 4) cutLedger ranks).add moved316).add moved311)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved333).add moved322).add moved305)))
    (Notebook.split 2997 (Notebook.split 2993 (((Notebook.empty (catalogue 4) cutLedger ranks).add moved330).add moved325)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved200).add solved214).add moved309))
    (Notebook.split 3000 ((((Notebook.empty (catalogue 4) cutLedger ranks).add solved215).add moved310).add solved219)
    ((((Notebook.empty (catalogue 4) cutLedger ranks).add moved321).add moved320).add moved319)))))

private theorem solved231 : Receipt (catalogue 4) cutLedger ranks entry231.count entry231.edges :=
  earlier231.check entry231 guidedBook 0 (by kernel_check_true) (by kernel_check_true)

theorem completeSearch : Receipt (catalogue 4) cutLedger ranks (catalogue 4).count [] :=
  solved231

#print axioms completeSearch
end Levine.BookPair.ResidualTransfers.Row0004
