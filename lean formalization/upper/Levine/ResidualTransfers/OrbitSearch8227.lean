import Levine.ResidualTransfers.OrbitData8227
import Levine.ResidualTransfers.GuideData8227
import Levine.BookPairGuidedSound

namespace Levine.BookPair.ResidualTransfers.Row8227
open PriceSearch PriceSearch.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def entry0 : SearchPosition :=
  ⟨3, 10, [(1,0,4),(7,0,6),(2,1,3),(4,1,5),(6,1,3)], [0, 3, 5], 1069350912⟩

private def earlier0 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved0 : Receipt (catalogue 8227) cutLedger ranks entry0.count entry0.edges :=
  earlier0.check entry0 guidedBook 33 (by kernel_check_true) (by kernel_check_true)

private def entry1 : SearchPosition :=
  ⟨3, 10, [(1,0,4),(7,0,6),(2,1,3),(4,1,5),(6,1,4)], [0, 3, 5], 1084710912⟩

private def earlier1 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved1 : Receipt (catalogue 8227) cutLedger ranks entry1.count entry1.edges :=
  earlier1.check entry1 guidedBook 37 (by kernel_check_true) (by kernel_check_true)

private def entry2 : SearchPosition :=
  ⟨3, 10, [(1,0,4),(7,0,6),(2,1,3),(4,1,5),(6,1,2)], [0, 3, 5], 1085018112⟩

private def earlier2 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved2 : Receipt (catalogue 8227) cutLedger ranks entry2.count entry2.edges :=
  earlier2.check entry2 guidedBook 35 (by kernel_check_true) (by kernel_check_true)

private theorem moved0 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,3),(4,1,5),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved0

private theorem moved1 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,3),(4,1,5),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved2

private theorem moved2 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,3),(4,1,5),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private def entry3 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,3),(4,1,5)], [0, 3, 5, 6], 932339712⟩

private def earlier3 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 63428809402626308 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved2).add solved0).add solved1)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved0).add moved2).add moved1)

private theorem solved3 : Receipt (catalogue 8227) cutLedger ranks entry3.count entry3.edges :=
  earlier3.check entry3 guidedBook 4 (by kernel_check_true) (by kernel_check_true)

private def entry4 : SearchPosition :=
  ⟨3, 10, [(1,0,4),(7,0,6),(2,1,0),(6,1,7),(4,1,5)], [0, 3, 5], 1081393152⟩

private def earlier4 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved4 : Receipt (catalogue 8227) cutLedger ranks entry4.count entry4.edges :=
  earlier4.check entry4 guidedBook 276 (by kernel_check_true) (by kernel_check_true)

private theorem moved3 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,3),(4,1,0),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved4

private def entry5 : SearchPosition :=
  ⟨3, 10, [(1,0,4),(7,0,6),(2,1,0),(6,1,9),(4,1,5)], [0, 3, 5], 1056940032⟩

private def earlier5 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved5 : Receipt (catalogue 8227) cutLedger ranks entry5.count entry5.edges :=
  earlier5.check entry5 guidedBook 292 (by kernel_check_true) (by kernel_check_true)

private theorem moved4 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,3),(4,1,0),(6,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved5

private def entry6 : SearchPosition :=
  ⟨3, 11, [(1,0,4),(7,0,6),(2,1,3),(4,1,10),(6,1,7)], [0, 3, 5], 1084065792⟩

private def earlier6 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved6 : Receipt (catalogue 8227) cutLedger ranks entry6.count entry6.edges :=
  earlier6.check entry6 guidedBook 81 (by kernel_check_true) (by kernel_check_true)

private def entry7 : SearchPosition :=
  ⟨3, 11, [(1,0,4),(7,0,6),(2,1,3),(4,1,10),(6,1,9)], [0, 3, 5], 1060780032⟩

private def earlier7 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved7 : Receipt (catalogue 8227) cutLedger ranks entry7.count entry7.edges :=
  earlier7.check entry7 guidedBook 84 (by kernel_check_true) (by kernel_check_true)

private def entry8 : SearchPosition :=
  ⟨3, 10, [(1,0,4),(7,0,6),(2,1,3),(4,1,4),(6,1,7)], [0, 3, 5], 1080348672⟩

private def earlier8 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved8 : Receipt (catalogue 8227) cutLedger ranks entry8.count entry8.edges :=
  earlier8.check entry8 guidedBook 105 (by kernel_check_true) (by kernel_check_true)

private def entry9 : SearchPosition :=
  ⟨3, 10, [(1,0,4),(7,0,6),(2,1,3),(4,1,4),(6,1,9)], [0, 3, 5], 1054666752⟩

private def earlier9 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved9 : Receipt (catalogue 8227) cutLedger ranks entry9.count entry9.edges :=
  earlier9.check entry9 guidedBook 107 (by kernel_check_true) (by kernel_check_true)

private def entry10 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,3),(4,1,4)], [0, 3, 5, 6], 877412352⟩

private def earlier10 : Notebook (catalogue 8227) cutLedger ranks :=
  ((Notebook.empty (catalogue 8227) cutLedger ranks).add solved8).add solved9

private theorem solved10 : Receipt (catalogue 8227) cutLedger ranks entry10.count entry10.edges :=
  earlier10.check entry10 guidedBook 104 (by kernel_check_true) (by kernel_check_true)

private def entry11 : SearchPosition :=
  ⟨3, 10, [(1,0,4),(7,0,6),(2,1,2),(6,1,7),(4,1,5)], [0, 3, 5], 1080963072⟩

private def earlier11 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved11 : Receipt (catalogue 8227) cutLedger ranks entry11.count entry11.edges :=
  earlier11.check entry11 guidedBook 368 (by kernel_check_true) (by kernel_check_true)

private theorem moved5 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,3),(4,1,2),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved11

private def entry12 : SearchPosition :=
  ⟨3, 10, [(1,0,4),(7,0,6),(2,1,2),(6,1,9),(4,1,5)], [0, 3, 5], 1056940032⟩

private def earlier12 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved12 : Receipt (catalogue 8227) cutLedger ranks entry12.count entry12.edges :=
  earlier12.check entry12 guidedBook 386 (by kernel_check_true) (by kernel_check_true)

private theorem moved6 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,3),(4,1,2),(6,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved12

private def entry13 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,3),(4,1,2)], [0, 3, 5, 6], 877596672⟩

private def earlier13 : Notebook (catalogue 8227) cutLedger ranks :=
  ((Notebook.empty (catalogue 8227) cutLedger ranks).add moved5).add moved6

private theorem solved13 : Receipt (catalogue 8227) cutLedger ranks entry13.count entry13.edges :=
  earlier13.check entry13 guidedBook 95 (by kernel_check_true) (by kernel_check_true)

private def entry14 : SearchPosition :=
  ⟨3, 10, [(1,0,4),(7,0,6),(2,1,3),(4,1,9),(6,1,7)], [0, 3, 5], 1077460992⟩

private def earlier14 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved14 : Receipt (catalogue 8227) cutLedger ranks entry14.count entry14.edges :=
  earlier14.check entry14 guidedBook 130 (by kernel_check_true) (by kernel_check_true)

private def entry15 : SearchPosition :=
  ⟨3, 10, [(1,0,4),(7,0,6),(2,1,3),(4,1,9),(6,1,9)], [0, 3, 5], 1047232512⟩

private def earlier15 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved15 : Receipt (catalogue 8227) cutLedger ranks entry15.count entry15.edges :=
  earlier15.check entry15 guidedBook 132 (by kernel_check_true) (by kernel_check_true)

private def entry16 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,3),(4,4,5)], [0, 3, 5, 6], 825925632⟩

private def earlier16 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved16 : Receipt (catalogue 8227) cutLedger ranks entry16.count entry16.edges :=
  earlier16.check entry16 guidedBook 193 (by kernel_check_true) (by kernel_check_true)

private def entry17 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,3),(4,2,5)], [0, 3, 5, 6], 825434112⟩

private def earlier17 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved17 : Receipt (catalogue 8227) cutLedger ranks entry17.count entry17.edges :=
  earlier17.check entry17 guidedBook 186 (by kernel_check_true) (by kernel_check_true)

private theorem moved7 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,3),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved13

private theorem moved8 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,3),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved10

private theorem moved9 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,3),(4,8,5)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved17

private theorem moved10 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,3),(4,6,5)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved16

private def entry18 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,6),(2,1,3)], [0, 3, 4, 5, 6], 715702272⟩

private def earlier18 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 27258093318404 (Notebook.split 26579488485636 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved13).add solved10).add solved3)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved8).add moved7).add solved17).add solved16))
    (Notebook.split 63464036724388100 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved10).add moved9).add moved3).add solved14)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved6).add moved4).add solved15).add solved7))

private theorem solved18 : Receipt (catalogue 8227) cutLedger ranks entry18.count entry18.edges :=
  earlier18.check entry18 guidedBook 3 (by kernel_check_true) (by kernel_check_true)

private def entry19 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,7),(6,1,4)], [0, 3, 4, 5], 834152448⟩

private def earlier19 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved19 : Receipt (catalogue 8227) cutLedger ranks entry19.count entry19.edges :=
  earlier19.check entry19 guidedBook 263 (by kernel_check_true) (by kernel_check_true)

private def entry20 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,7),(6,1,2)], [0, 3, 4, 5], 834121728⟩

private def earlier20 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved20 : Receipt (catalogue 8227) cutLedger ranks entry20.count entry20.edges :=
  earlier20.check entry20 guidedBook 261 (by kernel_check_true) (by kernel_check_true)

private theorem moved11 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,7),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved20

private theorem moved12 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,7),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved19

private def entry21 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,6),(2,1,7)], [0, 3, 4, 5, 6], 665935872⟩

private def earlier21 : Notebook (catalogue 8227) cutLedger ranks :=
  ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved20).add solved19).add moved12).add moved11

private theorem solved21 : Receipt (catalogue 8227) cutLedger ranks entry21.count entry21.edges :=
  earlier21.check entry21 guidedBook 229 (by kernel_check_true) (by kernel_check_true)

private def entry22 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,0),(6,1,4)], [0, 3, 4, 5], 819714048⟩

private def earlier22 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved22 : Receipt (catalogue 8227) cutLedger ranks entry22.count entry22.edges :=
  earlier22.check entry22 guidedBook 312 (by kernel_check_true) (by kernel_check_true)

private def entry23 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,0),(6,1,2)], [0, 3, 4, 5], 822263808⟩

private def earlier23 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved23 : Receipt (catalogue 8227) cutLedger ranks entry23.count entry23.edges :=
  earlier23.check entry23 guidedBook 310 (by kernel_check_true) (by kernel_check_true)

private theorem moved13 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,0),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved23

private theorem moved14 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,0),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved22

private theorem moved15 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,0,6),(2,1,10),(6,1,7),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved6

private theorem moved16 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,0,6),(2,1,10),(6,1,9),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved7

private def entry24 : SearchPosition :=
  ⟨4, 11, [(1,0,4),(7,0,6),(2,1,10),(6,1,4)], [0, 3, 4, 5], 827455488⟩

private def earlier24 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved24 : Receipt (catalogue 8227) cutLedger ranks entry24.count entry24.edges :=
  earlier24.check entry24 guidedBook 360 (by kernel_check_true) (by kernel_check_true)

private def entry25 : SearchPosition :=
  ⟨4, 11, [(1,0,4),(7,0,6),(2,1,10),(6,1,2)], [0, 3, 4, 5], 828622848⟩

private def earlier25 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved25 : Receipt (catalogue 8227) cutLedger ranks entry25.count entry25.edges :=
  earlier25.check entry25 guidedBook 358 (by kernel_check_true) (by kernel_check_true)

private theorem moved17 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,0,6),(2,1,10),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved25

private theorem moved18 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,0,6),(2,1,10),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved24

private def entry26 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,6),(2,1,10)], [0, 3, 4, 5, 6], 664891392⟩

private def earlier26 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 30994744226052 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved25).add solved24).add moved18)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved17).add moved15).add moved16)

private theorem solved26 : Receipt (catalogue 8227) cutLedger ranks entry26.count entry26.edges :=
  earlier26.check entry26 guidedBook 316 (by kernel_check_true) (by kernel_check_true)

private theorem moved19 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,6),(6,1,7),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved8

private theorem moved20 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,4),(6,1,9),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved9

private def entry27 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,4),(6,1,9)], [0, 3, 4, 5], 849948672⟩

private def earlier27 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved20

private theorem solved27 : Receipt (catalogue 8227) cutLedger ranks entry27.count entry27.edges :=
  earlier27.check entry27 guidedBook 6429 (by kernel_check_true) (by kernel_check_true)

private theorem moved21 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,6),(6,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved27

private def entry28 : SearchPosition :=
  ⟨4, 11, [(1,0,4),(7,0,6),(2,1,4),(6,1,10)], [0, 3, 4, 5], 830788608⟩

private def earlier28 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved28 : Receipt (catalogue 8227) cutLedger ranks entry28.count entry28.edges :=
  earlier28.check entry28 guidedBook 6439 (by kernel_check_true) (by kernel_check_true)

private theorem moved22 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,0,6),(2,1,6),(6,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved28

private def entry29 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,4),(6,1,3)], [0, 3, 4, 5], 828991488⟩

private def earlier29 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved29 : Receipt (catalogue 8227) cutLedger ranks entry29.count entry29.edges :=
  earlier29.check entry29 guidedBook 6443 (by kernel_check_true) (by kernel_check_true)

private theorem moved23 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,6),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved29

private def entry30 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,4),(6,1,2)], [0, 3, 4, 5], 823922688⟩

private def earlier30 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved30 : Receipt (catalogue 8227) cutLedger ranks entry30.count entry30.edges :=
  earlier30.check entry30 guidedBook 6445 (by kernel_check_true) (by kernel_check_true)

private theorem moved24 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,6),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved30

private def entry31 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,4),(6,1,4)], [0, 3, 4, 5], 819406848⟩

private def earlier31 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved31 : Receipt (catalogue 8227) cutLedger ranks entry31.count entry31.edges :=
  earlier31.check entry31 guidedBook 6447 (by kernel_check_true) (by kernel_check_true)

private theorem moved25 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,6),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved31

private def entry32 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,4),(6,1,6)], [0, 3, 4, 5], 819468288⟩

private def earlier32 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved32 : Receipt (catalogue 8227) cutLedger ranks entry32.count entry32.edges :=
  earlier32.check entry32 guidedBook 6449 (by kernel_check_true) (by kernel_check_true)

private theorem moved26 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,6),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved32

private def entry33 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,4),(6,1,8)], [0, 3, 4, 5], 825335808⟩

private def earlier33 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved33 : Receipt (catalogue 8227) cutLedger ranks entry33.count entry33.edges :=
  earlier33.check entry33 guidedBook 6451 (by kernel_check_true) (by kernel_check_true)

private theorem moved27 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,6),(6,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved33

private def entry34 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,6),(2,1,6)], [0, 3, 4, 5, 6], 660774912⟩

private def earlier34 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 30994727448836 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved27).add moved23).add moved26).add moved25)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved24).add moved21).add moved22).add moved19)

private theorem solved34 : Receipt (catalogue 8227) cutLedger ranks entry34.count entry34.edges :=
  earlier34.check entry34 guidedBook 416 (by kernel_check_true) (by kernel_check_true)

private def entry35 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,6),(2,1,2)], [0, 3, 4, 5, 6], 661327872⟩

private def earlier35 : Notebook (catalogue 8227) cutLedger ranks :=
  ((Notebook.empty (catalogue 8227) cutLedger ranks).add solved11).add solved12

private theorem solved35 : Receipt (catalogue 8227) cutLedger ranks entry35.count entry35.edges :=
  earlier35.check entry35 guidedBook 366 (by kernel_check_true) (by kernel_check_true)

private theorem moved28 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,9),(6,1,7),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved14

private theorem moved29 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,9),(6,1,9),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved15

private def entry36 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,9),(6,1,4)], [0, 3, 4, 5], 819529728⟩

private def earlier36 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved36 : Receipt (catalogue 8227) cutLedger ranks entry36.count entry36.edges :=
  earlier36.check entry36 guidedBook 502 (by kernel_check_true) (by kernel_check_true)

private def entry37 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,6),(2,1,9),(6,1,2)], [0, 3, 4, 5], 822847488⟩

private def earlier37 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved37 : Receipt (catalogue 8227) cutLedger ranks entry37.count entry37.edges :=
  earlier37.check entry37 guidedBook 500 (by kernel_check_true) (by kernel_check_true)

private theorem moved30 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,9),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved37

private theorem moved31 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,9),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved36

private def entry38 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,6),(2,4,3)], [0, 3, 4, 5, 6], 607137792⟩

private def earlier38 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved38 : Receipt (catalogue 8227) cutLedger ranks entry38.count entry38.edges :=
  earlier38.check entry38 guidedBook 637 (by kernel_check_true) (by kernel_check_true)

private def entry39 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,6),(2,2,3)], [0, 3, 4, 5, 6], 606339072⟩

private def earlier39 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved39 : Receipt (catalogue 8227) cutLedger ranks entry39.count entry39.edges :=
  earlier39.check entry39 guidedBook 620 (by kernel_check_true) (by kernel_check_true)

private def entry40 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,6),(2,9,2)], [0, 3, 4, 5, 6], 553869312⟩

private def earlier40 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved40 : Receipt (catalogue 8227) cutLedger ranks entry40.count entry40.edges :=
  earlier40.check entry40 guidedBook 659 (by kernel_check_true) (by kernel_check_true)

private def entry41 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,6),(2,10,2)], [0, 3, 4, 5, 6], 553746432⟩

private def earlier41 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved41 : Receipt (catalogue 8227) cutLedger ranks entry41.count entry41.edges :=
  earlier41.check entry41 guidedBook 670 (by kernel_check_true) (by kernel_check_true)

private def entry42 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,6),(2,4,2)], [0, 3, 4, 5, 6], 556081152⟩

private def earlier42 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved42 : Receipt (catalogue 8227) cutLedger ranks entry42.count entry42.edges :=
  earlier42.check entry42 guidedBook 697 (by kernel_check_true) (by kernel_check_true)

private def entry43 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,6),(2,4,8)], [0, 3, 4, 5, 6], 550490112⟩

private def earlier43 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved43 : Receipt (catalogue 8227) cutLedger ranks entry43.count entry43.edges :=
  earlier43.check entry43 guidedBook 716 (by kernel_check_true) (by kernel_check_true)

private def entry44 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,6),(2,1,0)], [0, 3, 4, 5, 6], 659607552⟩

private def earlier44 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 30994702283012 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved23).add solved22).add moved14)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved13).add solved4).add solved5)

private theorem solved44 : Receipt (catalogue 8227) cutLedger ranks entry44.count entry44.edges :=
  earlier44.check entry44 guidedBook 274 (by kernel_check_true) (by kernel_check_true)

private def entry45 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,6),(2,1,9)], [0, 3, 4, 5, 6], 660897792⟩

private def earlier45 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 30994740031748 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved37).add solved36).add moved31)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved30).add moved28).add moved29)

private theorem solved45 : Receipt (catalogue 8227) cutLedger ranks entry45.count entry45.edges :=
  earlier45.check entry45 guidedBook 474 (by kernel_check_true) (by kernel_check_true)

private def entry46 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,6),(2,1,5)], [0, 3, 4, 5, 6], 657948672⟩

private def earlier46 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved46 : Receipt (catalogue 8227) cutLedger ranks entry46.count entry46.edges :=
  earlier46.check entry46 guidedBook 437 (by kernel_check_true) (by kernel_check_true)

private def entry47 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,6),(2,10,3)], [0, 3, 4, 5, 6], 614172672⟩

private def earlier47 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved47 : Receipt (catalogue 8227) cutLedger ranks entry47.count entry47.edges :=
  earlier47.check entry47 guidedBook 508 (by kernel_check_true) (by kernel_check_true)

private theorem moved32 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved35

private theorem moved33 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved34

private theorem moved34 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,8,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved39

private theorem moved35 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,6,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved38

private theorem moved36 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,9,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved40

private theorem moved37 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,0,6),(2,10,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved41

private theorem moved38 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,6,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved42

private theorem moved39 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,6),(2,6,2)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved43

private def entry48 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,0,6)], [0, 2, 3, 4, 5, 6], 487391232⟩

private def earlier48 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 11017924868 (Notebook.split 10833375492 (Notebook.split 10820792580 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved44).add solved35)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved18).add moved33).add solved46))
    (Notebook.split 10845958404 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved34).add solved21).add moved32)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved45).add solved26).add solved39)))
    (Notebook.split 11290554628 (Notebook.split 11152142596 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved42).add solved38).add solved43)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved39).add moved35).add moved38))
    (Notebook.split 11420578052 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved34).add solved40).add moved36)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved41).add solved47).add moved37)))

private theorem solved48 : Receipt (catalogue 8227) cutLedger ranks entry48.count entry48.edges :=
  earlier48.check entry48 guidedBook 2 (by kernel_check_true) (by kernel_check_true)

private def entry49 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,9),(6,1,7)], [0, 2, 3, 4, 5], 657457152⟩

private def earlier49 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved49 : Receipt (catalogue 8227) cutLedger ranks entry49.count entry49.edges :=
  earlier49.check entry49 guidedBook 752 (by kernel_check_true) (by kernel_check_true)

private def entry50 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,9),(6,1,5)], [0, 2, 3, 4, 5], 623566848⟩

private def earlier50 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved50 : Receipt (catalogue 8227) cutLedger ranks entry50.count entry50.edges :=
  earlier50.check entry50 guidedBook 861 (by kernel_check_true) (by kernel_check_true)

private def entry51 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,9),(6,1,2)], [0, 2, 3, 4, 5], 615616512⟩

private def earlier51 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved51 : Receipt (catalogue 8227) cutLedger ranks entry51.count entry51.edges :=
  earlier51.check entry51 guidedBook 872 (by kernel_check_true) (by kernel_check_true)

private theorem moved40 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,9),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved50

private theorem moved41 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,9),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved51

private def entry52 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,0,9)], [0, 2, 3, 4, 5, 6], 437440512⟩

private def earlier52 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 15124154628 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved51).add moved40)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved50).add solved49).add moved41)

private theorem solved52 : Receipt (catalogue 8227) cutLedger ranks entry52.count entry52.edges :=
  earlier52.check entry52 guidedBook 751 (by kernel_check_true) (by kernel_check_true)

private def entry53 : SearchPosition :=
  ⟨3, 11, [(1,0,2),(6,1,7),(7,0,6),(3,0,2),(5,0,10)], [0, 2, 4], 1036612608⟩

private def earlier53 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved53 : Receipt (catalogue 8227) cutLedger ranks entry53.count entry53.edges :=
  earlier53.check entry53 guidedBook 3638 (by kernel_check_true) (by kernel_check_true)

private theorem moved42 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,0,10),(6,1,7),(3,0,2),(5,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved53

private def entry54 : SearchPosition :=
  ⟨4, 11, [(1,0,10),(6,1,7),(7,0,6),(3,0,10)], [0, 2, 4, 5], 825596928⟩

private def earlier54 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved54 : Receipt (catalogue 8227) cutLedger ranks entry54.count entry54.edges :=
  earlier54.check entry54 guidedBook 6459 (by kernel_check_true) (by kernel_check_true)

private theorem moved43 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,0,10),(6,1,7),(3,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved54

private def entry55 : SearchPosition :=
  ⟨4, 11, [(1,0,10),(6,1,7),(7,0,6),(3,0,4)], [0, 2, 4, 5], 829728768⟩

private def earlier55 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved55 : Receipt (catalogue 8227) cutLedger ranks entry55.count entry55.edges :=
  earlier55.check entry55 guidedBook 6461 (by kernel_check_true) (by kernel_check_true)

private theorem moved44 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,0,10),(6,1,7),(3,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved55

private def entry56 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,10),(6,1,7)], [0, 2, 3, 4, 5], 658286592⟩

private def earlier56 : Notebook (catalogue 8227) cutLedger ranks :=
  (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved44).add moved43).add moved42

private theorem solved56 : Receipt (catalogue 8227) cutLedger ranks entry56.count entry56.edges :=
  earlier56.check entry56 guidedBook 980 (by kernel_check_true) (by kernel_check_true)

private def entry57 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,10),(6,1,9)], [0, 2, 3, 4, 5], 646060032⟩

private def earlier57 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved57 : Receipt (catalogue 8227) cutLedger ranks entry57.count entry57.edges :=
  earlier57.check entry57 guidedBook 1044 (by kernel_check_true) (by kernel_check_true)

private def entry58 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,10),(6,1,10)], [0, 2, 3, 4, 5], 616823808⟩

private def earlier58 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved58 : Receipt (catalogue 8227) cutLedger ranks entry58.count entry58.edges :=
  earlier58.check entry58 guidedBook 1080 (by kernel_check_true) (by kernel_check_true)

private def entry59 : SearchPosition :=
  ⟨5, 12, [(1,0,4),(7,0,10),(6,1,11)], [0, 2, 3, 4, 5], 621116928⟩

private def earlier59 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved59 : Receipt (catalogue 8227) cutLedger ranks entry59.count entry59.edges :=
  earlier59.check entry59 guidedBook 1107 (by kernel_check_true) (by kernel_check_true)

private def entry60 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,10),(6,1,5)], [0, 2, 3, 4, 5], 622030848⟩

private def earlier60 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved60 : Receipt (catalogue 8227) cutLedger ranks entry60.count entry60.edges :=
  earlier60.check entry60 guidedBook 1139 (by kernel_check_true) (by kernel_check_true)

private def entry61 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,10),(6,1,2)], [0, 2, 3, 4, 5], 614197248⟩

private def earlier61 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved61 : Receipt (catalogue 8227) cutLedger ranks entry61.count entry61.edges :=
  earlier61.check entry61 guidedBook 1153 (by kernel_check_true) (by kernel_check_true)

private def entry62 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,10),(6,1,6)], [0, 2, 3, 4, 5], 617269248⟩

private def earlier62 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved62 : Receipt (catalogue 8227) cutLedger ranks entry62.count entry62.edges :=
  earlier62.check entry62 guidedBook 1203 (by kernel_check_true) (by kernel_check_true)

private def entry63 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,10),(6,1,4)], [0, 2, 3, 4, 5], 613106688⟩

private def earlier63 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved63 : Receipt (catalogue 8227) cutLedger ranks entry63.count entry63.edges :=
  earlier63.check entry63 guidedBook 1178 (by kernel_check_true) (by kernel_check_true)

private def entry64 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,10),(6,1,0)], [0, 2, 3, 4, 5], 600735744⟩

private def earlier64 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved64 : Receipt (catalogue 8227) cutLedger ranks entry64.count entry64.edges :=
  earlier64.check entry64 guidedBook 1228 (by kernel_check_true) (by kernel_check_true)

private def entry65 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,10),(6,0,7)], [0, 2, 3, 4, 5], 548984832⟩

private def earlier65 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved65 : Receipt (catalogue 8227) cutLedger ranks entry65.count entry65.edges :=
  earlier65.check entry65 guidedBook 1237 (by kernel_check_true) (by kernel_check_true)

private def entry66 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,10),(6,10,7)], [0, 2, 3, 4, 5], 540100608⟩

private def earlier66 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved66 : Receipt (catalogue 8227) cutLedger ranks entry66.count entry66.edges :=
  earlier66.check entry66 guidedBook 1240 (by kernel_check_true) (by kernel_check_true)

private def entry67 : SearchPosition :=
  ⟨5, 12, [(1,0,4),(7,0,10),(6,11,7)], [0, 2, 3, 4, 5], 539831808⟩

private def earlier67 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved67 : Receipt (catalogue 8227) cutLedger ranks entry67.count entry67.edges :=
  earlier67.check entry67 guidedBook 1242 (by kernel_check_true) (by kernel_check_true)

private def entry68 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,10),(6,3,7)], [0, 2, 3, 4, 5], 535753728⟩

private def earlier68 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved68 : Receipt (catalogue 8227) cutLedger ranks entry68.count entry68.edges :=
  earlier68.check entry68 guidedBook 1246 (by kernel_check_true) (by kernel_check_true)

private def entry69 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,10),(6,6,7)], [0, 2, 3, 4, 5], 538426368⟩

private def earlier69 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved69 : Receipt (catalogue 8227) cutLedger ranks entry69.count entry69.edges :=
  earlier69.check entry69 guidedBook 1258 (by kernel_check_true) (by kernel_check_true)

private def entry70 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,10),(6,4,7)], [0, 2, 3, 4, 5], 538288128⟩

private def earlier70 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved70 : Receipt (catalogue 8227) cutLedger ranks entry70.count entry70.edges :=
  earlier70.check entry70 guidedBook 1256 (by kernel_check_true) (by kernel_check_true)

private theorem moved45 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,0,10),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved60

private theorem moved46 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,0,10),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved61

private theorem moved47 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,0,10),(6,5,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved68

private def entry71 : SearchPosition :=
  ⟨6, 11, [(1,0,4),(7,0,10)], [0, 2, 3, 4, 5, 6], 443768832⟩

private def earlier71 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 15140933892 (Notebook.split 15119962372 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved65).add solved64).add solved61).add moved45)
    (Notebook.split 15128350980 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved63).add solved60)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved62).add solved56).add moved46)))
    (Notebook.split 15333871876 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved57).add solved58).add solved59).add solved68)
    (Notebook.split 15468089604 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved70).add moved47)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved69).add solved66).add solved67)))

private theorem solved71 : Receipt (catalogue 8227) cutLedger ranks entry71.count entry71.edges :=
  earlier71.check entry71 guidedBook 979 (by kernel_check_true) (by kernel_check_true)

private def entry72 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,7),(7,0,6)], [0, 2, 3, 4, 5], 658624512⟩

private def earlier72 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add solved53

private theorem solved72 : Receipt (catalogue 8227) cutLedger ranks entry72.count entry72.edges :=
  earlier72.check entry72 guidedBook 3632 (by kernel_check_true) (by kernel_check_true)

private theorem moved48 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,8),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved72

private def entry73 : SearchPosition :=
  ⟨3, 10, [(1,0,4),(7,0,8),(6,1,9),(3,0,2),(5,0,8)], [0, 2, 4], 1055465472⟩

private def earlier73 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved73 : Receipt (catalogue 8227) cutLedger ranks entry73.count entry73.edges :=
  earlier73.check entry73 guidedBook 6467 (by kernel_check_true) (by kernel_check_true)

private theorem moved49 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,2),(6,1,9),(3,0,2),(5,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved73

private def entry74 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,2),(6,1,9)], [0, 2, 3, 4, 5], 647442432⟩

private def earlier74 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved49

private theorem solved74 : Receipt (catalogue 8227) cutLedger ranks entry74.count entry74.edges :=
  earlier74.check entry74 guidedBook 6468 (by kernel_check_true) (by kernel_check_true)

private theorem moved50 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,8),(6,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved74

private def entry75 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(6,1,10),(7,0,6)], [0, 2, 3, 4, 5], 621539328⟩

private def earlier75 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved75 : Receipt (catalogue 8227) cutLedger ranks entry75.count entry75.edges :=
  earlier75.check entry75 guidedBook 3897 (by kernel_check_true) (by kernel_check_true)

private theorem moved51 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,0,8),(6,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved75

private def entry76 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,5),(7,0,6)], [0, 2, 3, 4, 5], 623960064⟩

private def earlier76 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved76 : Receipt (catalogue 8227) cutLedger ranks entry76.count entry76.edges :=
  earlier76.check entry76 guidedBook 3973 (by kernel_check_true) (by kernel_check_true)

private theorem moved52 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,8),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved76

private def entry77 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,3),(7,0,6)], [0, 2, 3, 4, 5], 621502464⟩

private def earlier77 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved77 : Receipt (catalogue 8227) cutLedger ranks entry77.count entry77.edges :=
  earlier77.check entry77 guidedBook 3938 (by kernel_check_true) (by kernel_check_true)

private theorem moved53 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,8),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved77

private def entry78 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,2),(7,0,6)], [0, 2, 3, 4, 5], 610326528⟩

private def earlier78 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved78 : Receipt (catalogue 8227) cutLedger ranks entry78.count entry78.edges :=
  earlier78.check entry78 guidedBook 4005 (by kernel_check_true) (by kernel_check_true)

private theorem moved54 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,8),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved78

private def entry79 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,4),(7,0,6)], [0, 2, 3, 4, 5], 617693184⟩

private def earlier79 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved79 : Receipt (catalogue 8227) cutLedger ranks entry79.count entry79.edges :=
  earlier79.check entry79 guidedBook 4035 (by kernel_check_true) (by kernel_check_true)

private theorem moved55 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,8),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved79

private def entry80 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,6),(7,0,6)], [0, 2, 3, 4, 5], 611303424⟩

private def earlier80 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved80 : Receipt (catalogue 8227) cutLedger ranks entry80.count entry80.edges :=
  earlier80.check entry80 guidedBook 4068 (by kernel_check_true) (by kernel_check_true)

private theorem moved56 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,8),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved80

private def entry81 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,8),(7,0,6)], [0, 2, 3, 4, 5], 614750208⟩

private def earlier81 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved81 : Receipt (catalogue 8227) cutLedger ranks entry81.count entry81.edges :=
  earlier81.check entry81 guidedBook 4095 (by kernel_check_true) (by kernel_check_true)

private theorem moved57 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,8),(6,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved81

private def entry82 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,0),(7,0,6)], [0, 2, 3, 4, 5], 599384064⟩

private def earlier82 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved82 : Receipt (catalogue 8227) cutLedger ranks entry82.count entry82.edges :=
  earlier82.check entry82 guidedBook 4128 (by kernel_check_true) (by kernel_check_true)

private theorem moved58 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,8),(6,1,0)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved82

private def entry83 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,0,8)], [0, 2, 3, 4, 5, 6], 441987072⟩

private def earlier83 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 15128346884 (Notebook.split 15115763972 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved58).add moved57)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved53).add moved56).add moved52))
    (Notebook.split 15136735492 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved55).add moved48)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved54).add moved50).add moved51))

private theorem solved83 : Receipt (catalogue 8227) cutLedger ranks entry83.count entry83.edges :=
  earlier83.check entry83 guidedBook 1295 (by kernel_check_true) (by kernel_check_true)

private def entry84 : SearchPosition :=
  ⟨3, 10, [(1,0,4),(7,0,3),(6,1,7),(3,0,2),(5,0,8)], [0, 2, 4], 1080963072⟩

private def earlier84 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved84 : Receipt (catalogue 8227) cutLedger ranks entry84.count entry84.edges :=
  earlier84.check entry84 guidedBook 6501 (by kernel_check_true) (by kernel_check_true)

private theorem moved59 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,5),(6,1,7),(3,0,2),(5,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved84

private def entry85 : SearchPosition :=
  ⟨3, 10, [(1,0,1),(7,0,6),(6,1,7),(3,0,2),(5,0,5)], [0, 2, 4], 1042096128⟩

private def earlier85 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved85 : Receipt (catalogue 8227) cutLedger ranks entry85.count entry85.edges :=
  earlier85.check entry85 guidedBook 2293 (by kernel_check_true) (by kernel_check_true)

private theorem moved60 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,5),(6,1,7),(3,0,1),(5,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved85

private def entry86 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,5),(6,1,7)], [0, 2, 3, 4, 5], 652541952⟩

private def earlier86 : Notebook (catalogue 8227) cutLedger ranks :=
  ((Notebook.empty (catalogue 8227) cutLedger ranks).add moved60).add moved59

private theorem solved86 : Receipt (catalogue 8227) cutLedger ranks entry86.count entry86.edges :=
  earlier86.check entry86 guidedBook 1328 (by kernel_check_true) (by kernel_check_true)

private def entry87 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,5),(6,1,5)], [0, 2, 3, 4, 5], 611309568⟩

private def earlier87 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved87 : Receipt (catalogue 8227) cutLedger ranks entry87.count entry87.edges :=
  earlier87.check entry87 guidedBook 1376 (by kernel_check_true) (by kernel_check_true)

private def entry88 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,5),(6,1,0)], [0, 2, 3, 4, 5], 591464448⟩

private def earlier88 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved88 : Receipt (catalogue 8227) cutLedger ranks entry88.count entry88.edges :=
  earlier88.check entry88 guidedBook 1385 (by kernel_check_true) (by kernel_check_true)

private def entry89 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,3),(6,1,9)], [0, 2, 3, 4, 5], 640806912⟩

private def earlier89 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved89 : Receipt (catalogue 8227) cutLedger ranks entry89.count entry89.edges :=
  earlier89.check entry89 guidedBook 6503 (by kernel_check_true) (by kernel_check_true)

private theorem moved61 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,5),(6,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved89

private def entry90 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(6,1,10),(7,0,6)], [0, 2, 3, 4, 5], 614688768⟩

private def earlier90 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved90 : Receipt (catalogue 8227) cutLedger ranks entry90.count entry90.edges :=
  earlier90.check entry90 guidedBook 6535 (by kernel_check_true) (by kernel_check_true)

private theorem moved62 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,0,5),(6,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved90

private def entry91 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,5),(7,0,6)], [0, 2, 3, 4, 5], 615733248⟩

private def earlier91 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved91 : Receipt (catalogue 8227) cutLedger ranks entry91.count entry91.edges :=
  earlier91.check entry91 guidedBook 6559 (by kernel_check_true) (by kernel_check_true)

private theorem moved63 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,5),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved91

private def entry92 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,8),(7,0,6)], [0, 2, 3, 4, 5], 611401728⟩

private def earlier92 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved92 : Receipt (catalogue 8227) cutLedger ranks entry92.count entry92.edges :=
  earlier92.check entry92 guidedBook 6570 (by kernel_check_true) (by kernel_check_true)

private theorem moved64 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,5),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved92

private def entry93 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,4),(7,0,6)], [0, 2, 3, 4, 5], 608759808⟩

private def earlier93 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved93 : Receipt (catalogue 8227) cutLedger ranks entry93.count entry93.edges :=
  earlier93.check entry93 guidedBook 6585 (by kernel_check_true) (by kernel_check_true)

private theorem moved65 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,5),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved93

private def entry94 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,6),(7,0,6)], [0, 2, 3, 4, 5], 605810688⟩

private def earlier94 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved94 : Receipt (catalogue 8227) cutLedger ranks entry94.count entry94.edges :=
  earlier94.check entry94 guidedBook 6599 (by kernel_check_true) (by kernel_check_true)

private theorem moved66 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,5),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved94

private def entry95 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,2),(7,0,6)], [0, 2, 3, 4, 5], 608329728⟩

private def earlier95 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved95 : Receipt (catalogue 8227) cutLedger ranks entry95.count entry95.edges :=
  earlier95.check entry95 guidedBook 6614 (by kernel_check_true) (by kernel_check_true)

private theorem moved67 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,5),(6,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved95

private def entry96 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,0,7),(7,0,6)], [0, 2, 3, 4, 5], 545722368⟩

private def earlier96 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved96 : Receipt (catalogue 8227) cutLedger ranks entry96.count entry96.edges :=
  earlier96.check entry96 guidedBook 6628 (by kernel_check_true) (by kernel_check_true)

private theorem moved68 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,5),(6,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved96

private def entry97 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,0,5)], [0, 2, 3, 4, 5, 6], 438177792⟩

private def earlier97 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 15124146436 (Notebook.split 15111563524 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved68).add solved88)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved67).add moved63).add moved66))
    (Notebook.split 15136729348 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved87).add moved65).add solved86)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved64).add moved61).add moved62))

private theorem solved97 : Receipt (catalogue 8227) cutLedger ranks entry97.count entry97.edges :=
  earlier97.check entry97 guidedBook 1327 (by kernel_check_true) (by kernel_check_true)

private def entry98 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,4),(6,1,7)], [0, 2, 3, 4, 5], 617213952⟩

private def earlier98 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved98 : Receipt (catalogue 8227) cutLedger ranks entry98.count entry98.edges :=
  earlier98.check entry98 guidedBook 1415 (by kernel_check_true) (by kernel_check_true)

private def entry99 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,4),(6,1,9)], [0, 2, 3, 4, 5], 607506432⟩

private def earlier99 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved99 : Receipt (catalogue 8227) cutLedger ranks entry99.count entry99.edges :=
  earlier99.check entry99 guidedBook 1444 (by kernel_check_true) (by kernel_check_true)

private def entry100 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,4),(6,1,10)], [0, 2, 3, 4, 5], 579222528⟩

private def earlier100 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved100 : Receipt (catalogue 8227) cutLedger ranks entry100.count entry100.edges :=
  earlier100.check entry100 guidedBook 1466 (by kernel_check_true) (by kernel_check_true)

private def entry101 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,4),(6,1,5)], [0, 2, 3, 4, 5], 579268608⟩

private def earlier101 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved101 : Receipt (catalogue 8227) cutLedger ranks entry101.count entry101.edges :=
  earlier101.check entry101 guidedBook 1469 (by kernel_check_true) (by kernel_check_true)

private def entry102 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,4),(6,1,2)], [0, 2, 3, 4, 5], 572571648⟩

private def earlier102 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved102 : Receipt (catalogue 8227) cutLedger ranks entry102.count entry102.edges :=
  earlier102.check entry102 guidedBook 1472 (by kernel_check_true) (by kernel_check_true)

private def entry103 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,4),(6,1,6)], [0, 2, 3, 4, 5], 575244288⟩

private def earlier103 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved103 : Receipt (catalogue 8227) cutLedger ranks entry103.count entry103.edges :=
  earlier103.check entry103 guidedBook 1478 (by kernel_check_true) (by kernel_check_true)

private def entry104 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,4),(6,1,4)], [0, 2, 3, 4, 5], 565837824⟩

private def earlier104 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved104 : Receipt (catalogue 8227) cutLedger ranks entry104.count entry104.edges :=
  earlier104.check entry104 guidedBook 1475 (by kernel_check_true) (by kernel_check_true)

private def entry105 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,4),(6,1,0)], [0, 2, 3, 4, 5], 561481728⟩

private def earlier105 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved105 : Receipt (catalogue 8227) cutLedger ranks entry105.count entry105.edges :=
  earlier105.check entry105 guidedBook 1481 (by kernel_check_true) (by kernel_check_true)

private theorem moved69 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,4),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved101

private theorem moved70 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,4),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved102

private def entry106 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,0,4)], [0, 2, 3, 4, 5, 6], 415383552⟩

private def earlier106 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 15128338692 (Notebook.split 15115755780 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved105).add solved102)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved69).add solved104).add solved101))
    (Notebook.split 15136727300 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved103).add solved98)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved70).add solved99).add solved100))

private theorem solved106 : Receipt (catalogue 8227) cutLedger ranks entry106.count entry106.edges :=
  earlier106.check entry106 guidedBook 1414 (by kernel_check_true) (by kernel_check_true)

private def entry107 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,7),(6,1,7)], [0, 2, 3, 4, 5], 652541952⟩

private def earlier107 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved107 : Receipt (catalogue 8227) cutLedger ranks entry107.count entry107.edges :=
  earlier107.check entry107 guidedBook 1501 (by kernel_check_true) (by kernel_check_true)

private def entry108 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,0,7),(6,1,10)], [0, 2, 3, 4, 5], 618467328⟩

private def earlier108 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved108 : Receipt (catalogue 8227) cutLedger ranks entry108.count entry108.edges :=
  earlier108.check entry108 guidedBook 1546 (by kernel_check_true) (by kernel_check_true)

private def entry109 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,7),(6,1,5)], [0, 2, 3, 4, 5], 619266048⟩

private def earlier109 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved109 : Receipt (catalogue 8227) cutLedger ranks entry109.count entry109.edges :=
  earlier109.check entry109 guidedBook 1575 (by kernel_check_true) (by kernel_check_true)

private def entry110 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,7),(6,1,2)], [0, 2, 3, 4, 5], 609804288⟩

private def earlier110 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved110 : Receipt (catalogue 8227) cutLedger ranks entry110.count entry110.edges :=
  earlier110.check entry110 guidedBook 1587 (by kernel_check_true) (by kernel_check_true)

private def entry111 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,7),(6,1,6)], [0, 2, 3, 4, 5], 613060608⟩

private def earlier111 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved111 : Receipt (catalogue 8227) cutLedger ranks entry111.count entry111.edges :=
  earlier111.check entry111 guidedBook 1617 (by kernel_check_true) (by kernel_check_true)

private def entry112 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,7),(6,1,4)], [0, 2, 3, 4, 5], 612384768⟩

private def earlier112 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved112 : Receipt (catalogue 8227) cutLedger ranks entry112.count entry112.edges :=
  earlier112.check entry112 guidedBook 1602 (by kernel_check_true) (by kernel_check_true)

private def entry113 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,0,7),(6,1,0)], [0, 2, 3, 4, 5], 600367104⟩

private def earlier113 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved113 : Receipt (catalogue 8227) cutLedger ranks entry113.count entry113.edges :=
  earlier113.check entry113 guidedBook 1632 (by kernel_check_true) (by kernel_check_true)

private def entry114 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,7),(6,1,9),(2,1,3)], [0, 3, 4, 5], 855601152⟩

private def earlier114 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved114 : Receipt (catalogue 8227) cutLedger ranks entry114.count entry114.edges :=
  earlier114.check entry114 guidedBook 6630 (by kernel_check_true) (by kernel_check_true)

private theorem moved71 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,9),(7,0,6),(2,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved114

private def entry115 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,7),(6,1,9),(2,1,7)], [0, 3, 4, 5], 821618688⟩

private def earlier115 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved115 : Receipt (catalogue 8227) cutLedger ranks entry115.count entry115.edges :=
  earlier115.check entry115 guidedBook 6642 (by kernel_check_true) (by kernel_check_true)

private theorem moved72 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,9),(7,0,6),(2,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved115

private def entry116 : SearchPosition :=
  ⟨5, 10, [(1,0,7),(6,1,9),(7,0,6)], [0, 2, 3, 4, 5], 643694592⟩

private def earlier116 : Notebook (catalogue 8227) cutLedger ranks :=
  ((Notebook.empty (catalogue 8227) cutLedger ranks).add moved71).add moved72

private theorem solved116 : Receipt (catalogue 8227) cutLedger ranks entry116.count entry116.edges :=
  earlier116.check entry116 guidedBook 4932 (by kernel_check_true) (by kernel_check_true)

private theorem moved73 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,7),(6,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved116

private theorem moved74 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,7),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved109

private theorem moved75 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,7),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved110

private def entry117 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,0,7)], [0, 2, 3, 4, 5, 6], 439345152⟩

private def earlier117 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 15128344836 (Notebook.split 15115761924 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved113).add solved110)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved74).add solved112).add solved109))
    (Notebook.split 15136733444 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved111).add solved107)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved75).add moved73).add solved108))

private theorem solved117 : Receipt (catalogue 8227) cutLedger ranks entry117.count entry117.edges :=
  earlier117.check entry117 guidedBook 1500 (by kernel_check_true) (by kernel_check_true)

private def entry118 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,10,6),(6,1,7)], [0, 2, 3, 4, 5], 605601792⟩

private def earlier118 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved118 : Receipt (catalogue 8227) cutLedger ranks entry118.count entry118.edges :=
  earlier118.check entry118 guidedBook 1671 (by kernel_check_true) (by kernel_check_true)

private def entry119 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,10,6),(6,1,9)], [0, 2, 3, 4, 5], 586801152⟩

private def earlier119 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved119 : Receipt (catalogue 8227) cutLedger ranks entry119.count entry119.edges :=
  earlier119.check entry119 guidedBook 1700 (by kernel_check_true) (by kernel_check_true)

private def entry120 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,10,6),(6,1,10)], [0, 2, 3, 4, 5], 564652032⟩

private def earlier120 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved120 : Receipt (catalogue 8227) cutLedger ranks entry120.count entry120.edges :=
  earlier120.check entry120 guidedBook 1704 (by kernel_check_true) (by kernel_check_true)

private def entry121 : SearchPosition :=
  ⟨5, 12, [(1,0,4),(7,10,6),(6,1,11)], [0, 2, 3, 4, 5], 565112832⟩

private def earlier121 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved121 : Receipt (catalogue 8227) cutLedger ranks entry121.count entry121.edges :=
  earlier121.check entry121 guidedBook 1707 (by kernel_check_true) (by kernel_check_true)

private def entry122 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,10,6),(6,1,3)], [0, 2, 3, 4, 5], 564375552⟩

private def earlier122 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved122 : Receipt (catalogue 8227) cutLedger ranks entry122.count entry122.edges :=
  earlier122.check entry122 guidedBook 1710 (by kernel_check_true) (by kernel_check_true)

private def entry123 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,10,6),(6,1,2)], [0, 2, 3, 4, 5], 560289792⟩

private def earlier123 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved123 : Receipt (catalogue 8227) cutLedger ranks entry123.count entry123.edges :=
  earlier123.check entry123 guidedBook 1712 (by kernel_check_true) (by kernel_check_true)

private def entry124 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,10,6),(6,1,6)], [0, 2, 3, 4, 5], 561641472⟩

private def earlier124 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved124 : Receipt (catalogue 8227) cutLedger ranks entry124.count entry124.edges :=
  earlier124.check entry124 guidedBook 1718 (by kernel_check_true) (by kernel_check_true)

private def entry125 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,10,6),(6,1,4)], [0, 2, 3, 4, 5], 557955072⟩

private def earlier125 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved125 : Receipt (catalogue 8227) cutLedger ranks entry125.count entry125.edges :=
  earlier125.check entry125 guidedBook 1715 (by kernel_check_true) (by kernel_check_true)

private def entry126 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,10,6),(6,1,0)], [0, 2, 3, 4, 5], 547258368⟩

private def earlier126 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved126 : Receipt (catalogue 8227) cutLedger ranks entry126.count entry126.edges :=
  earlier126.check entry126 guidedBook 1721 (by kernel_check_true) (by kernel_check_true)

private theorem moved76 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,10,6),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved122

private theorem moved77 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,10,6),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved123

private def entry127 : SearchPosition :=
  ⟨6, 11, [(1,0,4),(7,10,6)], [0, 2, 3, 4, 5, 6], 390868992⟩

private def earlier127 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 15128670468 (Notebook.split 15116087556 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved126).add solved123)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved122).add solved125).add moved76))
    (Notebook.split 15141253380 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved124).add solved118).add moved77)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved119).add solved120).add solved121))

private theorem solved127 : Receipt (catalogue 8227) cutLedger ranks entry127.count entry127.edges :=
  earlier127.check entry127 guidedBook 1670 (by kernel_check_true) (by kernel_check_true)

private def entry128 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,7,6),(6,1,7)], [0, 2, 3, 4, 5], 603389952⟩

private def earlier128 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved128 : Receipt (catalogue 8227) cutLedger ranks entry128.count entry128.edges :=
  earlier128.check entry128 guidedBook 1726 (by kernel_check_true) (by kernel_check_true)

private def entry129 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,7,6),(6,1,10)], [0, 2, 3, 4, 5], 563361792⟩

private def earlier129 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved129 : Receipt (catalogue 8227) cutLedger ranks entry129.count entry129.edges :=
  earlier129.check entry129 guidedBook 1748 (by kernel_check_true) (by kernel_check_true)

private def entry130 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,7,6),(6,1,3)], [0, 2, 3, 4, 5], 561795072⟩

private def earlier130 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved130 : Receipt (catalogue 8227) cutLedger ranks entry130.count entry130.edges :=
  earlier130.check entry130 guidedBook 1751 (by kernel_check_true) (by kernel_check_true)

private def entry131 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,7,6),(6,1,2)], [0, 2, 3, 4, 5], 558784512⟩

private def earlier131 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved131 : Receipt (catalogue 8227) cutLedger ranks entry131.count entry131.edges :=
  earlier131.check entry131 guidedBook 1753 (by kernel_check_true) (by kernel_check_true)

private def entry132 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,7,6),(6,1,6)], [0, 2, 3, 4, 5], 559091712⟩

private def earlier132 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved132 : Receipt (catalogue 8227) cutLedger ranks entry132.count entry132.edges :=
  earlier132.check entry132 guidedBook 1759 (by kernel_check_true) (by kernel_check_true)

private def entry133 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,7,6),(6,1,4)], [0, 2, 3, 4, 5], 559423488⟩

private def earlier133 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved133 : Receipt (catalogue 8227) cutLedger ranks entry133.count entry133.edges :=
  earlier133.check entry133 guidedBook 1756 (by kernel_check_true) (by kernel_check_true)

private def entry134 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,7,6),(6,1,0)], [0, 2, 3, 4, 5], 539922432⟩

private def earlier134 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved134 : Receipt (catalogue 8227) cutLedger ranks entry134.count entry134.edges :=
  earlier134.check entry134 guidedBook 1762 (by kernel_check_true) (by kernel_check_true)

private theorem moved78 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,7,6),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved79 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,7,6),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved131

private def entry135 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,9,6),(6,1,3)], [0, 2, 3, 4, 5], 560437248⟩

private def earlier135 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved135 : Receipt (catalogue 8227) cutLedger ranks entry135.count entry135.edges :=
  earlier135.check entry135 guidedBook 1793 (by kernel_check_true) (by kernel_check_true)

private def entry136 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,9,6),(6,1,2)], [0, 2, 3, 4, 5], 556228608⟩

private def earlier136 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved136 : Receipt (catalogue 8227) cutLedger ranks entry136.count entry136.edges :=
  earlier136.check entry136 guidedBook 1795 (by kernel_check_true) (by kernel_check_true)

private theorem moved80 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,9,6),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved135

private theorem moved81 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,9,6),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved136

private def entry137 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,9,6)], [0, 2, 3, 4, 5, 6], 387366912⟩

private def earlier137 : Notebook (catalogue 8227) cutLedger ranks :=
  ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved136).add solved135).add moved80).add moved81

private theorem solved137 : Receipt (catalogue 8227) cutLedger ranks entry137.count entry137.edges :=
  earlier137.check entry137 guidedBook 1765 (by kernel_check_true) (by kernel_check_true)

private def entry138 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,4,6),(6,1,3)], [0, 2, 3, 4, 5], 570396672⟩

private def earlier138 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved138 : Receipt (catalogue 8227) cutLedger ranks entry138.count entry138.edges :=
  earlier138.check entry138 guidedBook 1845 (by kernel_check_true) (by kernel_check_true)

private def entry139 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,4,6),(6,1,2)], [0, 2, 3, 4, 5], 566403072⟩

private def earlier139 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved139 : Receipt (catalogue 8227) cutLedger ranks entry139.count entry139.edges :=
  earlier139.check entry139 guidedBook 1847 (by kernel_check_true) (by kernel_check_true)

private theorem moved82 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,4,6),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved138

private theorem moved83 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,4,6),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved139

private def entry140 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,4,6)], [0, 2, 3, 4, 5, 6], 387612672⟩

private def earlier140 : Notebook (catalogue 8227) cutLedger ranks :=
  ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved139).add solved138).add moved82).add moved83

private theorem solved140 : Receipt (catalogue 8227) cutLedger ranks entry140.count entry140.edges :=
  earlier140.check entry140 guidedBook 1807 (by kernel_check_true) (by kernel_check_true)

private def entry141 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,3,6)], [0, 2, 3, 4, 5, 6], 384172032⟩

private def earlier141 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved141 : Receipt (catalogue 8227) cutLedger ranks entry141.count entry141.edges :=
  earlier141.check entry141 guidedBook 1861 (by kernel_check_true) (by kernel_check_true)

private def entry142 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,1,6)], [0, 2, 3, 4, 5, 6], 375693312⟩

private def earlier142 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved142 : Receipt (catalogue 8227) cutLedger ranks entry142.count entry142.edges :=
  earlier142.check entry142 guidedBook 1904 (by kernel_check_true) (by kernel_check_true)

private def entry143 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,4,9),(6,1,7)], [0, 2, 3, 4, 5], 569413632⟩

private def earlier143 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved143 : Receipt (catalogue 8227) cutLedger ranks entry143.count entry143.edges :=
  earlier143.check entry143 guidedBook 1932 (by kernel_check_true) (by kernel_check_true)

private def entry144 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,4,9),(6,1,9)], [0, 2, 3, 4, 5], 554790912⟩

private def earlier144 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved144 : Receipt (catalogue 8227) cutLedger ranks entry144.count entry144.edges :=
  earlier144.check entry144 guidedBook 1935 (by kernel_check_true) (by kernel_check_true)

private def entry145 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,4,5),(6,1,9)], [0, 2, 3, 4, 5], 549746688⟩

private def earlier145 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved145 : Receipt (catalogue 8227) cutLedger ranks entry145.count entry145.edges :=
  earlier145.check entry145 guidedBook 1955 (by kernel_check_true) (by kernel_check_true)

private def entry146 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,4,3),(6,1,7)], [0, 2, 3, 4, 5], 562188288⟩

private def earlier146 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved146 : Receipt (catalogue 8227) cutLedger ranks entry146.count entry146.edges :=
  earlier146.check entry146 guidedBook 6666 (by kernel_check_true) (by kernel_check_true)

private theorem moved84 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,4,5),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved146

private def entry147 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,4,5)], [0, 2, 3, 4, 5, 6], 336863232⟩

private def earlier147 : Notebook (catalogue 8227) cutLedger ranks :=
  ((Notebook.empty (catalogue 8227) cutLedger ranks).add moved84).add solved145

private theorem solved147 : Receipt (catalogue 8227) cutLedger ranks entry147.count entry147.edges :=
  earlier147.check entry147 guidedBook 1954 (by kernel_check_true) (by kernel_check_true)

private def entry148 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,2,9)], [0, 2, 3, 4, 5, 6], 330473472⟩

private def earlier148 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved148 : Receipt (catalogue 8227) cutLedger ranks entry148.count entry148.edges :=
  earlier148.check entry148 guidedBook 1965 (by kernel_check_true) (by kernel_check_true)

private def entry149 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,4,10),(6,1,7)], [0, 2, 3, 4, 5], 565874688⟩

private def earlier149 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved149 : Receipt (catalogue 8227) cutLedger ranks entry149.count entry149.edges :=
  earlier149.check entry149 guidedBook 1969 (by kernel_check_true) (by kernel_check_true)

private def entry150 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,4,10),(6,1,9)], [0, 2, 3, 4, 5], 553264128⟩

private def earlier150 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved150 : Receipt (catalogue 8227) cutLedger ranks entry150.count entry150.edges :=
  earlier150.check entry150 guidedBook 1972 (by kernel_check_true) (by kernel_check_true)

private def entry151 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,2,3)], [0, 2, 3, 4, 5, 6], 331702272⟩

private def earlier151 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved151 : Receipt (catalogue 8227) cutLedger ranks entry151.count entry151.edges :=
  earlier151.check entry151 guidedBook 2004 (by kernel_check_true) (by kernel_check_true)

private def entry152 : SearchPosition :=
  ⟨6, 11, [(1,0,4),(7,10,5)], [0, 2, 3, 4, 5, 6], 334927872⟩

private def earlier152 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved152 : Receipt (catalogue 8227) cutLedger ranks entry152.count entry152.edges :=
  earlier152.check entry152 guidedBook 2017 (by kernel_check_true) (by kernel_check_true)

private def entry153 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,2,5)], [0, 2, 3, 4, 5, 6], 330780672⟩

private def earlier153 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved153 : Receipt (catalogue 8227) cutLedger ranks entry153.count entry153.edges :=
  earlier153.check entry153 guidedBook 2027 (by kernel_check_true) (by kernel_check_true)

private def entry154 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,7,5)], [0, 2, 3, 4, 5, 6], 331948032⟩

private def earlier154 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved154 : Receipt (catalogue 8227) cutLedger ranks entry154.count entry154.edges :=
  earlier154.check entry154 guidedBook 2031 (by kernel_check_true) (by kernel_check_true)

private def entry155 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,4,7),(6,1,7)], [0, 2, 3, 4, 5], 564928512⟩

private def earlier155 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved155 : Receipt (catalogue 8227) cutLedger ranks entry155.count entry155.edges :=
  earlier155.check entry155 guidedBook 2039 (by kernel_check_true) (by kernel_check_true)

private def entry156 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,4,7),(6,1,9)], [0, 2, 3, 4, 5], 553064448⟩

private def earlier156 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved156 : Receipt (catalogue 8227) cutLedger ranks entry156.count entry156.edges :=
  earlier156.check entry156 guidedBook 2042 (by kernel_check_true) (by kernel_check_true)

private def entry157 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,1,3)], [0, 2, 3, 4, 5, 6], 329367552⟩

private def earlier157 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved157 : Receipt (catalogue 8227) cutLedger ranks entry157.count entry157.edges :=
  earlier157.check entry157 guidedBook 2072 (by kernel_check_true) (by kernel_check_true)

private def entry158 : SearchPosition :=
  ⟨6, 11, [(1,0,4),(7,2,10)], [0, 2, 3, 4, 5, 6], 331149312⟩

private def earlier158 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved158 : Receipt (catalogue 8227) cutLedger ranks entry158.count entry158.edges :=
  earlier158.check entry158 guidedBook 2087 (by kernel_check_true) (by kernel_check_true)

private def entry159 : SearchPosition :=
  ⟨6, 12, [(1,0,4),(7,10,11)], [0, 2, 3, 4, 5, 6], 333545472⟩

private def earlier159 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved159 : Receipt (catalogue 8227) cutLedger ranks entry159.count entry159.edges :=
  earlier159.check entry159 guidedBook 2092 (by kernel_check_true) (by kernel_check_true)

private def entry160 : SearchPosition :=
  ⟨6, 11, [(1,0,4),(7,10,2)], [0, 2, 3, 4, 5, 6], 335941632⟩

private def earlier160 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved160 : Receipt (catalogue 8227) cutLedger ranks entry160.count entry160.edges :=
  earlier160.check entry160 guidedBook 2104 (by kernel_check_true) (by kernel_check_true)

private def entry161 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,4,2),(6,1,7)], [0, 2, 3, 4, 5], 564707328⟩

private def earlier161 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved161 : Receipt (catalogue 8227) cutLedger ranks entry161.count entry161.edges :=
  earlier161.check entry161 guidedBook 6669 (by kernel_check_true) (by kernel_check_true)

private theorem moved85 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,4,8),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved161

private def entry162 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,4,8)], [0, 2, 3, 4, 5, 6], 339320832⟩

private def earlier162 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved85

private theorem solved162 : Receipt (catalogue 8227) cutLedger ranks entry162.count entry162.edges :=
  earlier162.check entry162 guidedBook 2116 (by kernel_check_true) (by kernel_check_true)

private def entry163 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,7,8)], [0, 2, 3, 4, 5, 6], 332316672⟩

private def earlier163 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved163 : Receipt (catalogue 8227) cutLedger ranks entry163.count entry163.edges :=
  earlier163.check entry163 guidedBook 2126 (by kernel_check_true) (by kernel_check_true)

private def entry164 : SearchPosition :=
  ⟨6, 11, [(1,0,4),(7,10,1)], [0, 2, 3, 4, 5, 6], 334927872⟩

private def earlier164 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved164 : Receipt (catalogue 8227) cutLedger ranks entry164.count entry164.edges :=
  earlier164.check entry164 guidedBook 2128 (by kernel_check_true) (by kernel_check_true)

private def entry165 : SearchPosition :=
  ⟨6, 11, [(1,0,4),(7,10,7)], [0, 2, 3, 4, 5, 6], 335265792⟩

private def earlier165 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved165 : Receipt (catalogue 8227) cutLedger ranks entry165.count entry165.edges :=
  earlier165.check entry165 guidedBook 2140 (by kernel_check_true) (by kernel_check_true)

private def entry166 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,2,7)], [0, 2, 3, 4, 5, 6], 330964992⟩

private def earlier166 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved166 : Receipt (catalogue 8227) cutLedger ranks entry166.count entry166.edges :=
  earlier166.check entry166 guidedBook 2151 (by kernel_check_true) (by kernel_check_true)

private def entry167 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,3,9)], [0, 2, 3, 4, 5, 6], 330534912⟩

private def earlier167 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved167 : Receipt (catalogue 8227) cutLedger ranks entry167.count entry167.edges :=
  earlier167.check entry167 guidedBook 2156 (by kernel_check_true) (by kernel_check_true)

private def entry168 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,9,5)], [0, 2, 3, 4, 5, 6], 333668352⟩

private def earlier168 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved168 : Receipt (catalogue 8227) cutLedger ranks entry168.count entry168.edges :=
  earlier168.check entry168 guidedBook 2166 (by kernel_check_true) (by kernel_check_true)

private def entry169 : SearchPosition :=
  ⟨6, 11, [(1,0,4),(7,3,10)], [0, 2, 3, 4, 5, 6], 332163072⟩

private def earlier169 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved169 : Receipt (catalogue 8227) cutLedger ranks entry169.count entry169.edges :=
  earlier169.check entry169 guidedBook 2174 (by kernel_check_true) (by kernel_check_true)

private def entry170 : SearchPosition :=
  ⟨6, 11, [(1,0,4),(7,9,10)], [0, 2, 3, 4, 5, 6], 333729792⟩

private def earlier170 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved170 : Receipt (catalogue 8227) cutLedger ranks entry170.count entry170.edges :=
  earlier170.check entry170 guidedBook 2195 (by kernel_check_true) (by kernel_check_true)

private def entry171 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,9,8)], [0, 2, 3, 4, 5, 6], 335634432⟩

private def earlier171 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved171 : Receipt (catalogue 8227) cutLedger ranks entry171.count entry171.edges :=
  earlier171.check entry171 guidedBook 2184 (by kernel_check_true) (by kernel_check_true)

private def entry172 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,2,8)], [0, 2, 3, 4, 5, 6], 331886592⟩

private def earlier172 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved172 : Receipt (catalogue 8227) cutLedger ranks entry172.count entry172.edges :=
  earlier172.check entry172 guidedBook 2206 (by kernel_check_true) (by kernel_check_true)

private def entry173 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,5,3)], [0, 2, 3, 4, 5, 6], 331886592⟩

private def earlier173 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved173 : Receipt (catalogue 8227) cutLedger ranks entry173.count entry173.edges :=
  earlier173.check entry173 guidedBook 2208 (by kernel_check_true) (by kernel_check_true)

private def entry174 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,5,8)], [0, 2, 3, 4, 5, 6], 333729792⟩

private def earlier174 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved174 : Receipt (catalogue 8227) cutLedger ranks entry174.count entry174.edges :=
  earlier174.check entry174 guidedBook 2217 (by kernel_check_true) (by kernel_check_true)

private def entry175 : SearchPosition :=
  ⟨6, 11, [(1,0,4),(7,10,4)], [0, 2, 3, 4, 5, 6], 326642688⟩

private def earlier175 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved175 : Receipt (catalogue 8227) cutLedger ranks entry175.count entry175.edges :=
  earlier175.check entry175 guidedBook 2219 (by kernel_check_true) (by kernel_check_true)

private def entry176 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,7,4)], [0, 2, 3, 4, 5, 6], 321380352⟩

private def earlier176 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved176 : Receipt (catalogue 8227) cutLedger ranks entry176.count entry176.edges :=
  earlier176.check entry176 guidedBook 2224 (by kernel_check_true) (by kernel_check_true)

private def entry177 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,3,8)], [0, 2, 3, 4, 5, 6], 332808192⟩

private def earlier177 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved177 : Receipt (catalogue 8227) cutLedger ranks entry177.count entry177.edges :=
  earlier177.check entry177 guidedBook 2227 (by kernel_check_true) (by kernel_check_true)

private def entry178 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,5,7)], [0, 2, 3, 4, 5, 6], 332623872⟩

private def earlier178 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved178 : Receipt (catalogue 8227) cutLedger ranks entry178.count entry178.edges :=
  earlier178.check entry178 guidedBook 2229 (by kernel_check_true) (by kernel_check_true)

private def entry179 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,9,4)], [0, 2, 3, 4, 5, 6], 332931072⟩

private def earlier179 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved179 : Receipt (catalogue 8227) cutLedger ranks entry179.count entry179.edges :=
  earlier179.check entry179 guidedBook 2237 (by kernel_check_true) (by kernel_check_true)

private def entry180 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,3,1)], [0, 2, 3, 4, 5, 6], 329367552⟩

private def earlier180 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved180 : Receipt (catalogue 8227) cutLedger ranks entry180.count entry180.edges :=
  earlier180.check entry180 guidedBook 2242 (by kernel_check_true) (by kernel_check_true)

private def entry181 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,4,1)], [0, 2, 3, 4, 5, 6], 336986112⟩

private def earlier181 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved181 : Receipt (catalogue 8227) cutLedger ranks entry181.count entry181.edges :=
  earlier181.check entry181 guidedBook 2247 (by kernel_check_true) (by kernel_check_true)

private def entry182 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,1,9)], [0, 2, 3, 4, 5, 6], 320299008⟩

private def earlier182 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved182 : Receipt (catalogue 8227) cutLedger ranks entry182.count entry182.edges :=
  earlier182.check entry182 guidedBook 2261 (by kernel_check_true) (by kernel_check_true)

private def entry183 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,2,4)], [0, 2, 3, 4, 5, 6], 321380352⟩

private def earlier183 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved183 : Receipt (catalogue 8227) cutLedger ranks entry183.count entry183.edges :=
  earlier183.check entry183 guidedBook 2264 (by kernel_check_true) (by kernel_check_true)

private def entry184 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,1,8)], [0, 2, 3, 4, 5, 6], 327585792⟩

private def earlier184 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved184 : Receipt (catalogue 8227) cutLedger ranks entry184.count entry184.edges :=
  earlier184.check entry184 guidedBook 2266 (by kernel_check_true) (by kernel_check_true)

private def entry185 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,2,1)], [0, 2, 3, 4, 5, 6], 325558272⟩

private def earlier185 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved185 : Receipt (catalogue 8227) cutLedger ranks entry185.count entry185.edges :=
  earlier185.check entry185 guidedBook 2268 (by kernel_check_true) (by kernel_check_true)

private def entry186 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,5,4)], [0, 2, 3, 4, 5, 6], 320950272⟩

private def earlier186 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved186 : Receipt (catalogue 8227) cutLedger ranks entry186.count entry186.edges :=
  earlier186.check entry186 guidedBook 2272 (by kernel_check_true) (by kernel_check_true)

private def entry187 : SearchPosition :=
  ⟨6, 10, [(1,0,4),(7,9,1)], [0, 2, 3, 4, 5, 6], 324022272⟩

private def earlier187 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved187 : Receipt (catalogue 8227) cutLedger ranks entry187.count entry187.edges :=
  earlier187.check entry187 guidedBook 2274 (by kernel_check_true) (by kernel_check_true)

private theorem moved86 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,1),(6,1,7),(3,0,5),(5,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved85

private def entry188 : SearchPosition :=
  ⟨4, 10, [(1,0,4),(7,0,1),(6,1,7),(3,0,5)], [0, 2, 4, 5], 837279744⟩

private def earlier188 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved86

private theorem solved188 : Receipt (catalogue 8227) cutLedger ranks entry188.count entry188.edges :=
  earlier188.check entry188 guidedBook 6453 (by kernel_check_true) (by kernel_check_true)

private theorem moved87 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,6),(6,1,7),(3,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved188

private def entry189 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,6),(6,1,7)], [0, 2, 3, 4, 5], 658132992⟩

private def earlier189 : Notebook (catalogue 8227) cutLedger ranks :=
  ((Notebook.empty (catalogue 8227) cutLedger ranks).add moved87).add solved85

private theorem solved189 : Receipt (catalogue 8227) cutLedger ranks entry189.count entry189.edges :=
  earlier189.check entry189 guidedBook 2281 (by kernel_check_true) (by kernel_check_true)

private def entry190 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,6),(6,1,5)], [0, 2, 3, 4, 5], 622854144⟩

private def earlier190 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved190 : Receipt (catalogue 8227) cutLedger ranks entry190.count entry190.edges :=
  earlier190.check entry190 guidedBook 2399 (by kernel_check_true) (by kernel_check_true)

private def entry191 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,6),(6,1,2)], [0, 2, 3, 4, 5], 611770368⟩

private def earlier191 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved191 : Receipt (catalogue 8227) cutLedger ranks entry191.count entry191.edges :=
  earlier191.check entry191 guidedBook 2411 (by kernel_check_true) (by kernel_check_true)

private theorem moved88 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,6),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved190

private theorem moved89 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,6),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved191

private def entry192 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(7,0,6)], [0, 2, 3, 4, 5, 6], 442294272⟩

private def earlier192 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 15124148481 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved191).add moved88)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved190).add solved189).add moved89)

private theorem solved192 : Receipt (catalogue 8227) cutLedger ranks entry192.count entry192.edges :=
  earlier192.check entry192 guidedBook 2280 (by kernel_check_true) (by kernel_check_true)

private theorem moved90 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved192

private theorem moved91 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved83

private theorem moved92 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved97

private def entry193 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,8,6),(3,0,2)], [0, 2, 4, 5, 6], 609964032⟩

private def earlier193 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved193 : Receipt (catalogue 8227) cutLedger ranks entry193.count entry193.edges :=
  earlier193.check entry193 guidedBook 6644 (by kernel_check_true) (by kernel_check_true)

private theorem moved93 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,8,4),(7,0,6),(3,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved193

private def entry194 : SearchPosition :=
  ⟨5, 11, [(1,0,4),(7,8,6),(3,0,10)], [0, 2, 4, 5, 6], 560504832⟩

private def earlier194 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved194 : Receipt (catalogue 8227) cutLedger ranks entry194.count entry194.edges :=
  earlier194.check entry194 guidedBook 6660 (by kernel_check_true) (by kernel_check_true)

private theorem moved94 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,8,4),(7,0,6),(3,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved194

private def entry195 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,8,6),(3,0,5)], [0, 2, 4, 5, 6], 556449792⟩

private def earlier195 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved195 : Receipt (catalogue 8227) cutLedger ranks entry195.count entry195.edges :=
  earlier195.check entry195 guidedBook 6662 (by kernel_check_true) (by kernel_check_true)

private theorem moved95 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,8,4),(7,0,6),(3,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved195

private def entry196 : SearchPosition :=
  ⟨5, 10, [(1,0,4),(7,8,6),(3,0,7)], [0, 2, 4, 5, 6], 554852352⟩

private def earlier196 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved196 : Receipt (catalogue 8227) cutLedger ranks entry196.count entry196.edges :=
  earlier196.check entry196 guidedBook 6664 (by kernel_check_true) (by kernel_check_true)

private theorem moved96 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,8,4),(7,0,6),(3,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved196

private def entry197 : SearchPosition :=
  ⟨6, 10, [(1,8,4),(7,0,6)], [0, 2, 3, 4, 5, 6], 383311872⟩

private def earlier197 : Notebook (catalogue 8227) cutLedger ranks :=
  ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved93).add moved95).add moved96).add moved94

private theorem solved197 : Receipt (catalogue 8227) cutLedger ranks entry197.count entry197.edges :=
  earlier197.check entry197 guidedBook 5384 (by kernel_check_true) (by kernel_check_true)

private theorem moved97 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,8,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved197

private theorem moved98 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,2,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved197

private theorem moved99 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,5,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved141

private theorem moved100 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,4,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved147

private theorem moved101 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,8,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved148

private theorem moved102 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,8,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved151

private theorem moved103 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,10,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved152

private theorem moved104 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,8,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved153

private theorem moved105 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,7,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved154

private theorem moved106 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved157

private theorem moved107 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,8,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved158

private theorem moved108 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,10,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved160

private theorem moved109 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved162

private theorem moved110 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,7,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved163

private theorem moved111 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,8,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved166

private theorem moved112 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,5,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved167

private theorem moved113 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,9,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved168

private theorem moved114 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,4),(7,5,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved169

private theorem moved115 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,9,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved171

private theorem moved116 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,8,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved172

private theorem moved117 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,3,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved173

private theorem moved118 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,3,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved174

private theorem moved119 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,5,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved177

private theorem moved120 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,3,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved178

private theorem moved121 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,5,1)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved180

private theorem moved122 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,8,4)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved183

private theorem moved123 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved184

private theorem moved124 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,8,1)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved185

private theorem moved125 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,4),(7,3,4)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved186

private def entry198 : SearchPosition :=
  ⟨7, 10, [(1,0,4)], [0, 2, 3, 4, 5, 6, 7], 268050432⟩

private def earlier198 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 8046852 (Notebook.split 7948548 (Notebook.split 7903492 (Notebook.split 7876868 (Notebook.split 7870724 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved90).add moved91)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved92).add solved106).add solved97))
    (Notebook.split 7883012 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved48).add solved117).add solved83)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved52).add solved71).add moved123)))
    (Notebook.split 7936260 (Notebook.split 7913732 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved157).add moved106).add solved142)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved184).add solved182).add solved185))
    (Notebook.split 7942404 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved151).add solved183).add solved153)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved98).add solved166).add solved172))))
    (Notebook.split 7999748 (Notebook.split 7975172 (Notebook.split 7966980 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved148).add solved158).add solved180)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved118).add moved125).add moved117))
    (Notebook.split 7981316 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved141).add moved120).add solved177)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved167).add solved169).add solved181)))
    (Notebook.split 8032516 (Notebook.split 8007940 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved109).add moved100).add solved147)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved140).add solved162).add moved121))
    (Notebook.split 8040708 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved119).add solved173).add solved186)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved99).add solved178).add solved174)))))
    (Notebook.split 8194308 (Notebook.split 8139012 (Notebook.split 8110340 (Notebook.split 8100100 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved112).add moved114).add moved110)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved105).add solved176).add solved154))
    (Notebook.split 8132868 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved163).add moved124).add moved116)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved104).add moved122).add moved102)))
    (Notebook.split 8165636 (Notebook.split 8147204 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved97).add moved111).add moved101)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved107).add solved187).add moved115))
    (Notebook.split 8171780 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved113).add solved179).add solved168)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved137).add solved171).add solved170))))
    (Notebook.split 15120183556 (Notebook.split 8206596 (Notebook.split 8200452 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved164).add solved160).add moved103)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved175).add solved152).add solved127))
    (Notebook.split 15103406340 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved165).add moved108).add solved159)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved134).add solved131).add solved130)))
    (Notebook.split 15132766468 (Notebook.split 15132670212 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved133).add moved78).add solved132)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved155).add solved143).add solved149))
    (Notebook.split 15141062916 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved128).add moved79).add solved156)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved144).add solved150).add solved129)))))

private theorem solved198 : Receipt (catalogue 8227) cutLedger ranks entry198.count entry198.edges :=
  earlier198.check entry198 guidedBook 1 (by kernel_check_true) (by kernel_check_true)

private def entry199 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,9),(6,1,3)], [0, 2, 3, 4, 5], 578002944⟩

private def earlier199 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved199 : Receipt (catalogue 8227) cutLedger ranks entry199.count entry199.edges :=
  earlier199.check entry199 guidedBook 2555 (by kernel_check_true) (by kernel_check_true)

private def entry200 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,9),(6,1,2)], [0, 2, 3, 4, 5], 563871744⟩

private def earlier200 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved200 : Receipt (catalogue 8227) cutLedger ranks entry200.count entry200.edges :=
  earlier200.check entry200 guidedBook 2557 (by kernel_check_true) (by kernel_check_true)

private theorem moved126 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,9),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved199

private theorem moved127 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,9),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved200

private def entry201 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(7,0,9)], [0, 2, 3, 4, 5, 6], 391323648⟩

private def earlier201 : Notebook (catalogue 8227) cutLedger ranks :=
  ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved200).add solved199).add moved126).add moved127

private theorem solved201 : Receipt (catalogue 8227) cutLedger ranks entry201.count entry201.edges :=
  earlier201.check entry201 guidedBook 2534 (by kernel_check_true) (by kernel_check_true)

private def entry202 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(7,0,10),(6,1,7)], [0, 2, 3, 4, 5], 608845824⟩

private def earlier202 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved202 : Receipt (catalogue 8227) cutLedger ranks entry202.count entry202.edges :=
  earlier202.check entry202 guidedBook 2566 (by kernel_check_true) (by kernel_check_true)

private def entry203 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(7,0,10),(6,1,9)], [0, 2, 3, 4, 5], 602723328⟩

private def earlier203 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved203 : Receipt (catalogue 8227) cutLedger ranks entry203.count entry203.edges :=
  earlier203.check entry203 guidedBook 2582 (by kernel_check_true) (by kernel_check_true)

private def entry204 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(7,0,10),(6,1,10)], [0, 2, 3, 4, 5], 563625984⟩

private def earlier204 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved204 : Receipt (catalogue 8227) cutLedger ranks entry204.count entry204.edges :=
  earlier204.check entry204 guidedBook 2588 (by kernel_check_true) (by kernel_check_true)

private def entry205 : SearchPosition :=
  ⟨5, 12, [(1,0,1),(7,0,10),(6,1,11)], [0, 2, 3, 4, 5], 571244544⟩

private def earlier205 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved205 : Receipt (catalogue 8227) cutLedger ranks entry205.count entry205.edges :=
  earlier205.check entry205 guidedBook 2591 (by kernel_check_true) (by kernel_check_true)

private def entry206 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(7,0,10),(6,1,3)], [0, 2, 3, 4, 5], 572411904⟩

private def earlier206 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved206 : Receipt (catalogue 8227) cutLedger ranks entry206.count entry206.edges :=
  earlier206.check entry206 guidedBook 2594 (by kernel_check_true) (by kernel_check_true)

private def entry207 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(7,0,10),(6,1,2)], [0, 2, 3, 4, 5], 561721344⟩

private def earlier207 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved207 : Receipt (catalogue 8227) cutLedger ranks entry207.count entry207.edges :=
  earlier207.check entry207 guidedBook 2596 (by kernel_check_true) (by kernel_check_true)

private def entry208 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(7,0,10),(6,1,6)], [0, 2, 3, 4, 5], 577388544⟩

private def earlier208 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved208 : Receipt (catalogue 8227) cutLedger ranks entry208.count entry208.edges :=
  earlier208.check entry208 guidedBook 2600 (by kernel_check_true) (by kernel_check_true)

private def entry209 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(7,0,10),(6,1,4)], [0, 2, 3, 4, 5], 565592064⟩

private def earlier209 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved209 : Receipt (catalogue 8227) cutLedger ranks entry209.count entry209.edges :=
  earlier209.check entry209 guidedBook 2598 (by kernel_check_true) (by kernel_check_true)

private theorem moved128 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,1),(7,0,10),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved206

private theorem moved129 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,1),(7,0,10),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved207

private def entry210 : SearchPosition :=
  ⟨6, 11, [(1,0,1),(7,0,10)], [0, 2, 3, 4, 5, 6], 397744128⟩

private def earlier210 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 15132545281 (Notebook.split 15119962369 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved207).add solved206)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved209).add moved128).add solved208))
    (Notebook.split 15140933889 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved202).add moved129)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved203).add solved204).add solved205))

private theorem solved210 : Receipt (catalogue 8227) cutLedger ranks entry210.count entry210.edges :=
  earlier210.check entry210 guidedBook 2565 (by kernel_check_true) (by kernel_check_true)

private def entry211 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,8),(6,1,7)], [0, 2, 3, 4, 5], 608722944⟩

private def earlier211 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved211 : Receipt (catalogue 8227) cutLedger ranks entry211.count entry211.edges :=
  earlier211.check entry211 guidedBook 2606 (by kernel_check_true) (by kernel_check_true)

private def entry212 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,8),(6,1,8)], [0, 2, 3, 4, 5], 555147264⟩

private def earlier212 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved212 : Receipt (catalogue 8227) cutLedger ranks entry212.count entry212.edges :=
  earlier212.check entry212 guidedBook 2619 (by kernel_check_true) (by kernel_check_true)

private def entry213 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,8),(6,1,2)], [0, 2, 3, 4, 5], 562642944⟩

private def earlier213 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved213 : Receipt (catalogue 8227) cutLedger ranks entry213.count entry213.edges :=
  earlier213.check entry213 guidedBook 2617 (by kernel_check_true) (by kernel_check_true)

private def entry214 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(7,0,2),(6,1,10)], [0, 2, 3, 4, 5], 572289024⟩

private def earlier214 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved214 : Receipt (catalogue 8227) cutLedger ranks entry214.count entry214.edges :=
  earlier214.check entry214 guidedBook 6672 (by kernel_check_true) (by kernel_check_true)

private theorem moved130 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,1),(7,0,8),(6,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private def entry215 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,2),(6,1,3)], [0, 2, 3, 4, 5], 577142784⟩

private def earlier215 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved215 : Receipt (catalogue 8227) cutLedger ranks entry215.count entry215.edges :=
  earlier215.check entry215 guidedBook 6674 (by kernel_check_true) (by kernel_check_true)

private theorem moved131 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,8),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved215

private def entry216 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,2),(6,1,5)], [0, 2, 3, 4, 5], 573579264⟩

private def earlier216 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved216 : Receipt (catalogue 8227) cutLedger ranks entry216.count entry216.edges :=
  earlier216.check entry216 guidedBook 6676 (by kernel_check_true) (by kernel_check_true)

private theorem moved132 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,8),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved216

private def entry217 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,2),(6,1,6)], [0, 2, 3, 4, 5], 579354624⟩

private def earlier217 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved217 : Receipt (catalogue 8227) cutLedger ranks entry217.count entry217.edges :=
  earlier217.check entry217 guidedBook 6678 (by kernel_check_true) (by kernel_check_true)

private theorem moved133 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,8),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved217

private def entry218 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,2),(6,1,4)], [0, 2, 3, 4, 5], 567926784⟩

private def earlier218 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved218 : Receipt (catalogue 8227) cutLedger ranks entry218.count entry218.edges :=
  earlier218.check entry218 guidedBook 6681 (by kernel_check_true) (by kernel_check_true)

private theorem moved134 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,8),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved218

private def entry219 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(7,0,8)], [0, 2, 3, 4, 5, 6], 396632064⟩

private def earlier219 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 15128346881 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved213).add moved132).add moved134).add moved131)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved133).add solved211).add solved212).add moved130)

private theorem solved219 : Receipt (catalogue 8227) cutLedger ranks entry219.count entry219.edges :=
  earlier219.check entry219 guidedBook 2605 (by kernel_check_true) (by kernel_check_true)

private def entry220 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,5),(6,1,9)], [0, 2, 3, 4, 5], 596103168⟩

private def earlier220 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved220 : Receipt (catalogue 8227) cutLedger ranks entry220.count entry220.edges :=
  earlier220.check entry220 guidedBook 2633 (by kernel_check_true) (by kernel_check_true)

private def entry221 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,5),(6,1,5)], [0, 2, 3, 4, 5], 556376064⟩

private def earlier221 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved221 : Receipt (catalogue 8227) cutLedger ranks entry221.count entry221.edges :=
  earlier221.check entry221 guidedBook 2638 (by kernel_check_true) (by kernel_check_true)

private def entry222 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,5),(6,1,2)], [0, 2, 3, 4, 5], 553426944⟩

private def earlier222 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved222 : Receipt (catalogue 8227) cutLedger ranks entry222.count entry222.edges :=
  earlier222.check entry222 guidedBook 2640 (by kernel_check_true) (by kernel_check_true)

private def entry223 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(7,0,3),(6,1,10)], [0, 2, 3, 4, 5], 562827264⟩

private def earlier223 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved223 : Receipt (catalogue 8227) cutLedger ranks entry223.count entry223.edges :=
  earlier223.check entry223 guidedBook 6683 (by kernel_check_true) (by kernel_check_true)

private theorem moved135 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,1),(7,0,5),(6,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved223

private def entry224 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,3),(6,1,5)], [0, 2, 3, 4, 5], 563871744⟩

private def earlier224 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved224 : Receipt (catalogue 8227) cutLedger ranks entry224.count entry224.edges :=
  earlier224.check entry224 guidedBook 6685 (by kernel_check_true) (by kernel_check_true)

private theorem moved136 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,5),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved224

private def entry225 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,3),(6,1,2)], [0, 2, 3, 4, 5], 556990464⟩

private def earlier225 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved225 : Receipt (catalogue 8227) cutLedger ranks entry225.count entry225.edges :=
  earlier225.check entry225 guidedBook 6687 (by kernel_check_true) (by kernel_check_true)

private theorem moved137 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,5),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved225

private def entry226 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,3),(6,1,6)], [0, 2, 3, 4, 5], 566943744⟩

private def earlier226 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved226 : Receipt (catalogue 8227) cutLedger ranks entry226.count entry226.edges :=
  earlier226.check entry226 guidedBook 6689 (by kernel_check_true) (by kernel_check_true)

private theorem moved138 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,5),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved226

private def entry227 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,3),(6,1,4)], [0, 2, 3, 4, 5], 555761664⟩

private def earlier227 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved227 : Receipt (catalogue 8227) cutLedger ranks entry227.count entry227.edges :=
  earlier227.check entry227 guidedBook 6691 (by kernel_check_true) (by kernel_check_true)

private theorem moved139 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,5),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved227

private def entry228 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(7,0,5)], [0, 2, 3, 4, 5, 6], 388528128⟩

private def earlier228 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 15128340737 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved222).add moved136).add moved139).add solved221)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved138).add moved137).add solved220).add moved135)

private theorem solved228 : Receipt (catalogue 8227) cutLedger ranks entry228.count entry228.edges :=
  earlier228.check entry228 guidedBook 2623 (by kernel_check_true) (by kernel_check_true)

private def entry229 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,4),(6,1,7)], [0, 2, 3, 4, 5], 587071488⟩

private def earlier229 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved229 : Receipt (catalogue 8227) cutLedger ranks entry229.count entry229.edges :=
  earlier229.check entry229 guidedBook 2645 (by kernel_check_true) (by kernel_check_true)

private def entry230 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,4),(6,1,9)], [0, 2, 3, 4, 5], 583600128⟩

private def earlier230 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved230 : Receipt (catalogue 8227) cutLedger ranks entry230.count entry230.edges :=
  earlier230.check entry230 guidedBook 2649 (by kernel_check_true) (by kernel_check_true)

private def entry231 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(7,0,4),(6,1,10)], [0, 2, 3, 4, 5], 549986304⟩

private def earlier231 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved231 : Receipt (catalogue 8227) cutLedger ranks entry231.count entry231.edges :=
  earlier231.check entry231 guidedBook 2654 (by kernel_check_true) (by kernel_check_true)

private def entry232 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,4),(6,1,6)], [0, 2, 3, 4, 5], 557850624⟩

private def earlier232 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved232 : Receipt (catalogue 8227) cutLedger ranks entry232.count entry232.edges :=
  earlier232.check entry232 guidedBook 2661 (by kernel_check_true) (by kernel_check_true)

private def entry233 : SearchPosition :=
  ⟨3, 10, [(1,0,1),(7,0,7),(6,1,7),(2,1,3),(4,1,5)], [0, 3, 5], 1043447808⟩

private def earlier233 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved233 : Receipt (catalogue 8227) cutLedger ranks entry233.count entry233.edges :=
  earlier233.check entry233 guidedBook 2669 (by kernel_check_true) (by kernel_check_true)

private def entry234 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,7),(6,1,9)], [0, 2, 3, 4, 5], 626786304⟩

private def earlier234 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved234 : Receipt (catalogue 8227) cutLedger ranks entry234.count entry234.edges :=
  earlier234.check entry234 guidedBook 2694 (by kernel_check_true) (by kernel_check_true)

private def entry235 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(7,0,7),(6,1,10)], [0, 2, 3, 4, 5], 593854464⟩

private def earlier235 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved235 : Receipt (catalogue 8227) cutLedger ranks entry235.count entry235.edges :=
  earlier235.check entry235 guidedBook 2710 (by kernel_check_true) (by kernel_check_true)

private def entry236 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,7),(6,1,5)], [0, 2, 3, 4, 5], 593485824⟩

private def earlier236 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved236 : Receipt (catalogue 8227) cutLedger ranks entry236.count entry236.edges :=
  earlier236.check entry236 guidedBook 2714 (by kernel_check_true) (by kernel_check_true)

private def entry237 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,7),(6,1,2)], [0, 2, 3, 4, 5], 583163904⟩

private def earlier237 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved237 : Receipt (catalogue 8227) cutLedger ranks entry237.count entry237.edges :=
  earlier237.check entry237 guidedBook 2718 (by kernel_check_true) (by kernel_check_true)

private def entry238 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,7),(6,1,6)], [0, 2, 3, 4, 5], 602087424⟩

private def earlier238 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved238 : Receipt (catalogue 8227) cutLedger ranks entry238.count entry238.edges :=
  earlier238.check entry238 guidedBook 2725 (by kernel_check_true) (by kernel_check_true)

private def entry239 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,7),(6,1,4)], [0, 2, 3, 4, 5], 589062144⟩

private def earlier239 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved239 : Receipt (catalogue 8227) cutLedger ranks entry239.count entry239.edges :=
  earlier239.check entry239 guidedBook 2721 (by kernel_check_true) (by kernel_check_true)

private def entry240 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(7,0,7),(6,1,0)], [0, 2, 3, 4, 5], 563871744⟩

private def earlier240 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved240 : Receipt (catalogue 8227) cutLedger ranks entry240.count entry240.edges :=
  earlier240.check entry240 guidedBook 2731 (by kernel_check_true) (by kernel_check_true)

private theorem moved140 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,7),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved236

private theorem moved141 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,7),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved237

private def entry241 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(7,0,7)], [0, 2, 3, 4, 5, 6], 420999168⟩

private def earlier241 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 15128344833 (Notebook.split 15115761921 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved240).add solved237)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved140).add solved239).add solved236))
    (Notebook.split 15140927745 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved238).add moved141)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved234).add solved235).add solved233))

private theorem solved241 : Receipt (catalogue 8227) cutLedger ranks entry241.count entry241.edges :=
  earlier241.check entry241 guidedBook 2666 (by kernel_check_true) (by kernel_check_true)

private def entry242 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(7,10,6),(6,1,7)], [0, 2, 3, 4, 5], 557872128⟩

private def earlier242 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved242 : Receipt (catalogue 8227) cutLedger ranks entry242.count entry242.edges :=
  earlier242.check entry242 guidedBook 2748 (by kernel_check_true) (by kernel_check_true)

private def entry243 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(7,2,6)], [0, 2, 3, 4, 5, 6], 336863232⟩

private def earlier243 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved243 : Receipt (catalogue 8227) cutLedger ranks entry243.count entry243.edges :=
  earlier243.check entry243 guidedBook 2762 (by kernel_check_true) (by kernel_check_true)

private def entry244 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(7,9,6)], [0, 2, 3, 4, 5, 6], 344690688⟩

private def earlier244 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved244 : Receipt (catalogue 8227) cutLedger ranks entry244.count entry244.edges :=
  earlier244.check entry244 guidedBook 2773 (by kernel_check_true) (by kernel_check_true)

private def entry245 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(7,4,6)], [0, 2, 3, 4, 5, 6], 336494592⟩

private def earlier245 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved245 : Receipt (catalogue 8227) cutLedger ranks entry245.count entry245.edges :=
  earlier245.check entry245 guidedBook 2784 (by kernel_check_true) (by kernel_check_true)

private def entry246 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(7,3,6)], [0, 2, 3, 4, 5, 6], 340672512⟩

private def earlier246 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved246 : Receipt (catalogue 8227) cutLedger ranks entry246.count entry246.edges :=
  earlier246.check entry246 guidedBook 2797 (by kernel_check_true) (by kernel_check_true)

private def entry247 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(7,1,6)], [0, 2, 3, 4, 5, 6], 337477632⟩

private def earlier247 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved247 : Receipt (catalogue 8227) cutLedger ranks entry247.count entry247.edges :=
  earlier247.check entry247 guidedBook 2808 (by kernel_check_true) (by kernel_check_true)

private theorem moved142 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved219

private theorem moved143 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved228

private theorem moved144 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,8,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved243

private theorem moved145 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,1),(7,5,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved246

private def entry248 : SearchPosition :=
  ⟨7, 10, [(1,0,1)], [0, 2, 3, 4, 5, 6, 7], 228360192⟩

private def earlier248 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 7975169 (Notebook.split 7880961 (Notebook.split 7874817 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved142).add moved143)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved228).add solved192).add solved241))
    (Notebook.split 7885057 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved219).add solved201)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved210).add solved247).add solved243)))
    (Notebook.split 15128338689 (Notebook.split 8040705 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved246).add solved245)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved145).add moved144).add solved244))
    (Notebook.split 15132864769 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved232).add solved229)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved242).add solved230).add solved231)))

private theorem solved248 : Receipt (catalogue 8227) cutLedger ranks entry248.count entry248.edges :=
  earlier248.check entry248 guidedBook 2279 (by kernel_check_true) (by kernel_check_true)

private def entry249 : SearchPosition :=
  ⟨5, 11, [(1,0,9),(7,0,10),(6,1,7)], [0, 2, 3, 4, 5], 608498688⟩

private def earlier249 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved249 : Receipt (catalogue 8227) cutLedger ranks entry249.count entry249.edges :=
  earlier249.check entry249 guidedBook 2937 (by kernel_check_true) (by kernel_check_true)

private def entry250 : SearchPosition :=
  ⟨5, 11, [(1,0,9),(7,0,10),(6,1,9)], [0, 2, 3, 4, 5], 602339328⟩

private def earlier250 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved250 : Receipt (catalogue 8227) cutLedger ranks entry250.count entry250.edges :=
  earlier250.check entry250 guidedBook 2949 (by kernel_check_true) (by kernel_check_true)

private def entry251 : SearchPosition :=
  ⟨5, 11, [(1,0,9),(7,0,10),(6,1,10)], [0, 2, 3, 4, 5], 563871744⟩

private def earlier251 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved251 : Receipt (catalogue 8227) cutLedger ranks entry251.count entry251.edges :=
  earlier251.check entry251 guidedBook 2958 (by kernel_check_true) (by kernel_check_true)

private def entry252 : SearchPosition :=
  ⟨5, 12, [(1,0,9),(7,0,10),(6,1,11)], [0, 2, 3, 4, 5], 572381184⟩

private def earlier252 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved252 : Receipt (catalogue 8227) cutLedger ranks entry252.count entry252.edges :=
  earlier252.check entry252 guidedBook 2961 (by kernel_check_true) (by kernel_check_true)

private def entry253 : SearchPosition :=
  ⟨5, 11, [(1,0,9),(7,0,10),(6,1,3)], [0, 2, 3, 4, 5], 573456384⟩

private def earlier253 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved253 : Receipt (catalogue 8227) cutLedger ranks entry253.count entry253.edges :=
  earlier253.check entry253 guidedBook 2964 (by kernel_check_true) (by kernel_check_true)

private def entry254 : SearchPosition :=
  ⟨5, 11, [(1,0,9),(7,0,10),(6,1,2)], [0, 2, 3, 4, 5], 564922368⟩

private def earlier254 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved254 : Receipt (catalogue 8227) cutLedger ranks entry254.count entry254.edges :=
  earlier254.check entry254 guidedBook 2966 (by kernel_check_true) (by kernel_check_true)

private def entry255 : SearchPosition :=
  ⟨5, 11, [(1,0,9),(7,0,10),(6,1,6)], [0, 2, 3, 4, 5], 573825024⟩

private def earlier255 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved255 : Receipt (catalogue 8227) cutLedger ranks entry255.count entry255.edges :=
  earlier255.check entry255 guidedBook 2970 (by kernel_check_true) (by kernel_check_true)

private def entry256 : SearchPosition :=
  ⟨5, 11, [(1,0,9),(7,0,10),(6,1,4)], [0, 2, 3, 4, 5], 563011584⟩

private def earlier256 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved256 : Receipt (catalogue 8227) cutLedger ranks entry256.count entry256.edges :=
  earlier256.check entry256 guidedBook 2968 (by kernel_check_true) (by kernel_check_true)

private def entry257 : SearchPosition :=
  ⟨5, 11, [(1,0,9),(7,0,10),(6,1,0)], [0, 2, 3, 4, 5], 544518144⟩

private def earlier257 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved257 : Receipt (catalogue 8227) cutLedger ranks entry257.count entry257.edges :=
  earlier257.check entry257 guidedBook 2972 (by kernel_check_true) (by kernel_check_true)

private theorem moved146 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,9),(7,0,10),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved253

private theorem moved147 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,9),(7,0,10),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved254

private def entry258 : SearchPosition :=
  ⟨6, 11, [(1,0,9),(7,0,10)], [0, 2, 3, 4, 5, 6], 394795008⟩

private def earlier258 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 15128350985 (Notebook.split 15115768073 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved257).add solved254)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved253).add solved256).add moved146))
    (Notebook.split 15140933897 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved255).add solved249).add moved147)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved250).add solved251).add solved252))

private theorem solved258 : Receipt (catalogue 8227) cutLedger ranks entry258.count entry258.edges :=
  earlier258.check entry258 guidedBook 2936 (by kernel_check_true) (by kernel_check_true)

private def entry259 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,7),(7,0,9)], [0, 2, 3, 4, 5], 611303424⟩

private def earlier259 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved259 : Receipt (catalogue 8227) cutLedger ranks entry259.count entry259.edges :=
  earlier259.check entry259 guidedBook 3697 (by kernel_check_true) (by kernel_check_true)

private theorem moved148 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,8),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved259

private def entry260 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(6,1,10),(7,0,9)], [0, 2, 3, 4, 5], 574808064⟩

private def earlier260 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved260 : Receipt (catalogue 8227) cutLedger ranks entry260.count entry260.edges :=
  earlier260.check entry260 guidedBook 3910 (by kernel_check_true) (by kernel_check_true)

private theorem moved149 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,9),(7,0,8),(6,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved260

private def entry261 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,5),(7,0,9)], [0, 2, 3, 4, 5], 579477504⟩

private def earlier261 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved261 : Receipt (catalogue 8227) cutLedger ranks entry261.count entry261.edges :=
  earlier261.check entry261 guidedBook 3981 (by kernel_check_true) (by kernel_check_true)

private theorem moved150 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,8),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved261

private def entry262 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,3),(7,0,9)], [0, 2, 3, 4, 5], 575913984⟩

private def earlier262 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved262 : Receipt (catalogue 8227) cutLedger ranks entry262.count entry262.edges :=
  earlier262.check entry262 guidedBook 3949 (by kernel_check_true) (by kernel_check_true)

private theorem moved151 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,8),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved262

private def entry263 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,2),(7,0,9)], [0, 2, 3, 4, 5], 560062464⟩

private def earlier263 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved263 : Receipt (catalogue 8227) cutLedger ranks entry263.count entry263.edges :=
  earlier263.check entry263 guidedBook 4013 (by kernel_check_true) (by kernel_check_true)

private theorem moved152 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,8),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved263

private def entry264 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,4),(7,0,9)], [0, 2, 3, 4, 5], 577142784⟩

private def earlier264 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved264 : Receipt (catalogue 8227) cutLedger ranks entry264.count entry264.edges :=
  earlier264.check entry264 guidedBook 4045 (by kernel_check_true) (by kernel_check_true)

private theorem moved153 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,8),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved264

private def entry265 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,6),(7,0,9)], [0, 2, 3, 4, 5], 566697984⟩

private def earlier265 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved265 : Receipt (catalogue 8227) cutLedger ranks entry265.count entry265.edges :=
  earlier265.check entry265 guidedBook 4075 (by kernel_check_true) (by kernel_check_true)

private theorem moved154 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,8),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved265

private def entry266 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,8),(7,0,9)], [0, 2, 3, 4, 5], 568909824⟩

private def earlier266 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved266 : Receipt (catalogue 8227) cutLedger ranks entry266.count entry266.edges :=
  earlier266.check entry266 guidedBook 4105 (by kernel_check_true) (by kernel_check_true)

private theorem moved155 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,8),(6,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved266

private def entry267 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(7,0,8)], [0, 2, 3, 4, 5, 6], 395685888⟩

private def earlier267 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 15128346889 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved155).add moved151).add moved154).add moved150)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved153).add moved148).add moved152).add moved149)

private theorem solved267 : Receipt (catalogue 8227) cutLedger ranks entry267.count entry267.edges :=
  earlier267.check entry267 guidedBook 2975 (by kernel_check_true) (by kernel_check_true)

private def entry268 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,9),(7,0,9)], [0, 2, 3, 4, 5], 595826688⟩

private def earlier268 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved268 : Receipt (catalogue 8227) cutLedger ranks entry268.count entry268.edges :=
  earlier268.check entry268 guidedBook 6693 (by kernel_check_true) (by kernel_check_true)

private theorem moved156 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,3),(6,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved268

private def entry269 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(6,1,10),(7,0,9)], [0, 2, 3, 4, 5], 565936128⟩

private def earlier269 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved269 : Receipt (catalogue 8227) cutLedger ranks entry269.count entry269.edges :=
  earlier269.check entry269 guidedBook 6697 (by kernel_check_true) (by kernel_check_true)

private theorem moved157 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,9),(7,0,3),(6,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved269

private def entry270 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,5),(7,0,9)], [0, 2, 3, 4, 5], 568909824⟩

private def earlier270 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved270 : Receipt (catalogue 8227) cutLedger ranks entry270.count entry270.edges :=
  earlier270.check entry270 guidedBook 6699 (by kernel_check_true) (by kernel_check_true)

private theorem moved158 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,3),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved270

private def entry271 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,3),(7,0,9)], [0, 2, 3, 4, 5], 560062464⟩

private def earlier271 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved271 : Receipt (catalogue 8227) cutLedger ranks entry271.count entry271.edges :=
  earlier271.check entry271 guidedBook 6701 (by kernel_check_true) (by kernel_check_true)

private theorem moved159 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,3),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved271

private def entry272 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,2),(7,0,9)], [0, 2, 3, 4, 5], 558102528⟩

private def earlier272 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved272 : Receipt (catalogue 8227) cutLedger ranks entry272.count entry272.edges :=
  earlier272.check entry272 guidedBook 6703 (by kernel_check_true) (by kernel_check_true)

private theorem moved160 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,3),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved272

private def entry273 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,4),(7,0,9)], [0, 2, 3, 4, 5], 566519808⟩

private def earlier273 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved273 : Receipt (catalogue 8227) cutLedger ranks entry273.count entry273.edges :=
  earlier273.check entry273 guidedBook 6705 (by kernel_check_true) (by kernel_check_true)

private theorem moved161 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,3),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved273

private def entry274 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,6),(7,0,9)], [0, 2, 3, 4, 5], 556621824⟩

private def earlier274 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved274 : Receipt (catalogue 8227) cutLedger ranks entry274.count entry274.edges :=
  earlier274.check entry274 guidedBook 6707 (by kernel_check_true) (by kernel_check_true)

private theorem moved162 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,3),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved274

private def entry275 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,8),(7,0,9)], [0, 2, 3, 4, 5], 562495488⟩

private def earlier275 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved275 : Receipt (catalogue 8227) cutLedger ranks entry275.count entry275.edges :=
  earlier275.check entry275 guidedBook 6709 (by kernel_check_true) (by kernel_check_true)

private theorem moved163 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,3),(6,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved275

private def entry276 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(7,0,3)], [0, 2, 3, 4, 5, 6], 389332992⟩

private def earlier276 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 15128336649 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved163).add moved159).add moved162).add moved158)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved161).add moved160).add moved156).add moved157)

private theorem solved276 : Receipt (catalogue 8227) cutLedger ranks entry276.count entry276.edges :=
  earlier276.check entry276 guidedBook 2982 (by kernel_check_true) (by kernel_check_true)

private def entry277 : SearchPosition :=
  ⟨5, 10, [(1,0,7),(6,1,9),(7,0,9)], [0, 2, 3, 4, 5], 600772608⟩

private def earlier277 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved277 : Receipt (catalogue 8227) cutLedger ranks entry277.count entry277.edges :=
  earlier277.check entry277 guidedBook 4950 (by kernel_check_true) (by kernel_check_true)

private theorem moved164 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved277

private def entry278 : SearchPosition :=
  ⟨5, 11, [(1,0,7),(6,1,10),(7,0,9)], [0, 2, 3, 4, 5], 570753024⟩

private def earlier278 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved278 : Receipt (catalogue 8227) cutLedger ranks entry278.count entry278.edges :=
  earlier278.check entry278 guidedBook 4999 (by kernel_check_true) (by kernel_check_true)

private theorem moved165 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,9),(7,0,7),(6,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved278

private def entry279 : SearchPosition :=
  ⟨5, 10, [(1,0,7),(6,1,3),(7,0,9)], [0, 2, 3, 4, 5], 572596224⟩

private def earlier279 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved279 : Receipt (catalogue 8227) cutLedger ranks entry279.count entry279.edges :=
  earlier279.check entry279 guidedBook 6711 (by kernel_check_true) (by kernel_check_true)

private theorem moved166 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved279

private theorem moved167 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved279

private def entry280 : SearchPosition :=
  ⟨5, 10, [(1,0,7),(6,1,2),(7,0,9)], [0, 2, 3, 4, 5], 562587648⟩

private def earlier280 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved280 : Receipt (catalogue 8227) cutLedger ranks entry280.count entry280.edges :=
  earlier280.check entry280 guidedBook 6713 (by kernel_check_true) (by kernel_check_true)

private theorem moved168 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved280

private theorem moved169 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved280

private def entry281 : SearchPosition :=
  ⟨5, 10, [(1,0,7),(6,1,4),(7,0,9)], [0, 2, 3, 4, 5], 574439424⟩

private def earlier281 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved281 : Receipt (catalogue 8227) cutLedger ranks entry281.count entry281.edges :=
  earlier281.check entry281 guidedBook 5029 (by kernel_check_true) (by kernel_check_true)

private theorem moved170 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved281

private def entry282 : SearchPosition :=
  ⟨5, 10, [(1,0,7),(6,1,6),(7,0,9)], [0, 2, 3, 4, 5], 562397184⟩

private def earlier282 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved282 : Receipt (catalogue 8227) cutLedger ranks entry282.count entry282.edges :=
  earlier282.check entry282 guidedBook 5044 (by kernel_check_true) (by kernel_check_true)

private theorem moved171 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,7),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved282

private def entry283 : SearchPosition :=
  ⟨5, 11, [(1,0,9),(7,10,6),(6,1,7)], [0, 2, 3, 4, 5], 555752448⟩

private def earlier283 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved283 : Receipt (catalogue 8227) cutLedger ranks entry283.count entry283.edges :=
  earlier283.check entry283 guidedBook 3032 (by kernel_check_true) (by kernel_check_true)

private def entry284 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(7,2,6)], [0, 2, 3, 4, 5, 6], 333668352⟩

private def earlier284 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved284 : Receipt (catalogue 8227) cutLedger ranks entry284.count entry284.edges :=
  earlier284.check entry284 guidedBook 3051 (by kernel_check_true) (by kernel_check_true)

private def entry285 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(7,9,6)], [0, 2, 3, 4, 5, 6], 337108992⟩

private def earlier285 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved285 : Receipt (catalogue 8227) cutLedger ranks entry285.count entry285.edges :=
  earlier285.check entry285 guidedBook 3056 (by kernel_check_true) (by kernel_check_true)

private def entry286 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(7,4,6)], [0, 2, 3, 4, 5, 6], 337047552⟩

private def earlier286 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved286 : Receipt (catalogue 8227) cutLedger ranks entry286.count entry286.edges :=
  earlier286.check entry286 guidedBook 3067 (by kernel_check_true) (by kernel_check_true)

private def entry287 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(7,3,6)], [0, 2, 3, 4, 5, 6], 333852672⟩

private def earlier287 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved287 : Receipt (catalogue 8227) cutLedger ranks entry287.count entry287.edges :=
  earlier287.check entry287 guidedBook 3081 (by kernel_check_true) (by kernel_check_true)

private def entry288 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(7,1,6)], [0, 2, 3, 4, 5, 6], 334036992⟩

private def earlier288 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved288 : Receipt (catalogue 8227) cutLedger ranks entry288.count entry288.edges :=
  earlier288.check entry288 guidedBook 3093 (by kernel_check_true) (by kernel_check_true)

private theorem moved172 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved52

private theorem moved173 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved201

private theorem moved174 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved267

private theorem moved175 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved276

private theorem moved176 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,8,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved284

private theorem moved177 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,9),(7,5,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved287

private def entry289 : SearchPosition :=
  ⟨7, 10, [(1,0,9)], [0, 2, 3, 4, 5, 6, 7], 227131392⟩

private def earlier289 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 8040713 (Notebook.split 7880969 (Notebook.split 7870729 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved173).add moved174)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved276).add moved175).add moved172))
    (Notebook.split 7942409 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved267).add solved258).add solved288)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved284).add solved287).add solved286)))
    (Notebook.split 15124150537 (Notebook.split 15111567625 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved177).add moved176).add solved285)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved169).add moved167).add moved171))
    (Notebook.split 15136733449 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved166).add moved170).add solved283)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved168).add moved164).add moved165)))

private theorem solved289 : Receipt (catalogue 8227) cutLedger ranks entry289.count entry289.edges :=
  earlier289.check entry289 guidedBook 2922 (by kernel_check_true) (by kernel_check_true)

private def entry290 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(6,1,7),(7,0,5)], [0, 2, 3, 4, 5], 601863168⟩

private def earlier290 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved290 : Receipt (catalogue 8227) cutLedger ranks entry290.count entry290.edges :=
  earlier290.check entry290 guidedBook 3207 (by kernel_check_true) (by kernel_check_true)

private def entry291 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(6,1,7),(7,10,6)], [0, 2, 3, 4, 5], 557611008⟩

private def earlier291 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved291 : Receipt (catalogue 8227) cutLedger ranks entry291.count entry291.edges :=
  earlier291.check entry291 guidedBook 3231 (by kernel_check_true) (by kernel_check_true)

private def entry292 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(6,1,7),(7,7,6)], [0, 2, 3, 4, 5], 551872512⟩

private def earlier292 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved292 : Receipt (catalogue 8227) cutLedger ranks entry292.count entry292.edges :=
  earlier292.check entry292 guidedBook 3237 (by kernel_check_true) (by kernel_check_true)

private def entry293 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(6,1,7),(7,2,6)], [0, 2, 3, 4, 5], 549076992⟩

private def earlier293 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved293 : Receipt (catalogue 8227) cutLedger ranks entry293.count entry293.edges :=
  earlier293.check entry293 guidedBook 3239 (by kernel_check_true) (by kernel_check_true)

private def entry294 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(6,1,7),(7,9,6)], [0, 2, 3, 4, 5], 549500928⟩

private def earlier294 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved294 : Receipt (catalogue 8227) cutLedger ranks entry294.count entry294.edges :=
  earlier294.check entry294 guidedBook 3242 (by kernel_check_true) (by kernel_check_true)

private def entry295 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(6,1,7),(7,4,6)], [0, 2, 3, 4, 5], 563063808⟩

private def earlier295 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved295 : Receipt (catalogue 8227) cutLedger ranks entry295.count entry295.edges :=
  earlier295.check entry295 guidedBook 3244 (by kernel_check_true) (by kernel_check_true)

private def entry296 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(6,1,7),(7,3,6)], [0, 2, 3, 4, 5], 552087552⟩

private def earlier296 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved296 : Receipt (catalogue 8227) cutLedger ranks entry296.count entry296.edges :=
  earlier296.check entry296 guidedBook 3247 (by kernel_check_true) (by kernel_check_true)

private theorem moved178 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,7),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved56

private theorem moved179 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,7),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved202

private theorem moved180 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,7),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved249

private def entry297 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(6,1,7),(7,0,10)], [0, 2, 3, 4, 5], 608600064⟩

private def earlier297 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved297 : Receipt (catalogue 8227) cutLedger ranks entry297.count entry297.edges :=
  earlier297.check entry297 guidedBook 3703 (by kernel_check_true) (by kernel_check_true)

private theorem moved181 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,7),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved297

private theorem moved182 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,7),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved297

private theorem moved183 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,7),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved290

private def entry298 : SearchPosition :=
  ⟨5, 11, [(1,0,6),(6,1,7),(7,0,10)], [0, 2, 3, 4, 5], 587716608⟩

private def earlier298 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved298 : Receipt (catalogue 8227) cutLedger ranks entry298.count entry298.edges :=
  earlier298.check entry298 guidedBook 4610 (by kernel_check_true) (by kernel_check_true)

private theorem moved184 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,7),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved298

private theorem moved185 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,7),(7,8,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved293

private theorem moved186 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,7),(7,5,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved296

private def entry299 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(6,1,7)], [0, 2, 3, 4, 5, 7], 443676672⟩

private def earlier299 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16268704010 (Notebook.split 16130291978 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved179).add moved182).add moved183).add moved184)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved290).add moved178).add moved181).add moved180))
    (Notebook.split 16604248330 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved293).add solved296).add solved295).add moved186)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved292).add moved185).add solved294).add solved291))

private theorem solved299 : Receipt (catalogue 8227) cutLedger ranks entry299.count entry299.edges :=
  earlier299.check entry299 guidedBook 3180 (by kernel_check_true) (by kernel_check_true)

private def entry300 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(6,1,9),(7,0,8)], [0, 2, 3, 4, 5], 607822848⟩

private def earlier300 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved300 : Receipt (catalogue 8227) cutLedger ranks entry300.count entry300.edges :=
  earlier300.check entry300 guidedBook 3315 (by kernel_check_true) (by kernel_check_true)

private def entry301 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(6,1,9),(7,4,6)], [0, 2, 3, 4, 5], 549752832⟩

private def earlier301 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved301 : Receipt (catalogue 8227) cutLedger ranks entry301.count entry301.edges :=
  earlier301.check entry301 guidedBook 3325 (by kernel_check_true) (by kernel_check_true)

private theorem moved187 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,9),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved57

private theorem moved188 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,9),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved203

private theorem moved189 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,9),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved250

private theorem moved190 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,9),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved300

private def entry302 : SearchPosition :=
  ⟨5, 11, [(1,0,5),(6,1,9),(7,0,10)], [0, 2, 3, 4, 5], 600004608⟩

private def earlier302 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved302 : Receipt (catalogue 8227) cutLedger ranks entry302.count entry302.edges :=
  earlier302.check entry302 guidedBook 4412 (by kernel_check_true) (by kernel_check_true)

private theorem moved191 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,9),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved302

private theorem moved192 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,9),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved302

private def entry303 : SearchPosition :=
  ⟨5, 11, [(1,0,6),(6,1,9),(7,0,10)], [0, 2, 3, 4, 5], 587937792⟩

private def earlier303 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved303 : Receipt (catalogue 8227) cutLedger ranks entry303.count entry303.edges :=
  earlier303.check entry303 guidedBook 4645 (by kernel_check_true) (by kernel_check_true)

private theorem moved193 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,9),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved303

private def entry304 : SearchPosition :=
  ⟨5, 11, [(1,0,7),(6,1,9),(7,0,10)], [0, 2, 3, 4, 5], 603506688⟩

private def earlier304 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved304 : Receipt (catalogue 8227) cutLedger ranks entry304.count entry304.edges :=
  earlier304.check entry304 guidedBook 4956 (by kernel_check_true) (by kernel_check_true)

private theorem moved194 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,9),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved304

private def entry305 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(6,1,9)], [0, 2, 3, 4, 5, 7], 437256192⟩

private def earlier305 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16134490378 (Notebook.split 16121907466 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved188).add moved190)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved192).add moved193).add moved191))
    (Notebook.split 16142878986 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved187).add moved194)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved300).add moved189).add solved301))

private theorem solved305 : Receipt (catalogue 8227) cutLedger ranks entry305.count entry305.edges :=
  earlier305.check entry305 guidedBook 3298 (by kernel_check_true) (by kernel_check_true)

private theorem moved195 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,10),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved58

private theorem moved196 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,10),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved204

private theorem moved197 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,10),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved251

private def entry306 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(6,1,10),(7,0,10)], [0, 2, 3, 4, 5], 563994624⟩

private def earlier306 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved306 : Receipt (catalogue 8227) cutLedger ranks entry306.count entry306.edges :=
  earlier306.check entry306 guidedBook 3912 (by kernel_check_true) (by kernel_check_true)

private theorem moved198 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,10),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved306

private theorem moved199 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,10),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved306

private def entry307 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(6,1,10),(7,0,10)], [0, 2, 3, 4, 5], 558956544⟩

private def earlier307 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved307 : Receipt (catalogue 8227) cutLedger ranks entry307.count entry307.edges :=
  earlier307.check entry307 guidedBook 6715 (by kernel_check_true) (by kernel_check_true)

private theorem moved200 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,10),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved307

private theorem moved201 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved307

private def entry308 : SearchPosition :=
  ⟨5, 11, [(1,0,6),(6,1,10),(7,0,10)], [0, 2, 3, 4, 5], 544456704⟩

private def earlier308 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved308 : Receipt (catalogue 8227) cutLedger ranks entry308.count entry308.edges :=
  earlier308.check entry308 guidedBook 4670 (by kernel_check_true) (by kernel_check_true)

private theorem moved202 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,10),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved308

private def entry309 : SearchPosition :=
  ⟨5, 11, [(1,0,7),(6,1,10),(7,0,10)], [0, 2, 3, 4, 5], 564486144⟩

private def earlier309 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved309 : Receipt (catalogue 8227) cutLedger ranks entry309.count entry309.edges :=
  earlier309.check entry309 guidedBook 5001 (by kernel_check_true) (by kernel_check_true)

private theorem moved203 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,10),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved309

private def entry310 : SearchPosition :=
  ⟨5, 12, [(1,0,10),(6,1,11),(7,0,2)], [0, 2, 3, 4, 5], 570998784⟩

private def earlier310 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved310 : Receipt (catalogue 8227) cutLedger ranks entry310.count entry310.edges :=
  earlier310.check entry310 guidedBook 3399 (by kernel_check_true) (by kernel_check_true)

private def entry311 : SearchPosition :=
  ⟨5, 12, [(1,0,10),(6,1,11),(7,0,3)], [0, 2, 3, 4, 5], 564731904⟩

private def earlier311 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved311 : Receipt (catalogue 8227) cutLedger ranks entry311.count entry311.edges :=
  earlier311.check entry311 guidedBook 3401 (by kernel_check_true) (by kernel_check_true)

private theorem moved204 : Receipt (catalogue 8227) cutLedger ranks 12 [(1,0,10),(6,1,11),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved59

private theorem moved205 : Receipt (catalogue 8227) cutLedger ranks 12 [(1,0,10),(6,1,11),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved205

private theorem moved206 : Receipt (catalogue 8227) cutLedger ranks 12 [(1,0,10),(6,1,11),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved252

private theorem moved207 : Receipt (catalogue 8227) cutLedger ranks 12 [(1,0,10),(6,1,11),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved310

private theorem moved208 : Receipt (catalogue 8227) cutLedger ranks 12 [(1,0,10),(6,1,11),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved311

private theorem moved209 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,5),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved60

private theorem moved210 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,5),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved206

private theorem moved211 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,5),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved253

private def entry312 : SearchPosition :=
  ⟨5, 12, [(1,0,10),(6,1,3),(7,0,11)], [0, 2, 3, 4, 5], 570384384⟩

private def earlier312 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved312 : Receipt (catalogue 8227) cutLedger ranks entry312.count entry312.edges :=
  earlier312.check entry312 guidedBook 6717 (by kernel_check_true) (by kernel_check_true)

private theorem moved212 : Receipt (catalogue 8227) cutLedger ranks 12 [(1,0,10),(6,1,5),(7,0,11)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved312

private def entry313 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(6,1,5),(7,0,10)], [0, 2, 3, 4, 5], 575299584⟩

private def earlier313 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved313 : Receipt (catalogue 8227) cutLedger ranks entry313.count entry313.edges :=
  earlier313.check entry313 guidedBook 3983 (by kernel_check_true) (by kernel_check_true)

private theorem moved213 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,5),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved313

private def entry314 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(6,1,3),(7,0,10)], [0, 2, 3, 4, 5], 571736064⟩

private def earlier314 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved314 : Receipt (catalogue 8227) cutLedger ranks entry314.count entry314.edges :=
  earlier314.check entry314 guidedBook 3951 (by kernel_check_true) (by kernel_check_true)

private theorem moved214 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,5),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved314

private def entry315 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(6,1,3),(7,0,10)], [0, 2, 3, 4, 5], 559079424⟩

private def earlier315 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved315 : Receipt (catalogue 8227) cutLedger ranks entry315.count entry315.edges :=
  earlier315.check entry315 guidedBook 6719 (by kernel_check_true) (by kernel_check_true)

private theorem moved215 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,5),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved315

private def entry316 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(6,1,5),(7,0,10)], [0, 2, 3, 4, 5], 565100544⟩

private def earlier316 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved316 : Receipt (catalogue 8227) cutLedger ranks entry316.count entry316.edges :=
  earlier316.check entry316 guidedBook 6721 (by kernel_check_true) (by kernel_check_true)

private theorem moved216 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,5),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved316

private def entry317 : SearchPosition :=
  ⟨5, 11, [(1,0,7),(6,1,3),(7,0,10)], [0, 2, 3, 4, 5], 568295424⟩

private def earlier317 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved317 : Receipt (catalogue 8227) cutLedger ranks entry317.count entry317.edges :=
  earlier317.check entry317 guidedBook 6723 (by kernel_check_true) (by kernel_check_true)

private theorem moved217 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,5),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved317

private def entry318 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(6,1,5)], [0, 2, 3, 4, 5, 7], 408603648⟩

private def earlier318 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16134482186 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved210).add moved214).add moved216).add moved215)
    (Notebook.split 16142870794 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved209).add moved217)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved213).add moved211).add moved212))

private theorem solved318 : Receipt (catalogue 8227) cutLedger ranks entry318.count entry318.edges :=
  earlier318.check entry318 guidedBook 3420 (by kernel_check_true) (by kernel_check_true)

private theorem moved218 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,8),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved61

private theorem moved219 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,8),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved207

private theorem moved220 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,8),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved254

private def entry319 : SearchPosition :=
  ⟨5, 12, [(1,0,10),(6,1,2),(7,0,11)], [0, 2, 3, 4, 5], 563503104⟩

private def earlier319 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved319 : Receipt (catalogue 8227) cutLedger ranks entry319.count entry319.edges :=
  earlier319.check entry319 guidedBook 6725 (by kernel_check_true) (by kernel_check_true)

private theorem moved221 : Receipt (catalogue 8227) cutLedger ranks 12 [(1,0,10),(6,1,8),(7,0,11)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved319

private def entry320 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(6,1,2),(7,0,10)], [0, 2, 3, 4, 5], 558465024⟩

private def earlier320 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved320 : Receipt (catalogue 8227) cutLedger ranks entry320.count entry320.edges :=
  earlier320.check entry320 guidedBook 4015 (by kernel_check_true) (by kernel_check_true)

private theorem moved222 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,8),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved320

private def entry321 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(6,1,8),(7,0,10)], [0, 2, 3, 4, 5], 564486144⟩

private def earlier321 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved321 : Receipt (catalogue 8227) cutLedger ranks entry321.count entry321.edges :=
  earlier321.check entry321 guidedBook 4107 (by kernel_check_true) (by kernel_check_true)

private theorem moved223 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,8),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved321

private def entry322 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(6,1,8),(7,0,10)], [0, 2, 3, 4, 5], 562151424⟩

private def earlier322 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved322 : Receipt (catalogue 8227) cutLedger ranks entry322.count entry322.edges :=
  earlier322.check entry322 guidedBook 6727 (by kernel_check_true) (by kernel_check_true)

private theorem moved224 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,8),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved322

private def entry323 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(6,1,2),(7,0,10)], [0, 2, 3, 4, 5], 558587904⟩

private def earlier323 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved323 : Receipt (catalogue 8227) cutLedger ranks entry323.count entry323.edges :=
  earlier323.check entry323 guidedBook 6729 (by kernel_check_true) (by kernel_check_true)

private theorem moved225 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,8),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved323

private def entry324 : SearchPosition :=
  ⟨5, 11, [(1,0,6),(6,1,2),(7,0,10)], [0, 2, 3, 4, 5], 542466048⟩

private def earlier324 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved324 : Receipt (catalogue 8227) cutLedger ranks entry324.count entry324.edges :=
  earlier324.check entry324 guidedBook 6731 (by kernel_check_true) (by kernel_check_true)

private theorem moved226 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,8),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved324

private def entry325 : SearchPosition :=
  ⟨5, 11, [(1,0,7),(6,1,2),(7,0,10)], [0, 2, 3, 4, 5], 560431104⟩

private def earlier325 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved325 : Receipt (catalogue 8227) cutLedger ranks entry325.count entry325.edges :=
  earlier325.check entry325 guidedBook 6733 (by kernel_check_true) (by kernel_check_true)

private theorem moved227 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,8),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved325

private def entry326 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(6,1,8)], [0, 2, 3, 4, 5, 7], 402859008⟩

private def earlier326 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16134488330 (Notebook.split 16121905418 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved219).add moved223)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved225).add moved226).add moved224))
    (Notebook.split 16142876938 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved218).add moved227)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved222).add moved220).add moved221))

private theorem solved326 : Receipt (catalogue 8227) cutLedger ranks entry326.count entry326.edges :=
  earlier326.check entry326 guidedBook 3463 (by kernel_check_true) (by kernel_check_true)

private theorem moved228 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,6),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved63

private theorem moved229 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,6),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved209

private theorem moved230 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,6),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved256

private def entry327 : SearchPosition :=
  ⟨5, 11, [(1,0,10),(6,1,4),(7,0,10)], [0, 2, 3, 4, 5], 543105024⟩

private def earlier327 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved327 : Receipt (catalogue 8227) cutLedger ranks entry327.count entry327.edges :=
  earlier327.check entry327 guidedBook 3434 (by kernel_check_true) (by kernel_check_true)

private theorem moved231 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,6),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved327

private def entry328 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(6,1,4),(7,0,10)], [0, 2, 3, 4, 5], 566267904⟩

private def earlier328 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved328 : Receipt (catalogue 8227) cutLedger ranks entry328.count entry328.edges :=
  earlier328.check entry328 guidedBook 4047 (by kernel_check_true) (by kernel_check_true)

private theorem moved232 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,6),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved328

private theorem moved233 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,6),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved328

private def entry329 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(6,1,4),(7,0,10)], [0, 2, 3, 4, 5], 558157824⟩

private def earlier329 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved329 : Receipt (catalogue 8227) cutLedger ranks entry329.count entry329.edges :=
  earlier329.check entry329 guidedBook 6735 (by kernel_check_true) (by kernel_check_true)

private theorem moved234 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,6),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved329

private theorem moved235 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved329

private def entry330 : SearchPosition :=
  ⟨5, 11, [(1,0,6),(6,1,4),(7,0,10)], [0, 2, 3, 4, 5], 545439744⟩

private def earlier330 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved330 : Receipt (catalogue 8227) cutLedger ranks entry330.count entry330.edges :=
  earlier330.check entry330 guidedBook 4694 (by kernel_check_true) (by kernel_check_true)

private theorem moved236 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,6),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved330

private def entry331 : SearchPosition :=
  ⟨5, 11, [(1,0,7),(6,1,4),(7,0,10)], [0, 2, 3, 4, 5], 565039104⟩

private def earlier331 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved331 : Receipt (catalogue 8227) cutLedger ranks entry331.count entry331.edges :=
  earlier331.check entry331 guidedBook 5031 (by kernel_check_true) (by kernel_check_true)

private theorem moved237 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,6),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved331

private def entry332 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(6,1,6)], [0, 2, 3, 4, 5, 7], 405470208⟩

private def earlier332 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16134484234 (Notebook.split 16121901322 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved229).add moved233)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved235).add moved236).add moved234))
    (Notebook.split 16142872842 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved228).add moved237)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved232).add moved230).add moved231))

private theorem solved332 : Receipt (catalogue 8227) cutLedger ranks entry332.count entry332.edges :=
  earlier332.check entry332 guidedBook 3449 (by kernel_check_true) (by kernel_check_true)

private theorem moved238 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,4),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved62

private theorem moved239 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved208

private theorem moved240 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved255

private def entry333 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(6,1,6),(7,0,10)], [0, 2, 3, 4, 5], 566636544⟩

private def earlier333 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved333 : Receipt (catalogue 8227) cutLedger ranks entry333.count entry333.edges :=
  earlier333.check entry333 guidedBook 4077 (by kernel_check_true) (by kernel_check_true)

private theorem moved241 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,4),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved333

private theorem moved242 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,4),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved333

private def entry334 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(6,1,6),(7,0,10)], [0, 2, 3, 4, 5], 558772224⟩

private def earlier334 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved334 : Receipt (catalogue 8227) cutLedger ranks entry334.count entry334.edges :=
  earlier334.check entry334 guidedBook 6737 (by kernel_check_true) (by kernel_check_true)

private theorem moved243 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,4),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved334

private theorem moved244 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved334

private def entry335 : SearchPosition :=
  ⟨5, 11, [(1,0,7),(6,1,6),(7,0,10)], [0, 2, 3, 4, 5], 563810304⟩

private def earlier335 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved335 : Receipt (catalogue 8227) cutLedger ranks entry335.count entry335.edges :=
  earlier335.check entry335 guidedBook 5046 (by kernel_check_true) (by kernel_check_true)

private theorem moved245 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,4),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved335

private theorem moved246 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,0),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved64

private theorem moved247 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,0),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved257

private def entry336 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(6,1,0),(7,0,10)], [0, 2, 3, 4, 5], 548265984⟩

private def earlier336 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved336 : Receipt (catalogue 8227) cutLedger ranks entry336.count entry336.edges :=
  earlier336.check entry336 guidedBook 4134 (by kernel_check_true) (by kernel_check_true)

private theorem moved248 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,0),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved336

private def entry337 : SearchPosition :=
  ⟨5, 11, [(1,0,7),(6,1,0),(7,0,10)], [0, 2, 3, 4, 5], 544825344⟩

private def earlier337 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved337 : Receipt (catalogue 8227) cutLedger ranks entry337.count entry337.edges :=
  earlier337.check entry337 guidedBook 5070 (by kernel_check_true) (by kernel_check_true)

private theorem moved249 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,0),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved337

private theorem moved250 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,0,7),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved65

private theorem moved251 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,10,7),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved66

private theorem moved252 : Receipt (catalogue 8227) cutLedger ranks 12 [(1,0,10),(6,11,7),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved67

private def entry338 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(6,3,7)], [0, 2, 3, 4, 5, 7], 323155968⟩

private def earlier338 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved338 : Receipt (catalogue 8227) cutLedger ranks entry338.count entry338.edges :=
  earlier338.check entry338 guidedBook 3510 (by kernel_check_true) (by kernel_check_true)

private def entry339 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(6,2,7)], [0, 2, 3, 4, 5, 7], 323125248⟩

private def earlier339 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved339 : Receipt (catalogue 8227) cutLedger ranks entry339.count entry339.edges :=
  earlier339.check entry339 guidedBook 3525 (by kernel_check_true) (by kernel_check_true)

private theorem moved253 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,6,7),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved70

private theorem moved254 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,4,7),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved69

private def entry340 : SearchPosition :=
  ⟨6, 12, [(1,0,10),(6,1,11)], [0, 2, 3, 4, 5, 7], 409387008⟩

private def earlier340 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16130300170 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved205).add solved310).add solved311)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved208).add moved204).add moved207).add moved206)

private theorem solved340 : Receipt (catalogue 8227) cutLedger ranks entry340.count entry340.edges :=
  earlier340.check entry340 guidedBook 3390 (by kernel_check_true) (by kernel_check_true)

private def entry341 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(6,1,10)], [0, 2, 3, 4, 5, 7], 409110528⟩

private def earlier341 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16130298122 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved196).add moved199).add moved201).add moved202)
    (Notebook.split 16138686730 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved200).add moved195)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved203).add moved198).add moved197))

private theorem solved341 : Receipt (catalogue 8227) cutLedger ranks entry341.count entry341.edges :=
  earlier341.check entry341 guidedBook 3375 (by kernel_check_true) (by kernel_check_true)

private def entry342 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(6,1,4)], [0, 2, 3, 4, 5, 7], 403688448⟩

private def earlier342 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16134480138 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved239).add moved242).add moved244).add moved243)
    (Notebook.split 16142868746 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved238).add moved245)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved241).add moved240).add solved327))

private theorem solved342 : Receipt (catalogue 8227) cutLedger ranks entry342.count entry342.edges :=
  earlier342.check entry342 guidedBook 3433 (by kernel_check_true) (by kernel_check_true)

private def entry343 : SearchPosition :=
  ⟨6, 11, [(1,0,10),(6,1,0)], [0, 2, 3, 4, 5, 7], 382623744⟩

private def earlier343 : Notebook (catalogue 8227) cutLedger ranks :=
  ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved248).add moved246).add moved249).add moved247

private theorem solved343 : Receipt (catalogue 8227) cutLedger ranks entry343.count entry343.edges :=
  earlier343.check entry343 guidedBook 3475 (by kernel_check_true) (by kernel_check_true)

private theorem moved255 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved318

private theorem moved256 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved326

private theorem moved257 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,5,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved338

private theorem moved258 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,10),(6,8,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved339

private def entry344 : SearchPosition :=
  ⟨7, 11, [(1,0,10)], [0, 2, 3, 4, 5, 6, 7], 225411072⟩

private def earlier344 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 7395594 (Notebook.split 7385354 (Notebook.split 7379210 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved343).add moved256)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved255).add solved342).add solved318))
    (Notebook.split 7389450 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved332).add solved299)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved326).add solved305).add solved341)))
    (Notebook.split 16134453514 (Notebook.split 7452938 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved340).add solved339)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved338).add moved257).add moved258))
    (Notebook.split 16134650122 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved250).add moved254)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved253).add moved251).add moved252)))

private theorem solved344 : Receipt (catalogue 8227) cutLedger ranks entry344.count entry344.edges :=
  earlier344.check entry344 guidedBook 3179 (by kernel_check_true) (by kernel_check_true)

private def entry345 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,7),(7,0,4)], [0, 2, 3, 4, 5], 586395648⟩

private def earlier345 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved345 : Receipt (catalogue 8227) cutLedger ranks entry345.count entry345.edges :=
  earlier345.check entry345 guidedBook 3725 (by kernel_check_true) (by kernel_check_true)

private def entry346 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(6,1,7),(7,10,6)], [0, 2, 3, 4, 5], 555122688⟩

private def earlier346 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved346 : Receipt (catalogue 8227) cutLedger ranks entry346.count entry346.edges :=
  earlier346.check entry346 guidedBook 3732 (by kernel_check_true) (by kernel_check_true)

private def entry347 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,7),(7,7,6)], [0, 2, 3, 4, 5], 552235008⟩

private def earlier347 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved347 : Receipt (catalogue 8227) cutLedger ranks entry347.count entry347.edges :=
  earlier347.check entry347 guidedBook 3734 (by kernel_check_true) (by kernel_check_true)

private def entry348 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,7),(7,9,6)], [0, 2, 3, 4, 5], 548272128⟩

private def earlier348 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved348 : Receipt (catalogue 8227) cutLedger ranks entry348.count entry348.edges :=
  earlier348.check entry348 guidedBook 3740 (by kernel_check_true) (by kernel_check_true)

private def entry349 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,7),(7,4,6)], [0, 2, 3, 4, 5], 560898048⟩

private def earlier349 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved349 : Receipt (catalogue 8227) cutLedger ranks entry349.count entry349.edges :=
  earlier349.check entry349 guidedBook 3742 (by kernel_check_true) (by kernel_check_true)

private def entry350 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,7),(7,5,6)], [0, 2, 3, 4, 5], 553340928⟩

private def earlier350 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved350 : Receipt (catalogue 8227) cutLedger ranks entry350.count entry350.edges :=
  earlier350.check entry350 guidedBook 3746 (by kernel_check_true) (by kernel_check_true)

private def entry351 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,7),(7,3,6)], [0, 2, 3, 4, 5], 551313408⟩

private def earlier351 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved351 : Receipt (catalogue 8227) cutLedger ranks entry351.count entry351.edges :=
  earlier351.check entry351 guidedBook 3744 (by kernel_check_true) (by kernel_check_true)

private theorem moved259 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,2),(6,1,7),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved211

private def entry352 : SearchPosition :=
  ⟨6, 10, [(1,0,2),(6,1,7)], [0, 2, 3, 4, 5, 7], 441556992⟩

private def earlier352 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16335812866 (Notebook.split 16134486274 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved259).add solved345)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved72).add solved259).add solved297))
    (Notebook.split 16604248322 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved351).add solved349).add solved350)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved347).add solved348).add solved346))

private theorem solved352 : Receipt (catalogue 8227) cutLedger ranks entry352.count entry352.edges :=
  earlier352.check entry352 guidedBook 3631 (by kernel_check_true) (by kernel_check_true)

private def entry353 : SearchPosition :=
  ⟨6, 10, [(1,0,2),(6,1,9)], [0, 2, 3, 4, 5, 7], 438239232⟩

private def earlier353 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved353 : Receipt (catalogue 8227) cutLedger ranks entry353.count entry353.edges :=
  earlier353.check entry353 guidedBook 3780 (by kernel_check_true) (by kernel_check_true)

private def entry354 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(6,1,10),(7,0,5)], [0, 2, 3, 4, 5], 565592064⟩

private def earlier354 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved354 : Receipt (catalogue 8227) cutLedger ranks entry354.count entry354.edges :=
  earlier354.check entry354 guidedBook 3922 (by kernel_check_true) (by kernel_check_true)

private def entry355 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(6,1,10),(7,0,3)], [0, 2, 3, 4, 5], 565592064⟩

private def earlier355 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved355 : Receipt (catalogue 8227) cutLedger ranks entry355.count entry355.edges :=
  earlier355.check entry355 guidedBook 3920 (by kernel_check_true) (by kernel_check_true)

private def entry356 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(6,1,10),(7,0,4)], [0, 2, 3, 4, 5], 548941824⟩

private def earlier356 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved356 : Receipt (catalogue 8227) cutLedger ranks entry356.count entry356.edges :=
  earlier356.check entry356 guidedBook 3924 (by kernel_check_true) (by kernel_check_true)

private def entry357 : SearchPosition :=
  ⟨5, 11, [(1,0,2),(6,1,10),(7,0,7)], [0, 2, 3, 4, 5], 569155584⟩

private def earlier357 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved357 : Receipt (catalogue 8227) cutLedger ranks entry357.count entry357.edges :=
  earlier357.check entry357 guidedBook 3925 (by kernel_check_true) (by kernel_check_true)

private theorem moved260 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,2),(6,1,10),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved214

private def entry358 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,5),(7,0,5)], [0, 2, 3, 4, 5], 562888704⟩

private def earlier358 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved358 : Receipt (catalogue 8227) cutLedger ranks entry358.count entry358.edges :=
  earlier358.check entry358 guidedBook 3990 (by kernel_check_true) (by kernel_check_true)

private def entry359 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,5),(7,0,3)], [0, 2, 3, 4, 5], 569155584⟩

private def earlier359 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved359 : Receipt (catalogue 8227) cutLedger ranks entry359.count entry359.edges :=
  earlier359.check entry359 guidedBook 3988 (by kernel_check_true) (by kernel_check_true)

private def entry360 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,5),(7,0,7)], [0, 2, 3, 4, 5], 572964864⟩

private def earlier360 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved360 : Receipt (catalogue 8227) cutLedger ranks entry360.count entry360.edges :=
  earlier360.check entry360 guidedBook 3993 (by kernel_check_true) (by kernel_check_true)

private theorem moved261 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,2),(6,1,5),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved215

private def entry361 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,3),(7,0,5)], [0, 2, 3, 4, 5], 565592064⟩

private def earlier361 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved361 : Receipt (catalogue 8227) cutLedger ranks entry361.count entry361.edges :=
  earlier361.check entry361 guidedBook 3958 (by kernel_check_true) (by kernel_check_true)

private def entry362 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,3),(7,0,3)], [0, 2, 3, 4, 5], 559325184⟩

private def earlier362 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved362 : Receipt (catalogue 8227) cutLedger ranks entry362.count entry362.edges :=
  earlier362.check entry362 guidedBook 3956 (by kernel_check_true) (by kernel_check_true)

private def entry363 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,3),(7,0,7)], [0, 2, 3, 4, 5], 569401344⟩

private def earlier363 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved363 : Receipt (catalogue 8227) cutLedger ranks entry363.count entry363.edges :=
  earlier363.check entry363 guidedBook 3961 (by kernel_check_true) (by kernel_check_true)

private theorem moved262 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,2),(6,1,3),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved216

private def entry364 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,8),(7,0,5)], [0, 2, 3, 4, 5], 562642944⟩

private def earlier364 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved364 : Receipt (catalogue 8227) cutLedger ranks entry364.count entry364.edges :=
  earlier364.check entry364 guidedBook 4113 (by kernel_check_true) (by kernel_check_true)

private def entry365 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,8),(7,0,3)], [0, 2, 3, 4, 5], 559079424⟩

private def earlier365 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved365 : Receipt (catalogue 8227) cutLedger ranks entry365.count entry365.edges :=
  earlier365.check entry365 guidedBook 4111 (by kernel_check_true) (by kernel_check_true)

private def entry366 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,8),(7,0,4)], [0, 2, 3, 4, 5], 543019008⟩

private def earlier366 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved366 : Receipt (catalogue 8227) cutLedger ranks entry366.count entry366.edges :=
  earlier366.check entry366 guidedBook 4115 (by kernel_check_true) (by kernel_check_true)

private def entry367 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,8),(7,0,7)], [0, 2, 3, 4, 5], 558465024⟩

private def earlier367 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved367 : Receipt (catalogue 8227) cutLedger ranks entry367.count entry367.edges :=
  earlier367.check entry367 guidedBook 4116 (by kernel_check_true) (by kernel_check_true)

private theorem moved263 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,2),(6,1,8),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved213

private def entry368 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,6),(7,0,5)], [0, 2, 3, 4, 5], 558219264⟩

private def earlier368 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved368 : Receipt (catalogue 8227) cutLedger ranks entry368.count entry368.edges :=
  earlier368.check entry368 guidedBook 4082 (by kernel_check_true) (by kernel_check_true)

private def entry369 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,6),(7,0,3)], [0, 2, 3, 4, 5], 559325184⟩

private def earlier369 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved369 : Receipt (catalogue 8227) cutLedger ranks entry369.count entry369.edges :=
  earlier369.check entry369 guidedBook 4080 (by kernel_check_true) (by kernel_check_true)

private def entry370 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,6),(7,0,4)], [0, 2, 3, 4, 5], 544333824⟩

private def earlier370 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved370 : Receipt (catalogue 8227) cutLedger ranks entry370.count entry370.edges :=
  earlier370.check entry370 guidedBook 4084 (by kernel_check_true) (by kernel_check_true)

private def entry371 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,6),(7,0,7)], [0, 2, 3, 4, 5], 566329344⟩

private def earlier371 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved371 : Receipt (catalogue 8227) cutLedger ranks entry371.count entry371.edges :=
  earlier371.check entry371 guidedBook 4085 (by kernel_check_true) (by kernel_check_true)

private theorem moved264 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,2),(6,1,6),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved218

private def entry372 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,4),(7,0,8)], [0, 2, 3, 4, 5], 572104704⟩

private def earlier372 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved372 : Receipt (catalogue 8227) cutLedger ranks entry372.count entry372.edges :=
  earlier372.check entry372 guidedBook 4050 (by kernel_check_true) (by kernel_check_true)

private theorem moved265 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,2),(6,1,6),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved372

private def entry373 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,4),(7,0,5)], [0, 2, 3, 4, 5], 559570944⟩

private def earlier373 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved373 : Receipt (catalogue 8227) cutLedger ranks entry373.count entry373.edges :=
  earlier373.check entry373 guidedBook 4054 (by kernel_check_true) (by kernel_check_true)

private def entry374 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,4),(7,0,3)], [0, 2, 3, 4, 5], 558465024⟩

private def earlier374 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved374 : Receipt (catalogue 8227) cutLedger ranks entry374.count entry374.edges :=
  earlier374.check entry374 guidedBook 4052 (by kernel_check_true) (by kernel_check_true)

private def entry375 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,4),(7,0,7)], [0, 2, 3, 4, 5], 564731904⟩

private def earlier375 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved375 : Receipt (catalogue 8227) cutLedger ranks entry375.count entry375.edges :=
  earlier375.check entry375 guidedBook 4057 (by kernel_check_true) (by kernel_check_true)

private theorem moved266 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,2),(6,1,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved217

private def entry376 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,2),(7,0,5)], [0, 2, 3, 4, 5], 553672704⟩

private def earlier376 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved376 : Receipt (catalogue 8227) cutLedger ranks entry376.count entry376.edges :=
  earlier376.check entry376 guidedBook 4021 (by kernel_check_true) (by kernel_check_true)

private def entry377 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,2),(7,0,3)], [0, 2, 3, 4, 5], 557236224⟩

private def earlier377 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved377 : Receipt (catalogue 8227) cutLedger ranks entry377.count entry377.edges :=
  earlier377.check entry377 guidedBook 4019 (by kernel_check_true) (by kernel_check_true)

private def entry378 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,2),(7,0,7)], [0, 2, 3, 4, 5], 557481984⟩

private def earlier378 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved378 : Receipt (catalogue 8227) cutLedger ranks entry378.count entry378.edges :=
  earlier378.check entry378 guidedBook 4024 (by kernel_check_true) (by kernel_check_true)

private theorem moved267 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,2),(6,1,2),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved212

private def entry379 : SearchPosition :=
  ⟨5, 10, [(1,0,2),(6,1,0),(7,0,7)], [0, 2, 3, 4, 5], 545316864⟩

private def earlier379 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved379 : Receipt (catalogue 8227) cutLedger ranks entry379.count entry379.edges :=
  earlier379.check entry379 guidedBook 4140 (by kernel_check_true) (by kernel_check_true)

private def entry380 : SearchPosition :=
  ⟨6, 11, [(1,0,2),(6,1,10)], [0, 2, 3, 4, 5, 7], 408972288⟩

private def earlier380 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16134492418 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved260).add solved355).add solved356).add solved354)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved75).add solved357).add solved260).add solved306)

private theorem solved380 : Receipt (catalogue 8227) cutLedger ranks entry380.count entry380.edges :=
  earlier380.check entry380 guidedBook 3896 (by kernel_check_true) (by kernel_check_true)

private def entry381 : SearchPosition :=
  ⟨6, 10, [(1,0,2),(6,1,5)], [0, 2, 3, 4, 5, 7], 410640384⟩

private def earlier381 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16134482178 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved261).add solved359).add solved358)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved76).add solved360).add solved261).add solved313)

private theorem solved381 : Receipt (catalogue 8227) cutLedger ranks entry381.count entry381.edges :=
  earlier381.check entry381 guidedBook 3972 (by kernel_check_true) (by kernel_check_true)

private def entry382 : SearchPosition :=
  ⟨6, 10, [(1,0,2),(6,1,3)], [0, 2, 3, 4, 5, 7], 407076864⟩

private def earlier382 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16134478082 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved262).add solved362).add solved361)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved77).add solved363).add solved262).add solved314)

private theorem solved382 : Receipt (catalogue 8227) cutLedger ranks entry382.count entry382.edges :=
  earlier382.check entry382 guidedBook 3937 (by kernel_check_true) (by kernel_check_true)

private def entry383 : SearchPosition :=
  ⟨6, 10, [(1,0,2),(6,1,8)], [0, 2, 3, 4, 5, 7], 400723968⟩

private def earlier383 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16134488322 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved263).add solved365).add solved366).add solved364)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved81).add solved367).add solved266).add solved321)

private theorem solved383 : Receipt (catalogue 8227) cutLedger ranks entry383.count entry383.edges :=
  earlier383.check entry383 guidedBook 4094 (by kernel_check_true) (by kernel_check_true)

private def entry384 : SearchPosition :=
  ⟨6, 10, [(1,0,2),(6,1,2)], [0, 2, 3, 4, 5, 7], 402167808⟩

private def earlier384 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16134476034 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved267).add solved377).add solved376)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved78).add solved378).add solved263).add solved320)

private theorem solved384 : Receipt (catalogue 8227) cutLedger ranks entry384.count entry384.edges :=
  earlier384.check entry384 guidedBook 4004 (by kernel_check_true) (by kernel_check_true)

private def entry385 : SearchPosition :=
  ⟨7, 10, [(1,0,2)], [0, 2, 3, 4, 5, 6, 7], 222216192⟩

private def earlier385 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16130289922 (Notebook.split 7393538 (Notebook.split 7387394 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved384).add solved382).add solved381)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved352).add solved383).add solved353))
    (Notebook.split 16121897218 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved380).add moved266).add moved264)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved374).add solved369).add solved370).add solved373)))
    (Notebook.split 16142868738 (Notebook.split 16134484226 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved368).add solved82).add solved79)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved80).add solved379).add solved375).add solved371))
    (Notebook.split 16147067138 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved372).add moved265).add solved264)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved265).add solved336).add solved328).add solved333)))

private theorem solved385 : Receipt (catalogue 8227) cutLedger ranks entry385.count entry385.edges :=
  earlier385.check entry385 guidedBook 3630 (by kernel_check_true) (by kernel_check_true)

private def entry386 : SearchPosition :=
  ⟨4, 10, [(1,0,3),(6,1,7),(2,1,0),(4,1,5)], [0, 3, 5, 7], 821250048⟩

private def earlier386 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved386 : Receipt (catalogue 8227) cutLedger ranks entry386.count entry386.edges :=
  earlier386.check entry386 guidedBook 6739 (by kernel_check_true) (by kernel_check_true)

private theorem moved268 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,7),(2,1,3),(4,1,0)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved386

private def entry387 : SearchPosition :=
  ⟨4, 11, [(1,0,3),(6,1,7),(2,1,10),(4,1,5)], [0, 3, 5, 7], 826211328⟩

private def earlier387 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved387 : Receipt (catalogue 8227) cutLedger ranks entry387.count entry387.edges :=
  earlier387.check entry387 guidedBook 6741 (by kernel_check_true) (by kernel_check_true)

private theorem moved269 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,5),(6,1,7),(2,1,3),(4,1,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved387

private def entry388 : SearchPosition :=
  ⟨4, 10, [(1,0,3),(6,1,7),(2,1,2),(4,1,5)], [0, 3, 5, 7], 824137728⟩

private def earlier388 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved388 : Receipt (catalogue 8227) cutLedger ranks entry388.count entry388.edges :=
  earlier388.check entry388 guidedBook 6743 (by kernel_check_true) (by kernel_check_true)

private theorem moved270 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,7),(2,1,3),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved388

private def entry389 : SearchPosition :=
  ⟨4, 10, [(1,0,3),(6,1,7),(2,1,6),(4,1,5)], [0, 3, 5, 7], 819959808⟩

private def earlier389 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved389 : Receipt (catalogue 8227) cutLedger ranks entry389.count entry389.edges :=
  earlier389.check entry389 guidedBook 6745 (by kernel_check_true) (by kernel_check_true)

private theorem moved271 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,7),(2,1,3),(4,1,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved389

private def entry390 : SearchPosition :=
  ⟨4, 10, [(1,0,3),(6,1,7),(2,1,4),(4,1,5)], [0, 3, 5, 7], 822724608⟩

private def earlier390 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved390 : Receipt (catalogue 8227) cutLedger ranks entry390.count entry390.edges :=
  earlier390.check entry390 guidedBook 6747 (by kernel_check_true) (by kernel_check_true)

private theorem moved272 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,7),(2,1,3),(4,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved390

private def entry391 : SearchPosition :=
  ⟨4, 10, [(1,0,3),(6,1,7),(2,1,8),(4,1,5)], [0, 3, 5, 7], 821803008⟩

private def earlier391 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved391 : Receipt (catalogue 8227) cutLedger ranks entry391.count entry391.edges :=
  earlier391.check entry391 guidedBook 6749 (by kernel_check_true) (by kernel_check_true)

private theorem moved273 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,7),(2,1,3),(4,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved391

private def entry392 : SearchPosition :=
  ⟨4, 10, [(1,0,3),(6,1,7),(2,1,9),(4,1,5)], [0, 3, 5, 7], 816488448⟩

private def earlier392 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved392 : Receipt (catalogue 8227) cutLedger ranks entry392.count entry392.edges :=
  earlier392.check entry392 guidedBook 6752 (by kernel_check_true) (by kernel_check_true)

private theorem moved274 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,7),(2,1,3),(4,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved392

private def entry393 : SearchPosition :=
  ⟨4, 10, [(1,0,3),(6,1,7),(2,1,3),(4,1,0)], [0, 3, 5, 7], 820482048⟩

private def earlier393 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved393 : Receipt (catalogue 8227) cutLedger ranks entry393.count entry393.edges :=
  earlier393.check entry393 guidedBook 6754 (by kernel_check_true) (by kernel_check_true)

private theorem moved275 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,7),(2,1,0),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved393

private def entry394 : SearchPosition :=
  ⟨4, 11, [(1,0,3),(6,1,7),(2,1,3),(4,1,10)], [0, 3, 5, 7], 826672128⟩

private def earlier394 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved394 : Receipt (catalogue 8227) cutLedger ranks entry394.count entry394.edges :=
  earlier394.check entry394 guidedBook 6756 (by kernel_check_true) (by kernel_check_true)

private theorem moved276 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,5),(6,1,7),(2,1,10),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved394

private def entry395 : SearchPosition :=
  ⟨4, 10, [(1,0,3),(6,1,7),(2,1,3),(4,1,2)], [0, 3, 5, 7], 822140928⟩

private def earlier395 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved395 : Receipt (catalogue 8227) cutLedger ranks entry395.count entry395.edges :=
  earlier395.check entry395 guidedBook 6758 (by kernel_check_true) (by kernel_check_true)

private theorem moved277 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,7),(2,1,8),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved395

private def entry396 : SearchPosition :=
  ⟨4, 10, [(1,0,3),(6,1,7),(2,1,3),(4,1,6)], [0, 3, 5, 7], 822693888⟩

private def earlier396 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved396 : Receipt (catalogue 8227) cutLedger ranks entry396.count entry396.edges :=
  earlier396.check entry396 guidedBook 6761 (by kernel_check_true) (by kernel_check_true)

private theorem moved278 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,7),(2,1,6),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved396

private def entry397 : SearchPosition :=
  ⟨4, 10, [(1,0,3),(6,1,7),(2,1,3),(4,1,4)], [0, 3, 5, 7], 819898368⟩

private def earlier397 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved397 : Receipt (catalogue 8227) cutLedger ranks entry397.count entry397.edges :=
  earlier397.check entry397 guidedBook 6763 (by kernel_check_true) (by kernel_check_true)

private theorem moved279 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,7),(2,1,4),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved397

private def entry398 : SearchPosition :=
  ⟨4, 10, [(1,0,3),(6,1,7),(2,1,3),(4,1,8)], [0, 3, 5, 7], 821925888⟩

private def earlier398 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved398 : Receipt (catalogue 8227) cutLedger ranks entry398.count entry398.edges :=
  earlier398.check entry398 guidedBook 6765 (by kernel_check_true) (by kernel_check_true)

private theorem moved280 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,7),(2,1,2),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved398

private def entry399 : SearchPosition :=
  ⟨4, 10, [(1,0,3),(6,1,7),(2,1,3),(4,1,9)], [0, 3, 5, 7], 816549888⟩

private def earlier399 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved399 : Receipt (catalogue 8227) cutLedger ranks entry399.count entry399.edges :=
  earlier399.check entry399 guidedBook 6767 (by kernel_check_true) (by kernel_check_true)

private theorem moved281 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,7),(2,1,9),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved399

private def entry400 : SearchPosition :=
  ⟨5, 10, [(1,0,5),(6,1,7),(2,1,3)], [0, 3, 4, 5, 7], 665014272⟩

private def earlier400 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 26579487996165 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved268).add moved273).add moved272)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved271).add moved270).add moved274).add moved269)

private theorem solved400 : Receipt (catalogue 8227) cutLedger ranks entry400.count entry400.edges :=
  earlier400.check entry400 guidedBook 4246 (by kernel_check_true) (by kernel_check_true)

private def entry401 : SearchPosition :=
  ⟨6, 10, [(1,0,5),(6,1,7)], [0, 2, 3, 4, 5, 7], 438300672⟩

private def earlier401 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 26570910644485 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved400).add moved275).add moved280).add moved279)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved278).add moved277).add moved281).add moved276)

private theorem solved401 : Receipt (catalogue 8227) cutLedger ranks entry401.count entry401.edges :=
  earlier401.check entry401 guidedBook 4245 (by kernel_check_true) (by kernel_check_true)

private def entry402 : SearchPosition :=
  ⟨5, 10, [(1,0,5),(6,1,9),(7,0,7)], [0, 2, 3, 4, 5], 599083008⟩

private def earlier402 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved402 : Receipt (catalogue 8227) cutLedger ranks entry402.count entry402.edges :=
  earlier402.check entry402 guidedBook 4428 (by kernel_check_true) (by kernel_check_true)

private theorem moved282 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,9),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved89

private theorem moved283 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,9),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved220

private theorem moved284 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,9),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved268

private def entry403 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,9),(7,0,8)], [0, 2, 3, 4, 5], 601509888⟩

private def earlier403 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved403 : Receipt (catalogue 8227) cutLedger ranks entry403.count entry403.edges :=
  earlier403.check entry403 guidedBook 6769 (by kernel_check_true) (by kernel_check_true)

private theorem moved285 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,9),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved403

private def entry404 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,9),(7,0,5)], [0, 2, 3, 4, 5], 599697408⟩

private def earlier404 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved404 : Receipt (catalogue 8227) cutLedger ranks entry404.count entry404.edges :=
  earlier404.check entry404 guidedBook 6773 (by kernel_check_true) (by kernel_check_true)

private theorem moved286 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,9),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved404

private def entry405 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,9),(7,0,4)], [0, 2, 3, 4, 5], 582684672⟩

private def earlier405 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved405 : Receipt (catalogue 8227) cutLedger ranks entry405.count entry405.edges :=
  earlier405.check entry405 guidedBook 6782 (by kernel_check_true) (by kernel_check_true)

private theorem moved287 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,9),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved405

private theorem moved288 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,5),(6,1,10),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved90

private theorem moved289 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,5),(6,1,10),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved223

private theorem moved290 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,5),(6,1,10),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved269

private theorem moved291 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,5),(6,1,10),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved307

private def entry406 : SearchPosition :=
  ⟨5, 12, [(1,0,3),(6,1,10),(7,0,11)], [0, 2, 3, 4, 5], 564731904⟩

private def earlier406 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved406 : Receipt (catalogue 8227) cutLedger ranks entry406.count entry406.edges :=
  earlier406.check entry406 guidedBook 6786 (by kernel_check_true) (by kernel_check_true)

private theorem moved292 : Receipt (catalogue 8227) cutLedger ranks 12 [(1,0,5),(6,1,10),(7,0,11)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved406

private theorem moved293 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,5),(6,1,10),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved354

private theorem moved294 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,5),(6,1,10),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved355

private def entry407 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(6,1,10),(7,0,5)], [0, 2, 3, 4, 5], 563380224⟩

private def earlier407 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved407 : Receipt (catalogue 8227) cutLedger ranks entry407.count entry407.edges :=
  earlier407.check entry407 guidedBook 6789 (by kernel_check_true) (by kernel_check_true)

private theorem moved295 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,5),(6,1,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved407

private def entry408 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(6,1,10),(7,0,4)], [0, 2, 3, 4, 5], 542926848⟩

private def earlier408 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved408 : Receipt (catalogue 8227) cutLedger ranks entry408.count entry408.edges :=
  earlier408.check entry408 guidedBook 6792 (by kernel_check_true) (by kernel_check_true)

private theorem moved296 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,5),(6,1,10),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved408

private def entry409 : SearchPosition :=
  ⟨5, 11, [(1,0,3),(6,1,10),(7,0,7)], [0, 2, 3, 4, 5], 562520064⟩

private def earlier409 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved409 : Receipt (catalogue 8227) cutLedger ranks entry409.count entry409.edges :=
  earlier409.check entry409 guidedBook 6794 (by kernel_check_true) (by kernel_check_true)

private theorem moved297 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,5),(6,1,10),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved409

private def entry410 : SearchPosition :=
  ⟨6, 11, [(1,0,5),(6,1,10)], [0, 2, 3, 4, 5, 7], 403227648⟩

private def earlier410 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16138686725 (Notebook.split 16121909509 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved289).add moved294)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved295).add moved296).add moved288))
    (Notebook.split 16147075333 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved297).add moved293)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved290).add moved291).add moved292))

private theorem solved410 : Receipt (catalogue 8227) cutLedger ranks entry410.count entry410.edges :=
  earlier410.check entry410 guidedBook 4462 (by kernel_check_true) (by kernel_check_true)

private def entry411 : SearchPosition :=
  ⟨5, 10, [(1,0,5),(6,1,5),(7,0,7)], [0, 2, 3, 4, 5], 558710784⟩

private def earlier411 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved411 : Receipt (catalogue 8227) cutLedger ranks entry411.count entry411.edges :=
  earlier411.check entry411 guidedBook 4477 (by kernel_check_true) (by kernel_check_true)

private theorem moved298 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,5),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved87

private theorem moved299 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,5),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved221

private theorem moved300 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,5),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved271

private theorem moved301 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,5),(6,1,5),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved315

private theorem moved302 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,5),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved358

private theorem moved303 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,5),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved362

private def entry412 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,3),(7,0,5)], [0, 2, 3, 4, 5], 557973504⟩

private def earlier412 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved412 : Receipt (catalogue 8227) cutLedger ranks entry412.count entry412.edges :=
  earlier412.check entry412 guidedBook 6797 (by kernel_check_true) (by kernel_check_true)

private theorem moved304 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,5),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved412

private theorem moved305 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,8),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved95

private theorem moved306 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,8),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved222

private theorem moved307 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,8),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved272

private theorem moved308 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,5),(6,1,8),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved323

private theorem moved309 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,8),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved376

private theorem moved310 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,8),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved365

private def entry413 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,2),(7,0,5)], [0, 2, 3, 4, 5], 556867584⟩

private def earlier413 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved413 : Receipt (catalogue 8227) cutLedger ranks entry413.count entry413.edges :=
  earlier413.check entry413 guidedBook 6813 (by kernel_check_true) (by kernel_check_true)

private theorem moved311 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,8),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved413

private def entry414 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,2),(7,0,7)], [0, 2, 3, 4, 5], 554901504⟩

private def earlier414 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved414 : Receipt (catalogue 8227) cutLedger ranks entry414.count entry414.edges :=
  earlier414.check entry414 guidedBook 6815 (by kernel_check_true) (by kernel_check_true)

private theorem moved312 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,8),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved414

private theorem moved313 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,6),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved94

private theorem moved314 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,6),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved227

private theorem moved315 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,6),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved274

private theorem moved316 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,5),(6,1,6),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved334

private theorem moved317 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,6),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved373

private theorem moved318 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,6),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved374

private def entry415 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,4),(7,0,5)], [0, 2, 3, 4, 5], 556130304⟩

private def earlier415 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved415 : Receipt (catalogue 8227) cutLedger ranks entry415.count entry415.edges :=
  earlier415.check entry415 guidedBook 6817 (by kernel_check_true) (by kernel_check_true)

private theorem moved319 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved415

private def entry416 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,6),(7,0,7)], [0, 2, 3, 4, 5], 558465024⟩

private def earlier416 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved416 : Receipt (catalogue 8227) cutLedger ranks entry416.count entry416.edges :=
  earlier416.check entry416 guidedBook 6819 (by kernel_check_true) (by kernel_check_true)

private theorem moved320 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,6),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved416

private theorem moved321 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,2),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved92

private theorem moved322 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,2),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved225

private theorem moved323 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,2),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved275

private theorem moved324 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,5),(6,1,2),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved322

private theorem moved325 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,2),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved364

private theorem moved326 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,2),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved377

private def entry417 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,8),(7,0,5)], [0, 2, 3, 4, 5], 563994624⟩

private def earlier417 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved417 : Receipt (catalogue 8227) cutLedger ranks entry417.count entry417.edges :=
  earlier417.check entry417 guidedBook 6833 (by kernel_check_true) (by kernel_check_true)

private theorem moved327 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,2),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved417

private def entry418 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,8),(7,0,7)], [0, 2, 3, 4, 5], 558465024⟩

private def earlier418 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved418 : Receipt (catalogue 8227) cutLedger ranks entry418.count entry418.edges :=
  earlier418.check entry418 guidedBook 6835 (by kernel_check_true) (by kernel_check_true)

private theorem moved328 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,2),(7,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved418

private theorem moved329 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,0),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved88

private def entry419 : SearchPosition :=
  ⟨6, 10, [(1,0,5),(6,1,9)], [0, 2, 3, 4, 5, 7], 432586752⟩

private def earlier419 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16134490373 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved283).add moved285).add moved286).add moved287)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved282).add solved402).add moved284).add solved302)

private theorem solved419 : Receipt (catalogue 8227) cutLedger ranks entry419.count entry419.edges :=
  earlier419.check entry419 guidedBook 4411 (by kernel_check_true) (by kernel_check_true)

private def entry420 : SearchPosition :=
  ⟨6, 10, [(1,0,5),(6,1,2)], [0, 2, 3, 4, 5, 7], 401061888⟩

private def earlier420 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16138670341 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved322).add moved326).add moved327).add moved321)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved328).add moved325).add moved323).add moved324)

private theorem solved420 : Receipt (catalogue 8227) cutLedger ranks entry420.count entry420.edges :=
  earlier420.check entry420 guidedBook 4487 (by kernel_check_true) (by kernel_check_true)

private def entry421 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,5),(7,0,7)], [0, 2, 3, 4, 5], 559693824⟩

private def earlier421 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved421 : Receipt (catalogue 8227) cutLedger ranks entry421.count entry421.edges :=
  earlier421.check entry421 guidedBook 6802 (by kernel_check_true) (by kernel_check_true)

private theorem moved330 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,3),(6,1,5),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved224

private theorem moved331 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,3),(6,1,5),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved359

private theorem moved332 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,3),(6,1,5),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved361

private theorem moved333 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,3),(6,1,5),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved412

private def entry422 : SearchPosition :=
  ⟨6, 10, [(1,0,3),(6,1,5)], [0, 2, 3, 4, 5, 7], 400723968⟩

private def earlier422 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16138676483 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved330).add moved332).add moved333).add solved91)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved421).add moved331).add solved270).add solved316)

private theorem solved422 : Receipt (catalogue 8227) cutLedger ranks entry422.count entry422.edges :=
  earlier422.check entry422 guidedBook 6799 (by kernel_check_true) (by kernel_check_true)

private theorem moved334 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved422

private def entry423 : SearchPosition :=
  ⟨5, 10, [(1,0,3),(6,1,4),(7,0,7)], [0, 2, 3, 4, 5], 556621824⟩

private def earlier423 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved423 : Receipt (catalogue 8227) cutLedger ranks entry423.count entry423.edges :=
  earlier423.check entry423 guidedBook 6824 (by kernel_check_true) (by kernel_check_true)

private theorem moved335 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,3),(6,1,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved226

private theorem moved336 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,3),(6,1,4),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved369

private theorem moved337 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,3),(6,1,4),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved368

private def entry424 : SearchPosition :=
  ⟨6, 10, [(1,0,3),(6,1,4)], [0, 2, 3, 4, 5, 7], 395778048⟩

private def earlier424 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16138674435 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved335).add moved337).add solved415).add solved93)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved423).add moved336).add solved273).add solved329)

private theorem solved424 : Receipt (catalogue 8227) cutLedger ranks entry424.count entry424.edges :=
  earlier424.check entry424 guidedBook 6821 (by kernel_check_true) (by kernel_check_true)

private theorem moved338 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,1,4)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved424

private def entry425 : SearchPosition :=
  ⟨6, 10, [(1,0,3),(6,0,7)], [0, 2, 3, 4, 5, 7], 337440768⟩

private def earlier425 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add solved96

private theorem solved425 : Receipt (catalogue 8227) cutLedger ranks entry425.count entry425.edges :=
  earlier425.check entry425 guidedBook 6837 (by kernel_check_true) (by kernel_check_true)

private theorem moved339 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,0,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved425

private def entry426 : SearchPosition :=
  ⟨6, 10, [(1,0,3),(6,0,9)], [0, 2, 3, 4, 5, 7], 329920512⟩

private def earlier426 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved426 : Receipt (catalogue 8227) cutLedger ranks entry426.count entry426.edges :=
  earlier426.check entry426 guidedBook 6844 (by kernel_check_true) (by kernel_check_true)

private theorem moved340 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved426

private def entry427 : SearchPosition :=
  ⟨6, 10, [(1,0,3),(6,2,7)], [0, 2, 3, 4, 5, 7], 322572288⟩

private def earlier427 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved427 : Receipt (catalogue 8227) cutLedger ranks entry427.count entry427.edges :=
  earlier427.check entry427 guidedBook 6850 (by kernel_check_true) (by kernel_check_true)

private theorem moved341 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,5),(6,8,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved427

private def entry428 : SearchPosition :=
  ⟨7, 10, [(1,0,5)], [0, 2, 3, 4, 5, 6, 7], 219758592⟩

private def earlier428 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16121905413 (Notebook.split 7616773 (Notebook.split 7381253 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved339).add moved340).add solved420).add moved334)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved338).add solved401).add solved419).add solved410))
    (Notebook.split 16117704965 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved341).add moved299).add moved314).add moved306)
    (Notebook.split 16117711109 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved303).add moved318)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved310).add moved304).add moved319))))
    (Notebook.split 16142870789 (Notebook.split 16134488325 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved311).add moved329).add moved298).add moved313)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved305).add solved411).add moved320).add moved312))
    (Notebook.split 16147067141 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved302).add moved317).add moved309).add moved300)
    (Notebook.split 16151259397 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved315).add moved307)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved301).add moved316).add moved308))))

private theorem solved428 : Receipt (catalogue 8227) cutLedger ranks entry428.count entry428.edges :=
  earlier428.check entry428 guidedBook 4244 (by kernel_check_true) (by kernel_check_true)

private def entry429 : SearchPosition :=
  ⟨5, 10, [(1,0,6),(6,1,7),(7,0,3)], [0, 2, 3, 4, 5], 581173248⟩

private def earlier429 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved429 : Receipt (catalogue 8227) cutLedger ranks entry429.count entry429.edges :=
  earlier429.check entry429 guidedBook 4617 (by kernel_check_true) (by kernel_check_true)

private theorem moved342 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,7),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved98

private theorem moved343 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,7),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved229

private theorem moved344 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,7),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved345

private theorem moved345 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,7),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved345

private theorem moved346 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,7),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved429

private def entry430 : SearchPosition :=
  ⟨5, 10, [(1,0,6),(6,1,9),(7,0,8)], [0, 2, 3, 4, 5], 589320192⟩

private def earlier430 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved430 : Receipt (catalogue 8227) cutLedger ranks entry430.count entry430.edges :=
  earlier430.check entry430 guidedBook 4649 (by kernel_check_true) (by kernel_check_true)

private def entry431 : SearchPosition :=
  ⟨5, 10, [(1,0,6),(6,1,9),(7,0,7)], [0, 2, 3, 4, 5], 585572352⟩

private def earlier431 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved431 : Receipt (catalogue 8227) cutLedger ranks entry431.count entry431.edges :=
  earlier431.check entry431 guidedBook 4654 (by kernel_check_true) (by kernel_check_true)

private theorem moved347 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,9),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved99

private theorem moved348 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,9),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved230

private theorem moved349 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,9),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved430

private theorem moved350 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,9),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved405

private theorem moved351 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,9),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved405

private def entry432 : SearchPosition :=
  ⟨5, 11, [(1,0,6),(6,1,10),(7,0,7)], [0, 2, 3, 4, 5], 546705408⟩

private def earlier432 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved432 : Receipt (catalogue 8227) cutLedger ranks entry432.count entry432.edges :=
  earlier432.check entry432 guidedBook 4676 (by kernel_check_true) (by kernel_check_true)

private theorem moved352 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,6),(6,1,10),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved100

private theorem moved353 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,6),(6,1,10),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved231

private theorem moved354 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,6),(6,1,10),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved356

private theorem moved355 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,6),(6,1,10),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved408

private theorem moved356 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,6),(6,1,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved408

private theorem moved357 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,5),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved101

private def entry433 : SearchPosition :=
  ⟨6, 10, [(1,0,6),(6,1,5)], [0, 2, 3, 4, 5, 7], 384841728⟩

private def earlier433 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved357

private theorem solved433 : Receipt (catalogue 8227) cutLedger ranks entry433.count entry433.edges :=
  earlier433.check entry433 guidedBook 4680 (by kernel_check_true) (by kernel_check_true)

private theorem moved358 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,8),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved102

private def entry434 : SearchPosition :=
  ⟨5, 10, [(1,0,6),(6,1,2),(7,0,9)], [0, 2, 3, 4, 5], 544186368⟩

private def earlier434 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved434 : Receipt (catalogue 8227) cutLedger ranks entry434.count entry434.edges :=
  earlier434.check entry434 guidedBook 6853 (by kernel_check_true) (by kernel_check_true)

private theorem moved359 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,8),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved434

private theorem moved360 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,6),(6,1,8),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved324

private theorem moved361 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,8),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved366

private def entry435 : SearchPosition :=
  ⟨6, 10, [(1,0,6),(6,1,8)], [0, 2, 3, 4, 5, 7], 379133952⟩

private def earlier435 : Notebook (catalogue 8227) cutLedger ranks :=
  ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved361).add moved358).add moved359).add moved360

private theorem solved435 : Receipt (catalogue 8227) cutLedger ranks entry435.count entry435.edges :=
  earlier435.check entry435 guidedBook 4713 (by kernel_check_true) (by kernel_check_true)

private theorem moved362 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,6),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved104

private theorem moved363 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,4),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved103

private theorem moved364 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved232

private theorem moved365 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,4),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved370

private theorem moved366 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,0),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved105

private theorem moved367 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved433

private theorem moved368 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,6),(6,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved435

private def entry436 : SearchPosition :=
  ⟨7, 10, [(1,0,6)], [0, 2, 3, 4, 5, 6, 7], 216686592⟩

private def earlier436 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16130296070 (Notebook.split 16117702918 (Notebook.split 16113508614 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved368).add moved367).add solved433).add solved435)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved364).add moved343).add moved348).add moved353))
    (Notebook.split 16121903366 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved365).add moved345).add moved349).add moved354)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved429).add moved351).add moved356).add moved346)))
    (Notebook.split 16138684678 (Notebook.split 16134484230 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved350).add moved355).add moved366).add moved363)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved362).add moved342).add moved347).add moved352))
    (Notebook.split 16151257350 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved431).add solved432).add moved344).add solved430)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved330).add solved298).add solved303).add solved308)))

private theorem solved436 : Receipt (catalogue 8227) cutLedger ranks entry436.count entry436.edges :=
  earlier436.check entry436 guidedBook 4605 (by kernel_check_true) (by kernel_check_true)

private theorem moved369 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,7),(2,1,3),(4,1,5),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved233

private def entry437 : SearchPosition :=
  ⟨4, 11, [(1,0,7),(6,1,7),(2,1,3),(4,1,10)], [0, 3, 5, 7], 824491008⟩

private def earlier437 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved437 : Receipt (catalogue 8227) cutLedger ranks entry437.count entry437.edges :=
  earlier437.check entry437 guidedBook 4791 (by kernel_check_true) (by kernel_check_true)

private def entry438 : SearchPosition :=
  ⟨4, 10, [(1,0,7),(6,1,7),(2,1,3),(4,1,6)], [0, 3, 5, 7], 817102848⟩

private def earlier438 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved438 : Receipt (catalogue 8227) cutLedger ranks entry438.count entry438.edges :=
  earlier438.check entry438 guidedBook 4800 (by kernel_check_true) (by kernel_check_true)

private def entry439 : SearchPosition :=
  ⟨4, 10, [(1,0,7),(6,1,7),(2,1,3),(4,1,4)], [0, 3, 5, 7], 818208768⟩

private def earlier439 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved439 : Receipt (catalogue 8227) cutLedger ranks entry439.count entry439.edges :=
  earlier439.check entry439 guidedBook 4797 (by kernel_check_true) (by kernel_check_true)

private def entry440 : SearchPosition :=
  ⟨4, 10, [(1,0,7),(6,1,7),(2,1,3),(4,1,2)], [0, 3, 5, 7], 822325248⟩

private def earlier440 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved440 : Receipt (catalogue 8227) cutLedger ranks entry440.count entry440.edges :=
  earlier440.check entry440 guidedBook 4794 (by kernel_check_true) (by kernel_check_true)

private def entry441 : SearchPosition :=
  ⟨4, 10, [(1,0,7),(6,1,7),(2,1,3),(4,1,9)], [0, 3, 5, 7], 815689728⟩

private def earlier441 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved441 : Receipt (catalogue 8227) cutLedger ranks entry441.count entry441.edges :=
  earlier441.check entry441 guidedBook 4805 (by kernel_check_true) (by kernel_check_true)

private def entry442 : SearchPosition :=
  ⟨4, 10, [(1,0,7),(6,1,7),(2,1,0),(4,1,5)], [0, 3, 5, 7], 820697088⟩

private def earlier442 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved442 : Receipt (catalogue 8227) cutLedger ranks entry442.count entry442.edges :=
  earlier442.check entry442 guidedBook 4826 (by kernel_check_true) (by kernel_check_true)

private theorem moved370 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,7),(2,1,3),(4,1,0)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved442

private def entry443 : SearchPosition :=
  ⟨4, 10, [(1,0,7),(6,1,7),(2,1,2),(4,1,5)], [0, 3, 5, 7], 819929088⟩

private def earlier443 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved443 : Receipt (catalogue 8227) cutLedger ranks entry443.count entry443.edges :=
  earlier443.check entry443 guidedBook 4839 (by kernel_check_true) (by kernel_check_true)

private theorem moved371 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,7),(2,1,3),(4,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved443

private theorem moved372 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,7),(6,1,7),(2,1,10),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved437

private theorem moved373 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,7),(2,1,8),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved440

private theorem moved374 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,7),(2,1,6),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved438

private theorem moved375 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,7),(2,1,4),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved439

private theorem moved376 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,7),(2,1,9),(4,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved441

private def entry444 : SearchPosition :=
  ⟨6, 10, [(1,0,7),(6,1,7)], [0, 2, 3, 4, 5, 7], 438362112⟩

private def earlier444 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 26570919033095 (Notebook.split 26570885478663 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved370).add solved440).add solved439)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved442).add solved443).add moved375).add moved374))
    (Notebook.split 26596667865351 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved373).add moved376).add moved372).add solved438)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved371).add solved441).add solved437).add moved369))

private theorem solved444 : Receipt (catalogue 8227) cutLedger ranks entry444.count entry444.edges :=
  earlier444.check entry444 guidedBook 4775 (by kernel_check_true) (by kernel_check_true)

private def entry445 : SearchPosition :=
  ⟨5, 10, [(1,0,7),(6,1,9),(7,0,8)], [0, 2, 3, 4, 5], 605657088⟩

private def earlier445 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved445 : Receipt (catalogue 8227) cutLedger ranks entry445.count entry445.edges :=
  earlier445.check entry445 guidedBook 4965 (by kernel_check_true) (by kernel_check_true)

private theorem moved377 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,9),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved234

private theorem moved378 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,9),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved445

private theorem moved379 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,9),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved402

private theorem moved380 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,9),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved402

private theorem moved381 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,9),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved431

private theorem moved382 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,7),(6,1,10),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved108

private theorem moved383 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,7),(6,1,10),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved235

private theorem moved384 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,7),(6,1,10),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved357

private theorem moved385 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,7),(6,1,10),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved357

private theorem moved386 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,7),(6,1,10),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved409

private theorem moved387 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,7),(6,1,10),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved409

private theorem moved388 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,7),(6,1,10),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved432

private theorem moved389 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,5),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved109

private theorem moved390 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,5),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved236

private theorem moved391 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,5),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved279

private theorem moved392 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,7),(6,1,5),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved317

private theorem moved393 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,5),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved360

private theorem moved394 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,5),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved363

private theorem moved395 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,5),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved411

private theorem moved396 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,5),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved421

private def entry446 : SearchPosition :=
  ⟨6, 10, [(1,0,7),(6,1,5)], [0, 2, 3, 4, 5, 7], 403021824⟩

private def earlier446 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16134482183 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved390).add moved394).add moved396).add moved395)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved389).add moved393).add moved391).add moved392)

private theorem solved446 : Receipt (catalogue 8227) cutLedger ranks entry446.count entry446.edges :=
  earlier446.check entry446 guidedBook 5017 (by kernel_check_true) (by kernel_check_true)

private theorem moved397 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,8),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved110

private theorem moved398 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,8),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved237

private theorem moved399 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,8),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved280

private theorem moved400 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,0,7),(6,1,8),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved325

private theorem moved401 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,8),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved378

private theorem moved402 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,8),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved367

private theorem moved403 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,8),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved418

private theorem moved404 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,8),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved414

private def entry447 : SearchPosition :=
  ⟨6, 10, [(1,0,7),(6,1,8)], [0, 2, 3, 4, 5, 7], 394795008⟩

private def earlier447 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16134488327 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved398).add moved402).add moved404).add moved403)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved397).add moved401).add moved399).add moved400)

private theorem solved447 : Receipt (catalogue 8227) cutLedger ranks entry447.count entry447.edges :=
  earlier447.check entry447 guidedBook 5058 (by kernel_check_true) (by kernel_check_true)

private theorem moved405 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,6),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved112

private theorem moved406 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,6),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved239

private theorem moved407 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,6),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved375

private theorem moved408 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,6),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved375

private theorem moved409 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,6),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved423

private theorem moved410 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,6),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved423

private theorem moved411 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,4),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved111

private theorem moved412 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved238

private theorem moved413 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,4),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved371

private theorem moved414 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,4),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved371

private theorem moved415 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,4),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved416

private theorem moved416 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved416

private theorem moved417 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,0),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved113

private theorem moved418 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,0),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved240

private theorem moved419 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,0),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved379

private def entry448 : SearchPosition :=
  ⟨6, 10, [(1,0,7),(6,1,9)], [0, 2, 3, 4, 5, 7], 429023232⟩

private def earlier448 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16130296071 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved377).add moved378).add moved380).add moved381)
    (Notebook.split 16142878983 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved379).add solved116)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved445).add solved277).add solved304))

private theorem solved448 : Receipt (catalogue 8227) cutLedger ranks entry448.count entry448.edges :=
  earlier448.check entry448 guidedBook 4931 (by kernel_check_true) (by kernel_check_true)

private def entry449 : SearchPosition :=
  ⟨6, 11, [(1,0,7),(6,1,10)], [0, 2, 3, 4, 5, 7], 404164608⟩

private def earlier449 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16130298119 (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved383).add moved385).add moved387).add moved388)
    (Notebook.split 16142881031 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved386).add moved382)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved384).add solved278).add solved309))

private theorem solved449 : Receipt (catalogue 8227) cutLedger ranks entry449.count entry449.edges :=
  earlier449.check entry449 guidedBook 4998 (by kernel_check_true) (by kernel_check_true)

private theorem moved420 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved446

private theorem moved421 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,7),(6,1,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved447

private def entry450 : SearchPosition :=
  ⟨7, 10, [(1,0,7)], [0, 2, 3, 4, 5, 6, 7], 215457792⟩

private def earlier450 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16121897223 (Notebook.split 7393543 (Notebook.split 7387399 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved421).add moved420).add solved446)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved444).add solved447).add solved448))
    (Notebook.split 16113512711 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved449).add moved418).add moved412)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved406).add moved419).add moved414).add moved408)))
    (Notebook.split 16142868743 (Notebook.split 16130289927 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved416).add moved410).add moved415)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved409).add moved417).add moved411).add moved405))
    (Notebook.split 16147067143 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved413).add moved407).add solved281)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved282).add solved337).add solved331).add solved335)))

private theorem solved450 : Receipt (catalogue 8227) cutLedger ranks entry450.count entry450.edges :=
  earlier450.check entry450 guidedBook 4774 (by kernel_check_true) (by kernel_check_true)

private def entry451 : SearchPosition :=
  ⟨5, 11, [(1,10,4),(6,1,7),(7,0,3)], [0, 2, 3, 4, 5], 552511488⟩

private def earlier451 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved451 : Receipt (catalogue 8227) cutLedger ranks entry451.count entry451.edges :=
  earlier451.check entry451 guidedBook 5190 (by kernel_check_true) (by kernel_check_true)

private theorem moved422 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,7),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved118

private theorem moved423 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,7),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved242

private theorem moved424 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,7),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved283

private theorem moved425 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,7),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved291

private theorem moved426 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,7),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved346

private theorem moved427 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,7),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved346

private theorem moved428 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,7),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved451

private def entry452 : SearchPosition :=
  ⟨5, 11, [(1,10,4),(6,1,9),(7,0,8)], [0, 2, 3, 4, 5], 546404352⟩

private def earlier452 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved452 : Receipt (catalogue 8227) cutLedger ranks entry452.count entry452.edges :=
  earlier452.check entry452 guidedBook 5212 (by kernel_check_true) (by kernel_check_true)

private theorem moved429 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,9),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved119

private theorem moved430 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,9),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved452

private theorem moved431 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,10),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved120

private theorem moved432 : Receipt (catalogue 8227) cutLedger ranks 12 [(1,10,4),(6,1,11),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved121

private theorem moved433 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,3),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved122

private def entry453 : SearchPosition :=
  ⟨6, 11, [(1,10,4),(6,1,3)], [0, 2, 3, 4, 5, 7], 347246592⟩

private def earlier453 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved433

private theorem solved453 : Receipt (catalogue 8227) cutLedger ranks entry453.count entry453.edges :=
  earlier453.check entry453 guidedBook 5239 (by kernel_check_true) (by kernel_check_true)

private theorem moved434 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,2),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved123

private def entry454 : SearchPosition :=
  ⟨6, 11, [(1,10,4),(6,1,2)], [0, 2, 3, 4, 5, 7], 345802752⟩

private def earlier454 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved434

private theorem solved454 : Receipt (catalogue 8227) cutLedger ranks entry454.count entry454.edges :=
  earlier454.check entry454 guidedBook 5249 (by kernel_check_true) (by kernel_check_true)

private theorem moved435 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,6),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved125

private theorem moved436 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,4),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved124

private theorem moved437 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,0),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved126

private theorem moved438 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved453

private theorem moved439 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,4),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved454

private def entry455 : SearchPosition :=
  ⟨7, 11, [(1,10,4)], [0, 2, 3, 4, 5, 6, 7], 167503872⟩

private def earlier455 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16134480292 (Notebook.split 16117709220 (Notebook.split 7383460 (((Notebook.empty (catalogue 8227) cutLedger ranks).add solved454).add solved453)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved438).add moved439).add moved423))
    (Notebook.split 16121903524 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved427).add moved430)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved451).add moved428).add moved437)))
    (Notebook.split 16134494628 (Notebook.split 16134486436 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved436).add moved435)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved422).add moved429).add moved431))
    (Notebook.split 16142879140 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved432).add moved426)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved452).add moved424).add moved425)))

private theorem solved455 : Receipt (catalogue 8227) cutLedger ranks entry455.count entry455.edges :=
  earlier455.check entry455 guidedBook 5185 (by kernel_check_true) (by kernel_check_true)

private def entry456 : SearchPosition :=
  ⟨5, 10, [(1,7,4),(6,1,7),(7,0,3)], [0, 2, 3, 4, 5], 549500928⟩

private def earlier456 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved456 : Receipt (catalogue 8227) cutLedger ranks entry456.count entry456.edges :=
  earlier456.check entry456 guidedBook 5297 (by kernel_check_true) (by kernel_check_true)

private theorem moved440 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,7,4),(6,1,7),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved128

private theorem moved441 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,7,4),(6,1,7),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved292

private theorem moved442 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,7,4),(6,1,7),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved347

private theorem moved443 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,7,4),(6,1,7),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved347

private theorem moved444 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,7,4),(6,1,7),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved456

private theorem moved445 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,7,4),(6,1,10),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved129

private theorem moved446 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,7,4),(6,1,3),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private def entry457 : SearchPosition :=
  ⟨6, 10, [(1,7,4),(6,1,3)], [0, 2, 3, 4, 5, 7], 345403392⟩

private def earlier457 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved446

private theorem solved457 : Receipt (catalogue 8227) cutLedger ranks entry457.count entry457.edges :=
  earlier457.check entry457 guidedBook 5337 (by kernel_check_true) (by kernel_check_true)

private theorem moved447 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,7,4),(6,1,2),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved131

private def entry458 : SearchPosition :=
  ⟨6, 10, [(1,7,4),(6,1,2)], [0, 2, 3, 4, 5, 7], 345526272⟩

private def earlier458 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved447

private theorem solved458 : Receipt (catalogue 8227) cutLedger ranks entry458.count entry458.edges :=
  earlier458.check entry458 guidedBook 5346 (by kernel_check_true) (by kernel_check_true)

private theorem moved448 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,7,4),(6,1,6),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved133

private theorem moved449 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,7,4),(6,1,4),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved132

private theorem moved450 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,7,4),(6,1,0),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved134

private theorem moved451 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,7,4),(6,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved457

private theorem moved452 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,7,4),(6,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved458

private def entry459 : SearchPosition :=
  ⟨7, 10, [(1,7,4)], [0, 2, 3, 4, 5, 6, 7], 165138432⟩

private def earlier459 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 16134472052 (Notebook.split 7389556 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved458).add solved457).add moved451)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved452).add moved443).add solved456).add moved444))
    (Notebook.split 16134486388 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved450).add moved449).add moved448)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved440).add moved445).add moved442).add moved441))

private theorem solved459 : Receipt (catalogue 8227) cutLedger ranks entry459.count entry459.edges :=
  earlier459.check entry459 guidedBook 5291 (by kernel_check_true) (by kernel_check_true)

private theorem moved453 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,8,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved243

private theorem moved454 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,8,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved284

private theorem moved455 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,2,4),(7,0,10),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved293

private def entry460 : SearchPosition :=
  ⟨6, 11, [(1,2,4),(7,0,10)], [0, 2, 3, 4, 5, 6], 336125952⟩

private def earlier460 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved455

private theorem solved460 : Receipt (catalogue 8227) cutLedger ranks entry460.count entry460.edges :=
  earlier460.check entry460 guidedBook 6855 (by kernel_check_true) (by kernel_check_true)

private theorem moved456 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,8,4),(7,0,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved460

private def entry461 : SearchPosition :=
  ⟨6, 10, [(1,2,4),(7,0,8)], [0, 2, 3, 4, 5, 6], 322609152⟩

private def earlier461 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved461 : Receipt (catalogue 8227) cutLedger ranks entry461.count entry461.edges :=
  earlier461.check entry461 guidedBook 6865 (by kernel_check_true) (by kernel_check_true)

private theorem moved457 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,8,4),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved461

private def entry462 : SearchPosition :=
  ⟨7, 10, [(1,8,4)], [0, 2, 3, 4, 5, 6, 7], 160899072⟩

private def earlier462 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 7876996 (((Notebook.empty (catalogue 8227) cutLedger ranks).add moved453).add moved457)
    ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved197).add moved454).add moved456)

private theorem solved462 : Receipt (catalogue 8227) cutLedger ranks entry462.count entry462.edges :=
  earlier462.check entry462 guidedBook 5383 (by kernel_check_true) (by kernel_check_true)

private theorem moved458 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,9,4),(7,0,10),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved294

private theorem moved459 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,9,4),(7,0,2),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved348

private def entry463 : SearchPosition :=
  ⟨6, 10, [(1,9,4),(7,0,2)], [0, 2, 3, 4, 5, 6], 337907712⟩

private def earlier463 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved459

private theorem solved463 : Receipt (catalogue 8227) cutLedger ranks entry463.count entry463.edges :=
  earlier463.check entry463 guidedBook 5442 (by kernel_check_true) (by kernel_check_true)

private def entry464 : SearchPosition :=
  ⟨6, 10, [(1,9,4),(7,0,3)], [0, 2, 3, 4, 5, 6], 335941632⟩

private def earlier464 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved464 : Receipt (catalogue 8227) cutLedger ranks entry464.count entry464.edges :=
  earlier464.check entry464 guidedBook 5451 (by kernel_check_true) (by kernel_check_true)

private theorem moved460 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,9,4),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved137

private theorem moved461 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,9,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved244

private theorem moved462 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,9,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved285

private theorem moved463 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,9,4),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved463

private theorem moved464 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,9,4),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved464

private theorem moved465 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,6,4),(7,0,10),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved295

private theorem moved466 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,6,4),(7,0,10),(6,1,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved301

private theorem moved467 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,4),(7,0,8),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved349

private def entry465 : SearchPosition :=
  ⟨6, 10, [(1,6,4),(7,0,8)], [0, 2, 3, 4, 5, 6], 337231872⟩

private def earlier465 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved467

private theorem solved465 : Receipt (catalogue 8227) cutLedger ranks entry465.count entry465.edges :=
  earlier465.check entry465 guidedBook 5492 (by kernel_check_true) (by kernel_check_true)

private def entry466 : SearchPosition :=
  ⟨6, 10, [(1,6,4),(7,0,3)], [0, 2, 3, 4, 5, 6], 335941632⟩

private def earlier466 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved466 : Receipt (catalogue 8227) cutLedger ranks entry466.count entry466.edges :=
  earlier466.check entry466 guidedBook 5502 (by kernel_check_true) (by kernel_check_true)

private theorem moved468 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,4),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved140

private theorem moved469 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved245

private theorem moved470 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved286

private theorem moved471 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,4),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved465

private theorem moved472 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,4),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved466

private theorem moved473 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,3,4),(7,0,10),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved296

private theorem moved474 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,3,4),(7,0,8),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved351

private theorem moved475 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,3,4),(7,0,2),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved350

private theorem moved476 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,3,4),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved141

private theorem moved477 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,3,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved246

private theorem moved478 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,3,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved287

private def entry467 : SearchPosition :=
  ⟨6, 10, [(1,5,4),(7,0,4)], [0, 2, 3, 4, 5, 6], 326172672⟩

private def earlier467 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved467 : Receipt (catalogue 8227) cutLedger ranks entry467.count entry467.edges :=
  earlier467.check entry467 guidedBook 6868 (by kernel_check_true) (by kernel_check_true)

private theorem moved479 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,3,4),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved467

private def entry468 : SearchPosition :=
  ⟨7, 10, [(1,3,4)], [0, 2, 3, 4, 5, 6, 7], 159240192⟩

private def earlier468 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 7883060 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved477).add moved479).add moved476)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved478).add moved475).add moved474).add moved473)

private theorem solved468 : Receipt (catalogue 8227) cutLedger ranks entry468.count entry468.edges :=
  earlier468.check entry468 guidedBook 5529 (by kernel_check_true) (by kernel_check_true)

private def entry469 : SearchPosition :=
  ⟨6, 10, [(1,1,4),(7,0,8)], [0, 2, 3, 4, 5, 6], 329981952⟩

private def earlier469 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved469 : Receipt (catalogue 8227) cutLedger ranks entry469.count entry469.edges :=
  earlier469.check entry469 guidedBook 5603 (by kernel_check_true) (by kernel_check_true)

private def entry470 : SearchPosition :=
  ⟨6, 10, [(1,1,4),(7,0,5)], [0, 2, 3, 4, 5, 6], 331640832⟩

private def earlier470 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved470 : Receipt (catalogue 8227) cutLedger ranks entry470.count entry470.edges :=
  earlier470.check entry470 guidedBook 5605 (by kernel_check_true) (by kernel_check_true)

private theorem moved480 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,1,4),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved142

private theorem moved481 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,1,4),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved247

private theorem moved482 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,1,4),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved288

private theorem moved483 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,1,4),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved469

private theorem moved484 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,1,4),(7,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved470

private theorem moved485 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,9),(6,1,7),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved143

private theorem moved486 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,9),(6,1,9),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved144

private theorem moved487 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,5),(6,1,9),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved145

private theorem moved488 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,3),(6,1,7),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved146

private def entry471 : SearchPosition :=
  ⟨6, 10, [(1,6,3),(6,1,7)], [0, 2, 3, 4, 5, 7], 338270208⟩

private def earlier471 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved488

private theorem solved471 : Receipt (catalogue 8227) cutLedger ranks entry471.count entry471.edges :=
  earlier471.check entry471 guidedBook 6871 (by kernel_check_true) (by kernel_check_true)

private theorem moved489 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,5),(6,1,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved471

private def entry472 : SearchPosition :=
  ⟨7, 10, [(1,6,5)], [0, 2, 3, 4, 5, 6, 7], 119427072⟩

private def earlier472 : Notebook (catalogue 8227) cutLedger ranks :=
  ((Notebook.empty (catalogue 8227) cutLedger ranks).add moved489).add moved487

private theorem solved472 : Receipt (catalogue 8227) cutLedger ranks entry472.count entry472.edges :=
  earlier472.check entry472 guidedBook 5680 (by kernel_check_true) (by kernel_check_true)

private def entry473 : SearchPosition :=
  ⟨7, 10, [(1,2,9)], [0, 2, 3, 4, 5, 6, 7], 118566912⟩

private def earlier473 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved473 : Receipt (catalogue 8227) cutLedger ranks entry473.count entry473.edges :=
  earlier473.check entry473 guidedBook 5706 (by kernel_check_true) (by kernel_check_true)

private theorem moved490 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,6,10),(6,1,7),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved149

private theorem moved491 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,6,10),(6,1,9),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved150

private def entry474 : SearchPosition :=
  ⟨7, 10, [(1,2,5)], [0, 2, 3, 4, 5, 6, 7], 117153792⟩

private def earlier474 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved474 : Receipt (catalogue 8227) cutLedger ranks entry474.count entry474.edges :=
  earlier474.check entry474 guidedBook 5819 (by kernel_check_true) (by kernel_check_true)

private def entry475 : SearchPosition :=
  ⟨7, 11, [(1,10,3)], [0, 2, 3, 4, 5, 6, 7], 117000192⟩

private def earlier475 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved475 : Receipt (catalogue 8227) cutLedger ranks entry475.count entry475.edges :=
  earlier475.check entry475 guidedBook 5865 (by kernel_check_true) (by kernel_check_true)

private def entry476 : SearchPosition :=
  ⟨7, 10, [(1,2,3)], [0, 2, 3, 4, 5, 6, 7], 116969472⟩

private def earlier476 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved476 : Receipt (catalogue 8227) cutLedger ranks entry476.count entry476.edges :=
  earlier476.check entry476 guidedBook 5897 (by kernel_check_true) (by kernel_check_true)

private def entry477 : SearchPosition :=
  ⟨7, 10, [(1,7,3)], [0, 2, 3, 4, 5, 6, 7], 116723712⟩

private def earlier477 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved477 : Receipt (catalogue 8227) cutLedger ranks entry477.count entry477.edges :=
  earlier477.check entry477 guidedBook 5917 (by kernel_check_true) (by kernel_check_true)

private theorem moved492 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,7),(6,1,7),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved155

private theorem moved493 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,7),(6,1,9),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved156

private def entry478 : SearchPosition :=
  ⟨7, 10, [(1,1,3)], [0, 2, 3, 4, 5, 6, 7], 114628608⟩

private def earlier478 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved478 : Receipt (catalogue 8227) cutLedger ranks entry478.count entry478.edges :=
  earlier478.check entry478 guidedBook 6033 (by kernel_check_true) (by kernel_check_true)

private def entry479 : SearchPosition :=
  ⟨7, 11, [(1,2,10)], [0, 2, 3, 4, 5, 6, 7], 113958912⟩

private def earlier479 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved479 : Receipt (catalogue 8227) cutLedger ranks entry479.count entry479.edges :=
  earlier479.check entry479 guidedBook 6084 (by kernel_check_true) (by kernel_check_true)

private theorem moved494 : Receipt (catalogue 8227) cutLedger ranks 12 [(1,10,11),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved159

private theorem moved495 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,2),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved160

private def entry480 : SearchPosition :=
  ⟨7, 11, [(1,10,2)], [0, 2, 3, 4, 5, 6, 7], 112760832⟩

private def earlier480 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved495

private theorem solved480 : Receipt (catalogue 8227) cutLedger ranks entry480.count entry480.edges :=
  earlier480.check entry480 guidedBook 6125 (by kernel_check_true) (by kernel_check_true)

private theorem moved496 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,2),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved162

private def entry481 : SearchPosition :=
  ⟨7, 10, [(1,6,2)], [0, 2, 3, 4, 5, 6, 7], 112730112⟩

private def earlier481 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved496

private theorem solved481 : Receipt (catalogue 8227) cutLedger ranks entry481.count entry481.edges :=
  earlier481.check entry481 guidedBook 6136 (by kernel_check_true) (by kernel_check_true)

private def entry482 : SearchPosition :=
  ⟨7, 10, [(1,7,2)], [0, 2, 3, 4, 5, 6, 7], 112668672⟩

private def earlier482 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved482 : Receipt (catalogue 8227) cutLedger ranks entry482.count entry482.edges :=
  earlier482.check entry482 guidedBook 6148 (by kernel_check_true) (by kernel_check_true)

private theorem moved497 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,1),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved164

private theorem moved498 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,7),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved165

private theorem moved499 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,8,7),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved166

private def entry483 : SearchPosition :=
  ⟨7, 10, [(1,8,7)], [0, 2, 3, 4, 5, 6, 7], 111255552⟩

private def earlier483 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved499

private theorem solved483 : Receipt (catalogue 8227) cutLedger ranks entry483.count entry483.edges :=
  earlier483.check entry483 guidedBook 6189 (by kernel_check_true) (by kernel_check_true)

private theorem moved500 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,3,9),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved167

private def entry484 : SearchPosition :=
  ⟨7, 10, [(1,3,9)], [0, 2, 3, 4, 5, 6, 7], 111071232⟩

private def earlier484 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved500

private theorem solved484 : Receipt (catalogue 8227) cutLedger ranks entry484.count entry484.edges :=
  earlier484.check entry484 guidedBook 6198 (by kernel_check_true) (by kernel_check_true)

private theorem moved501 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,9,3),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved168

private def entry485 : SearchPosition :=
  ⟨7, 10, [(1,9,3)], [0, 2, 3, 4, 5, 6, 7], 110333952⟩

private def earlier485 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved501

private theorem solved485 : Receipt (catalogue 8227) cutLedger ranks entry485.count entry485.edges :=
  earlier485.check entry485 guidedBook 6211 (by kernel_check_true) (by kernel_check_true)

private theorem moved502 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,3,10),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved169

private def entry486 : SearchPosition :=
  ⟨7, 11, [(1,3,10)], [0, 2, 3, 4, 5, 6, 7], 109719552⟩

private def earlier486 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved502

private theorem solved486 : Receipt (catalogue 8227) cutLedger ranks entry486.count entry486.edges :=
  earlier486.check entry486 guidedBook 6223 (by kernel_check_true) (by kernel_check_true)

private theorem moved503 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,9,10),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved170

private theorem moved504 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,9,2),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved171

private def entry487 : SearchPosition :=
  ⟨7, 10, [(1,9,2)], [0, 2, 3, 4, 5, 6, 7], 109350912⟩

private def earlier487 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved504

private theorem solved487 : Receipt (catalogue 8227) cutLedger ranks entry487.count entry487.edges :=
  earlier487.check entry487 guidedBook 6238 (by kernel_check_true) (by kernel_check_true)

private def entry488 : SearchPosition :=
  ⟨7, 10, [(1,8,2)], [0, 2, 3, 4, 5, 6, 7], 108920832⟩

private def earlier488 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved488 : Receipt (catalogue 8227) cutLedger ranks entry488.count entry488.edges :=
  earlier488.check entry488 guidedBook 6276 (by kernel_check_true) (by kernel_check_true)

private theorem moved505 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,5,3),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved173

private def entry489 : SearchPosition :=
  ⟨7, 10, [(1,5,3)], [0, 2, 3, 4, 5, 6, 7], 108920832⟩

private def earlier489 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved505

private theorem solved489 : Receipt (catalogue 8227) cutLedger ranks entry489.count entry489.edges :=
  earlier489.check entry489 guidedBook 6264 (by kernel_check_true) (by kernel_check_true)

private def entry490 : SearchPosition :=
  ⟨7, 10, [(1,5,2)], [0, 2, 3, 4, 5, 6, 7], 108675072⟩

private def earlier490 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved490 : Receipt (catalogue 8227) cutLedger ranks entry490.count entry490.edges :=
  earlier490.check entry490 guidedBook 6287 (by kernel_check_true) (by kernel_check_true)

private theorem moved506 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,6),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved175

private theorem moved507 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,7,6),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved176

private def entry491 : SearchPosition :=
  ⟨7, 10, [(1,3,2)], [0, 2, 3, 4, 5, 6, 7], 108490752⟩

private def earlier491 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved491 : Receipt (catalogue 8227) cutLedger ranks entry491.count entry491.edges :=
  earlier491.check entry491 guidedBook 6320 (by kernel_check_true) (by kernel_check_true)

private theorem moved508 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,3,7),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved178

private def entry492 : SearchPosition :=
  ⟨7, 10, [(1,3,7)], [0, 2, 3, 4, 5, 6, 7], 106831872⟩

private def earlier492 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved508

private theorem solved492 : Receipt (catalogue 8227) cutLedger ranks entry492.count entry492.edges :=
  earlier492.check entry492 guidedBook 6330 (by kernel_check_true) (by kernel_check_true)

private theorem moved509 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,9,6),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved179

private theorem moved510 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,3,1),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved180

private def entry493 : SearchPosition :=
  ⟨7, 10, [(1,3,1)], [0, 2, 3, 4, 5, 6, 7], 106278912⟩

private def earlier493 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved510

private theorem solved493 : Receipt (catalogue 8227) cutLedger ranks entry493.count entry493.edges :=
  earlier493.check entry493 guidedBook 6360 (by kernel_check_true) (by kernel_check_true)

private theorem moved511 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,1),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved181

private theorem moved512 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,1,9),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved182

private def entry494 : SearchPosition :=
  ⟨7, 10, [(1,8,6)], [0, 2, 3, 4, 5, 6, 7], 104435712⟩

private def earlier494 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved494 : Receipt (catalogue 8227) cutLedger ranks entry494.count entry494.edges :=
  earlier494.check entry494 guidedBook 6383 (by kernel_check_true) (by kernel_check_true)

private def entry495 : SearchPosition :=
  ⟨7, 10, [(1,1,2)], [0, 2, 3, 4, 5, 6, 7], 104312832⟩

private def earlier495 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved495 : Receipt (catalogue 8227) cutLedger ranks entry495.count entry495.edges :=
  earlier495.check entry495 guidedBook 6389 (by kernel_check_true) (by kernel_check_true)

private theorem moved513 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,8,1),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved185

private def entry496 : SearchPosition :=
  ⟨7, 10, [(1,8,1)], [0, 2, 3, 4, 5, 6, 7], 103821312⟩

private def earlier496 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved513

private theorem solved496 : Receipt (catalogue 8227) cutLedger ranks entry496.count entry496.edges :=
  earlier496.check entry496 guidedBook 6400 (by kernel_check_true) (by kernel_check_true)

private def entry497 : SearchPosition :=
  ⟨7, 10, [(1,5,6)], [0, 2, 3, 4, 5, 6, 7], 102653952⟩

private def earlier497 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved497 : Receipt (catalogue 8227) cutLedger ranks entry497.count entry497.edges :=
  earlier497.check entry497 guidedBook 6404 (by kernel_check_true) (by kernel_check_true)

private theorem moved514 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,9,1),(7,0,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved187

private def entry498 : SearchPosition :=
  ⟨7, 11, [(1,6,10)], [0, 2, 3, 4, 5, 6, 7], 118106112⟩

private def earlier498 : Notebook (catalogue 8227) cutLedger ranks :=
  ((Notebook.empty (catalogue 8227) cutLedger ranks).add moved490).add moved491

private theorem solved498 : Receipt (catalogue 8227) cutLedger ranks entry498.count entry498.edges :=
  earlier498.check entry498 guidedBook 5729 (by kernel_check_true) (by kernel_check_true)

private def entry499 : SearchPosition :=
  ⟨7, 11, [(1,10,9)], [0, 2, 3, 4, 5, 6, 7], 117368832⟩

private def earlier499 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved499 : Receipt (catalogue 8227) cutLedger ranks entry499.count entry499.edges :=
  earlier499.check entry499 guidedBook 5791 (by kernel_check_true) (by kernel_check_true)

private def entry500 : SearchPosition :=
  ⟨7, 11, [(1,7,10)], [0, 2, 3, 4, 5, 6, 7], 114665472⟩

private def earlier500 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved500 : Receipt (catalogue 8227) cutLedger ranks entry500.count entry500.edges :=
  earlier500.check entry500 guidedBook 5976 (by kernel_check_true) (by kernel_check_true)

private def entry501 : SearchPosition :=
  ⟨7, 11, [(1,1,10)], [0, 2, 3, 4, 5, 6, 7], 114204672⟩

private def earlier501 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved501 : Receipt (catalogue 8227) cutLedger ranks entry501.count entry501.edges :=
  earlier501.check entry501 guidedBook 6055 (by kernel_check_true) (by kernel_check_true)

private def entry502 : SearchPosition :=
  ⟨7, 10, [(1,6,9)], [0, 2, 3, 4, 5, 6, 7], 124035072⟩

private def earlier502 : Notebook (catalogue 8227) cutLedger ranks :=
  ((Notebook.empty (catalogue 8227) cutLedger ranks).add moved485).add moved486

private theorem solved502 : Receipt (catalogue 8227) cutLedger ranks entry502.count entry502.edges :=
  earlier502.check entry502 guidedBook 5618 (by kernel_check_true) (by kernel_check_true)

private def entry503 : SearchPosition :=
  ⟨7, 10, [(1,6,7)], [0, 2, 3, 4, 5, 6, 7], 115433472⟩

private def earlier503 : Notebook (catalogue 8227) cutLedger ranks :=
  ((Notebook.empty (catalogue 8227) cutLedger ranks).add moved492).add moved493

private theorem solved503 : Receipt (catalogue 8227) cutLedger ranks entry503.count entry503.edges :=
  earlier503.check entry503 guidedBook 5941 (by kernel_check_true) (by kernel_check_true)

private def entry504 : SearchPosition :=
  ⟨7, 10, [(1,7,9)], [0, 2, 3, 4, 5, 6, 7], 122923008⟩

private def earlier504 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved504 : Receipt (catalogue 8227) cutLedger ranks entry504.count entry504.edges :=
  earlier504.check entry504 guidedBook 5654 (by kernel_check_true) (by kernel_check_true)

private def entry505 : SearchPosition :=
  ⟨7, 10, [(1,9,7)], [0, 2, 3, 4, 5, 6, 7], 114659328⟩

private def earlier505 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved505 : Receipt (catalogue 8227) cutLedger ranks entry505.count entry505.edges :=
  earlier505.check entry505 guidedBook 6002 (by kernel_check_true) (by kernel_check_true)

private def entry506 : SearchPosition :=
  ⟨7, 10, [(1,7,1)], [0, 2, 3, 4, 5, 6, 7], 117952512⟩

private def earlier506 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved506 : Receipt (catalogue 8227) cutLedger ranks entry506.count entry506.edges :=
  earlier506.check entry506 guidedBook 5769 (by kernel_check_true) (by kernel_check_true)

private def entry507 : SearchPosition :=
  ⟨7, 10, [(1,1,7)], [0, 2, 3, 4, 5, 6, 7], 117030912⟩

private def earlier507 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.empty (catalogue 8227) cutLedger ranks

private theorem solved507 : Receipt (catalogue 8227) cutLedger ranks entry507.count entry507.edges :=
  earlier507.check entry507 guidedBook 5841 (by kernel_check_true) (by kernel_check_true)

private def entry508 : SearchPosition :=
  ⟨7, 12, [(1,10,11)], [0, 2, 3, 4, 5, 6, 7], 113359872⟩

private def earlier508 : Notebook (catalogue 8227) cutLedger ranks :=
  (Notebook.empty (catalogue 8227) cutLedger ranks).add moved494

private theorem solved508 : Receipt (catalogue 8227) cutLedger ranks entry508.count entry508.edges :=
  earlier508.check entry508 guidedBook 6107 (by kernel_check_true) (by kernel_check_true)

private theorem moved515 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved385

private theorem moved516 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved428

private theorem moved517 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,2,4)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved462

private theorem moved518 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,5,4)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved468

private theorem moved519 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved472

private theorem moved520 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,8,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved473

private theorem moved521 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,8,3)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved474

private theorem moved522 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved475

private theorem moved523 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,8,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved476

private theorem moved524 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,7,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved477

private theorem moved525 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,1,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved478

private theorem moved526 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,8,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved479

private theorem moved527 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,10,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved480

private theorem moved528 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,6,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved481

private theorem moved529 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,7,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved482

private theorem moved530 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,2,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved483

private theorem moved531 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,5,9)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved484

private theorem moved532 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,9,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved485

private theorem moved533 : Receipt (catalogue 8227) cutLedger ranks 11 [(1,5,10)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved486

private theorem moved534 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,9,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved487

private theorem moved535 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,2,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved488

private theorem moved536 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,3,5)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved489

private theorem moved537 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,3,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved490

private theorem moved538 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,5,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved491

private theorem moved539 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,5,7)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved492

private theorem moved540 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,5,1)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved493

private theorem moved541 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,2,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved494

private theorem moved542 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,1,8)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved495

private theorem moved543 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,2,1)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved496

private theorem moved544 : Receipt (catalogue 8227) cutLedger ranks 10 [(1,3,6)] :=
  Receipt.movePerm (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved497

private def entry509 : SearchPosition :=
  ⟨8, 10, [], [0, 1, 2, 3, 4, 5, 6, 7], 0⟩

private def earlier509 : Notebook (catalogue 8227) cutLedger ranks :=
  Notebook.split 2425 (Notebook.split 2357 (Notebook.split 2328 (Notebook.split 2312 (Notebook.split 2308 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved248).add solved385).add moved516)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved198).add solved428).add solved436).add solved450))
    (Notebook.split 2322 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved515).add solved289).add solved344)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved495).add solved478).add moved525).add solved507)))
    (Notebook.split 2343 (Notebook.split 2339 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved542).add solved501).add moved543)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved476).add moved517).add solved474).add moved541))
    (Notebook.split 2346 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved530).add moved535).add solved473)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved479).add solved493).add solved491).add solved468))))
    (Notebook.split 2394 (Notebook.split 2386 (Notebook.split 2360 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved536).add moved544).add solved492)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved537).add solved484).add solved486).add moved540))
    (Notebook.split 2390 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved490).add solved489).add moved518)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved497).add moved539).add moved538).add moved531)))
    (Notebook.split 2410 (Notebook.split 2405 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved533).add solved481).add moved519)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved472).add solved503).add moved528).add solved502))
    (Notebook.split 2419 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved498).add solved506).add solved482)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved477).add solved459).add moved524).add moved529)))))
    (Notebook.split 7868820 (Notebook.split 2455 (Notebook.split 2438 (Notebook.split 2434 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved504).add solved500).add solved496)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved488).add moved521).add solved462).add moved523))
    (Notebook.split 2442 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved494).add solved483).add moved520)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved526).add solved487).add solved485).add moved532)))
    (Notebook.split 2473 (Notebook.split 2467 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved505).add moved534).add solved480)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved475).add solved455).add moved522).add moved527))
    (Notebook.split 7866724 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved499).add solved508).add moved481)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved469).add moved461).add moved483).add moved471))))
    (Notebook.split 7877014 (Notebook.split 7876884 (Notebook.split 7870868 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved463).add moved484).add solved466)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add solved464).add solved470).add moved472).add moved464))
    (Notebook.split 7876964 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved480).add moved512).add moved511)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved468).add moved507).add moved514).add moved460)))
    (Notebook.split 7881108 (Notebook.split 7877030 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved509).add moved503).add moved497)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved506).add moved498).add solved469).add solved465))
    (Notebook.split 7883156 ((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved463).add moved482).add moved470)
    (((((Notebook.empty (catalogue 8227) cutLedger ranks).add moved462).add moved465).add moved458).add moved466)))))

private theorem solved509 : Receipt (catalogue 8227) cutLedger ranks entry509.count entry509.edges :=
  earlier509.check entry509 guidedBook 0 (by kernel_check_true) (by kernel_check_true)

theorem completeSearch : Receipt (catalogue 8227) cutLedger ranks (catalogue 8227).count [] :=
  solved509

#print axioms completeSearch
end Levine.BookPair.ResidualTransfers.Row8227
