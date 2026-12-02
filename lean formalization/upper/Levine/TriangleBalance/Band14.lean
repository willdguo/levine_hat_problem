import Levine.TriangleBoxData

/-! Rational witnesses for 32 successive closed error intervals. Each row
is reduced by the Lean kernel. -/

namespace Levine.Triangle.Numerics.Band14

set_option maxRecDepth 100000
set_option maxHeartbeats 20000000

private def row448 : Slab :=
  ⟨(1/20), (80265/2097152), (149953/16777216), .leaf ⟨1, 5, (17140465/33554432), ⟨(80265/2097152), (149953/16777216), (-10), (15055111/16777216)⟩, ⟨(80265/2097152), (149953/16777216), (-74), (15055111/33554432)⟩⟩⟩

private theorem checked448 : acceptedSlab 448 row448 = true := by decide +kernel

private def row449 : Slab :=
  ⟨(1/20), (641919/16777216), (148457/16777216), .leaf ⟨1, 5, (4417223/8388608), ⟨(641919/16777216), (148457/16777216), (-16), (14107901/16777216)⟩, ⟨(641919/16777216), (148457/16777216), (-80), (14107901/33554432)⟩⟩⟩

private theorem checked449 : acceptedSlab 449 row449 = true := by decide +kernel

private def row450 : Slab :=
  ⟨(1/20), (320859/8388608), (36739/4194304), .leaf ⟨1, 5, (36411549/67108864), ⟨(320859/8388608), (36739/4194304), (-23), (13077877/16777216)⟩, ⟨(320859/8388608), (36739/4194304), (-87), (13077877/33554432)⟩⟩⟩

private theorem checked450 : acceptedSlab 450 row450 = true := by decide +kernel

private def row451 : Slab :=
  ⟨(1/20), (641517/16777216), (145449/16777216), .leaf ⟨1, 5, (18751387/33554432), ⟨(641517/16777216), (145449/16777216), (-30), (24246111/33554432)⟩, ⟨(641517/16777216), (145449/16777216), (-94), (24246111/67108864)⟩⟩⟩

private theorem checked451 : acceptedSlab 451 row451 = true := by decide +kernel

private def row452 : Slab :=
  ⟨(1/20), (160329/4194304), (71969/8388608), .leaf ⟨1, 5, (38612037/67108864), ⟨(160329/4194304), (71969/8388608), (-37), (5618973/8388608)⟩, ⟨(160329/4194304), (71969/8388608), (-101), (5618973/16777216)⟩⟩⟩

private theorem checked452 : acceptedSlab 452 row452 = true := by decide +kernel

private def row453 : Slab :=
  ⟨(1/20), (641115/16777216), (142421/16777216), .leaf ⟨1, 5, (39739943/67108864), ⟨(641115/16777216), (142421/16777216), (-45), (5152621/8388608)⟩, ⟨(641115/16777216), (142421/16777216), (-109), (5152621/16777216)⟩⟩⟩

private theorem checked453 : acceptedSlab 453 row453 = true := by decide +kernel

private def row454 : Slab :=
  ⟨(1/20), (320457/8388608), (140899/16777216), .leaf ⟨1, 5, (40887131/67108864), ⟨(320457/8388608), (140899/16777216), (-52), (19105703/33554432)⟩, ⟨(320457/8388608), (140899/16777216), (-116), (19105703/67108864)⟩⟩⟩

private theorem checked454 : acceptedSlab 454 row454 = true := by decide +kernel

private def row455 : Slab :=
  ⟨(1/20), (640713/16777216), (69685/8388608), .leaf ⟨1, 5, (42054271/67108864), ⟨(640713/16777216), (69685/8388608), (-60), (17520007/33554432)⟩, ⟨(640713/16777216), (69685/8388608), (-124), (17520007/67108864)⟩⟩⟩

private theorem checked455 : acceptedSlab 455 row455 = true := by decide +kernel

private def row456 : Slab :=
  ⟨(1/20), (1251/32768), (34459/4194304), .leaf ⟨1, 5, (21621035/33554432), ⟨(1251/32768), (34459/4194304), (-69), (31785711/67108864)⟩, ⟨(1251/32768), (34459/4194304), (-133), (31785711/134217728)⟩⟩⟩

private theorem checked456 : acceptedSlab 456 row456 = true := by decide +kernel

private def row457 : Slab :=
  ⟨(1/20), (640311/16777216), (17037/2097152), .leaf ⟨1, 5, (44451271/67108864), ⟨(640311/16777216), (17037/2097152), (-77), (14573813/33554432)⟩, ⟨(640311/16777216), (17037/2097152), (-141), (14573813/67108864)⟩⟩⟩

private theorem checked457 : acceptedSlab 457 row457 = true := by decide +kernel

private def row458 : Slab :=
  ⟨(1/20), (320055/8388608), (134749/16777216), .leaf ⟨1, 5, (45682661/67108864), ⟨(320055/8388608), (134749/16777216), (-86), (6610143/16777216)⟩, ⟨(320055/8388608), (134749/16777216), (-150), (6610143/33554432)⟩⟩⟩

private theorem checked458 : acceptedSlab 458 row458 = true := by decide +kernel

private def row459 : Slab :=
  ⟨(1/20), (159977/4194304), (133195/16777216), .leaf ⟨1, 6, (420749/67108864), ⟨(159977/4194304), (133195/16777216), (-96), (23726567/67108864)⟩, ⟨(159977/4194304), (133195/16777216), (-160), (23726567/134217728)⟩⟩⟩

private theorem checked459 : acceptedSlab 459 row459 = true := by decide +kernel

private def row460 : Slab :=
  ⟨(1/20), (639707/16777216), (131635/16777216), .leaf ⟨1, 6, (424763/16777216), ⟨(639707/16777216), (131635/16777216), (-105), (5380747/16777216)⟩, ⟨(639707/16777216), (131635/16777216), (-169), (5380747/33554432)⟩⟩⟩

private theorem checked460 : acceptedSlab 460 row460 = true := by decide +kernel

private def row461 : Slab :=
  ⟨(1/20), (319753/8388608), (32517/4194304), .leaf ⟨1, 6, (1501089/33554432), ⟨(319753/8388608), (32517/4194304), (-115), (19313751/67108864)⟩, ⟨(319753/8388608), (32517/4194304), (-179), (19313751/134217728)⟩⟩⟩

private theorem checked461 : acceptedSlab 461 row461 = true := by decide +kernel

private def row462 : Slab :=
  ⟨(1/20), (79913/2097152), (128493/16777216), .leaf ⟨1, 6, (4331109/67108864), ⟨(79913/2097152), (128493/16777216), (-126), (8572295/33554432)⟩, ⟨(79913/2097152), (128493/16777216), (-190), (8572295/67108864)⟩⟩⟩

private theorem checked462 : acceptedSlab 462 row462 = true := by decide +kernel

private def row463 : Slab :=
  ⟨(1/20), (639103/16777216), (63455/8388608), .leaf ⟨1, 6, (2843445/33554432), ⟨(639103/16777216), (63455/8388608), (-136), (15384775/67108864)⟩, ⟨(639103/16777216), (63455/8388608), (-200), (15384775/134217728)⟩⟩⟩

private theorem checked463 : acceptedSlab 463 row463 = true := by decide +kernel

private def row464 : Slab :=
  ⟨(1/20), (638901/16777216), (15665/2097152), .leaf ⟨1, 6, (7070627/67108864), ⟨(638901/16777216), (15665/2097152), (-148), (27019545/134217728)⟩, ⟨(638901/16777216), (15665/2097152), (-212), (27019545/268435456)⟩⟩⟩

private theorem checked464 : acceptedSlab 464 row464 = true := by decide +kernel

private def row465 : Slab :=
  ⟨(1/20), (638699/16777216), (123721/16777216), .leaf ⟨1, 6, (8483497/67108864), ⟨(638699/16777216), (123721/16777216), (-160), (23726567/134217728)⟩, ⟨(638699/16777216), (123721/16777216), (-224), (23726567/268435456)⟩⟩⟩

private theorem checked465 : acceptedSlab 465 row465 = true := by decide +kernel

private def row466 : Slab :=
  ⟨(1/20), (638497/16777216), (61057/8388608), .leaf ⟨1, 6, (4963377/33554432), ⟨(638497/16777216), (61057/8388608), (-172), (20834917/134217728)⟩, ⟨(638497/16777216), (61057/8388608), (-236), (20834917/268435456)⟩⟩⟩

private theorem checked466 : acceptedSlab 466 row466 = true := by decide +kernel

private def row467 : Slab :=
  ⟨(1/20), (79787/2097152), (60249/8388608), .leaf ⟨1, 6, (5700867/33554432), ⟨(79787/2097152), (60249/8388608), (-185), (18098603/134217728)⟩, ⟨(79787/2097152), (60249/8388608), (-249), (18098603/268435456)⟩⟩⟩

private theorem checked467 : acceptedSlab 467 row467 = true := by decide +kernel

private def row468 : Slab :=
  ⟨(1/20), (319047/8388608), (118873/16777216), .leaf ⟨1, 6, (6454931/33554432), ⟨(319047/8388608), (118873/16777216), (-198), (7860829/67108864)⟩, ⟨(319047/8388608), (118873/16777216), (-262), (7860829/134217728)⟩⟩⟩

private theorem checked468 : acceptedSlab 468 row468 = true := by decide +kernel

private def row469 : Slab :=
  ⟨(1/20), (159473/4194304), (58619/8388608), .leaf ⟨1, 6, (7226331/33554432), ⟨(159473/4194304), (58619/8388608), (-212), (27019545/268435456)⟩, ⟨(159473/4194304), (58619/8388608), (-276), (27019545/536870912)⟩⟩⟩

private theorem checked469 : acceptedSlab 469 row469 = true := by decide +kernel

private def row470 : Slab :=
  ⟨(1/20), (318845/8388608), (115593/16777216), .leaf ⟨1, 6, (16031767/67108864), ⟨(318845/8388608), (115593/16777216), (-227), (11484025/134217728)⟩, ⟨(318845/8388608), (115593/16777216), (-291), (11484025/268435456)⟩⟩⟩

private theorem checked470 : acceptedSlab 470 row470 = true := by decide +kernel

private def row471 : Slab :=
  ⟨(1/20), (39843/1048576), (113937/16777216), .leaf ⟨1, 6, (8824463/33554432), ⟨(39843/1048576), (113937/16777216), (-242), (610127/8388608)⟩, ⟨(39843/1048576), (113937/16777216), (-306), (610127/16777216)⟩⟩⟩

private theorem checked471 : acceptedSlab 471 row471 = true := by decide +kernel

private def row472 : Slab :=
  ⟨(1/20), (637285/16777216), (112271/16777216), .leaf ⟨1, 6, (4826505/16777216), ⟨(637285/16777216), (112271/16777216), (-258), (16417715/268435456)⟩, ⟨(637285/16777216), (112271/16777216), (-322), (16417715/536870912)⟩⟩⟩

private theorem checked472 : acceptedSlab 472 row472 = true := by decide +kernel

private def row473 : Slab :=
  ⟨(1/20), (637083/16777216), (110593/16777216), .leaf ⟨1, 6, (21005069/67108864), ⟨(637083/16777216), (110593/16777216), (-276), (27019545/536870912)⟩, ⟨(637083/16777216), (110593/16777216), (-340), (27019545/1073741824)⟩⟩⟩

private theorem checked473 : acceptedSlab 473 row473 = true := by decide +kernel

private def row474 : Slab :=
  ⟨(1/20), (636881/16777216), (108903/16777216), .leaf ⟨1, 6, (11374127/33554432), ⟨(636881/16777216), (108903/16777216), (-293), (5618973/134217728)⟩, ⟨(636881/16777216), (108903/16777216), (-357), (5618973/268435456)⟩⟩⟩

private theorem checked474 : acceptedSlab 474 row474 = true := by decide +kernel

private def row475 : Slab :=
  ⟨(1/20), (636679/16777216), (1675/262144), .leaf ⟨1, 6, (12268965/33554432), ⟨(636679/16777216), (1675/262144), (-312), (4573921/134217728)⟩, ⟨(636679/16777216), (1675/262144), (-376), (4573921/268435456)⟩⟩⟩

private theorem checked475 : acceptedSlab 475 row475 = true := by decide +kernel

private def row476 : Slab :=
  ⟨(1/20), (159119/4194304), (26371/4194304), .leaf ⟨1, 6, (6594161/16777216), ⟨(159119/4194304), (26371/4194304), (-332), (14732511/536870912)⟩, ⟨(159119/4194304), (26371/4194304), (-396), (14732511/1073741824)⟩⟩⟩

private theorem checked476 : acceptedSlab 476 row476 = true := by decide +kernel

private def row477 : Slab :=
  ⟨(1/20), (318137/8388608), (103755/16777216), .leaf ⟨1, 6, (3533395/8388608), ⟨(318137/8388608), (103755/16777216), (-353), (23470985/1073741824)⟩, ⟨(318137/8388608), (103755/16777216), (-417), (23470985/2147483648)⟩⟩⟩

private theorem checked477 : acceptedSlab 477 row477 = true := by decide +kernel

private def row478 : Slab :=
  ⟨(1/20), (636071/16777216), (102011/16777216), .leaf ⟨1, 6, (236035/524288), ⟨(636071/16777216), (102011/16777216), (-376), (4573921/268435456)⟩, ⟨(636071/16777216), (102011/16777216), (-440), (4573921/536870912)⟩⟩⟩

private theorem checked478 : acceptedSlab 478 row478 = true := by decide +kernel

private def row479 : Slab :=
  ⟨(1/20), (635869/16777216), (100251/16777216), .leaf ⟨1, 6, (32215879/67108864), ⟨(635869/16777216), (100251/16777216), (-400), (14107901/1073741824)⟩, ⟨(635869/16777216), (100251/16777216), (-464), (14107901/2147483648)⟩⟩⟩

private theorem checked479 : acceptedSlab 479 row479 = true := by decide +kernel

theorem cover {η : ℝ} (hlo : (gridEta 448 : ℝ) ≤ η) (hhi : η ≤ (gridEta 480 : ℝ)) : Certified η := by
  rcases le_total η (gridEta 464 : ℝ) with h464 | h464
  · rcases le_total η (gridEta 456 : ℝ) with h456 | h456
    · rcases le_total η (gridEta 452 : ℝ) with h452 | h452
      · rcases le_total η (gridEta 450 : ℝ) with h450 | h450
        · rcases le_total η (gridEta 449 : ℝ) with h449 | h449
          · exact ⟨448, row448, checked448, hlo, h449⟩
          · exact ⟨449, row449, checked449, h449, h450⟩
        · rcases le_total η (gridEta 451 : ℝ) with h451 | h451
          · exact ⟨450, row450, checked450, h450, h451⟩
          · exact ⟨451, row451, checked451, h451, h452⟩
      · rcases le_total η (gridEta 454 : ℝ) with h454 | h454
        · rcases le_total η (gridEta 453 : ℝ) with h453 | h453
          · exact ⟨452, row452, checked452, h452, h453⟩
          · exact ⟨453, row453, checked453, h453, h454⟩
        · rcases le_total η (gridEta 455 : ℝ) with h455 | h455
          · exact ⟨454, row454, checked454, h454, h455⟩
          · exact ⟨455, row455, checked455, h455, h456⟩
    · rcases le_total η (gridEta 460 : ℝ) with h460 | h460
      · rcases le_total η (gridEta 458 : ℝ) with h458 | h458
        · rcases le_total η (gridEta 457 : ℝ) with h457 | h457
          · exact ⟨456, row456, checked456, h456, h457⟩
          · exact ⟨457, row457, checked457, h457, h458⟩
        · rcases le_total η (gridEta 459 : ℝ) with h459 | h459
          · exact ⟨458, row458, checked458, h458, h459⟩
          · exact ⟨459, row459, checked459, h459, h460⟩
      · rcases le_total η (gridEta 462 : ℝ) with h462 | h462
        · rcases le_total η (gridEta 461 : ℝ) with h461 | h461
          · exact ⟨460, row460, checked460, h460, h461⟩
          · exact ⟨461, row461, checked461, h461, h462⟩
        · rcases le_total η (gridEta 463 : ℝ) with h463 | h463
          · exact ⟨462, row462, checked462, h462, h463⟩
          · exact ⟨463, row463, checked463, h463, h464⟩
  · rcases le_total η (gridEta 472 : ℝ) with h472 | h472
    · rcases le_total η (gridEta 468 : ℝ) with h468 | h468
      · rcases le_total η (gridEta 466 : ℝ) with h466 | h466
        · rcases le_total η (gridEta 465 : ℝ) with h465 | h465
          · exact ⟨464, row464, checked464, h464, h465⟩
          · exact ⟨465, row465, checked465, h465, h466⟩
        · rcases le_total η (gridEta 467 : ℝ) with h467 | h467
          · exact ⟨466, row466, checked466, h466, h467⟩
          · exact ⟨467, row467, checked467, h467, h468⟩
      · rcases le_total η (gridEta 470 : ℝ) with h470 | h470
        · rcases le_total η (gridEta 469 : ℝ) with h469 | h469
          · exact ⟨468, row468, checked468, h468, h469⟩
          · exact ⟨469, row469, checked469, h469, h470⟩
        · rcases le_total η (gridEta 471 : ℝ) with h471 | h471
          · exact ⟨470, row470, checked470, h470, h471⟩
          · exact ⟨471, row471, checked471, h471, h472⟩
    · rcases le_total η (gridEta 476 : ℝ) with h476 | h476
      · rcases le_total η (gridEta 474 : ℝ) with h474 | h474
        · rcases le_total η (gridEta 473 : ℝ) with h473 | h473
          · exact ⟨472, row472, checked472, h472, h473⟩
          · exact ⟨473, row473, checked473, h473, h474⟩
        · rcases le_total η (gridEta 475 : ℝ) with h475 | h475
          · exact ⟨474, row474, checked474, h474, h475⟩
          · exact ⟨475, row475, checked475, h475, h476⟩
      · rcases le_total η (gridEta 478 : ℝ) with h478 | h478
        · rcases le_total η (gridEta 477 : ℝ) with h477 | h477
          · exact ⟨476, row476, checked476, h476, h477⟩
          · exact ⟨477, row477, checked477, h477, h478⟩
        · rcases le_total η (gridEta 479 : ℝ) with h479 | h479
          · exact ⟨478, row478, checked478, h478, h479⟩
          · exact ⟨479, row479, checked479, h479, hhi⟩

end Levine.Triangle.Numerics.Band14
