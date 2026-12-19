import Levine.ResidualTransfers.OrbitData8131
import Levine.BookPairSymmetrySplit

namespace Levine.BookPair.ResidualTransfers.Row8131
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def entry0 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(2,0,2),(3,0,3),(4,0,4)], [0, 5, 6, 7], 952369152⟩

private def earlier0 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved0 : Receipt (catalogue 8131) ledger ranks entry0.count entry0.edges :=
  earlier0.check entry0 (by kernel_check_true) (by kernel_check_true)

private def entry1 : SearchPosition :=
  ⟨4, 10, [(1,0,1),(2,0,2),(3,0,3),(4,0,9)], [0, 5, 6, 7], 898793472⟩

private def earlier1 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved1 : Receipt (catalogue 8131) ledger ranks entry1.count entry1.edges :=
  earlier1.check entry1 (by kernel_check_true) (by kernel_check_true)

private def entry2 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(2,0,2),(3,0,3),(4,0,3)], [0, 5, 6, 7], 893386752⟩

private def earlier2 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved2 : Receipt (catalogue 8131) ledger ranks entry2.count entry2.edges :=
  earlier2.check entry2 (by kernel_check_true) (by kernel_check_true)

private def entry3 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(2,0,2),(3,0,3),(4,0,2)], [0, 5, 6, 7], 893386752⟩

private def earlier3 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved3 : Receipt (catalogue 8131) ledger ranks entry3.count entry3.edges :=
  earlier3.check entry3 (by kernel_check_true) (by kernel_check_true)

private def entry4 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(2,0,2),(3,0,3),(4,0,8)], [0, 5, 6, 7], 890437632⟩

private def earlier4 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved4 : Receipt (catalogue 8131) ledger ranks entry4.count entry4.edges :=
  earlier4.check entry4 (by kernel_check_true) (by kernel_check_true)

private def entry5 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(2,0,2),(3,0,3),(4,0,1)], [0, 5, 6, 7], 893386752⟩

private def earlier5 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved5 : Receipt (catalogue 8131) ledger ranks entry5.count entry5.edges :=
  earlier5.check entry5 (by kernel_check_true) (by kernel_check_true)

private def entry6 : SearchPosition :=
  ⟨4, 9, [(1,0,1),(2,0,2),(3,0,3),(4,0,5)], [0, 5, 6, 7], 885522432⟩

private def earlier6 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved6 : Receipt (catalogue 8131) ledger ranks entry6.count entry6.edges :=
  earlier6.check entry6 (by kernel_check_true) (by kernel_check_true)

private def entry7 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(2,0,2),(3,0,3)], [0, 4, 5, 6, 7], 717422592⟩

private def earlier7 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.split 26425873666305 ((((Notebook.empty (catalogue 8131) ledger ranks).add solved5).add solved3).add solved2)
    (((((Notebook.empty (catalogue 8131) ledger ranks).add solved0).add solved6).add solved4).add solved1)

private theorem solved7 : Receipt (catalogue 8131) ledger ranks entry7.count entry7.edges :=
  earlier7.check entry7 (by kernel_check_true) (by kernel_check_true)

private def entry8 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(2,0,2),(3,0,9)], [0, 4, 5, 6, 7], 683016192⟩

private def earlier8 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved8 : Receipt (catalogue 8131) ledger ranks entry8.count entry8.edges :=
  earlier8.check entry8 (by kernel_check_true) (by kernel_check_true)

private def entry9 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(2,0,2),(3,0,8)], [0, 4, 5, 6, 7], 678100992⟩

private def earlier9 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved9 : Receipt (catalogue 8131) ledger ranks entry9.count entry9.edges :=
  earlier9.check entry9 (by kernel_check_true) (by kernel_check_true)

private def entry10 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(2,0,2),(3,0,7)], [0, 4, 5, 6, 7], 682033152⟩

private def earlier10 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved10 : Receipt (catalogue 8131) ledger ranks entry10.count entry10.edges :=
  earlier10.check entry10 (by kernel_check_true) (by kernel_check_true)

private def entry11 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(2,0,2),(3,5,3)], [0, 4, 5, 6, 7], 625999872⟩

private def earlier11 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved11 : Receipt (catalogue 8131) ledger ranks entry11.count entry11.edges :=
  earlier11.check entry11 (by kernel_check_true) (by kernel_check_true)

private def entry12 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(2,0,2),(3,0,1)], [0, 4, 5, 6, 7], 650575872⟩

private def earlier12 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved12 : Receipt (catalogue 8131) ledger ranks entry12.count entry12.edges :=
  earlier12.check entry12 (by kernel_check_true) (by kernel_check_true)

private def entry13 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(2,0,2),(3,0,2)], [0, 4, 5, 6, 7], 650575872⟩

private def earlier13 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved13 : Receipt (catalogue 8131) ledger ranks entry13.count entry13.edges :=
  earlier13.check entry13 (by kernel_check_true) (by kernel_check_true)

private def entry14 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(2,0,2),(3,2,3)], [0, 4, 5, 6, 7], 645660672⟩

private def earlier14 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved14 : Receipt (catalogue 8131) ledger ranks entry14.count entry14.edges :=
  earlier14.check entry14 (by kernel_check_true) (by kernel_check_true)

private def entry15 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(2,0,2),(3,1,3)], [0, 4, 5, 6, 7], 645660672⟩

private def earlier15 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved15 : Receipt (catalogue 8131) ledger ranks entry15.count entry15.edges :=
  earlier15.check entry15 (by kernel_check_true) (by kernel_check_true)

private def entry16 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(2,0,2),(3,9,3)], [0, 4, 5, 6, 7], 635338752⟩

private def earlier16 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved16 : Receipt (catalogue 8131) ledger ranks entry16.count entry16.edges :=
  earlier16.check entry16 (by kernel_check_true) (by kernel_check_true)

private def entry17 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(2,0,2),(3,4,3)], [0, 4, 5, 6, 7], 625999872⟩

private def earlier17 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved17 : Receipt (catalogue 8131) ledger ranks entry17.count entry17.edges :=
  earlier17.check entry17 (by kernel_check_true) (by kernel_check_true)

private def entry18 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(2,0,2),(3,8,3)], [0, 4, 5, 6, 7], 617152512⟩

private def earlier18 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved18 : Receipt (catalogue 8131) ledger ranks entry18.count entry18.edges :=
  earlier18.check entry18 (by kernel_check_true) (by kernel_check_true)

private def entry19 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(2,0,2),(3,6,3)], [0, 4, 5, 6, 7], 625999872⟩

private def earlier19 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved19 : Receipt (catalogue 8131) ledger ranks entry19.count entry19.edges :=
  earlier19.check entry19 (by kernel_check_true) (by kernel_check_true)

private def entry20 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(2,0,2),(3,2,9)], [0, 4, 5, 6, 7], 586186752⟩

private def earlier20 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved20 : Receipt (catalogue 8131) ledger ranks entry20.count entry20.edges :=
  earlier20.check entry20 (by kernel_check_true) (by kernel_check_true)

private def entry21 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(2,0,2),(3,1,9)], [0, 4, 5, 6, 7], 586186752⟩

private def earlier21 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved21 : Receipt (catalogue 8131) ledger ranks entry21.count entry21.edges :=
  earlier21.check entry21 (by kernel_check_true) (by kernel_check_true)

private def entry22 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(2,0,2),(3,9,10)], [0, 4, 5, 6, 7], 572424192⟩

private def earlier22 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved22 : Receipt (catalogue 8131) ledger ranks entry22.count entry22.edges :=
  earlier22.check entry22 (by kernel_check_true) (by kernel_check_true)

private def entry23 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(2,0,2),(3,7,9)], [0, 4, 5, 6, 7], 569475072⟩

private def earlier23 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved23 : Receipt (catalogue 8131) ledger ranks entry23.count entry23.edges :=
  earlier23.check entry23 (by kernel_check_true) (by kernel_check_true)

private def entry24 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(2,0,2),(3,6,9)], [0, 4, 5, 6, 7], 569475072⟩

private def earlier24 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved24 : Receipt (catalogue 8131) ledger ranks entry24.count entry24.edges :=
  earlier24.check entry24 (by kernel_check_true) (by kernel_check_true)

private def entry25 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(2,0,2),(3,5,9)], [0, 4, 5, 6, 7], 569475072⟩

private def earlier25 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved25 : Receipt (catalogue 8131) ledger ranks entry25.count entry25.edges :=
  earlier25.check entry25 (by kernel_check_true) (by kernel_check_true)

private theorem moved0 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,1),(2,0,2),(3,0,6)] :=
  Receipt.move (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved10

private theorem moved1 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,1),(2,0,2),(3,0,5)] :=
  Receipt.move (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved10

private theorem moved2 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,1),(2,0,2),(3,0,4)] :=
  Receipt.move (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved10

private theorem moved3 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,1),(2,0,2),(3,7,3)] :=
  Receipt.move (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved11

private def entry26 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,0,2)], [0, 3, 4, 5, 6, 7], 515899392⟩

private def earlier26 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.split 11959013633 (Notebook.split 11837378817 (Notebook.split 11824795905 (((Notebook.empty (catalogue 8131) ledger ranks).add solved12).add solved13)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add solved7).add moved2).add moved1))
    (Notebook.split 11849961729 ((((Notebook.empty (catalogue 8131) ledger ranks).add moved0).add solved10).add solved9)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add solved8).add solved15).add solved21)))
    (Notebook.split 12252614913 (Notebook.split 12160340225 ((((Notebook.empty (catalogue 8131) ledger ranks).add solved14).add solved20).add solved17)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add solved11).add solved25).add solved19))
    (Notebook.split 12361666817 ((((Notebook.empty (catalogue 8131) ledger ranks).add solved24).add moved3).add solved23)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add solved18).add solved16).add solved22)))

private theorem solved26 : Receipt (catalogue 8131) ledger ranks entry26.count entry26.edges :=
  earlier26.check entry26 (by kernel_check_true) (by kernel_check_true)

private def entry27 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(2,0,9),(3,0,3)], [0, 4, 5, 6, 7], 683016192⟩

private def earlier27 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved27 : Receipt (catalogue 8131) ledger ranks entry27.count entry27.edges :=
  earlier27.check entry27 (by kernel_check_true) (by kernel_check_true)

private def entry28 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(2,0,9),(3,0,7)], [0, 4, 5, 6, 7], 638779392⟩

private def earlier28 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved28 : Receipt (catalogue 8131) ledger ranks entry28.count entry28.edges :=
  earlier28.check entry28 (by kernel_check_true) (by kernel_check_true)

private def entry29 : SearchPosition :=
  ⟨5, 11, [(1,0,1),(2,0,9),(3,0,10)], [0, 4, 5, 6, 7], 637550592⟩

private def earlier29 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved29 : Receipt (catalogue 8131) ledger ranks entry29.count entry29.edges :=
  earlier29.check entry29 (by kernel_check_true) (by kernel_check_true)

private theorem moved4 : Receipt (catalogue 8131) ledger ranks 10 [(1,0,1),(2,0,9),(3,0,6)] :=
  Receipt.move (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved28

private theorem moved5 : Receipt (catalogue 8131) ledger ranks 10 [(1,0,1),(2,0,9),(3,0,5)] :=
  Receipt.move (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved28

private theorem moved6 : Receipt (catalogue 8131) ledger ranks 10 [(1,0,1),(2,0,9),(3,0,4)] :=
  Receipt.move (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved28

private def entry30 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(2,0,9)], [0, 3, 4, 5, 6, 7], 465764352⟩

private def earlier30 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.split 11837393153 ((((Notebook.empty (catalogue 8131) ledger ranks).add solved27).add moved6).add moved5)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add moved4).add solved28).add solved29)

private theorem solved30 : Receipt (catalogue 8131) ledger ranks entry30.count entry30.edges :=
  earlier30.check entry30 (by kernel_check_true) (by kernel_check_true)

private def entry31 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(2,0,8),(3,0,3)], [0, 4, 5, 6, 7], 678100992⟩

private def earlier31 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved31 : Receipt (catalogue 8131) ledger ranks entry31.count entry31.edges :=
  earlier31.check entry31 (by kernel_check_true) (by kernel_check_true)

private def entry32 : SearchPosition :=
  ⟨5, 10, [(1,0,1),(2,0,8),(3,0,9)], [0, 4, 5, 6, 7], 635338752⟩

private def earlier32 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved32 : Receipt (catalogue 8131) ledger ranks entry32.count entry32.edges :=
  earlier32.check entry32 (by kernel_check_true) (by kernel_check_true)

private def entry33 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,0,8)], [0, 3, 4, 5, 6, 7], 459866112⟩

private def earlier33 : Notebook (catalogue 8131) ledger ranks :=
  ((Notebook.empty (catalogue 8131) ledger ranks).add solved31).add solved32

private theorem solved33 : Receipt (catalogue 8131) ledger ranks entry33.count entry33.edges :=
  earlier33.check entry33 (by kernel_check_true) (by kernel_check_true)

private def entry34 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(2,0,6),(3,0,3)], [0, 4, 5, 6, 7], 682033152⟩

private def earlier34 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved34 : Receipt (catalogue 8131) ledger ranks entry34.count entry34.edges :=
  earlier34.check entry34 (by kernel_check_true) (by kernel_check_true)

private def entry35 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,0,6)], [0, 3, 4, 5, 6, 7], 461832192⟩

private def earlier35 : Notebook (catalogue 8131) ledger ranks :=
  (Notebook.empty (catalogue 8131) ledger ranks).add solved34

private theorem solved35 : Receipt (catalogue 8131) ledger ranks entry35.count entry35.edges :=
  earlier35.check entry35 (by kernel_check_true) (by kernel_check_true)

private def entry36 : SearchPosition :=
  ⟨5, 9, [(1,0,1),(2,0,3),(3,0,3)], [0, 4, 5, 6, 7], 650575872⟩

private def earlier36 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved36 : Receipt (catalogue 8131) ledger ranks entry36.count entry36.edges :=
  earlier36.check entry36 (by kernel_check_true) (by kernel_check_true)

private def entry37 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,0,3)], [0, 3, 4, 5, 6, 7], 453967872⟩

private def earlier37 : Notebook (catalogue 8131) ledger ranks :=
  (Notebook.empty (catalogue 8131) ledger ranks).add solved36

private theorem solved37 : Receipt (catalogue 8131) ledger ranks entry37.count entry37.edges :=
  earlier37.check entry37 (by kernel_check_true) (by kernel_check_true)

private def entry38 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,0,1)], [0, 3, 4, 5, 6, 7], 456916992⟩

private def earlier38 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved38 : Receipt (catalogue 8131) ledger ranks entry38.count entry38.edges :=
  earlier38.check entry38 (by kernel_check_true) (by kernel_check_true)

private def entry39 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(2,9,2)], [0, 3, 4, 5, 6, 7], 415629312⟩

private def earlier39 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved39 : Receipt (catalogue 8131) ledger ranks entry39.count entry39.edges :=
  earlier39.check entry39 (by kernel_check_true) (by kernel_check_true)

private def entry40 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,7,2)], [0, 3, 4, 5, 6, 7], 407764992⟩

private def earlier40 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved40 : Receipt (catalogue 8131) ledger ranks entry40.count entry40.edges :=
  earlier40.check entry40 (by kernel_check_true) (by kernel_check_true)

private def entry41 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,3,2)], [0, 3, 4, 5, 6, 7], 407764992⟩

private def earlier41 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved41 : Receipt (catalogue 8131) ledger ranks entry41.count entry41.edges :=
  earlier41.check entry41 (by kernel_check_true) (by kernel_check_true)

private def entry42 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,1,2)], [0, 3, 4, 5, 6, 7], 407764992⟩

private def earlier42 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved42 : Receipt (catalogue 8131) ledger ranks entry42.count entry42.edges :=
  earlier42.check entry42 (by kernel_check_true) (by kernel_check_true)

private def entry43 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,8,2)], [0, 3, 4, 5, 6, 7], 397934592⟩

private def earlier43 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved43 : Receipt (catalogue 8131) ledger ranks entry43.count entry43.edges :=
  earlier43.check entry43 (by kernel_check_true) (by kernel_check_true)

private def entry44 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(2,1,9)], [0, 3, 4, 5, 6, 7], 349765632⟩

private def earlier44 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved44 : Receipt (catalogue 8131) ledger ranks entry44.count entry44.edges :=
  earlier44.check entry44 (by kernel_check_true) (by kernel_check_true)

private def entry45 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,1,4)], [0, 3, 4, 5, 6, 7], 347799552⟩

private def earlier45 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved45 : Receipt (catalogue 8131) ledger ranks entry45.count entry45.edges :=
  earlier45.check entry45 (by kernel_check_true) (by kernel_check_true)

private def entry46 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,1,7)], [0, 3, 4, 5, 6, 7], 347799552⟩

private def earlier46 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved46 : Receipt (catalogue 8131) ledger ranks entry46.count entry46.edges :=
  earlier46.check entry46 (by kernel_check_true) (by kernel_check_true)

private def entry47 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,1,6)], [0, 3, 4, 5, 6, 7], 347799552⟩

private def earlier47 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved47 : Receipt (catalogue 8131) ledger ranks entry47.count entry47.edges :=
  earlier47.check entry47 (by kernel_check_true) (by kernel_check_true)

private def entry48 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,1,5)], [0, 3, 4, 5, 6, 7], 347799552⟩

private def earlier48 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved48 : Receipt (catalogue 8131) ledger ranks entry48.count entry48.edges :=
  earlier48.check entry48 (by kernel_check_true) (by kernel_check_true)

private def entry49 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,3,4)], [0, 3, 4, 5, 6, 7], 352714752⟩

private def earlier49 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved49 : Receipt (catalogue 8131) ledger ranks entry49.count entry49.edges :=
  earlier49.check entry49 (by kernel_check_true) (by kernel_check_true)

private def entry50 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,3,7)], [0, 3, 4, 5, 6, 7], 352714752⟩

private def earlier50 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved50 : Receipt (catalogue 8131) ledger ranks entry50.count entry50.edges :=
  earlier50.check entry50 (by kernel_check_true) (by kernel_check_true)

private def entry51 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,3,6)], [0, 3, 4, 5, 6, 7], 352714752⟩

private def earlier51 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved51 : Receipt (catalogue 8131) ledger ranks entry51.count entry51.edges :=
  earlier51.check entry51 (by kernel_check_true) (by kernel_check_true)

private def entry52 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,3,5)], [0, 3, 4, 5, 6, 7], 352714752⟩

private def earlier52 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved52 : Receipt (catalogue 8131) ledger ranks entry52.count entry52.edges :=
  earlier52.check entry52 (by kernel_check_true) (by kernel_check_true)

private def entry53 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(2,3,9)], [0, 3, 4, 5, 6, 7], 354680832⟩

private def earlier53 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved53 : Receipt (catalogue 8131) ledger ranks entry53.count entry53.edges :=
  earlier53.check entry53 (by kernel_check_true) (by kernel_check_true)

private def entry54 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,1,8)], [0, 3, 4, 5, 6, 7], 346816512⟩

private def earlier54 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved54 : Receipt (catalogue 8131) ledger ranks entry54.count entry54.edges :=
  earlier54.check entry54 (by kernel_check_true) (by kernel_check_true)

private def entry55 : SearchPosition :=
  ⟨6, 11, [(1,0,1),(2,9,10)], [0, 3, 4, 5, 6, 7], 348045312⟩

private def earlier55 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved55 : Receipt (catalogue 8131) ledger ranks entry55.count entry55.edges :=
  earlier55.check entry55 (by kernel_check_true) (by kernel_check_true)

private def entry56 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(2,9,7)], [0, 3, 4, 5, 6, 7], 348782592⟩

private def earlier56 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved56 : Receipt (catalogue 8131) ledger ranks entry56.count entry56.edges :=
  earlier56.check entry56 (by kernel_check_true) (by kernel_check_true)

private def entry57 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(2,9,6)], [0, 3, 4, 5, 6, 7], 348782592⟩

private def earlier57 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved57 : Receipt (catalogue 8131) ledger ranks entry57.count entry57.edges :=
  earlier57.check entry57 (by kernel_check_true) (by kernel_check_true)

private def entry58 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(2,9,5)], [0, 3, 4, 5, 6, 7], 348782592⟩

private def earlier58 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved58 : Receipt (catalogue 8131) ledger ranks entry58.count entry58.edges :=
  earlier58.check entry58 (by kernel_check_true) (by kernel_check_true)

private def entry59 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(2,9,4)], [0, 3, 4, 5, 6, 7], 348782592⟩

private def earlier59 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved59 : Receipt (catalogue 8131) ledger ranks entry59.count entry59.edges :=
  earlier59.check entry59 (by kernel_check_true) (by kernel_check_true)

private def entry60 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,3,8)], [0, 3, 4, 5, 6, 7], 350748672⟩

private def earlier60 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved60 : Receipt (catalogue 8131) ledger ranks entry60.count entry60.edges :=
  earlier60.check entry60 (by kernel_check_true) (by kernel_check_true)

private def entry61 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(2,7,9)], [0, 3, 4, 5, 6, 7], 347308032⟩

private def earlier61 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved61 : Receipt (catalogue 8131) ledger ranks entry61.count entry61.edges :=
  earlier61.check entry61 (by kernel_check_true) (by kernel_check_true)

private def entry62 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(2,6,9)], [0, 3, 4, 5, 6, 7], 347308032⟩

private def earlier62 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved62 : Receipt (catalogue 8131) ledger ranks entry62.count entry62.edges :=
  earlier62.check entry62 (by kernel_check_true) (by kernel_check_true)

private def entry63 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(2,5,9)], [0, 3, 4, 5, 6, 7], 347308032⟩

private def earlier63 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved63 : Receipt (catalogue 8131) ledger ranks entry63.count entry63.edges :=
  earlier63.check entry63 (by kernel_check_true) (by kernel_check_true)

private def entry64 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(2,4,9)], [0, 3, 4, 5, 6, 7], 347308032⟩

private def earlier64 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved64 : Receipt (catalogue 8131) ledger ranks entry64.count entry64.edges :=
  earlier64.check entry64 (by kernel_check_true) (by kernel_check_true)

private def entry65 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(2,9,8)], [0, 3, 4, 5, 6, 7], 350257152⟩

private def earlier65 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved65 : Receipt (catalogue 8131) ledger ranks entry65.count entry65.edges :=
  earlier65.check entry65 (by kernel_check_true) (by kernel_check_true)

private def entry66 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(2,8,9)], [0, 3, 4, 5, 6, 7], 345833472⟩

private def earlier66 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved66 : Receipt (catalogue 8131) ledger ranks entry66.count entry66.edges :=
  earlier66.check entry66 (by kernel_check_true) (by kernel_check_true)

private def entry67 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,6,4)], [0, 3, 4, 5, 6, 7], 351731712⟩

private def earlier67 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved67 : Receipt (catalogue 8131) ledger ranks entry67.count entry67.edges :=
  earlier67.check entry67 (by kernel_check_true) (by kernel_check_true)

private def entry68 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(2,9,3)], [0, 3, 4, 5, 6, 7], 341409792⟩

private def earlier68 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved68 : Receipt (catalogue 8131) ledger ranks entry68.count entry68.edges :=
  earlier68.check entry68 (by kernel_check_true) (by kernel_check_true)

private def entry69 : SearchPosition :=
  ⟨6, 10, [(1,0,1),(2,9,1)], [0, 3, 4, 5, 6, 7], 346324992⟩

private def earlier69 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved69 : Receipt (catalogue 8131) ledger ranks entry69.count entry69.edges :=
  earlier69.check entry69 (by kernel_check_true) (by kernel_check_true)

private def entry70 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,7,5)], [0, 3, 4, 5, 6, 7], 351731712⟩

private def earlier70 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved70 : Receipt (catalogue 8131) ledger ranks entry70.count entry70.edges :=
  earlier70.check entry70 (by kernel_check_true) (by kernel_check_true)

private def entry71 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,5,7)], [0, 3, 4, 5, 6, 7], 351731712⟩

private def earlier71 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved71 : Receipt (catalogue 8131) ledger ranks entry71.count entry71.edges :=
  earlier71.check entry71 (by kernel_check_true) (by kernel_check_true)

private def entry72 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,4,6)], [0, 3, 4, 5, 6, 7], 351731712⟩

private def earlier72 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved72 : Receipt (catalogue 8131) ledger ranks entry72.count entry72.edges :=
  earlier72.check entry72 (by kernel_check_true) (by kernel_check_true)

private def entry73 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,3,1)], [0, 3, 4, 5, 6, 7], 356646912⟩

private def earlier73 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved73 : Receipt (catalogue 8131) ledger ranks entry73.count entry73.edges :=
  earlier73.check entry73 (by kernel_check_true) (by kernel_check_true)

private def entry74 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,6,7)], [0, 3, 4, 5, 6, 7], 346816512⟩

private def earlier74 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved74 : Receipt (catalogue 8131) ledger ranks entry74.count entry74.edges :=
  earlier74.check entry74 (by kernel_check_true) (by kernel_check_true)

private def entry75 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,1,3)], [0, 3, 4, 5, 6, 7], 346816512⟩

private def earlier75 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved75 : Receipt (catalogue 8131) ledger ranks entry75.count entry75.edges :=
  earlier75.check entry75 (by kernel_check_true) (by kernel_check_true)

private def entry76 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,6,5)], [0, 3, 4, 5, 6, 7], 345833472⟩

private def earlier76 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved76 : Receipt (catalogue 8131) ledger ranks entry76.count entry76.edges :=
  earlier76.check entry76 (by kernel_check_true) (by kernel_check_true)

private def entry77 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,7,6)], [0, 3, 4, 5, 6, 7], 346816512⟩

private def earlier77 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved77 : Receipt (catalogue 8131) ledger ranks entry77.count entry77.edges :=
  earlier77.check entry77 (by kernel_check_true) (by kernel_check_true)

private def entry78 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,5,4)], [0, 3, 4, 5, 6, 7], 346816512⟩

private def earlier78 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved78 : Receipt (catalogue 8131) ledger ranks entry78.count entry78.edges :=
  earlier78.check entry78 (by kernel_check_true) (by kernel_check_true)

private def entry79 : SearchPosition :=
  ⟨6, 9, [(1,0,1),(2,4,5)], [0, 3, 4, 5, 6, 7], 346816512⟩

private def earlier79 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved79 : Receipt (catalogue 8131) ledger ranks entry79.count entry79.edges :=
  earlier79.check entry79 (by kernel_check_true) (by kernel_check_true)

private theorem moved7 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,1),(2,0,7)] :=
  Receipt.move (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved35

private theorem moved8 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,1),(2,0,5)] :=
  Receipt.move (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved35

private theorem moved9 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,1),(2,0,4)] :=
  Receipt.move (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved35

private theorem moved10 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,1),(2,6,2)] :=
  Receipt.move (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved40

private theorem moved11 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,1),(2,5,2)] :=
  Receipt.move (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved40

private theorem moved12 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,1),(2,4,2)] :=
  Receipt.move (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved40

private def entry80 : SearchPosition :=
  ⟨7, 9, [(1,0,1)], [0, 2, 3, 4, 5, 6, 7], 278003712⟩

private def earlier80 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.split 5384449 (Notebook.split 5288193 (Notebook.split 5257473 (Notebook.split 5251329 ((((Notebook.empty (catalogue 8131) ledger ranks).add solved38).add solved26).add solved37)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add moved9).add moved8).add solved35))
    (Notebook.split 5280001 ((((Notebook.empty (catalogue 8131) ledger ranks).add moved7).add solved33).add solved30)
    (((((Notebook.empty (catalogue 8131) ledger ranks).add solved42).add solved75).add solved45).add solved48)))
    (Notebook.split 5349633 (Notebook.split 5294337 ((((Notebook.empty (catalogue 8131) ledger ranks).add solved47).add solved46).add solved54)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add solved44).add solved73).add solved41))
    (Notebook.split 5355777 ((((Notebook.empty (catalogue 8131) ledger ranks).add solved49).add solved52).add solved51)
    (((((Notebook.empty (catalogue 8131) ledger ranks).add solved50).add solved60).add solved53).add moved12))))
    (Notebook.split 5482753 (Notebook.split 5425409 (Notebook.split 5411073 ((((Notebook.empty (catalogue 8131) ledger ranks).add solved79).add solved72).add solved64)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add moved11).add solved78).add solved71))
    (Notebook.split 5449985 ((((Notebook.empty (catalogue 8131) ledger ranks).add solved63).add moved10).add solved67)
    (((((Notebook.empty (catalogue 8131) ledger ranks).add solved76).add solved74).add solved62).add solved40)))
    (Notebook.split 5544193 (Notebook.split 5509377 ((((Notebook.empty (catalogue 8131) ledger ranks).add solved70).add solved77).add solved61)
    (((((Notebook.empty (catalogue 8131) ledger ranks).add solved43).add solved66).add solved69).add solved39))
    (Notebook.split 5550337 ((((Notebook.empty (catalogue 8131) ledger ranks).add solved68).add solved59).add solved58)
    (((((Notebook.empty (catalogue 8131) ledger ranks).add solved57).add solved56).add solved65).add solved55))))

private theorem solved80 : Receipt (catalogue 8131) ledger ranks entry80.count entry80.edges :=
  earlier80.check entry80 (by kernel_check_true) (by kernel_check_true)

private def entry81 : SearchPosition :=
  ⟨5, 10, [(1,0,9),(2,0,2),(3,0,3)], [0, 4, 5, 6, 7], 683016192⟩

private def earlier81 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved81 : Receipt (catalogue 8131) ledger ranks entry81.count entry81.edges :=
  earlier81.check entry81 (by kernel_check_true) (by kernel_check_true)

private def entry82 : SearchPosition :=
  ⟨5, 10, [(1,0,9),(2,0,2),(3,0,7)], [0, 4, 5, 6, 7], 638779392⟩

private def earlier82 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved82 : Receipt (catalogue 8131) ledger ranks entry82.count entry82.edges :=
  earlier82.check entry82 (by kernel_check_true) (by kernel_check_true)

private def entry83 : SearchPosition :=
  ⟨5, 11, [(1,0,9),(2,0,2),(3,0,10)], [0, 4, 5, 6, 7], 637550592⟩

private def earlier83 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved83 : Receipt (catalogue 8131) ledger ranks entry83.count entry83.edges :=
  earlier83.check entry83 (by kernel_check_true) (by kernel_check_true)

private theorem moved13 : Receipt (catalogue 8131) ledger ranks 10 [(1,0,9),(2,0,2),(3,0,6)] :=
  Receipt.move (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved82

private theorem moved14 : Receipt (catalogue 8131) ledger ranks 10 [(1,0,9),(2,0,2),(3,0,5)] :=
  Receipt.move (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved82

private theorem moved15 : Receipt (catalogue 8131) ledger ranks 10 [(1,0,9),(2,0,2),(3,0,4)] :=
  Receipt.move (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved82

private def entry84 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(2,0,2)], [0, 3, 4, 5, 6, 7], 465764352⟩

private def earlier84 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.split 11837378825 ((((Notebook.empty (catalogue 8131) ledger ranks).add solved81).add moved15).add moved14)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add moved13).add solved82).add solved83)

private theorem solved84 : Receipt (catalogue 8131) ledger ranks entry84.count entry84.edges :=
  earlier84.check entry84 (by kernel_check_true) (by kernel_check_true)

private def entry85 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(2,0,9)], [0, 3, 4, 5, 6, 7], 408748032⟩

private def earlier85 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved85 : Receipt (catalogue 8131) ledger ranks entry85.count entry85.edges :=
  earlier85.check entry85 (by kernel_check_true) (by kernel_check_true)

private def entry86 : SearchPosition :=
  ⟨6, 11, [(1,0,9),(2,0,10)], [0, 3, 4, 5, 6, 7], 415137792⟩

private def earlier86 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved86 : Receipt (catalogue 8131) ledger ranks entry86.count entry86.edges :=
  earlier86.check entry86 (by kernel_check_true) (by kernel_check_true)

private def entry87 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(2,0,8)], [0, 3, 4, 5, 6, 7], 412188672⟩

private def earlier87 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved87 : Receipt (catalogue 8131) ledger ranks entry87.count entry87.edges :=
  earlier87.check entry87 (by kernel_check_true) (by kernel_check_true)

private def entry88 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(2,0,6)], [0, 3, 4, 5, 6, 7], 414646272⟩

private def earlier88 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved88 : Receipt (catalogue 8131) ledger ranks entry88.count entry88.edges :=
  earlier88.check entry88 (by kernel_check_true) (by kernel_check_true)

private def entry89 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(2,0,3)], [0, 3, 4, 5, 6, 7], 393510912⟩

private def earlier89 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved89 : Receipt (catalogue 8131) ledger ranks entry89.count entry89.edges :=
  earlier89.check entry89 (by kernel_check_true) (by kernel_check_true)

private def entry90 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(2,0,1)], [0, 3, 4, 5, 6, 7], 412680192⟩

private def earlier90 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved90 : Receipt (catalogue 8131) ledger ranks entry90.count entry90.edges :=
  earlier90.check entry90 (by kernel_check_true) (by kernel_check_true)

private def entry91 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(2,1,2)], [0, 3, 4, 5, 6, 7], 358121472⟩

private def earlier91 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved91 : Receipt (catalogue 8131) ledger ranks entry91.count entry91.edges :=
  earlier91.check entry91 (by kernel_check_true) (by kernel_check_true)

private def entry92 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(2,3,2)], [0, 3, 4, 5, 6, 7], 356646912⟩

private def earlier92 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved92 : Receipt (catalogue 8131) ledger ranks entry92.count entry92.edges :=
  earlier92.check entry92 (by kernel_check_true) (by kernel_check_true)

private def entry93 : SearchPosition :=
  ⟨6, 11, [(1,0,9),(2,10,2)], [0, 3, 4, 5, 6, 7], 361316352⟩

private def earlier93 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved93 : Receipt (catalogue 8131) ledger ranks entry93.count entry93.edges :=
  earlier93.check entry93 (by kernel_check_true) (by kernel_check_true)

private def entry94 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(2,9,2)], [0, 3, 4, 5, 6, 7], 356646912⟩

private def earlier94 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved94 : Receipt (catalogue 8131) ledger ranks entry94.count entry94.edges :=
  earlier94.check entry94 (by kernel_check_true) (by kernel_check_true)

private def entry95 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(2,7,2)], [0, 3, 4, 5, 6, 7], 354189312⟩

private def earlier95 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved95 : Receipt (catalogue 8131) ledger ranks entry95.count entry95.edges :=
  earlier95.check entry95 (by kernel_check_true) (by kernel_check_true)

private def entry96 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(2,6,2)], [0, 3, 4, 5, 6, 7], 354189312⟩

private def earlier96 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved96 : Receipt (catalogue 8131) ledger ranks entry96.count entry96.edges :=
  earlier96.check entry96 (by kernel_check_true) (by kernel_check_true)

private def entry97 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(2,5,2)], [0, 3, 4, 5, 6, 7], 354189312⟩

private def earlier97 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved97 : Receipt (catalogue 8131) ledger ranks entry97.count entry97.edges :=
  earlier97.check entry97 (by kernel_check_true) (by kernel_check_true)

private def entry98 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(2,4,2)], [0, 3, 4, 5, 6, 7], 354189312⟩

private def earlier98 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved98 : Receipt (catalogue 8131) ledger ranks entry98.count entry98.edges :=
  earlier98.check entry98 (by kernel_check_true) (by kernel_check_true)

private def entry99 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(2,8,2)], [0, 3, 4, 5, 6, 7], 347799552⟩

private def earlier99 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved99 : Receipt (catalogue 8131) ledger ranks entry99.count entry99.edges :=
  earlier99.check entry99 (by kernel_check_true) (by kernel_check_true)

private def entry100 : SearchPosition :=
  ⟨6, 11, [(1,0,9),(2,3,10)], [0, 3, 4, 5, 6, 7], 314621952⟩

private def earlier100 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved100 : Receipt (catalogue 8131) ledger ranks entry100.count entry100.edges :=
  earlier100.check entry100 (by kernel_check_true) (by kernel_check_true)

private def entry101 : SearchPosition :=
  ⟨6, 10, [(1,0,9),(2,3,9)], [0, 3, 4, 5, 6, 7], 315850752⟩

private def earlier101 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved101 : Receipt (catalogue 8131) ledger ranks entry101.count entry101.edges :=
  earlier101.check entry101 (by kernel_check_true) (by kernel_check_true)

private theorem moved16 : Receipt (catalogue 8131) ledger ranks 10 [(1,0,9),(2,0,7)] :=
  Receipt.move (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved88

private theorem moved17 : Receipt (catalogue 8131) ledger ranks 10 [(1,0,9),(2,0,5)] :=
  Receipt.move (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved88

private theorem moved18 : Receipt (catalogue 8131) ledger ranks 10 [(1,0,9),(2,0,4)] :=
  Receipt.move (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved88

private def entry102 : SearchPosition :=
  ⟨7, 10, [(1,0,9)], [0, 2, 3, 4, 5, 6, 7], 230817792⟩

private def earlier102 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.split 5280009 (Notebook.split 5255433 (Notebook.split 5249289 (((Notebook.empty (catalogue 8131) ledger ranks).add solved90).add solved84)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add solved89).add moved18).add moved17))
    (Notebook.split 5259529 (((Notebook.empty (catalogue 8131) ledger ranks).add solved88).add moved16)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add solved87).add solved85).add solved86)))
    (Notebook.split 5411081 (Notebook.split 5359881 (((Notebook.empty (catalogue 8131) ledger ranks).add solved91).add solved92)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add solved101).add solved100).add solved98))
    (Notebook.split 5509385 ((((Notebook.empty (catalogue 8131) ledger ranks).add solved97).add solved96).add solved95)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add solved99).add solved94).add solved93)))

private theorem solved102 : Receipt (catalogue 8131) ledger ranks entry102.count entry102.edges :=
  earlier102.check entry102 (by kernel_check_true) (by kernel_check_true)

private def entry103 : SearchPosition :=
  ⟨5, 9, [(1,0,8),(2,0,2),(3,0,3)], [0, 4, 5, 6, 7], 678100992⟩

private def earlier103 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved103 : Receipt (catalogue 8131) ledger ranks entry103.count entry103.edges :=
  earlier103.check entry103 (by kernel_check_true) (by kernel_check_true)

private def entry104 : SearchPosition :=
  ⟨5, 10, [(1,0,8),(2,0,2),(3,0,9)], [0, 4, 5, 6, 7], 635338752⟩

private def earlier104 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved104 : Receipt (catalogue 8131) ledger ranks entry104.count entry104.edges :=
  earlier104.check entry104 (by kernel_check_true) (by kernel_check_true)

private def entry105 : SearchPosition :=
  ⟨6, 9, [(1,0,8),(2,0,2)], [0, 3, 4, 5, 6, 7], 459866112⟩

private def earlier105 : Notebook (catalogue 8131) ledger ranks :=
  ((Notebook.empty (catalogue 8131) ledger ranks).add solved103).add solved104

private theorem solved105 : Receipt (catalogue 8131) ledger ranks entry105.count entry105.edges :=
  earlier105.check entry105 (by kernel_check_true) (by kernel_check_true)

private def entry106 : SearchPosition :=
  ⟨6, 10, [(1,0,8),(2,0,9)], [0, 3, 4, 5, 6, 7], 412188672⟩

private def earlier106 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved106 : Receipt (catalogue 8131) ledger ranks entry106.count entry106.edges :=
  earlier106.check entry106 (by kernel_check_true) (by kernel_check_true)

private def entry107 : SearchPosition :=
  ⟨6, 9, [(1,0,8),(2,0,6)], [0, 3, 4, 5, 6, 7], 413663232⟩

private def earlier107 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved107 : Receipt (catalogue 8131) ledger ranks entry107.count entry107.edges :=
  earlier107.check entry107 (by kernel_check_true) (by kernel_check_true)

private def entry108 : SearchPosition :=
  ⟨6, 9, [(1,0,8),(2,0,8)], [0, 3, 4, 5, 6, 7], 402849792⟩

private def earlier108 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved108 : Receipt (catalogue 8131) ledger ranks entry108.count entry108.edges :=
  earlier108.check entry108 (by kernel_check_true) (by kernel_check_true)

private def entry109 : SearchPosition :=
  ⟨6, 9, [(1,0,8),(2,0,1)], [0, 3, 4, 5, 6, 7], 406781952⟩

private def earlier109 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved109 : Receipt (catalogue 8131) ledger ranks entry109.count entry109.edges :=
  earlier109.check entry109 (by kernel_check_true) (by kernel_check_true)

private def entry110 : SearchPosition :=
  ⟨6, 9, [(1,0,8),(2,0,3)], [0, 3, 4, 5, 6, 7], 390070272⟩

private def earlier110 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved110 : Receipt (catalogue 8131) ledger ranks entry110.count entry110.edges :=
  earlier110.check entry110 (by kernel_check_true) (by kernel_check_true)

private def entry111 : SearchPosition :=
  ⟨6, 9, [(1,0,8),(2,3,2)], [0, 3, 4, 5, 6, 7], 356646912⟩

private def earlier111 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved111 : Receipt (catalogue 8131) ledger ranks entry111.count entry111.edges :=
  earlier111.check entry111 (by kernel_check_true) (by kernel_check_true)

private def entry112 : SearchPosition :=
  ⟨6, 10, [(1,0,8),(2,9,2)], [0, 3, 4, 5, 6, 7], 359104512⟩

private def earlier112 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved112 : Receipt (catalogue 8131) ledger ranks entry112.count entry112.edges :=
  earlier112.check entry112 (by kernel_check_true) (by kernel_check_true)

private theorem moved19 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,8),(2,0,7)] :=
  Receipt.move (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved107

private theorem moved20 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,8),(2,0,5)] :=
  Receipt.move (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved107

private theorem moved21 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,8),(2,0,4)] :=
  Receipt.move (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved107

private def entry113 : SearchPosition :=
  ⟨7, 9, [(1,0,8)], [0, 2, 3, 4, 5, 6, 7], 224919552⟩

private def earlier113 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.split 5255432 (Notebook.split 5249288 (((Notebook.empty (catalogue 8131) ledger ranks).add solved109).add solved105)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add solved110).add moved21).add moved20))
    (Notebook.split 5261576 ((((Notebook.empty (catalogue 8131) ledger ranks).add solved107).add moved19).add solved108)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add solved106).add solved111).add solved112))

private theorem solved113 : Receipt (catalogue 8131) ledger ranks entry113.count entry113.edges :=
  earlier113.check entry113 (by kernel_check_true) (by kernel_check_true)

private def entry114 : SearchPosition :=
  ⟨6, 9, [(1,0,2),(2,0,2)], [0, 3, 4, 5, 6, 7], 456916992⟩

private def earlier114 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved114 : Receipt (catalogue 8131) ledger ranks entry114.count entry114.edges :=
  earlier114.check entry114 (by kernel_check_true) (by kernel_check_true)

private def entry115 : SearchPosition :=
  ⟨6, 10, [(1,0,2),(2,0,9)], [0, 3, 4, 5, 6, 7], 412680192⟩

private def earlier115 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved115 : Receipt (catalogue 8131) ledger ranks entry115.count entry115.edges :=
  earlier115.check entry115 (by kernel_check_true) (by kernel_check_true)

private def entry116 : SearchPosition :=
  ⟨6, 9, [(1,0,2),(2,0,6)], [0, 3, 4, 5, 6, 7], 408748032⟩

private def earlier116 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved116 : Receipt (catalogue 8131) ledger ranks entry116.count entry116.edges :=
  earlier116.check entry116 (by kernel_check_true) (by kernel_check_true)

private def entry117 : SearchPosition :=
  ⟨6, 9, [(1,0,2),(2,0,8)], [0, 3, 4, 5, 6, 7], 406781952⟩

private def earlier117 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved117 : Receipt (catalogue 8131) ledger ranks entry117.count entry117.edges :=
  earlier117.check entry117 (by kernel_check_true) (by kernel_check_true)

private def entry118 : SearchPosition :=
  ⟨6, 9, [(1,0,2),(2,0,1)], [0, 3, 4, 5, 6, 7], 409731072⟩

private def earlier118 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved118 : Receipt (catalogue 8131) ledger ranks entry118.count entry118.edges :=
  earlier118.check entry118 (by kernel_check_true) (by kernel_check_true)

private def entry119 : SearchPosition :=
  ⟨6, 9, [(1,0,2),(2,0,3)], [0, 3, 4, 5, 6, 7], 400883712⟩

private def earlier119 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved119 : Receipt (catalogue 8131) ledger ranks entry119.count entry119.edges :=
  earlier119.check entry119 (by kernel_check_true) (by kernel_check_true)

private theorem moved22 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,2),(2,0,7)] :=
  Receipt.move (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved116

private theorem moved23 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,2),(2,0,5)] :=
  Receipt.move (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved116

private theorem moved24 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,2),(2,0,4)] :=
  Receipt.move (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved116

private def entry120 : SearchPosition :=
  ⟨7, 9, [(1,0,2)], [0, 2, 3, 4, 5, 6, 7], 224919552⟩

private def earlier120 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.split 5253378 (((((Notebook.empty (catalogue 8131) ledger ranks).add solved118).add solved114).add solved119).add moved24)
    (Notebook.split 5257474 (((Notebook.empty (catalogue 8131) ledger ranks).add moved23).add solved116)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add moved22).add solved117).add solved115))

private theorem solved120 : Receipt (catalogue 8131) ledger ranks entry120.count entry120.edges :=
  earlier120.check entry120 (by kernel_check_true) (by kernel_check_true)

private def entry121 : SearchPosition :=
  ⟨6, 10, [(1,9,1),(2,0,2)], [0, 3, 4, 5, 6, 7], 415629312⟩

private def earlier121 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved121 : Receipt (catalogue 8131) ledger ranks entry121.count entry121.edges :=
  earlier121.check entry121 (by kernel_check_true) (by kernel_check_true)

private def entry122 : SearchPosition :=
  ⟨7, 10, [(1,9,1)], [0, 2, 3, 4, 5, 6, 7], 178225152⟩

private def earlier122 : Notebook (catalogue 8131) ledger ranks :=
  (Notebook.empty (catalogue 8131) ledger ranks).add solved121

private theorem solved122 : Receipt (catalogue 8131) ledger ranks entry122.count entry122.edges :=
  earlier122.check entry122 (by kernel_check_true) (by kernel_check_true)

private def entry123 : SearchPosition :=
  ⟨6, 9, [(1,6,1),(2,0,2)], [0, 3, 4, 5, 6, 7], 407764992⟩

private def earlier123 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved123 : Receipt (catalogue 8131) ledger ranks entry123.count entry123.edges :=
  earlier123.check entry123 (by kernel_check_true) (by kernel_check_true)

private def entry124 : SearchPosition :=
  ⟨7, 9, [(1,6,1)], [0, 2, 3, 4, 5, 6, 7], 170852352⟩

private def earlier124 : Notebook (catalogue 8131) ledger ranks :=
  (Notebook.empty (catalogue 8131) ledger ranks).add solved123

private theorem solved124 : Receipt (catalogue 8131) ledger ranks entry124.count entry124.edges :=
  earlier124.check entry124 (by kernel_check_true) (by kernel_check_true)

private def entry125 : SearchPosition :=
  ⟨6, 9, [(1,8,1),(2,0,2)], [0, 3, 4, 5, 6, 7], 397934592⟩

private def earlier125 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved125 : Receipt (catalogue 8131) ledger ranks entry125.count entry125.edges :=
  earlier125.check entry125 (by kernel_check_true) (by kernel_check_true)

private def entry126 : SearchPosition :=
  ⟨7, 9, [(1,8,1)], [0, 2, 3, 4, 5, 6, 7], 161021952⟩

private def earlier126 : Notebook (catalogue 8131) ledger ranks :=
  (Notebook.empty (catalogue 8131) ledger ranks).add solved125

private theorem solved126 : Receipt (catalogue 8131) ledger ranks entry126.count entry126.edges :=
  earlier126.check entry126 (by kernel_check_true) (by kernel_check_true)

private def entry127 : SearchPosition :=
  ⟨7, 10, [(1,4,9)], [0, 2, 3, 4, 5, 6, 7], 115802112⟩

private def earlier127 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved127 : Receipt (catalogue 8131) ledger ranks entry127.count entry127.edges :=
  earlier127.check entry127 (by kernel_check_true) (by kernel_check_true)

private def entry128 : SearchPosition :=
  ⟨7, 9, [(1,2,3)], [0, 2, 3, 4, 5, 6, 7], 115802112⟩

private def earlier128 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved128 : Receipt (catalogue 8131) ledger ranks entry128.count entry128.edges :=
  earlier128.check entry128 (by kernel_check_true) (by kernel_check_true)

private def entry129 : SearchPosition :=
  ⟨7, 10, [(1,9,3)], [0, 2, 3, 4, 5, 6, 7], 111378432⟩

private def earlier129 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved129 : Receipt (catalogue 8131) ledger ranks entry129.count entry129.edges :=
  earlier129.check entry129 (by kernel_check_true) (by kernel_check_true)

private def entry130 : SearchPosition :=
  ⟨7, 9, [(1,4,3)], [0, 2, 3, 4, 5, 6, 7], 109903872⟩

private def earlier130 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved130 : Receipt (catalogue 8131) ledger ranks entry130.count entry130.edges :=
  earlier130.check entry130 (by kernel_check_true) (by kernel_check_true)

private def entry131 : SearchPosition :=
  ⟨7, 9, [(1,4,8)], [0, 2, 3, 4, 5, 6, 7], 108920832⟩

private def earlier131 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved131 : Receipt (catalogue 8131) ledger ranks entry131.count entry131.edges :=
  earlier131.check entry131 (by kernel_check_true) (by kernel_check_true)

private def entry132 : SearchPosition :=
  ⟨7, 9, [(1,8,3)], [0, 2, 3, 4, 5, 6, 7], 104005632⟩

private def earlier132 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.empty (catalogue 8131) ledger ranks

private theorem solved132 : Receipt (catalogue 8131) ledger ranks entry132.count entry132.edges :=
  earlier132.check entry132 (by kernel_check_true) (by kernel_check_true)

private theorem moved25 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,7)] :=
  Receipt.move (orbitPlan.actions[11]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved120

private theorem moved26 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,6)] :=
  Receipt.move (orbitPlan.actions[10]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved120

private theorem moved27 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,5)] :=
  Receipt.move (orbitPlan.actions[9]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved120

private theorem moved28 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,4)] :=
  Receipt.move (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved120

private theorem moved29 : Receipt (catalogue 8131) ledger ranks 9 [(1,0,3)] :=
  Receipt.move (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved120

private theorem moved30 : Receipt (catalogue 8131) ledger ranks 9 [(1,7,1)] :=
  Receipt.move (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved124

private theorem moved31 : Receipt (catalogue 8131) ledger ranks 9 [(1,5,1)] :=
  Receipt.move (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved124

private theorem moved32 : Receipt (catalogue 8131) ledger ranks 9 [(1,4,1)] :=
  Receipt.move (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved124

private theorem moved33 : Receipt (catalogue 8131) ledger ranks 9 [(1,3,1)] :=
  Receipt.move (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved124

private theorem moved34 : Receipt (catalogue 8131) ledger ranks 9 [(1,2,1)] :=
  Receipt.move (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved124

private theorem moved35 : Receipt (catalogue 8131) ledger ranks 10 [(1,7,9)] :=
  Receipt.move (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved127

private theorem moved36 : Receipt (catalogue 8131) ledger ranks 10 [(1,6,9)] :=
  Receipt.move (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved127

private theorem moved37 : Receipt (catalogue 8131) ledger ranks 10 [(1,5,9)] :=
  Receipt.move (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved127

private theorem moved38 : Receipt (catalogue 8131) ledger ranks 10 [(1,3,9)] :=
  Receipt.move (orbitPlan.actions[12]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved127

private theorem moved39 : Receipt (catalogue 8131) ledger ranks 10 [(1,2,9)] :=
  Receipt.move (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved127

private theorem moved40 : Receipt (catalogue 8131) ledger ranks 9 [(1,7,6)] :=
  Receipt.move (orbitPlan.actions[11]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved128

private theorem moved41 : Receipt (catalogue 8131) ledger ranks 9 [(1,6,7)] :=
  Receipt.move (orbitPlan.actions[10]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved128

private theorem moved42 : Receipt (catalogue 8131) ledger ranks 9 [(1,5,4)] :=
  Receipt.move (orbitPlan.actions[9]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved128

private theorem moved43 : Receipt (catalogue 8131) ledger ranks 9 [(1,4,5)] :=
  Receipt.move (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved128

private theorem moved44 : Receipt (catalogue 8131) ledger ranks 9 [(1,3,2)] :=
  Receipt.move (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved128

private theorem moved45 : Receipt (catalogue 8131) ledger ranks 10 [(1,9,7)] :=
  Receipt.move (orbitPlan.actions[10]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved129

private theorem moved46 : Receipt (catalogue 8131) ledger ranks 10 [(1,9,6)] :=
  Receipt.move (orbitPlan.actions[11]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved129

private theorem moved47 : Receipt (catalogue 8131) ledger ranks 10 [(1,9,5)] :=
  Receipt.move (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved129

private theorem moved48 : Receipt (catalogue 8131) ledger ranks 10 [(1,9,4)] :=
  Receipt.move (orbitPlan.actions[9]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved129

private theorem moved49 : Receipt (catalogue 8131) ledger ranks 10 [(1,9,2)] :=
  Receipt.move (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved129

private theorem moved50 : Receipt (catalogue 8131) ledger ranks 9 [(1,7,5)] :=
  Receipt.move (orbitPlan.actions[20]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved51 : Receipt (catalogue 8131) ledger ranks 9 [(1,7,4)] :=
  Receipt.move (orbitPlan.actions[17]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved52 : Receipt (catalogue 8131) ledger ranks 9 [(1,7,3)] :=
  Receipt.move (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved53 : Receipt (catalogue 8131) ledger ranks 9 [(1,7,2)] :=
  Receipt.move (orbitPlan.actions[6]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved54 : Receipt (catalogue 8131) ledger ranks 9 [(1,6,5)] :=
  Receipt.move (orbitPlan.actions[16]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved55 : Receipt (catalogue 8131) ledger ranks 9 [(1,6,4)] :=
  Receipt.move (orbitPlan.actions[21]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved56 : Receipt (catalogue 8131) ledger ranks 9 [(1,6,3)] :=
  Receipt.move (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved57 : Receipt (catalogue 8131) ledger ranks 9 [(1,6,2)] :=
  Receipt.move (orbitPlan.actions[7]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved58 : Receipt (catalogue 8131) ledger ranks 9 [(1,5,7)] :=
  Receipt.move (orbitPlan.actions[23]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved59 : Receipt (catalogue 8131) ledger ranks 9 [(1,5,6)] :=
  Receipt.move (orbitPlan.actions[19]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved60 : Receipt (catalogue 8131) ledger ranks 9 [(1,5,3)] :=
  Receipt.move (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved61 : Receipt (catalogue 8131) ledger ranks 9 [(1,5,2)] :=
  Receipt.move (orbitPlan.actions[5]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved62 : Receipt (catalogue 8131) ledger ranks 9 [(1,4,7)] :=
  Receipt.move (orbitPlan.actions[18]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved63 : Receipt (catalogue 8131) ledger ranks 9 [(1,4,6)] :=
  Receipt.move (orbitPlan.actions[22]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved64 : Receipt (catalogue 8131) ledger ranks 9 [(1,4,2)] :=
  Receipt.move (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved65 : Receipt (catalogue 8131) ledger ranks 9 [(1,3,7)] :=
  Receipt.move (orbitPlan.actions[15]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved66 : Receipt (catalogue 8131) ledger ranks 9 [(1,3,6)] :=
  Receipt.move (orbitPlan.actions[14]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved67 : Receipt (catalogue 8131) ledger ranks 9 [(1,3,5)] :=
  Receipt.move (orbitPlan.actions[12]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved68 : Receipt (catalogue 8131) ledger ranks 9 [(1,3,4)] :=
  Receipt.move (orbitPlan.actions[13]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved69 : Receipt (catalogue 8131) ledger ranks 9 [(1,2,7)] :=
  Receipt.move (orbitPlan.actions[10]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved70 : Receipt (catalogue 8131) ledger ranks 9 [(1,2,6)] :=
  Receipt.move (orbitPlan.actions[11]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved71 : Receipt (catalogue 8131) ledger ranks 9 [(1,2,5)] :=
  Receipt.move (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved72 : Receipt (catalogue 8131) ledger ranks 9 [(1,2,4)] :=
  Receipt.move (orbitPlan.actions[9]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved130

private theorem moved73 : Receipt (catalogue 8131) ledger ranks 9 [(1,7,8)] :=
  Receipt.move (orbitPlan.actions[3]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved131

private theorem moved74 : Receipt (catalogue 8131) ledger ranks 9 [(1,6,8)] :=
  Receipt.move (orbitPlan.actions[2]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved131

private theorem moved75 : Receipt (catalogue 8131) ledger ranks 9 [(1,5,8)] :=
  Receipt.move (orbitPlan.actions[1]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved131

private theorem moved76 : Receipt (catalogue 8131) ledger ranks 9 [(1,3,8)] :=
  Receipt.move (orbitPlan.actions[12]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved131

private theorem moved77 : Receipt (catalogue 8131) ledger ranks 9 [(1,2,8)] :=
  Receipt.move (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved131

private theorem moved78 : Receipt (catalogue 8131) ledger ranks 9 [(1,8,7)] :=
  Receipt.move (orbitPlan.actions[10]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved132

private theorem moved79 : Receipt (catalogue 8131) ledger ranks 9 [(1,8,6)] :=
  Receipt.move (orbitPlan.actions[11]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved132

private theorem moved80 : Receipt (catalogue 8131) ledger ranks 9 [(1,8,5)] :=
  Receipt.move (orbitPlan.actions[8]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved132

private theorem moved81 : Receipt (catalogue 8131) ledger ranks 9 [(1,8,4)] :=
  Receipt.move (orbitPlan.actions[9]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved132

private theorem moved82 : Receipt (catalogue 8131) ledger ranks 9 [(1,8,2)] :=
  Receipt.move (orbitPlan.actions[4]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) solved132

private def entry133 : SearchPosition :=
  ⟨8, 9, [], [0, 1, 2, 3, 4, 5, 6, 7], 0⟩

private def earlier133 : Notebook (catalogue 8131) ledger ranks :=
  Notebook.split 2387 (Notebook.split 2353 (Notebook.split 2313 (Notebook.split 2309 (((((Notebook.empty (catalogue 8131) ledger ranks).add solved80).add solved120).add moved29).add moved28)
    (((((Notebook.empty (catalogue 8131) ledger ranks).add moved27).add moved26).add moved25).add solved113))
    (Notebook.split 2341 (((((Notebook.empty (catalogue 8131) ledger ranks).add solved102).add moved34).add solved128).add moved72)
    (Notebook.split 2343 (((Notebook.empty (catalogue 8131) ledger ranks).add moved71).add moved70)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add moved69).add moved77).add moved39))))
    (Notebook.split 2370 (Notebook.split 2358 (((((Notebook.empty (catalogue 8131) ledger ranks).add moved33).add moved44).add moved68).add moved67)
    (Notebook.split 2360 (((Notebook.empty (catalogue 8131) ledger ranks).add moved66).add moved65)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add moved76).add moved38).add moved32)))
    (Notebook.split 2375 (((((Notebook.empty (catalogue 8131) ledger ranks).add moved64).add solved130).add moved43).add moved63)
    (Notebook.split 2377 (((Notebook.empty (catalogue 8131) ledger ranks).add moved62).add solved131)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add solved127).add moved31).add moved61)))))
    (Notebook.split 2421 (Notebook.split 2404 (Notebook.split 2392 (((((Notebook.empty (catalogue 8131) ledger ranks).add moved60).add moved42).add moved59).add moved58)
    (Notebook.split 2401 (((Notebook.empty (catalogue 8131) ledger ranks).add moved75).add moved37)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add solved124).add moved57).add moved56)))
    (Notebook.split 2409 (((((Notebook.empty (catalogue 8131) ledger ranks).add moved55).add moved54).add moved41).add moved74)
    (Notebook.split 2418 (((Notebook.empty (catalogue 8131) ledger ranks).add moved36).add moved30)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add moved53).add moved52).add moved51))))
    (Notebook.split 2438 (Notebook.split 2433 (((((Notebook.empty (catalogue 8131) ledger ranks).add moved50).add moved40).add moved73).add moved35)
    (Notebook.split 2435 (((Notebook.empty (catalogue 8131) ledger ranks).add solved126).add moved82)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add solved132).add moved81).add moved80)))
    (Notebook.split 2451 (((((Notebook.empty (catalogue 8131) ledger ranks).add moved79).add moved78).add solved122).add moved49)
    (Notebook.split 2453 (((Notebook.empty (catalogue 8131) ledger ranks).add solved129).add moved48)
    ((((Notebook.empty (catalogue 8131) ledger ranks).add moved47).add moved46).add moved45)))))

private theorem solved133 : Receipt (catalogue 8131) ledger ranks entry133.count entry133.edges :=
  earlier133.check entry133 (by kernel_check_true) (by kernel_check_true)

theorem completeSearch : Receipt (catalogue 8131) ledger ranks (catalogue 8131).count [] :=
  solved133

#print axioms completeSearch
end Levine.BookPair.ResidualTransfers.Row8131
