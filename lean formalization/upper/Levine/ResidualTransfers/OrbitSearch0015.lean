import Levine.ResidualTransfers.OrbitData0015
import Levine.ResidualTransfers.GuideData0015
import Levine.BookPairGuidedSound

namespace Levine.BookPair.ResidualTransfers.Row0015
open PriceSearch PriceSearch.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def entry0 : SearchPosition :=
  ⟨1, 10, [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,9)], [2], 1551040512⟩

private def earlier0 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved0 : Receipt (catalogue 15) cutLedger ranks entry0.count entry0.edges :=
  earlier0.check entry0 guidedBook 8 (by kernel_check_true) (by kernel_check_true)

private def entry1 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,8)], [2], 1548091392⟩

private def earlier1 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved1 : Receipt (catalogue 15) cutLedger ranks entry1.count entry1.edges :=
  earlier1.check entry1 guidedBook 10 (by kernel_check_true) (by kernel_check_true)

private def entry2 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,3)], [2], 1532362752⟩

private def earlier2 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved2 : Receipt (catalogue 15) cutLedger ranks entry2.count entry2.edges :=
  earlier2.check entry2 guidedBook 9 (by kernel_check_true) (by kernel_check_true)

private def entry3 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,6)], [2], 1546125312⟩

private def earlier3 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved3 : Receipt (catalogue 15) cutLedger ranks entry3.count entry3.edges :=
  earlier3.check entry3 guidedBook 11 (by kernel_check_true) (by kernel_check_true)

private def entry4 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,7)], [2], 1546125312⟩

private def earlier4 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved4 : Receipt (catalogue 15) cutLedger ranks entry4.count entry4.edges :=
  earlier4.check entry4 guidedBook 13 (by kernel_check_true) (by kernel_check_true)

private def entry5 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,5)], [2], 1548091392⟩

private def earlier5 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved5 : Receipt (catalogue 15) cutLedger ranks entry5.count entry5.edges :=
  earlier5.check entry5 guidedBook 12 (by kernel_check_true) (by kernel_check_true)

private def entry6 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,2),(6,1,3),(0,1,2),(3,0,2),(7,0,4)], [2], 1532362752⟩

private def earlier6 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved6 : Receipt (catalogue 15) cutLedger ranks entry6.count entry6.edges :=
  earlier6.check entry6 guidedBook 948 (by kernel_check_true) (by kernel_check_true)

private theorem moved0 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved6

private def entry7 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,1),(0,1,2),(6,1,3),(3,0,2),(7,0,4)], [2], 1526464512⟩

private def earlier7 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved7 : Receipt (catalogue 15) cutLedger ranks entry7.count entry7.edges :=
  earlier7.check entry7 guidedBook 1004 (by kernel_check_true) (by kernel_check_true)

private theorem moved1 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved7

private def entry8 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,3),(3,0,3),(7,0,4)], [2], 1534328832⟩

private def earlier8 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved8 : Receipt (catalogue 15) cutLedger ranks entry8.count entry8.edges :=
  earlier8.check entry8 guidedBook 34 (by kernel_check_true) (by kernel_check_true)

private theorem moved2 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,3),(3,0,4),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved8

private def entry9 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,3),(3,0,7),(7,0,4)], [2], 1546125312⟩

private def earlier9 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved9 : Receipt (catalogue 15) cutLedger ranks entry9.count entry9.edges :=
  earlier9.check entry9 guidedBook 44 (by kernel_check_true) (by kernel_check_true)

private theorem moved3 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,3),(3,0,8),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved9

private def entry10 : SearchPosition :=
  ⟨3, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,3)], [2, 3, 7], 1182400512⟩

private def earlier10 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.split 283665122579854083006721 (Notebook.split 283664942435868988186881 ((((Notebook.empty (catalogue 15) cutLedger ranks).add moved1).add moved0).add solved2)
    ((((Notebook.empty (catalogue 15) cutLedger ranks).add solved8).add moved2).add solved9))
    (Notebook.split 283886267335956483842305 ((((Notebook.empty (catalogue 15) cutLedger ranks).add moved3).add solved5).add solved3)
    ((((Notebook.empty (catalogue 15) cutLedger ranks).add solved4).add solved1).add solved0))

private theorem solved10 : Receipt (catalogue 15) cutLedger ranks entry10.count entry10.edges :=
  earlier10.check entry10 guidedBook 5 (by kernel_check_true) (by kernel_check_true)

private def entry11 : SearchPosition :=
  ⟨1, 10, [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,9),(3,0,2),(7,0,4)], [2], 1551040512⟩

private def earlier11 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved11 : Receipt (catalogue 15) cutLedger ranks entry11.count entry11.edges :=
  earlier11.check entry11 guidedBook 68 (by kernel_check_true) (by kernel_check_true)

private def entry12 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,7),(3,0,2),(7,0,4)], [2], 1548091392⟩

private def earlier12 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved12 : Receipt (catalogue 15) cutLedger ranks entry12.count entry12.edges :=
  earlier12.check entry12 guidedBook 94 (by kernel_check_true) (by kernel_check_true)

private def entry13 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,5),(3,0,2),(7,0,4)], [2], 1548091392⟩

private def earlier13 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved13 : Receipt (catalogue 15) cutLedger ranks entry13.count entry13.edges :=
  earlier13.check entry13 guidedBook 86 (by kernel_check_true) (by kernel_check_true)

private def entry14 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,3),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,4)], [2], 1532362752⟩

private def earlier14 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved14 : Receipt (catalogue 15) cutLedger ranks entry14.count entry14.edges :=
  earlier14.check entry14 guidedBook 2001 (by kernel_check_true) (by kernel_check_true)

private theorem moved4 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,4),(3,0,2),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved14

private def entry15 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,2),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,4)], [2], 1532362752⟩

private def earlier15 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved15 : Receipt (catalogue 15) cutLedger ranks entry15.count entry15.edges :=
  earlier15.check entry15 guidedBook 2783 (by kernel_check_true) (by kernel_check_true)

private theorem moved5 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,2),(3,0,2),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved15

private def entry16 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,0),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,4)], [2], 1526464512⟩

private def earlier16 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved16 : Receipt (catalogue 15) cutLedger ranks entry16.count entry16.edges :=
  earlier16.check entry16 guidedBook 3003 (by kernel_check_true) (by kernel_check_true)

private theorem moved6 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,0),(3,0,2),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved16

private def entry17 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,6),(7,0,4),(3,0,2)], [2], 1546125312⟩

private def earlier17 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved17 : Receipt (catalogue 15) cutLedger ranks entry17.count entry17.edges :=
  earlier17.check entry17 guidedBook 109 (by kernel_check_true) (by kernel_check_true)

private def entry18 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,2),(6,1,8),(7,0,4),(3,0,2)], [2], 1546125312⟩

private def earlier18 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved18 : Receipt (catalogue 15) cutLedger ranks entry18.count entry18.edges :=
  earlier18.check entry18 guidedBook 119 (by kernel_check_true) (by kernel_check_true)

private def entry19 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,2)], [2, 3, 6, 7], 962199552⟩

private def earlier19 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.split 283664906389479783178497 (((((Notebook.empty (catalogue 15) cutLedger ranks).add solved10).add solved17).add solved18).add moved6)
    (Notebook.split 283664906442256341311745 (((Notebook.empty (catalogue 15) cutLedger ranks).add moved5).add moved4)
    ((((Notebook.empty (catalogue 15) cutLedger ranks).add solved13).add solved12).add solved11))

private theorem solved19 : Receipt (catalogue 15) cutLedger ranks entry19.count entry19.edges :=
  earlier19.check entry19 guidedBook 4 (by kernel_check_true) (by kernel_check_true)

private def entry20 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,6)], [2, 3, 6, 7], 907149312⟩

private def earlier20 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved20 : Receipt (catalogue 15) cutLedger ranks entry20.count entry20.edges :=
  earlier20.check entry20 guidedBook 166 (by kernel_check_true) (by kernel_check_true)

private def entry21 : SearchPosition :=
  ⟨3, 10, [(1,0,1),(4,1,4),(5,0,3),(0,1,9),(6,1,3)], [2, 3, 7], 1144061952⟩

private def earlier21 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved21 : Receipt (catalogue 15) cutLedger ranks entry21.count entry21.edges :=
  earlier21.check entry21 guidedBook 208 (by kernel_check_true) (by kernel_check_true)

private def entry22 : SearchPosition :=
  ⟨3, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,5),(6,1,3)], [2, 3, 7], 1141112832⟩

private def earlier22 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved22 : Receipt (catalogue 15) cutLedger ranks entry22.count entry22.edges :=
  earlier22.check entry22 guidedBook 331 (by kernel_check_true) (by kernel_check_true)

private def entry23 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,3),(7,0,4),(3,0,2),(6,1,3)], [2], 1534328832⟩

private def earlier23 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved23 : Receipt (catalogue 15) cutLedger ranks entry23.count entry23.edges :=
  earlier23.check entry23 guidedBook 266 (by kernel_check_true) (by kernel_check_true)

private theorem moved7 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,4),(5,0,3),(0,1,4),(6,1,3),(3,0,2),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved23

private def entry24 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,7),(6,1,3),(3,0,2),(7,0,4)], [2], 1546125312⟩

private def earlier24 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved24 : Receipt (catalogue 15) cutLedger ranks entry24.count entry24.edges :=
  earlier24.check entry24 guidedBook 407 (by kernel_check_true) (by kernel_check_true)

private theorem moved8 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,4),(5,0,3),(0,1,8),(6,1,3),(3,0,2),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved24

private def entry25 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,7),(6,1,3),(3,0,7),(7,0,4)], [2], 1523318784⟩

private def earlier25 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved25 : Receipt (catalogue 15) cutLedger ranks entry25.count entry25.edges :=
  earlier25.check entry25 guidedBook 424 (by kernel_check_true) (by kernel_check_true)

private theorem moved9 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,4),(5,0,3),(0,1,8),(6,1,3),(3,0,8),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved25

private def entry26 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,7)], [2, 3, 6, 7], 909115392⟩

private def earlier26 : Notebook (catalogue 15) cutLedger ranks :=
  ((Notebook.empty (catalogue 15) cutLedger ranks).add solved24).add solved25

private theorem solved26 : Receipt (catalogue 15) cutLedger ranks entry26.count entry26.edges :=
  earlier26.check entry26 guidedBook 404 (by kernel_check_true) (by kernel_check_true)

private def entry27 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,8)], [2, 3, 6, 7], 905183232⟩

private def earlier27 : Notebook (catalogue 15) cutLedger ranks :=
  ((Notebook.empty (catalogue 15) cutLedger ranks).add moved8).add moved9

private theorem solved27 : Receipt (catalogue 15) cutLedger ranks entry27.count entry27.edges :=
  earlier27.check entry27 guidedBook 445 (by kernel_check_true) (by kernel_check_true)

private def entry28 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,0)], [2, 3, 6, 7], 911081472⟩

private def earlier28 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved28 : Receipt (catalogue 15) cutLedger ranks entry28.count entry28.edges :=
  earlier28.check entry28 guidedBook 376 (by kernel_check_true) (by kernel_check_true)

private def entry29 : SearchPosition :=
  ⟨4, 10, [(1,0,1),(4,1,4),(5,0,3),(0,1,9)], [2, 3, 6, 7], 914030592⟩

private def earlier29 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved21

private theorem solved29 : Receipt (catalogue 15) cutLedger ranks entry29.count entry29.edges :=
  earlier29.check entry29 guidedBook 207 (by kernel_check_true) (by kernel_check_true)

private def entry30 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,4)], [2, 3, 6, 7], 901251072⟩

private def earlier30 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add moved7

private theorem solved30 : Receipt (catalogue 15) cutLedger ranks entry30.count entry30.edges :=
  earlier30.check entry30 guidedBook 297 (by kernel_check_true) (by kernel_check_true)

private def entry31 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,3)], [2, 3, 6, 7], 893386752⟩

private def earlier31 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved23

private theorem solved31 : Receipt (catalogue 15) cutLedger ranks entry31.count entry31.edges :=
  earlier31.check entry31 guidedBook 263 (by kernel_check_true) (by kernel_check_true)

private def entry32 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(4,1,4),(5,0,3),(0,1,5)], [2, 3, 6, 7], 913047552⟩

private def earlier32 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved22

private theorem solved32 : Receipt (catalogue 15) cutLedger ranks entry32.count entry32.edges :=
  earlier32.check entry32 guidedBook 330 (by kernel_check_true) (by kernel_check_true)

private def entry33 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,4),(5,0,3)], [0, 2, 3, 6, 7], 745930752⟩

private def earlier33 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.split 17777958101249 (((((Notebook.empty (catalogue 15) cutLedger ranks).add solved28).add solved19).add solved31).add solved30)
    (Notebook.split 17795137970433 (((Notebook.empty (catalogue 15) cutLedger ranks).add solved32).add solved20)
    ((((Notebook.empty (catalogue 15) cutLedger ranks).add solved26).add solved27).add solved29))

private theorem solved33 : Receipt (catalogue 15) cutLedger ranks entry33.count entry33.edges :=
  earlier33.check entry33 guidedBook 3 (by kernel_check_true) (by kernel_check_true)

private theorem moved10 : Receipt (catalogue 15) cutLedger ranks 10 [(1,0,1),(4,1,4),(5,0,9),(0,1,2),(6,1,3),(3,0,2),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved0

private def entry34 : SearchPosition :=
  ⟨1, 10, [(1,0,1),(4,1,4),(5,0,9),(0,1,2),(6,1,9),(3,0,2),(7,0,4)], [2], 1533149184⟩

private def earlier34 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved34 : Receipt (catalogue 15) cutLedger ranks entry34.count entry34.edges :=
  earlier34.check entry34 guidedBook 685 (by kernel_check_true) (by kernel_check_true)

private def entry35 : SearchPosition :=
  ⟨4, 10, [(1,0,1),(4,1,4),(5,0,9),(0,1,2)], [2, 3, 6, 7], 912064512⟩

private def earlier35 : Notebook (catalogue 15) cutLedger ranks :=
  ((Notebook.empty (catalogue 15) cutLedger ranks).add moved10).add solved34

private theorem solved35 : Receipt (catalogue 15) cutLedger ranks entry35.count entry35.edges :=
  earlier35.check entry35 guidedBook 665 (by kernel_check_true) (by kernel_check_true)

private def entry36 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(4,1,4),(5,0,9)], [0, 2, 3, 6, 7], 687931392⟩

private def earlier36 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved35

private theorem solved36 : Receipt (catalogue 15) cutLedger ranks entry36.count entry36.edges :=
  earlier36.check entry36 guidedBook 664 (by kernel_check_true) (by kernel_check_true)

private theorem moved11 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,4),(5,0,7),(0,1,2),(6,1,3),(3,0,2),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved1

private def entry37 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,7),(0,1,2),(6,1,7),(3,0,2),(7,0,4)], [2], 1523318784⟩

private def earlier37 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved37 : Receipt (catalogue 15) cutLedger ranks entry37.count entry37.edges :=
  earlier37.check entry37 guidedBook 866 (by kernel_check_true) (by kernel_check_true)

private def entry38 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(4,1,4),(5,0,7),(0,1,2)], [2, 3, 6, 7], 909115392⟩

private def earlier38 : Notebook (catalogue 15) cutLedger ranks :=
  ((Notebook.empty (catalogue 15) cutLedger ranks).add moved11).add solved37

private theorem solved38 : Receipt (catalogue 15) cutLedger ranks entry38.count entry38.edges :=
  earlier38.check entry38 guidedBook 842 (by kernel_check_true) (by kernel_check_true)

private def entry39 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,4),(5,0,7)], [0, 2, 3, 6, 7], 683016192⟩

private def earlier39 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved38

private theorem solved39 : Receipt (catalogue 15) cutLedger ranks entry39.count entry39.edges :=
  earlier39.check entry39 guidedBook 841 (by kernel_check_true) (by kernel_check_true)

private theorem moved12 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,4),(5,0,4),(0,1,2),(6,1,3),(3,0,2),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved2

private def entry40 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,4),(5,0,4)], [0, 2, 3, 6, 7], 679084032⟩

private def earlier40 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add moved12

private theorem solved40 : Receipt (catalogue 15) cutLedger ranks entry40.count entry40.edges :=
  earlier40.check entry40 guidedBook 785 (by kernel_check_true) (by kernel_check_true)

private def entry41 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,4),(5,0,2)], [0, 2, 3, 6, 7], 673185792⟩

private def earlier41 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved6

private theorem solved41 : Receipt (catalogue 15) cutLedger ranks entry41.count entry41.edges :=
  earlier41.check entry41 guidedBook 944 (by kernel_check_true) (by kernel_check_true)

private def entry42 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,4),(5,0,1)], [0, 2, 3, 6, 7], 677117952⟩

private def earlier42 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved7

private theorem solved42 : Receipt (catalogue 15) cutLedger ranks entry42.count entry42.edges :=
  earlier42.check entry42 guidedBook 1000 (by kernel_check_true) (by kernel_check_true)

private theorem moved13 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,4),(5,0,6),(0,1,2),(6,1,3),(3,0,2),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved3

private def entry43 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,4),(5,0,6)], [0, 2, 3, 6, 7], 686948352⟩

private def earlier43 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add moved13

private theorem solved43 : Receipt (catalogue 15) cutLedger ranks entry43.count entry43.edges :=
  earlier43.check entry43 guidedBook 1054 (by kernel_check_true) (by kernel_check_true)

private theorem moved14 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,4),(5,0,8),(0,1,2),(6,1,3),(3,0,2),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved4

private def entry44 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,4),(5,0,8)], [0, 2, 3, 6, 7], 679084032⟩

private def earlier44 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add moved14

private theorem solved44 : Receipt (catalogue 15) cutLedger ranks entry44.count entry44.edges :=
  earlier44.check entry44 guidedBook 1224 (by kernel_check_true) (by kernel_check_true)

private theorem moved15 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,4),(5,0,5),(0,1,2),(6,1,3),(3,0,2),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved5

private def entry45 : SearchPosition :=
  ⟨1, 9, [(1,0,1),(4,1,4),(5,0,5),(0,1,2),(6,1,5),(3,0,2),(7,0,4)], [2], 1523318784⟩

private def earlier45 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved45 : Receipt (catalogue 15) cutLedger ranks entry45.count entry45.edges :=
  earlier45.check entry45 guidedBook 1157 (by kernel_check_true) (by kernel_check_true)

private def entry46 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,4),(5,0,5)], [0, 2, 3, 6, 7], 681050112⟩

private def earlier46 : Notebook (catalogue 15) cutLedger ranks :=
  ((Notebook.empty (catalogue 15) cutLedger ranks).add moved15).add solved45

private theorem solved46 : Receipt (catalogue 15) cutLedger ranks entry46.count entry46.edges :=
  earlier46.check entry46 guidedBook 1140 (by kernel_check_true) (by kernel_check_true)

private def entry47 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(4,1,4),(5,9,3)], [0, 2, 3, 6, 7], 637796352⟩

private def earlier47 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved47 : Receipt (catalogue 15) cutLedger ranks entry47.count entry47.edges :=
  earlier47.check entry47 guidedBook 1302 (by kernel_check_true) (by kernel_check_true)

private def entry48 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,4),(5,4,3)], [0, 2, 3, 6, 7], 633864192⟩

private def earlier48 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved48 : Receipt (catalogue 15) cutLedger ranks entry48.count entry48.edges :=
  earlier48.check entry48 guidedBook 1325 (by kernel_check_true) (by kernel_check_true)

private def entry49 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,4),(5,2,3)], [0, 2, 3, 6, 7], 627965952⟩

private def earlier49 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved49 : Receipt (catalogue 15) cutLedger ranks entry49.count entry49.edges :=
  earlier49.check entry49 guidedBook 1393 (by kernel_check_true) (by kernel_check_true)

private def entry50 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,4),(5,5,3)], [0, 2, 3, 6, 7], 633864192⟩

private def earlier50 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved50 : Receipt (catalogue 15) cutLedger ranks entry50.count entry50.edges :=
  earlier50.check entry50 guidedBook 1351 (by kernel_check_true) (by kernel_check_true)

private def entry51 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,4),(5,6,3)], [0, 2, 3, 6, 7], 631898112⟩

private def earlier51 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved51 : Receipt (catalogue 15) cutLedger ranks entry51.count entry51.edges :=
  earlier51.check entry51 guidedBook 1372 (by kernel_check_true) (by kernel_check_true)

private def entry52 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,4),(5,8,3)], [0, 2, 3, 6, 7], 629932032⟩

private def earlier52 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved52 : Receipt (catalogue 15) cutLedger ranks entry52.count entry52.edges :=
  earlier52.check entry52 guidedBook 1416 (by kernel_check_true) (by kernel_check_true)

private def entry53 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,4),(5,7,3)], [0, 2, 3, 6, 7], 622067712⟩

private def earlier53 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved53 : Receipt (catalogue 15) cutLedger ranks entry53.count entry53.edges :=
  earlier53.check entry53 guidedBook 1458 (by kernel_check_true) (by kernel_check_true)

private def entry54 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,1,4)], [0, 2, 3, 5, 6, 7], 513933312⟩

private def earlier54 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.split 13998530817 (Notebook.split 13981753601 (((((Notebook.empty (catalogue 15) cutLedger ranks).add solved42).add solved41).add solved33).add solved40)
    (((((Notebook.empty (catalogue 15) cutLedger ranks).add solved46).add solved43).add solved39).add solved44))
    (Notebook.split 14376018177 (((((Notebook.empty (catalogue 15) cutLedger ranks).add solved36).add solved49).add solved48).add solved50)
    (((((Notebook.empty (catalogue 15) cutLedger ranks).add solved51).add solved53).add solved52).add solved47))

private theorem solved54 : Receipt (catalogue 15) cutLedger ranks entry54.count entry54.edges :=
  earlier54.check entry54 guidedBook 2 (by kernel_check_true) (by kernel_check_true)

private theorem moved16 : Receipt (catalogue 15) cutLedger ranks 10 [(1,0,1),(4,1,9),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved11

private theorem moved17 : Receipt (catalogue 15) cutLedger ranks 10 [(1,0,1),(4,1,9),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved34

private def entry55 : SearchPosition :=
  ⟨4, 10, [(1,0,1),(4,1,9),(5,0,3),(0,1,2)], [2, 3, 6, 7], 912064512⟩

private def earlier55 : Notebook (catalogue 15) cutLedger ranks :=
  ((Notebook.empty (catalogue 15) cutLedger ranks).add moved16).add moved17

private theorem solved55 : Receipt (catalogue 15) cutLedger ranks entry55.count entry55.edges :=
  earlier55.check entry55 guidedBook 1601 (by kernel_check_true) (by kernel_check_true)

private def entry56 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(4,1,9),(5,0,3)], [0, 2, 3, 6, 7], 687931392⟩

private def earlier56 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved55

private theorem solved56 : Receipt (catalogue 15) cutLedger ranks entry56.count entry56.edges :=
  earlier56.check entry56 guidedBook 1600 (by kernel_check_true) (by kernel_check_true)

private def entry57 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(4,1,9),(5,0,10)], [0, 2, 3, 6, 7], 632881152⟩

private def earlier57 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved57 : Receipt (catalogue 15) cutLedger ranks entry57.count entry57.edges :=
  earlier57.check entry57 guidedBook 1758 (by kernel_check_true) (by kernel_check_true)

private def entry58 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(4,1,9),(5,0,7)], [0, 2, 3, 6, 7], 630915072⟩

private def earlier58 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved58 : Receipt (catalogue 15) cutLedger ranks entry58.count entry58.edges :=
  earlier58.check entry58 guidedBook 1797 (by kernel_check_true) (by kernel_check_true)

private def entry59 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(4,1,9),(5,0,6)], [0, 2, 3, 6, 7], 633864192⟩

private def earlier59 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved59 : Receipt (catalogue 15) cutLedger ranks entry59.count entry59.edges :=
  earlier59.check entry59 guidedBook 1852 (by kernel_check_true) (by kernel_check_true)

private def entry60 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(4,1,9)], [0, 2, 3, 5, 6, 7], 461832192⟩

private def earlier60 : Notebook (catalogue 15) cutLedger ranks :=
  ((((Notebook.empty (catalogue 15) cutLedger ranks).add solved56).add solved59).add solved58).add solved57

private theorem solved60 : Receipt (catalogue 15) cutLedger ranks entry60.count entry60.edges :=
  earlier60.check entry60 guidedBook 1599 (by kernel_check_true) (by kernel_check_true)

private theorem moved18 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,8),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved12

private theorem moved19 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,8),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved37

private def entry61 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(4,1,8),(5,0,3),(0,1,2)], [2, 3, 6, 7], 909115392⟩

private def earlier61 : Notebook (catalogue 15) cutLedger ranks :=
  ((Notebook.empty (catalogue 15) cutLedger ranks).add moved18).add moved19

private theorem solved61 : Receipt (catalogue 15) cutLedger ranks entry61.count entry61.edges :=
  earlier61.check entry61 guidedBook 2484 (by kernel_check_true) (by kernel_check_true)

private def entry62 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,8),(5,0,3)], [0, 2, 3, 6, 7], 683016192⟩

private def earlier62 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved61

private theorem solved62 : Receipt (catalogue 15) cutLedger ranks entry62.count entry62.edges :=
  earlier62.check entry62 guidedBook 2483 (by kernel_check_true) (by kernel_check_true)

private def entry63 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,1,8)], [0, 2, 3, 5, 6, 7], 458883072⟩

private def earlier63 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved62

private theorem solved63 : Receipt (catalogue 15) cutLedger ranks entry63.count entry63.edges :=
  earlier63.check entry63 guidedBook 2482 (by kernel_check_true) (by kernel_check_true)

private theorem moved20 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,5),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved13

private theorem moved21 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,5),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved45

private def entry64 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(4,1,5),(5,0,3),(0,1,2)], [2, 3, 6, 7], 909115392⟩

private def earlier64 : Notebook (catalogue 15) cutLedger ranks :=
  ((Notebook.empty (catalogue 15) cutLedger ranks).add moved20).add moved21

private theorem solved64 : Receipt (catalogue 15) cutLedger ranks entry64.count entry64.edges :=
  earlier64.check entry64 guidedBook 2200 (by kernel_check_true) (by kernel_check_true)

private def entry65 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,5),(5,0,3)], [0, 2, 3, 6, 7], 686948352⟩

private def earlier65 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved64

private theorem solved65 : Receipt (catalogue 15) cutLedger ranks entry65.count entry65.edges :=
  earlier65.check entry65 guidedBook 2199 (by kernel_check_true) (by kernel_check_true)

private def entry66 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,1,5)], [0, 2, 3, 5, 6, 7], 458883072⟩

private def earlier66 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved65

private theorem solved66 : Receipt (catalogue 15) cutLedger ranks entry66.count entry66.edges :=
  earlier66.check entry66 guidedBook 2198 (by kernel_check_true) (by kernel_check_true)

private def entry67 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,3),(5,0,3)], [0, 2, 3, 6, 7], 679084032⟩

private def earlier67 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved14

private theorem solved67 : Receipt (catalogue 15) cutLedger ranks entry67.count entry67.edges :=
  earlier67.check entry67 guidedBook 1997 (by kernel_check_true) (by kernel_check_true)

private def entry68 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,1,3)], [0, 2, 3, 5, 6, 7], 460849152⟩

private def earlier68 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved67

private theorem solved68 : Receipt (catalogue 15) cutLedger ranks entry68.count entry68.edges :=
  earlier68.check entry68 guidedBook 1996 (by kernel_check_true) (by kernel_check_true)

private def entry69 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,2),(5,0,3)], [0, 2, 3, 6, 7], 679084032⟩

private def earlier69 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved15

private theorem solved69 : Receipt (catalogue 15) cutLedger ranks entry69.count entry69.edges :=
  earlier69.check entry69 guidedBook 2779 (by kernel_check_true) (by kernel_check_true)

private def entry70 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,1,2)], [0, 2, 3, 5, 6, 7], 458883072⟩

private def earlier70 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved69

private theorem solved70 : Receipt (catalogue 15) cutLedger ranks entry70.count entry70.edges :=
  earlier70.check entry70 guidedBook 2778 (by kernel_check_true) (by kernel_check_true)

private def entry71 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(4,1,0),(5,0,3),(0,1,2)], [2, 3, 6, 7], 909115392⟩

private def earlier71 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved16

private theorem solved71 : Receipt (catalogue 15) cutLedger ranks entry71.count entry71.edges :=
  earlier71.check entry71 guidedBook 3000 (by kernel_check_true) (by kernel_check_true)

private def entry72 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,0),(5,0,3)], [0, 2, 3, 6, 7], 677117952⟩

private def earlier72 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved71

private theorem solved72 : Receipt (catalogue 15) cutLedger ranks entry72.count entry72.edges :=
  earlier72.check entry72 guidedBook 2999 (by kernel_check_true) (by kernel_check_true)

private def entry73 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,1,0)], [0, 2, 3, 5, 6, 7], 443154432⟩

private def earlier73 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved72

private theorem solved73 : Receipt (catalogue 15) cutLedger ranks entry73.count entry73.edges :=
  earlier73.check entry73 guidedBook 2998 (by kernel_check_true) (by kernel_check_true)

private theorem moved22 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,6),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved17

private def entry74 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(4,1,6),(5,0,3),(0,1,2)], [2, 3, 6, 7], 901251072⟩

private def earlier74 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add moved22

private theorem solved74 : Receipt (catalogue 15) cutLedger ranks entry74.count entry74.edges :=
  earlier74.check entry74 guidedBook 3239 (by kernel_check_true) (by kernel_check_true)

private def entry75 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,6),(5,0,3)], [0, 2, 3, 6, 7], 684982272⟩

private def earlier75 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved74

private theorem solved75 : Receipt (catalogue 15) cutLedger ranks entry75.count entry75.edges :=
  earlier75.check entry75 guidedBook 3238 (by kernel_check_true) (by kernel_check_true)

private def entry76 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,1,6)], [0, 2, 3, 5, 6, 7], 454950912⟩

private def earlier76 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved75

private theorem solved76 : Receipt (catalogue 15) cutLedger ranks entry76.count entry76.edges :=
  earlier76.check entry76 guidedBook 3237 (by kernel_check_true) (by kernel_check_true)

private theorem moved23 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,1),(4,1,7),(5,0,3),(0,1,2),(6,1,3),(3,0,2),(7,0,4)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved18

private def entry77 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(4,1,7),(5,0,3),(0,1,2)], [2, 3, 6, 7], 905183232⟩

private def earlier77 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add moved23

private theorem solved77 : Receipt (catalogue 15) cutLedger ranks entry77.count entry77.edges :=
  earlier77.check entry77 guidedBook 3534 (by kernel_check_true) (by kernel_check_true)

private def entry78 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(4,1,7),(5,0,3)], [0, 2, 3, 6, 7], 679084032⟩

private def earlier78 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved77

private theorem solved78 : Receipt (catalogue 15) cutLedger ranks entry78.count entry78.edges :=
  earlier78.check entry78 guidedBook 3533 (by kernel_check_true) (by kernel_check_true)

private def entry79 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,1,7)], [0, 2, 3, 5, 6, 7], 452984832⟩

private def earlier79 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved78

private theorem solved79 : Receipt (catalogue 15) cutLedger ranks entry79.count entry79.edges :=
  earlier79.check entry79 guidedBook 3532 (by kernel_check_true) (by kernel_check_true)

private def entry80 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(4,9,4)], [0, 2, 3, 5, 6, 7], 406781952⟩

private def earlier80 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved80 : Receipt (catalogue 15) cutLedger ranks entry80.count entry80.edges :=
  earlier80.check entry80 guidedBook 3771 (by kernel_check_true) (by kernel_check_true)

private def entry81 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,5,4)], [0, 2, 3, 5, 6, 7], 401866752⟩

private def earlier81 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved81 : Receipt (catalogue 15) cutLedger ranks entry81.count entry81.edges :=
  earlier81.check entry81 guidedBook 3896 (by kernel_check_true) (by kernel_check_true)

private def entry82 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,3,4)], [0, 2, 3, 5, 6, 7], 403832832⟩

private def earlier82 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved82 : Receipt (catalogue 15) cutLedger ranks entry82.count entry82.edges :=
  earlier82.check entry82 guidedBook 3835 (by kernel_check_true) (by kernel_check_true)

private def entry83 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,6,4)], [0, 2, 3, 5, 6, 7], 399900672⟩

private def earlier83 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved83 : Receipt (catalogue 15) cutLedger ranks entry83.count entry83.edges :=
  earlier83.check entry83 guidedBook 3952 (by kernel_check_true) (by kernel_check_true)

private def entry84 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,2,4)], [0, 2, 3, 5, 6, 7], 397934592⟩

private def earlier84 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved84 : Receipt (catalogue 15) cutLedger ranks entry84.count entry84.edges :=
  earlier84.check entry84 guidedBook 4005 (by kernel_check_true) (by kernel_check_true)

private def entry85 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,7,4)], [0, 2, 3, 5, 6, 7], 397934592⟩

private def earlier85 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved85 : Receipt (catalogue 15) cutLedger ranks entry85.count entry85.edges :=
  earlier85.check entry85 guidedBook 4062 (by kernel_check_true) (by kernel_check_true)

private def entry86 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,8,4)], [0, 2, 3, 5, 6, 7], 390070272⟩

private def earlier86 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved86 : Receipt (catalogue 15) cutLedger ranks entry86.count entry86.edges :=
  earlier86.check entry86 guidedBook 4158 (by kernel_check_true) (by kernel_check_true)

private def entry87 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,0,4)], [0, 2, 3, 5, 6, 7], 388104192⟩

private def earlier87 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved87 : Receipt (catalogue 15) cutLedger ranks entry87.count entry87.edges :=
  earlier87.check entry87 guidedBook 4116 (by kernel_check_true) (by kernel_check_true)

private def entry88 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(4,3,9)], [0, 2, 3, 5, 6, 7], 344850432⟩

private def earlier88 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved88 : Receipt (catalogue 15) cutLedger ranks entry88.count entry88.edges :=
  earlier88.check entry88 guidedBook 4428 (by kernel_check_true) (by kernel_check_true)

private def entry89 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(4,9,0)], [0, 2, 3, 5, 6, 7], 354680832⟩

private def earlier89 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved89 : Receipt (catalogue 15) cutLedger ranks entry89.count entry89.edges :=
  earlier89.check entry89 guidedBook 4266 (by kernel_check_true) (by kernel_check_true)

private def entry90 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,3,0)], [0, 2, 3, 5, 6, 7], 352714752⟩

private def earlier90 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved90 : Receipt (catalogue 15) cutLedger ranks entry90.count entry90.edges :=
  earlier90.check entry90 guidedBook 4292 (by kernel_check_true) (by kernel_check_true)

private def entry91 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,3,8)], [0, 2, 3, 5, 6, 7], 350748672⟩

private def earlier91 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved91 : Receipt (catalogue 15) cutLedger ranks entry91.count entry91.edges :=
  earlier91.check entry91 guidedBook 4230 (by kernel_check_true) (by kernel_check_true)

private def entry92 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,3,6)], [0, 2, 3, 5, 6, 7], 342884352⟩

private def earlier92 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved92 : Receipt (catalogue 15) cutLedger ranks entry92.count entry92.edges :=
  earlier92.check entry92 guidedBook 4550 (by kernel_check_true) (by kernel_check_true)

private def entry93 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,3,7)], [0, 2, 3, 5, 6, 7], 346816512⟩

private def earlier93 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved93 : Receipt (catalogue 15) cutLedger ranks entry93.count entry93.edges :=
  earlier93.check entry93 guidedBook 4486 (by kernel_check_true) (by kernel_check_true)

private def entry94 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(4,2,9)], [0, 2, 3, 5, 6, 7], 341901312⟩

private def earlier94 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved94 : Receipt (catalogue 15) cutLedger ranks entry94.count entry94.edges :=
  earlier94.check entry94 guidedBook 4570 (by kernel_check_true) (by kernel_check_true)

private def entry95 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,3,5)], [0, 2, 3, 5, 6, 7], 344850432⟩

private def earlier95 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved95 : Receipt (catalogue 15) cutLedger ranks entry95.count entry95.edges :=
  earlier95.check entry95 guidedBook 4476 (by kernel_check_true) (by kernel_check_true)

private def entry96 : SearchPosition :=
  ⟨6, 11, [(1,0,1),(4,9,10)], [0, 2, 3, 5, 6, 7], 345341952⟩

private def earlier96 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved96 : Receipt (catalogue 15) cutLedger ranks entry96.count entry96.edges :=
  earlier96.check entry96 guidedBook 4414 (by kernel_check_true) (by kernel_check_true)

private def entry97 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(4,9,8)], [0, 2, 3, 5, 6, 7], 354680832⟩

private def earlier97 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved97 : Receipt (catalogue 15) cutLedger ranks entry97.count entry97.edges :=
  earlier97.check entry97 guidedBook 4205 (by kernel_check_true) (by kernel_check_true)

private def entry98 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,2,8)], [0, 2, 3, 5, 6, 7], 346816512⟩

private def earlier98 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved98 : Receipt (catalogue 15) cutLedger ranks entry98.count entry98.edges :=
  earlier98.check entry98 guidedBook 4305 (by kernel_check_true) (by kernel_check_true)

private def entry99 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,3,2)], [0, 2, 3, 5, 6, 7], 350748672⟩

private def earlier99 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved99 : Receipt (catalogue 15) cutLedger ranks entry99.count entry99.edges :=
  earlier99.check entry99 guidedBook 4255 (by kernel_check_true) (by kernel_check_true)

private def entry100 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(4,9,7)], [0, 2, 3, 5, 6, 7], 348782592⟩

private def earlier100 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved100 : Receipt (catalogue 15) cutLedger ranks entry100.count entry100.edges :=
  earlier100.check entry100 guidedBook 4330 (by kernel_check_true) (by kernel_check_true)

private def entry101 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(4,9,2)], [0, 2, 3, 5, 6, 7], 348782592⟩

private def earlier101 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved101 : Receipt (catalogue 15) cutLedger ranks entry101.count entry101.edges :=
  earlier101.check entry101 guidedBook 4317 (by kernel_check_true) (by kernel_check_true)

private def entry102 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(4,9,5)], [0, 2, 3, 5, 6, 7], 346816512⟩

private def earlier102 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved102 : Receipt (catalogue 15) cutLedger ranks entry102.count entry102.edges :=
  earlier102.check entry102 guidedBook 4401 (by kernel_check_true) (by kernel_check_true)

private def entry103 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(4,6,9)], [0, 2, 3, 5, 6, 7], 345833472⟩

private def earlier103 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved103 : Receipt (catalogue 15) cutLedger ranks entry103.count entry103.edges :=
  earlier103.check entry103 guidedBook 4375 (by kernel_check_true) (by kernel_check_true)

private def entry104 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(4,9,6)], [0, 2, 3, 5, 6, 7], 344850432⟩

private def earlier104 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved104 : Receipt (catalogue 15) cutLedger ranks entry104.count entry104.edges :=
  earlier104.check entry104 guidedBook 4464 (by kernel_check_true) (by kernel_check_true)

private def entry105 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(4,5,9)], [0, 2, 3, 5, 6, 7], 343867392⟩

private def earlier105 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved105 : Receipt (catalogue 15) cutLedger ranks entry105.count entry105.edges :=
  earlier105.check entry105 guidedBook 4441 (by kernel_check_true) (by kernel_check_true)

private def entry106 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,2,7)], [0, 2, 3, 5, 6, 7], 340918272⟩

private def earlier106 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved106 : Receipt (catalogue 15) cutLedger ranks entry106.count entry106.edges :=
  earlier106.check entry106 guidedBook 4560 (by kernel_check_true) (by kernel_check_true)

private def entry107 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(4,7,9)], [0, 2, 3, 5, 6, 7], 341901312⟩

private def earlier107 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved107 : Receipt (catalogue 15) cutLedger ranks entry107.count entry107.edges :=
  earlier107.check entry107 guidedBook 4610 (by kernel_check_true) (by kernel_check_true)

private def entry108 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,6,8)], [0, 2, 3, 5, 6, 7], 350748672⟩

private def earlier108 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved108 : Receipt (catalogue 15) cutLedger ranks entry108.count entry108.edges :=
  earlier108.check entry108 guidedBook 4243 (by kernel_check_true) (by kernel_check_true)

private def entry109 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(4,6,7)], [0, 2, 3, 5, 6, 7], 350748672⟩

private def earlier109 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved109 : Receipt (catalogue 15) cutLedger ranks entry109.count entry109.edges :=
  earlier109.check entry109 guidedBook 4280 (by kernel_check_true) (by kernel_check_true)

private def entry110 : SearchPosition :=
  ⟨7, 9, [(1,0,1)], [0, 2, 3, 4, 5, 6, 7], 281935872⟩

private def earlier110 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.split 6404353 (Notebook.split 6342913 (Notebook.split 6332673 (((((Notebook.empty (catalogue 15) cutLedger ranks).add solved87).add solved73).add solved70).add solved68)
    (Notebook.split 6336769 (((Notebook.empty (catalogue 15) cutLedger ranks).add solved54).add solved66)
    ((((Notebook.empty (catalogue 15) cutLedger ranks).add solved76).add solved79).add solved63)))
    (Notebook.split 6390017 (Notebook.split 6371585 (((Notebook.empty (catalogue 15) cutLedger ranks).add solved60).add solved84)
    ((((Notebook.empty (catalogue 15) cutLedger ranks).add solved106).add solved98).add solved94))
    (Notebook.split 6398209 (((Notebook.empty (catalogue 15) cutLedger ranks).add solved90).add solved99)
    ((((Notebook.empty (catalogue 15) cutLedger ranks).add solved82).add solved95).add solved92))))
    (Notebook.split 6539521 (Notebook.split 6496513 (Notebook.split 6408449 (((Notebook.empty (catalogue 15) cutLedger ranks).add solved93).add solved91)
    ((((Notebook.empty (catalogue 15) cutLedger ranks).add solved88).add solved81).add solved105))
    (Notebook.split 6504705 (((Notebook.empty (catalogue 15) cutLedger ranks).add solved83).add solved109)
    ((((Notebook.empty (catalogue 15) cutLedger ranks).add solved108).add solved103).add solved85)))
    (Notebook.split 6596865 (Notebook.split 6586625 (((Notebook.empty (catalogue 15) cutLedger ranks).add solved107).add solved86)
    ((((Notebook.empty (catalogue 15) cutLedger ranks).add solved89).add solved101).add solved80))
    (Notebook.split 6600961 (((Notebook.empty (catalogue 15) cutLedger ranks).add solved102).add solved104)
    ((((Notebook.empty (catalogue 15) cutLedger ranks).add solved100).add solved97).add solved96))))

private theorem solved110 : Receipt (catalogue 15) cutLedger ranks entry110.count entry110.edges :=
  earlier110.check entry110 guidedBook 1 (by kernel_check_true) (by kernel_check_true)

private def entry111 : SearchPosition :=
  ⟨7, 9, [(1,0,4)], [0, 2, 3, 4, 5, 6, 7], 207224832⟩

private def earlier111 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved111 : Receipt (catalogue 15) cutLedger ranks entry111.count entry111.edges :=
  earlier111.check entry111 guidedBook 4755 (by kernel_check_true) (by kernel_check_true)

private def entry112 : SearchPosition :=
  ⟨6, 9, [(1,0,2),(4,1,4)], [0, 2, 3, 5, 6, 7], 423493632⟩

private def earlier112 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved112 : Receipt (catalogue 15) cutLedger ranks entry112.count entry112.edges :=
  earlier112.check entry112 guidedBook 4924 (by kernel_check_true) (by kernel_check_true)

private def entry113 : SearchPosition :=
  ⟨7, 9, [(1,0,2)], [0, 2, 3, 4, 5, 6, 7], 205258752⟩

private def earlier113 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved112

private theorem solved113 : Receipt (catalogue 15) cutLedger ranks entry113.count entry113.edges :=
  earlier113.check entry113 guidedBook 4923 (by kernel_check_true) (by kernel_check_true)

private def entry114 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(4,1,4)], [0, 2, 3, 5, 6, 7], 412680192⟩

private def earlier114 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved114 : Receipt (catalogue 15) cutLedger ranks entry114.count entry114.edges :=
  earlier114.check entry114 guidedBook 5283 (by kernel_check_true) (by kernel_check_true)

private def entry115 : SearchPosition :=
  ⟨6, 11, [(1,0,9),(4,1,10)], [0, 2, 3, 5, 6, 7], 384172032⟩

private def earlier115 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved115 : Receipt (catalogue 15) cutLedger ranks entry115.count entry115.edges :=
  earlier115.check entry115 guidedBook 5339 (by kernel_check_true) (by kernel_check_true)

private def entry116 : SearchPosition :=
  ⟨7, 10, [(1,0,9)], [0, 2, 3, 4, 5, 6, 7], 201326592⟩

private def earlier116 : Notebook (catalogue 15) cutLedger ranks :=
  ((Notebook.empty (catalogue 15) cutLedger ranks).add solved114).add solved115

private theorem solved116 : Receipt (catalogue 15) cutLedger ranks entry116.count entry116.edges :=
  earlier116.check entry116 guidedBook 5282 (by kernel_check_true) (by kernel_check_true)

private def entry117 : SearchPosition :=
  ⟨6, 9, [(1,0,5),(4,1,4)], [0, 2, 3, 5, 6, 7], 411697152⟩

private def earlier117 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved117 : Receipt (catalogue 15) cutLedger ranks entry117.count entry117.edges :=
  earlier117.check entry117 guidedBook 5109 (by kernel_check_true) (by kernel_check_true)

private def entry118 : SearchPosition :=
  ⟨7, 9, [(1,0,5)], [0, 2, 3, 4, 5, 6, 7], 201326592⟩

private def earlier118 : Notebook (catalogue 15) cutLedger ranks :=
  (Notebook.empty (catalogue 15) cutLedger ranks).add solved117

private theorem solved118 : Receipt (catalogue 15) cutLedger ranks entry118.count entry118.edges :=
  earlier118.check entry118 guidedBook 5108 (by kernel_check_true) (by kernel_check_true)

private def entry119 : SearchPosition :=
  ⟨7, 9, [(1,0,6)], [0, 2, 3, 4, 5, 6, 7], 197394432⟩

private def earlier119 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved119 : Receipt (catalogue 15) cutLedger ranks entry119.count entry119.edges :=
  earlier119.check entry119 guidedBook 5482 (by kernel_check_true) (by kernel_check_true)

private def entry120 : SearchPosition :=
  ⟨7, 9, [(1,0,7)], [0, 2, 3, 4, 5, 6, 7], 193462272⟩

private def earlier120 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved120 : Receipt (catalogue 15) cutLedger ranks entry120.count entry120.edges :=
  earlier120.check entry120 guidedBook 5642 (by kernel_check_true) (by kernel_check_true)

private def entry121 : SearchPosition :=
  ⟨7, 10, [(1,9,1)], [0, 2, 3, 4, 5, 6, 7], 167903232⟩

private def earlier121 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved121 : Receipt (catalogue 15) cutLedger ranks entry121.count entry121.edges :=
  earlier121.check entry121 guidedBook 5891 (by kernel_check_true) (by kernel_check_true)

private def entry122 : SearchPosition :=
  ⟨7, 9, [(1,3,1)], [0, 2, 3, 4, 5, 6, 7], 167903232⟩

private def earlier122 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved122 : Receipt (catalogue 15) cutLedger ranks entry122.count entry122.edges :=
  earlier122.check entry122 guidedBook 5793 (by kernel_check_true) (by kernel_check_true)

private def entry123 : SearchPosition :=
  ⟨7, 9, [(1,6,1)], [0, 2, 3, 4, 5, 6, 7], 163971072⟩

private def earlier123 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved123 : Receipt (catalogue 15) cutLedger ranks entry123.count entry123.edges :=
  earlier123.check entry123 guidedBook 6156 (by kernel_check_true) (by kernel_check_true)

private def entry124 : SearchPosition :=
  ⟨7, 9, [(1,2,1)], [0, 2, 3, 4, 5, 6, 7], 163971072⟩

private def earlier124 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved124 : Receipt (catalogue 15) cutLedger ranks entry124.count entry124.edges :=
  earlier124.check entry124 guidedBook 6057 (by kernel_check_true) (by kernel_check_true)

private def entry125 : SearchPosition :=
  ⟨7, 9, [(1,7,1)], [0, 2, 3, 4, 5, 6, 7], 156106752⟩

private def earlier125 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved125 : Receipt (catalogue 15) cutLedger ranks entry125.count entry125.edges :=
  earlier125.check entry125 guidedBook 6384 (by kernel_check_true) (by kernel_check_true)

private def entry126 : SearchPosition :=
  ⟨7, 9, [(1,5,1)], [0, 2, 3, 4, 5, 6, 7], 156106752⟩

private def earlier126 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved126 : Receipt (catalogue 15) cutLedger ranks entry126.count entry126.edges :=
  earlier126.check entry126 guidedBook 6289 (by kernel_check_true) (by kernel_check_true)

private def entry127 : SearchPosition :=
  ⟨7, 9, [(1,3,5)], [0, 2, 3, 4, 5, 6, 7], 93192192⟩

private def earlier127 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved127 : Receipt (catalogue 15) cutLedger ranks entry127.count entry127.edges :=
  earlier127.check entry127 guidedBook 6532 (by kernel_check_true) (by kernel_check_true)

private def entry128 : SearchPosition :=
  ⟨7, 9, [(1,3,4)], [0, 2, 3, 4, 5, 6, 7], 91226112⟩

private def earlier128 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved128 : Receipt (catalogue 15) cutLedger ranks entry128.count entry128.edges :=
  earlier128.check entry128 guidedBook 6539 (by kernel_check_true) (by kernel_check_true)

private def entry129 : SearchPosition :=
  ⟨7, 9, [(1,3,2)], [0, 2, 3, 4, 5, 6, 7], 91226112⟩

private def earlier129 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved129 : Receipt (catalogue 15) cutLedger ranks entry129.count entry129.edges :=
  earlier129.check entry129 guidedBook 6535 (by kernel_check_true) (by kernel_check_true)

private def entry130 : SearchPosition :=
  ⟨7, 10, [(1,9,4)], [0, 2, 3, 4, 5, 6, 7], 89260032⟩

private def earlier130 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved130 : Receipt (catalogue 15) cutLedger ranks entry130.count entry130.edges :=
  earlier130.check entry130 guidedBook 6557 (by kernel_check_true) (by kernel_check_true)

private def entry131 : SearchPosition :=
  ⟨7, 10, [(1,9,7)], [0, 2, 3, 4, 5, 6, 7], 88276992⟩

private def earlier131 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved131 : Receipt (catalogue 15) cutLedger ranks entry131.count entry131.edges :=
  earlier131.check entry131 guidedBook 6560 (by kernel_check_true) (by kernel_check_true)

private def entry132 : SearchPosition :=
  ⟨7, 9, [(1,6,4)], [0, 2, 3, 4, 5, 6, 7], 87293952⟩

private def earlier132 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved132 : Receipt (catalogue 15) cutLedger ranks entry132.count entry132.edges :=
  earlier132.check entry132 guidedBook 6564 (by kernel_check_true) (by kernel_check_true)

private def entry133 : SearchPosition :=
  ⟨7, 9, [(1,8,5)], [0, 2, 3, 4, 5, 6, 7], 85327872⟩

private def earlier133 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved133 : Receipt (catalogue 15) cutLedger ranks entry133.count entry133.edges :=
  earlier133.check entry133 guidedBook 6587 (by kernel_check_true) (by kernel_check_true)

private def entry134 : SearchPosition :=
  ⟨7, 9, [(1,7,4)], [0, 2, 3, 4, 5, 6, 7], 85327872⟩

private def earlier134 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved134 : Receipt (catalogue 15) cutLedger ranks entry134.count entry134.edges :=
  earlier134.check entry134 guidedBook 6585 (by kernel_check_true) (by kernel_check_true)

private def entry135 : SearchPosition :=
  ⟨7, 9, [(1,6,7)], [0, 2, 3, 4, 5, 6, 7], 85327872⟩

private def earlier135 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved135 : Receipt (catalogue 15) cutLedger ranks entry135.count entry135.edges :=
  earlier135.check entry135 guidedBook 6580 (by kernel_check_true) (by kernel_check_true)

private def entry136 : SearchPosition :=
  ⟨7, 10, [(1,7,9)], [0, 2, 3, 4, 5, 6, 7], 84344832⟩

private def earlier136 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved136 : Receipt (catalogue 15) cutLedger ranks entry136.count entry136.edges :=
  earlier136.check entry136 guidedBook 6590 (by kernel_check_true) (by kernel_check_true)

private def entry137 : SearchPosition :=
  ⟨7, 9, [(1,8,4)], [0, 2, 3, 4, 5, 6, 7], 83361792⟩

private def earlier137 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved137 : Receipt (catalogue 15) cutLedger ranks entry137.count entry137.edges :=
  earlier137.check entry137 guidedBook 6603 (by kernel_check_true) (by kernel_check_true)

private def entry138 : SearchPosition :=
  ⟨7, 9, [(1,8,2)], [0, 2, 3, 4, 5, 6, 7], 83361792⟩

private def earlier138 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved138 : Receipt (catalogue 15) cutLedger ranks entry138.count entry138.edges :=
  earlier138.check entry138 guidedBook 6599 (by kernel_check_true) (by kernel_check_true)

private def entry139 : SearchPosition :=
  ⟨7, 10, [(1,3,9)], [0, 2, 3, 4, 5, 6, 7], 83361792⟩

private def earlier139 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved139 : Receipt (catalogue 15) cutLedger ranks entry139.count entry139.edges :=
  earlier139.check entry139 guidedBook 6596 (by kernel_check_true) (by kernel_check_true)

private def entry140 : SearchPosition :=
  ⟨7, 9, [(1,3,8)], [0, 2, 3, 4, 5, 6, 7], 83361792⟩

private def earlier140 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved140 : Receipt (catalogue 15) cutLedger ranks entry140.count entry140.edges :=
  earlier140.check entry140 guidedBook 6593 (by kernel_check_true) (by kernel_check_true)

private def entry141 : SearchPosition :=
  ⟨7, 9, [(1,8,6)], [0, 2, 3, 4, 5, 6, 7], 81395712⟩

private def earlier141 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved141 : Receipt (catalogue 15) cutLedger ranks entry141.count entry141.edges :=
  earlier141.check entry141 guidedBook 6611 (by kernel_check_true) (by kernel_check_true)

private def entry142 : SearchPosition :=
  ⟨7, 9, [(1,3,7)], [0, 2, 3, 4, 5, 6, 7], 81395712⟩

private def earlier142 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved142 : Receipt (catalogue 15) cutLedger ranks entry142.count entry142.edges :=
  earlier142.check entry142 guidedBook 6609 (by kernel_check_true) (by kernel_check_true)

private def entry143 : SearchPosition :=
  ⟨7, 9, [(1,3,6)], [0, 2, 3, 4, 5, 6, 7], 81395712⟩

private def earlier143 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved143 : Receipt (catalogue 15) cutLedger ranks entry143.count entry143.edges :=
  earlier143.check entry143 guidedBook 6606 (by kernel_check_true) (by kernel_check_true)

private def entry144 : SearchPosition :=
  ⟨7, 9, [(1,2,8)], [0, 2, 3, 4, 5, 6, 7], 79429632⟩

private def earlier144 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved144 : Receipt (catalogue 15) cutLedger ranks entry144.count entry144.edges :=
  earlier144.check entry144 guidedBook 6614 (by kernel_check_true) (by kernel_check_true)

private def entry145 : SearchPosition :=
  ⟨7, 9, [(1,8,7)], [0, 2, 3, 4, 5, 6, 7], 75497472⟩

private def earlier145 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved145 : Receipt (catalogue 15) cutLedger ranks entry145.count entry145.edges :=
  earlier145.check entry145 guidedBook 6617 (by kernel_check_true) (by kernel_check_true)

private def entry146 : SearchPosition :=
  ⟨7, 9, [(1,5,4)], [0, 2, 3, 4, 5, 6, 7], 75497472⟩

private def earlier146 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved146 : Receipt (catalogue 15) cutLedger ranks entry146.count entry146.edges :=
  earlier146.check entry146 guidedBook 6616 (by kernel_check_true) (by kernel_check_true)

private def entry147 : SearchPosition :=
  ⟨7, 9, [(1,5,7)], [0, 2, 3, 4, 5, 6, 7], 65667072⟩

private def earlier147 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.empty (catalogue 15) cutLedger ranks

private theorem solved147 : Receipt (catalogue 15) cutLedger ranks entry147.count entry147.edges :=
  earlier147.check entry147 guidedBook 6629 (by kernel_check_true) (by kernel_check_true)

private theorem moved24 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved111

private theorem moved25 : Receipt (catalogue 15) cutLedger ranks 9 [(1,0,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved120

private theorem moved26 : Receipt (catalogue 15) cutLedger ranks 9 [(1,4,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved122

private theorem moved27 : Receipt (catalogue 15) cutLedger ranks 9 [(1,8,1)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved125

private theorem moved28 : Receipt (catalogue 15) cutLedger ranks 9 [(1,4,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved127

private theorem moved29 : Receipt (catalogue 15) cutLedger ranks 9 [(1,4,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved128

private theorem moved30 : Receipt (catalogue 15) cutLedger ranks 9 [(1,4,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved129

private theorem moved31 : Receipt (catalogue 15) cutLedger ranks 10 [(1,9,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved32 : Receipt (catalogue 15) cutLedger ranks 10 [(1,9,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved131

private theorem moved33 : Receipt (catalogue 15) cutLedger ranks 9 [(1,6,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved132

private theorem moved34 : Receipt (catalogue 15) cutLedger ranks 9 [(1,7,5)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved133

private theorem moved35 : Receipt (catalogue 15) cutLedger ranks 9 [(1,8,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved134

private theorem moved36 : Receipt (catalogue 15) cutLedger ranks 9 [(1,6,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved135

private theorem moved37 : Receipt (catalogue 15) cutLedger ranks 10 [(1,8,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved136

private theorem moved38 : Receipt (catalogue 15) cutLedger ranks 9 [(1,7,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved137

private theorem moved39 : Receipt (catalogue 15) cutLedger ranks 9 [(1,7,2)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved138

private theorem moved40 : Receipt (catalogue 15) cutLedger ranks 10 [(1,4,9)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved139

private theorem moved41 : Receipt (catalogue 15) cutLedger ranks 9 [(1,4,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved140

private theorem moved42 : Receipt (catalogue 15) cutLedger ranks 9 [(1,7,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved141

private theorem moved43 : Receipt (catalogue 15) cutLedger ranks 9 [(1,4,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved142

private theorem moved44 : Receipt (catalogue 15) cutLedger ranks 9 [(1,4,6)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved143

private theorem moved45 : Receipt (catalogue 15) cutLedger ranks 9 [(1,2,7)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved144

private theorem moved46 : Receipt (catalogue 15) cutLedger ranks 9 [(1,7,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved145

private theorem moved47 : Receipt (catalogue 15) cutLedger ranks 9 [(1,5,3)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved146

private theorem moved48 : Receipt (catalogue 15) cutLedger ranks 9 [(1,5,8)] :=
  Receipt.movePerm (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved147

private def entry148 : SearchPosition :=
  ⟨8, 9, [], [0, 1, 2, 3, 4, 5, 6, 7], 0⟩

private def earlier148 : Notebook (catalogue 15) cutLedger ranks :=
  Notebook.split 2387 (Notebook.split 2356 (Notebook.split 2312 (Notebook.split 2308 ((((Notebook.empty (catalogue 15) cutLedger ranks).add solved110).add solved113).add moved24)
    (((((Notebook.empty (catalogue 15) cutLedger ranks).add solved111).add solved118).add solved119).add solved120))
    (Notebook.split 2343 ((((Notebook.empty (catalogue 15) cutLedger ranks).add moved25).add solved116).add solved124)
    (((((Notebook.empty (catalogue 15) cutLedger ranks).add moved45).add solved144).add solved122).add solved129)))
    (Notebook.split 2370 (Notebook.split 2359 ((((Notebook.empty (catalogue 15) cutLedger ranks).add solved128).add solved127).add solved143)
    (((((Notebook.empty (catalogue 15) cutLedger ranks).add solved142).add solved140).add solved139).add moved26))
    (Notebook.split 2375 (((((Notebook.empty (catalogue 15) cutLedger ranks).add moved30).add moved29).add moved28).add moved44)
    (((((Notebook.empty (catalogue 15) cutLedger ranks).add moved41).add moved43).add moved40).add solved126))))
    (Notebook.split 2424 (Notebook.split 2407 (Notebook.split 2392 ((((Notebook.empty (catalogue 15) cutLedger ranks).add moved47).add solved146).add solved147)
    (((((Notebook.empty (catalogue 15) cutLedger ranks).add moved48).add solved123).add moved33).add solved132))
    (Notebook.split 2419 (((((Notebook.empty (catalogue 15) cutLedger ranks).add solved135).add moved36).add solved125).add moved39)
    (((((Notebook.empty (catalogue 15) cutLedger ranks).add moved38).add solved134).add moved34).add moved42)))
    (Notebook.split 2438 (Notebook.split 2434 ((((Notebook.empty (catalogue 15) cutLedger ranks).add moved46).add solved136).add moved27)
    (((((Notebook.empty (catalogue 15) cutLedger ranks).add solved138).add moved35).add solved137).add solved133))
    (Notebook.split 2451 (((((Notebook.empty (catalogue 15) cutLedger ranks).add solved141).add solved145).add moved37).add solved121)
    (((((Notebook.empty (catalogue 15) cutLedger ranks).add moved31).add solved130).add solved131).add moved32))))

private theorem solved148 : Receipt (catalogue 15) cutLedger ranks entry148.count entry148.edges :=
  earlier148.check entry148 guidedBook 0 (by kernel_check_true) (by kernel_check_true)

theorem completeSearch : Receipt (catalogue 15) cutLedger ranks (catalogue 15).count [] :=
  solved148

#print axioms completeSearch
end Levine.BookPair.ResidualTransfers.Row0015
