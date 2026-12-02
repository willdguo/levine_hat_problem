import Levine.LowStarTable

namespace Levine.LowStarRows.Chart115

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [8613,8657,9769,9821,10913,10965,11565,11609,13107,13127,13503,13515,14391,14403,16315,16335,16443,16463,18359,18371,19263,19275,19635,19655,21165,21209,21793,21845,22953,23005,24101,24145]
  | 1 => [4758,4834,5402,5486,6546,6630,7710,7786,24990,25066,26130,26214,27290,27374,27926,28002]
  | 2 => [116,1932,2820,3324,29564,29828,30732,32756]
  | 3 => [2040,3208,29448,30840]
  | 4 => [2928,29936]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc33d78950e89e6a4 15371 (.node 0x1ffd201dbfcf3 15503 (.node 0x1cdf2663bfbb3 15499 (.node 0x1abbaaaabfbb3 17163 (.node 0x1999aceebfbb3 17163 .empty .empty) (.node 0x1cdf2659bfcf3 17150 .empty .empty)) (.node 0x1e1e23dbbfcf3 17150 (.node 0x1d3c259fbfcf3 15504 .empty .empty) .empty)) (.node 0x1ffd25a5b4bf3 16988 (.node 0x1ffd259fb4cb3 16988 (.node 0x1ffd2027bfbb3 15495 .empty .empty) .empty) (.node 0xc33d55555509e6a4 16988 (.node 0xc33d548556a9e6a4 16988 .empty .empty) .empty))) (.node 0xc33d794569692e24 17150 (.node 0xc33d79450d29e6a4 15362 (.node 0xc33d7895a658b704 17163 (.node 0xc33d78956ac92e24 15424 .empty .empty) (.node 0xc33d7895c2187f84 17163 .empty .empty)) (.node 0xc33d7945550956e4 15407 (.node 0xc33d794531499e64 17150 .empty .empty) .empty)) (.node 0xc3d578950e89e1e4 15370 (.node 0xc3d555555509e1e4 16988 (.node 0xc3d5548556a9e1e4 16988 .empty .empty) .empty) (.node 0xc3d5789556a951a4 15411 (.node 0xc3d5789532e99924 15393 .empty .empty) .empty))))
private def branch1 : Index := (.node 0xcc256775550956e4 15406 (.node 0xcc2566a532e99e64 15392 (.node 0xc3d57945c1b878c4 15475 (.node 0xc3d5794569692964 15415 (.node 0xc3d579450d29e1e4 15361 .empty .empty) (.node 0xc3d57945a5f8b044 15456 .empty .empty)) (.node 0xcc254b6569699e64 16988 (.node 0xcc254ab56ac99e64 16988 .empty .empty) .empty)) (.node 0xcc2566a5fe780744 15507 (.node 0xcc2566a59a38cfc4 15448 (.node 0xcc2566a556a956e4 15410 .empty .empty) .empty) (.node 0xcc25677531499e64 15385 (.node 0xcc2567750d29e6a4 15358 .empty .empty) .empty))) (.node 0xcccd66a556a951a4 17150 (.node 0xcccd4b6569699924 16988 (.node 0xcccd4ab56ac99924 16988 (.node 0xcc25677569692e24 15414 .empty .empty) .empty) (.node 0xcccd66a532e99924 15391 (.node 0xcccd66a50e89e1e4 17150 .empty .empty) .empty)) (.node 0xcccd6775550951a4 15405 (.node 0xcccd677531499924 15384 (.node 0xcccd66a56ac92964 15422 .empty .empty) .empty) (.node 0xd535548532e99e64 15388 (.node 0xcccd67759998c884 17163 .empty .empty) .empty))))
private def branch2 : Index := (.node 0xc3d578956ac92964 15423 branch0 branch1)
private def branch3 : Index := (.node 0xd5dd555531499924 15381 (.node 0xd53578950e8956e4 15369 (.node 0xd535555531499e64 17150 (.node 0xd5355485fe780744 15506 (.node 0xd53554859a38cfc4 15446 .empty .empty) (.node 0xd53555550d29e6a4 15357 .empty .empty)) (.node 0xd535555569692e24 17150 (.node 0xd5355555550956e4 15404 .empty .empty) .empty)) (.node 0xd5dd548532e99924 15387 (.node 0xd5dd54850e89e1e4 15367 (.node 0xd53579450d2956e4 15360 .empty .empty) .empty) (.node 0xd5dd54856ac92964 15421 (.node 0xd5dd548556a951a4 15408 .empty .empty) .empty))) (.node 0xda2d4ab56ac92e24 15420 (.node 0xd5dd78950e8951a4 15368 (.node 0xd5dd55559998c884 17163 (.node 0xd5dd5555550951a4 15403 .empty .empty) .empty) (.node 0xda2d4ab50e89e6a4 15366 (.node 0xd5dd79450d2951a4 15359 .empty .empty) .empty)) (.node 0xda2d4b650d29e6a4 15356 (.node 0xda2d4ab5c2187f84 17163 (.node 0xda2d4ab5a658b704 17163 .empty .empty) .empty) (.node 0xda2d4b65550956e4 15402 (.node 0xda2d4b6531499e64 15380 .empty .empty) .empty))))
private def branch4 : Index := (.node 0xe6111eddc218cfc4 15483 (.node 0xdac54b650d29e1e4 15355 (.node 0xdac54ab532e99924 15386 (.node 0xda2d677531492e24 15383 (.node 0xda2d66a532e92e24 15390 .empty .empty) (.node 0xdac54ab50e89e1e4 17150 .empty .empty)) (.node 0xdac54ab56ac92964 15419 (.node 0xdac54ab556a951a4 17150 .empty .empty) .empty)) (.node 0xdac54b65c1b878c4 15474 (.node 0xdac54b65a5f8b044 15455 (.node 0xdac54b6569692964 15412 .empty .empty) .empty) (.node 0xdac5677531492964 15382 (.node 0xdac566a532e92964 15389 .empty .empty) .empty))) (.node 0xe611331d9998cfc4 15433 (.node 0xe61132cd56a956e4 17163 (.node 0xe61132cd32e99e64 17163 (.node 0xe6111f0dc1b8cfc4 15469 .empty .empty) .empty) (.node 0xe61132cdfe780744 15505 (.node 0xe61132cd9a38cfc4 15443 .empty .empty) .empty)) (.node 0xe611331dfdd80744 15498 (.node 0xe611331dc1b87f84 15473 (.node 0xe611331da5f8b704 15454 .empty .empty) .empty) (.node 0xe6f91f0dc1b8c884 15470 (.node 0xe6f91eddc218c884 15484 .empty .empty) .empty))))
private def branch5 : Index := (.node 0xda2d4b6569692e24 15413 branch3 branch4)
private def branch6 : Index := (.node 0xd535548556a956e4 15409 branch2 branch5)
private def branch7 : Index := (.node 0xe9092d2da5f8b704 15453 (.node 0xe909013dfdd8b704 15494 (.node 0xe6f9331d550951a4 15401 (.node 0xe6f932cdc21878c4 15489 (.node 0xe6f932cda658b044 17150 .empty .empty) (.node 0xe6f9331d31499924 15379 .empty .empty)) (.node 0xe90900edfe78b704 15502 (.node 0xe6f9331d9998c884 15434 .empty .empty) .empty)) (.node 0xe9092cfda658b704 15463 (.node 0xe9092cfd6ac92e24 15418 (.node 0xe9092cfd0e89e6a4 15365 .empty .empty) .empty) (.node 0xe9092d2d9998cfc4 17150 (.node 0xe9092cfdc2187f84 15487 .empty .empty) .empty))) (.node 0xe9e12cfdc21878c4 15486 (.node 0xe9e1013dfdd8b044 15493 (.node 0xe9092d2dfdd80744 15497 (.node 0xe9092d2dc1b87f84 17150 .empty .empty) (.node 0xe9e100edfe78b044 15501 .empty .empty)) (.node 0xe9e12cfda658b044 15462 (.node 0xe9e12cfd9a38c884 15441 .empty .empty) .empty)) (.node 0xe9e12d2da5f8b044 15452 (.node 0xe9e12d2d69692964 17163 (.node 0xe9e12d2d0d29e1e4 17163 .empty .empty) .empty) (.node 0xf0191edd0e89e6a4 15364 (.node 0xe9e12d2dc1b878c4 15472 .empty .empty) .empty))))
private def branch8 : Index := (.node 0xf0f11f0d69692964 17163 (.node 0xf01932cd9a387f84 16988 (.node 0xf0191f0da5f8b704 15451 (.node 0xf0191eddc2187f84 15485 (.node 0xf0191edda658b704 15461 .empty .empty) (.node 0xf0191f0d9998cfc4 15430 .empty .empty)) (.node 0xf0191f0dfdd80744 15496 (.node 0xf0191f0dc1b87f84 15471 .empty .empty) .empty)) (.node 0xf0f11edda658b044 17150 (.node 0xf0f11edd9a38c884 15440 (.node 0xf019331d99987f84 16988 .empty .empty) .empty) (.node 0xf0f11f0d0d29e1e4 17163 (.node 0xf0f11eddc21878c4 15482 .empty .empty) .empty))) (.node 0xff0100ed56a956e4 17163 (.node 0xf0f132cd9a3878c4 16988 (.node 0xf0f11f0dc1b878c4 15468 (.node 0xf0f11f0da5f8b044 15450 .empty .empty) .empty) (.node 0xff0100ed32e99e64 17163 (.node 0xf0f1331d999878c4 16988 .empty .empty) .empty)) (.node 0xff01013d9998cfc4 17150 (.node 0xff0100edfe780744 15500 (.node 0xff0100ed9a38cfc4 15437 .empty .empty) .empty) (.node 0xff01013dc1b87f84 17150 (.node 0xff01013da5f8b704 15449 .empty .empty) .empty))))
private def branch9 : Index := (.node 0xf0191edd6ac92e24 15417 branch7 branch8)
private def branch10 : Index := (.node 0x6a9aaa42d32c58200745 15465 (.node 0xffe9013d550951a4 15397 (.node 0xffe900eda658b044 15460 (.node 0xff012d2da5f80744 16988 (.node 0xff012cfda6580744 16988 .empty .empty) (.node 0xffe900ed9a38c884 15439 .empty .empty)) (.node 0xffe9013d31499924 15375 (.node 0xffe900edc21878c4 15479 .empty .empty) .empty)) (.node 0x6612b352d32c58200745 15466 (.node 0x6612b352cd1c64400745 15447 (.node 0xffe9013d9998c884 15428 .empty .empty) .empty) (.node 0x6a9aaa42cd1c64400745 15445 (.node 0x6612b352e10c3c600745 15491 .empty .empty) .empty))) (.node 0x73089966e10c3c600745 15488 (.node 0x73088f86e0dc64400745 15467 (.node 0x73088f6ee10c64400745 15481 (.node 0x6a9aaa42e10c3c600745 15490 .empty .empty) .empty) (.node 0x73089966d32c58200745 15464 (.node 0x73089966cd1c64400745 15442 .empty .empty) .empty)) (.node 0x7308998ecccc64400745 15432 (.node 0x7308998eaa84a8d00745 15400 (.node 0x7308998e98a4cc900745 15378 .empty .empty) .empty) (.node 0x74848076b5649710b045 15416 (.node 0x748480768744f350b045 15363 .empty .empty) .empty))))
private def branch11 : Index := (.node 0x74f0809e98a4cc90b045 15373 (.node 0x7484969698a4cc900745 15377 (.node 0x7484809e98a4cc90b705 15374 (.node 0x74848076e10c58207f85 15480 (.node 0x74848076d32c5b80b045 15459 .empty .empty) (.node 0x74848076e10c5b8078c5 15478 .empty .empty)) (.node 0x7484809ecccc6440b705 15427 (.node 0x7484809eaa84a8d0b705 15396 .empty .empty) .empty)) (.node 0x74f08076cd1c6440b045 15436 (.node 0x74849696cccc64400745 15431 (.node 0x74849696aa84a8d00745 15399 .empty .empty) .empty) (.node 0x74f08076e10c582078c5 15477 (.node 0x74f08076d32c5820b045 15458 .empty .empty) .empty))) (.node 0x7f808076cd1c64400745 15435 (.node 0x780c8f8698a4cc900745 15376 (.node 0x74f0809ecccc6440b045 15426 (.node 0x74f0809eaa84a8d0b045 15395 .empty .empty) .empty) (.node 0x780c8f86cccc64400745 15429 (.node 0x780c8f86aa84a8d00745 15398 .empty .empty) .empty)) (.node 0x7f80809e98a4cc900745 15372 (.node 0x7f808076e10c3c600745 15476 (.node 0x7f808076d32c58200745 15457 .empty .empty) .empty) (.node 0x7f80809ecccc64400745 15425 (.node 0x7f80809eaa84a8d00745 15394 .empty .empty) .empty))))
private def branch12 : Index := (.node 0x74848076cd1c6440b705 15438 branch10 branch11)
private def branch13 : Index := (.node 0xff01013dfdd80744 15492 branch9 branch12)
private def branch14 : Index := (.node 0xe6f932cd9a38c884 15444 branch6 branch13)
private def index : Index := branch14

private theorem incidence : coverTest (Archive.basis 2 115) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 115)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 115) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart115

namespace Levine.LowStarRows.Chart116

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [8505,8525,9909,9921,10913,10965,11565,11609,13107,13127,13503,13515,14507,14559,16167,16211,16551,16595,18219,18271,19263,19275,19635,19655,21165,21209,21793,21845,22837,22849,24249,24269]
  | 1 => [4618,4734,5510,5618,6546,6630,7710,7786,24990,25066,26130,26214,27142,27250,28042,28158]
  | 2 => [116,1932,3052,3092,29588,29804,30732,32756]
  | 3 => [2040,2968,29720,30840]
  | 5 => [3168,29664]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc33d548556a9e6a4 16988 (.node 0x1ffd23afb8ab3 15610 (.node 0x1b7faf5cb3473 15595 (.node 0x1b7fa96cbf273 15629 (.node 0x1b7fa956bf533 17177 .empty .empty) .empty) (.node 0x1ffd2395b8df3 15617 (.node 0x1b7faf66b3333 17177 .empty .empty) .empty)) (.node 0xc33d4ab5fa98c604 17177 (.node 0x1ffd25a5b4bf3 16988 (.node 0x1ffd259fb4cb3 16988 .empty .empty) .empty) (.node 0xc33d4b65f938c604 15626 .empty .empty))) (.node 0xc33d7b359998c604 17177 (.node 0xc33d650535a9e6a4 15538 (.node 0xc33d64d53609e6a4 15550 (.node 0xc33d55555509e6a4 16988 .empty .empty) .empty) (.node 0xc33d7ae59a38c604 15592 .empty .empty)) (.node 0xc3d5548556a9e1e4 16988 (.node 0xc3d54b65f938c144 15627 (.node 0xc3d54ab5fa98c144 15634 .empty .empty) .empty) (.node 0xc3d555555509e1e4 16988 .empty .empty))))
private def branch1 : Index := (.node 0xcc257ae50a699e64 15529 (.node 0xcc254b6569699e64 16988 (.node 0xc3d57b359998c144 15587 (.node 0xc3d57ae59a38c144 15593 (.node 0xc3d5650535a9e1e4 15537 .empty .empty) .empty) (.node 0xcc254ab56ac99e64 16988 .empty .empty)) (.node 0xcc2564d5a658bec4 15605 (.node 0xcc255555c558bec4 15611 (.node 0xcc255485c6f8bec4 15618 .empty .empty) .empty) (.node 0xcc256505a5f8bec4 15598 .empty .empty))) (.node 0xcccd5555c558b984 17177 (.node 0xcccd4b6569699924 16988 (.node 0xcccd4ab56ac99924 16988 (.node 0xcc257b3509c99e64 15519 .empty .empty) .empty) (.node 0xcccd5485c6f8b984 15619 .empty .empty)) (.node 0xcccd7ae50a699924 15528 (.node 0xcccd6505a5f8b984 15599 (.node 0xcccd64d5a658b984 17177 .empty .empty) .empty) (.node 0xcccd7b3509c99924 15518 .empty .empty))))
private def branch2 : Index := (.node 0xc3d564d53609e1e4 15549 branch0 branch1)
private def branch3 : Index := (.node 0xd4e55485c6f878c4 15621 (.node 0xd40d6505a5f87f84 15600 (.node 0xd40d5555c5587f84 17177 (.node 0xd40d5485c6f87f84 15620 (.node 0xd40d4b6569695f24 15574 .empty .empty) .empty) (.node 0xd40d64d5a6587f84 17177 .empty .empty)) (.node 0xd4e54ab56ac95864 15582 (.node 0xd40d7b3509c95f24 15517 (.node 0xd40d7ae50a695f24 15527 .empty .empty) .empty) (.node 0xd4e54b6569695864 15573 .empty .empty))) (.node 0xd4e57b3509c95864 15516 (.node 0xd4e56505a5f878c4 15601 (.node 0xd4e564d5a65878c4 15606 (.node 0xd4e55555c55878c4 15612 .empty .empty) .empty) (.node 0xd4e57ae50a695864 15526 .empty .empty)) (.node 0xdb15548556a927e4 15567 (.node 0xdb154b65f9380744 15628 (.node 0xdb154ab5fa980744 15635 .empty .empty) .empty) (.node 0xdb155555550927e4 15560 .empty .empty))))
private def branch4 : Index := (.node 0xe7291cadc6f8c604 15616 (.node 0xdbfd5555550920a4 15559 (.node 0xdb157b3599980744 15588 (.node 0xdb157ae59a380744 15594 (.node 0xdb15650535a927e4 15536 .empty .empty) .empty) (.node 0xdbfd548556a920a4 15566 .empty .empty)) (.node 0xe729029d6ac9e6a4 15581 (.node 0xdbfd650535a920a4 15535 (.node 0xdbfd64d5360920a4 15547 .empty .empty) .empty) (.node 0xe729034d6969e6a4 15572 .empty .empty))) (.node 0xe729331d09c9e6a4 15514 (.node 0xe7292d2da5f8c604 15597 (.node 0xe7292cfda658c604 15603 (.node 0xe7291d7dc558c604 15609 .empty .empty) .empty) (.node 0xe72932cd0a69e6a4 15524 .empty .empty)) (.node 0xe7c11cadc6f8c144 15615 (.node 0xe7c1034d6969e1e4 17177 (.node 0xe7c1029d6ac9e1e4 15580 .empty .empty) .empty) (.node 0xe7c11d7dc558c144 15608 .empty .empty))))
private def branch5 : Index := (.node 0xdb1564d5360927e4 15548 branch3 branch4)
private def branch6 : Index := (.node 0xd40d4ab56ac95f24 15583 branch2 branch5)
private def branch7 : Index := (.node 0xe83132cd9a38bec4 15590 (.node 0xe831034df938bec4 15623 (.node 0xe7c1331d09c9e1e4 15513 (.node 0xe7c132cd0a69e1e4 17177 (.node 0xe7c12d2da5f8c144 15596 .empty .empty) .empty) (.node 0xe831029dfa98bec4 15631 .empty .empty)) (.node 0xe8312cfd36099e64 15543 (.node 0xe8311d7d55099e64 15554 (.node 0xe8311cad56a99e64 17177 .empty .empty) .empty) (.node 0xe8312d2d35a99e64 17177 .empty .empty))) (.node 0xe8d91d7d55099924 15553 (.node 0xe8d9034df938b984 15624 (.node 0xe8d9029dfa98b984 15632 (.node 0xe831331d9998bec4 15585 .empty .empty) .empty) (.node 0xe8d91cad56a99924 15562 .empty .empty)) (.node 0xe8d932cd9a38b984 15591 (.node 0xe8d92d2d35a99924 15531 (.node 0xe8d92cfd36099924 15542 .empty .empty) .empty) (.node 0xe8d9331d9998b984 15586 .empty .empty))))
private def branch8 : Index := (.node 0xf0f11cad56a95864 17177 (.node 0xf0192d2d35a95f24 15530 (.node 0xf0191d7d55095f24 15552 (.node 0xf0191cad56a95f24 15561 (.node 0xf019034df9387f84 15625 .empty .empty) .empty) (.node 0xf0192cfd36095f24 15541 .empty .empty)) (.node 0xf0f1029dfa9878c4 15630 (.node 0xf019331d99987f84 16988 (.node 0xf01932cd9a387f84 16988 .empty .empty) .empty) (.node 0xf0f1034df93878c4 15622 .empty .empty))) (.node 0xf0f1331d999878c4 16988 (.node 0xf0f12d2d35a95864 17177 (.node 0xf0f12cfd36095864 15540 (.node 0xf0f11d7d55095864 15551 .empty .empty) .empty) (.node 0xf0f132cd9a3878c4 16988 .empty .empty)) (.node 0xff011cadc6f80744 15614 (.node 0xff01034d696927e4 17177 (.node 0xff01029d6ac927e4 15579 .empty .empty) .empty) (.node 0xff011d7dc5580744 15607 .empty .empty))))
private def branch9 : Index := (.node 0xf019029dfa987f84 15633 branch7 branch8)
private def branch10 : Index := (.node 0x619eb26a9b049050c605 15544 (.node 0xffe9034d696920a4 15571 (.node 0xff01331d09c927e4 15512 (.node 0xff0132cd0a6927e4 17177 (.node 0xff012d2da5f80744 16988 .empty .empty) .empty) (.node 0xffe9029d6ac920a4 15578 .empty .empty)) (.node 0x619eaa42ab549050c605 15563 (.node 0xffe9331d09c920a4 15511 (.node 0xffe932cd0a6920a4 15523 .empty .empty) .empty) (.node 0x619eaaaaaa849050c605 15556 .empty .empty))) (.node 0x61eab2829ad49050c145 15533 (.node 0x61eaaaaaaa849050c145 15557 (.node 0x61eaaa42ab549050c145 15564 (.node 0x619eb2829ad49050c605 15532 .empty .empty) .empty) (.node 0x61eab26a9b049050c145 15545 .empty .empty)) (.node 0x6a06a5b284e4ac30c605 15515 (.node 0x6612b282e2ac3c600745 15613 (.node 0x6612a55a8534cc90c605 15525 .empty .empty) .empty) (.node 0x6a06aa42d32c5cc00745 15604 .empty .empty))))
private def branch11 : Index := (.node 0x73e0996685349050c145 15521 (.node 0x739481a6b4b49050c605 15570 (.node 0x6d8ab2829ad490500745 15534 (.node 0x6d8ab26a9b0490500745 15546 (.node 0x6d8aaaaaaa8490500745 15558 .empty .empty) .empty) (.node 0x7394814eb5649050c605 15577 .empty .empty)) (.node 0x73e0814eb5649050c145 15576 (.node 0x7394998e84e49050c605 15510 (.node 0x7394996685349050c605 15522 .empty .empty) .empty) (.node 0x73e081a6b4b49050c145 15569 .empty .empty))) (.node 0x780c8e569b04cc900745 15539 (.node 0x74189696aa84ac300745 15555 (.node 0x7418814ecd1c6300b985 15589 (.node 0x73e0998e84e49050c145 15509 .empty .empty) .empty) (.node 0x780c81a6cccc630078c5 15584 .empty .empty)) (.node 0x7f809966853490500745 15520 (.node 0x7f8081a6b4b490500745 15568 (.node 0x7f80814eb56490500745 15575 .empty .empty) .empty) (.node 0x7f80998e84e490500745 15508 .empty .empty))))
private def branch12 : Index := (.node 0x6d8aaa42ab5490500745 15565 branch10 branch11)
private def branch13 : Index := (.node 0xff012cfda6580744 16988 branch9 branch12)
private def branch14 : Index := (.node 0xe7c12cfda658c144 15602 branch6 branch13)
private def index : Index := branch14

private theorem incidence : coverTest (Archive.basis 2 116) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 116)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 116) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart116

namespace Levine.LowStarRows.Chart117

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [8233,8285,10149,10193,10913,10965,11565,11609,13107,13127,13503,13515,14779,14799,15927,15939,16823,16835,17979,17999,19263,19275,19635,19655,21165,21209,21793,21845,22565,22609,24489,24541]
  | 1 => [4890,4974,5270,5346,6546,6630,7710,7786,24990,25066,26130,26214,27414,27490,27802,27886]
  | 2 => [116,1932,2812,3332,29316,30076,30732,32756]
  | 3 => [2040,2696,29960,30840]
  | 4 => [3440,29424]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc33d5485f218afc4 15770 (.node 0x1ffd2327b9bb3 15743 (.node 0x1ad8afeeb4bf3 15734 (.node 0x1999afeeb9bb3 17195 (.node 0x187aafeebe373 15763 .empty .empty) .empty) (.node 0x1ffd231db9cf3 15749 (.node 0x1b3bafeeb3333 17195 .empty .empty) .empty)) (.node 0xc33d4ab5f218d704 17195 (.node 0x1ffd25a5b4bf3 16988 (.node 0x1ffd259fb4cb3 16988 .empty .empty) .empty) (.node 0xc33d548556a9e6a4 16988 .empty .empty))) (.node 0xc3d54b65f1b8d044 15760 (.node 0xc33d6095f2187f84 17195 (.node 0xc33d60953e89e6a4 15691 (.node 0xc33d55555509e6a4 16988 .empty .empty) .empty) (.node 0xc33d7ea5f2180744 15771 (.node 0xc33d61453d29e6a4 15683 .empty .empty) .empty)) (.node 0xc3d55555f1b8a884 15761 (.node 0xc3d555555509e1e4 16988 (.node 0xc3d5548556a9e1e4 16988 .empty .empty) .empty) (.node 0xc3d560953e89e1e4 15690 .empty .empty))))
private def branch1 : Index := (.node 0xcccd4b6569699924 16988 (.node 0xcc256095ce787f84 15753 (.node 0xcc254ab5ce78d704 15750 (.node 0xcc254ab56ac99e64 16988 (.node 0xc3d56145f1b878c4 15762 .empty .empty) .empty) (.node 0xcc255485ce78afc4 15752 (.node 0xcc254b6569699e64 16988 .empty .empty) .empty)) (.node 0xcc257f7501499e64 15667 (.node 0xcc257ea5ce780744 15754 (.node 0xcc257ea502e99e64 15677 .empty .empty) .empty) (.node 0xcccd4ab56ac99924 16988 .empty .empty))) (.node 0xcccd7f7501499924 15666 (.node 0xcccd6145cdd878c4 15745 (.node 0xcccd5555cdd8a884 17195 (.node 0xcccd4b65cdd8d044 15744 .empty .empty) .empty) (.node 0xcccd7ea502e99924 15676 .empty .empty)) (.node 0xd62d4b6569694e24 15709 (.node 0xd62d4ab5a658d704 17195 (.node 0xd62d4ab56ac94e24 15715 .empty .empty) .empty) (.node 0xd62d5485a658afc4 15738 .empty .empty))))
private def branch2 : Index := (.node 0xc3d561453d29e1e4 15682 branch0 branch1)
private def branch3 : Index := (.node 0xd9354ab59a38d704 15724 (.node 0xd6c54b65a5f8d044 15731 (.node 0xd62d7f7501494e24 15665 (.node 0xd62d7ea5a6580744 15739 (.node 0xd62d7ea502e94e24 15675 .empty .empty) .empty) (.node 0xd6c54b6569694964 15708 (.node 0xd6c54ab56ac94964 15714 .empty .empty) .empty)) (.node 0xd6c57ea502e94964 15674 (.node 0xd6c56145a5f878c4 15733 (.node 0xd6c55555a5f8a884 15732 .empty .empty) .empty) (.node 0xd6c57f7501494964 15664 .empty .empty))) (.node 0xd93560959a387f84 15727 (.node 0xd9355555550936e4 15701 (.node 0xd93554859a38afc4 15726 (.node 0xd935548556a936e4 15705 .empty .empty) .empty) (.node 0xd93560953e8936e4 15689 .empty .empty)) (.node 0xd9dd4b659998d044 15719 (.node 0xd9357ea59a380744 15728 (.node 0xd93561453d2936e4 15681 .empty .empty) .empty) (.node 0xd9dd548556a931a4 15704 .empty .empty))))
private def branch4 : Index := (.node 0xe5092d2da5f8d704 15730 (.node 0xe50918ed6ac99e64 15711 (.node 0xd9dd61453d2931a4 15680 (.node 0xd9dd60953e8931a4 15688 (.node 0xd9dd55559998a884 17195 .empty .empty) .empty) (.node 0xe50906dd6ac9e6a4 15710 (.node 0xd9dd6145999878c4 15720 .empty .empty) .empty)) (.node 0xe5092cfd6ac94e24 15712 (.node 0xe509193dcdd8d704 15742 (.node 0xe50918edce78d704 15748 .empty .empty) .empty) (.node 0xe5092cfda658d704 15736 .empty .empty))) (.node 0xe5e1193dcdd8d044 15741 (.node 0xe5e118edce78d044 15747 (.node 0xe5e1070d6969e1e4 17195 (.node 0xe50932cd6ac936e4 15713 .empty .empty) .empty) (.node 0xe5e1193d69699924 15706 .empty .empty)) (.node 0xe5e12d2da5f8d044 15729 (.node 0xe5e12d2d69694964 17195 (.node 0xe5e12cfda658d044 15735 .empty .empty) .empty) (.node 0xe5e1331d696931a4 15707 .empty .empty))))
private def branch5 : Index := (.node 0xd9dd5555550931a4 15700 branch3 branch4)
private def branch6 : Index := (.node 0xd62d6095a6587f84 17195 branch2 branch5)
private def branch7 : Index := (.node 0xeaf9193d55099924 15695 (.node 0xea1132cd9a38afc4 15722 (.node 0xea1118ed56a99e64 17195 (.node 0xea11070df1b8afc4 15757 (.node 0xea1106ddf218afc4 15766 .empty .empty) .empty) (.node 0xea1132cd56a936e4 17195 (.node 0xea112cfd56a94e24 15703 .empty .empty) .empty)) (.node 0xeaf9070d5509e1e4 15693 (.node 0xeaf906ddf218a884 15767 (.node 0xea11331d9998afc4 15717 .empty .empty) .empty) (.node 0xeaf9070df1b8a884 15758 .empty .empty))) (.node 0xf01906dd3e89e6a4 15684 (.node 0xeaf9331d550931a4 15699 (.node 0xeaf932cd9a38a884 15723 (.node 0xeaf92d2d55094964 15697 .empty .empty) .empty) (.node 0xeaf9331d9998a884 15718 .empty .empty)) (.node 0xf01918ed3e899e64 15685 (.node 0xf019070df1b87f84 15759 (.node 0xf01906ddf2187f84 15768 .empty .empty) .empty) (.node 0xf0192cfd3e894e24 15686 .empty .empty))))
private def branch8 : Index := (.node 0xff0106dd02e9e6a4 15668 (.node 0xf0f1193d3d299924 15678 (.node 0xf0f106ddf21878c4 15765 (.node 0xf019331d99987f84 16988 (.node 0xf01932cd9a387f84 16988 .empty .empty) .empty) (.node 0xf0f1070df1b878c4 15756 (.node 0xf0f1070d3d29e1e4 17195 .empty .empty) .empty)) (.node 0xf0f1331d3d2931a4 15679 (.node 0xf0f132cd9a3878c4 16988 (.node 0xf0f12d2d3d294964 17195 .empty .empty) .empty) (.node 0xf0f1331d999878c4 16988 .empty .empty))) (.node 0xff012cfda6580744 16988 (.node 0xff01193dcdd80744 15740 (.node 0xff0118edce780744 15746 (.node 0xff0118ed02e99e64 17195 .empty .empty) .empty) (.node 0xff012cfd02e94e24 15669 .empty .empty)) (.node 0xffe9070d0149e1e4 15639 (.node 0xff0132cd02e936e4 17195 (.node 0xff012d2da5f80744 16988 .empty .empty) .empty) (.node 0xffe9193d01499924 15643 .empty .empty))))
private def branch9 : Index := (.node 0xf01932cd3e8936e4 15687 branch7 branch8)
private def branch10 : Index := (.node 0x6666b0a280a4cc9078c5 15662 (.node 0x6612aaaa80a4cf30a885 15659 (.node 0x6612a5b280a4cf30d045 15655 (.node 0x619eaa42f90c54400745 15769 (.node 0xffe9331d014931a4 15651 .empty .empty) .empty) (.node 0x6612aa42e73c54400745 15751 (.node 0x6612aa428174cf30a885 15673 .empty .empty) .empty)) (.node 0x6666aa428174cc90a885 15672 (.node 0x6666a5b280a4cc90d045 15654 (.node 0x6612b0a280a4cf3078c5 15663 .empty .empty) .empty) (.node 0x6666aaaa80a4cc90a885 15658 .empty .empty))) (.node 0x6b16b0a280a4a71078c5 15661 (.node 0x6b16aa42d32c54400745 15737 (.node 0x6b16aa428174a710a885 15671 (.node 0x6b16a5b280a4a710d045 15653 .empty .empty) .empty) (.node 0x6b16aaaa80a4a710a885 15657 .empty .empty)) (.node 0x6b62aaaa80a4a4b0a885 15656 (.node 0x6b62aa428174a4b0a885 15670 (.node 0x6b62a5b280a4a4b0d045 15652 .empty .empty) .empty) (.node 0x6b62b0a280a4a4b078c5 15660 .empty .empty))))
private def branch11 : Index := (.node 0x75088386f8dc54400745 15755 (.node 0x72f08c9e80a4cc90d045 15641 (.node 0x7284969680a4a4b0d705 15646 (.node 0x72848c9e80a4cc90d705 15642 (.node 0x7284838680a4f0f0d705 15638 .empty .empty) .empty) (.node 0x72f0838680a4f0f0d045 15637 (.node 0x7284998e80a498d0d705 15650 .empty .empty) .empty)) (.node 0x7508836ef90c54400745 15764 (.node 0x72f0998e80a498d0d045 15649 (.node 0x72f0969680a4a4b0d045 15645 .empty .empty) .empty) (.node 0x75088386aa84f0f00745 15692 .empty .empty))) (.node 0x7508998ecccc54400745 15716 (.node 0x75089966cd1c54400745 15721 (.node 0x75089696aa84a4b00745 15696 (.node 0x75088c9eaa84cc900745 15694 .empty .empty) .empty) (.node 0x7508998eaa8498d00745 15698 .empty .empty)) (.node 0x7f80969680a4a4b00745 15644 (.node 0x7f808c9e80a4cc900745 15640 (.node 0x7f80838680a4f0f00745 15636 .empty .empty) .empty) (.node 0x7f80998e80a498d00745 15648 .empty .empty))))
private def branch12 : Index := (.node 0x6c9aaa42cd1c54400745 15725 branch10 branch11)
private def branch13 : Index := (.node 0xffe92d2d01494964 15647 branch9 branch12)
private def branch14 : Index := (.node 0xea1106dd56a9e6a4 15702 branch6 branch13)
private def index : Index := branch14

private theorem incidence : coverTest (Archive.basis 2 117) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 117)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 117) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart117

namespace Levine.LowStarRows.Chart118

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [8253,8265,10161,10181,10913,10965,11565,11609,13107,13127,13503,13515,14767,14811,15907,15959,16803,16855,17967,18011,19263,19275,19635,19655,21165,21209,21793,21845,22577,22597,24509,24521]
  | 1 => [4878,4986,5250,5366,6546,6630,7710,7786,24990,25066,26130,26214,27394,27510,27790,27898]
  | 2 => [116,1932,2716,3428,29412,29980,30732,32756]
  | 3 => [2040,2792,30056,30840]
  | 4 => [3344,29328]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc33d5485f2b8ae84 15925 (.node 0x1ffd2317b9db3 15909 (.node 0x1addafdeb4cb3 17183 (.node 0x1999afdeb9db3 17183 (.node 0x187aafdebe573 15928 .empty .empty) .empty) (.node 0x1b3eafdeb3473 15881 (.node 0x1addafe4b4bf3 15888 .empty .empty) .empty)) (.node 0x1ffd25a5b4bf3 16988 (.node 0x1ffd259fb4cb3 16988 (.node 0x1ffd232db9af3 15900 .empty .empty) .empty) (.node 0xc33d548556a9e6a4 16988 (.node 0xc33d4b65f118d644 15917 .empty .empty) .empty))) (.node 0xc33d7f25f1180744 15919 (.node 0xc33d60c53e29e6a4 15841 (.node 0xc33d5555f118ae84 17183 (.node 0xc33d55555509e6a4 16988 .empty .empty) .empty) (.node 0xc33d6115f1187f84 17183 (.node 0xc33d61153d89e6a4 15834 .empty .empty) .empty)) (.node 0xc3d55485f2b8a9c4 15926 (.node 0xc3d5548556a9e1e4 16988 (.node 0xc3d54ab5f2b8d104 15924 .empty .empty) .empty) (.node 0xc3d55555f118a9c4 15918 (.node 0xc3d555555509e1e4 16988 .empty .empty) .empty))))
private def branch1 : Index := (.node 0xcccd4ab56ac99924 16988 (.node 0xcc254b65cd78d644 15901 (.node 0xcc254ab56ac99e64 16988 (.node 0xc3d561153d89e1e4 15833 (.node 0xc3d560c5f2b878c4 15927 .empty .empty) .empty) (.node 0xcc254b6569699e64 16988 (.node 0xcc254ab5ced8d644 15910 .empty .empty) .empty)) (.node 0xcc257ef502499e64 15824 (.node 0xcc256115cd787f84 15904 (.node 0xcc255555cd78ae84 15903 .empty .empty) .empty) (.node 0xcc257f25cd780744 15905 (.node 0xcc257f2501e99e64 15785 .empty .empty) .empty))) (.node 0xcccd7ef502499924 15823 (.node 0xcccd4b65cd78d104 15902 (.node 0xcccd4b6569699924 16988 (.node 0xcccd4ab5ced8d104 17183 .empty .empty) .empty) (.node 0xcccd60c5ced878c4 15912 (.node 0xcccd5485ced8a9c4 15911 .empty .empty) .empty)) (.node 0xd6054b6569694f64 15861 (.node 0xd6054ab56ac94f64 15869 (.node 0xcccd7f2501e99924 15784 .empty .empty) .empty) (.node 0xd6055555a5f8ae84 15885 (.node 0xd6054b65a5f8d644 15884 .empty .empty) .empty))))
private def branch2 : Index := (.node 0xc3d560c53e29e1e4 15840 branch0 branch1)
private def branch3 : Index := (.node 0xd91d4b659998d644 15872 (.node 0xd6ed4ab5a658d104 17183 (.node 0xd6057f2501e94f64 15783 (.node 0xd6057ef5a6580744 15896 (.node 0xd6057ef502494f64 15822 .empty .empty) .empty) (.node 0xd6ed4ab56ac94824 15868 (.node 0xd6057f25a5f80744 15887 .empty .empty) .empty)) (.node 0xd6ed60c5a65878c4 15895 (.node 0xd6ed5485a658a9c4 15893 (.node 0xd6ed4b6569694824 15860 .empty .empty) .empty) (.node 0xd6ed7f2501e94824 15782 (.node 0xd6ed7ef502494824 15821 .empty .empty) .empty))) (.node 0xd91d61153d8937a4 15832 (.node 0xd91d55559998ae84 17183 (.node 0xd91d5555550937a4 15849 (.node 0xd91d548556a937a4 15854 .empty .empty) .empty) (.node 0xd91d60c59a387f84 15879 (.node 0xd91d60c53e2937a4 15839 .empty .empty) .empty)) (.node 0xd9f54ab59a38d104 15877 (.node 0xd91d7f2599980744 15874 (.node 0xd91d611599987f84 17183 .empty .empty) .empty) (.node 0xd9f554859a38a9c4 15878 (.node 0xd9f5548556a930e4 15853 .empty .empty) .empty))))
private def branch4 : Index := (.node 0xe5212d2da5f8d644 15882 (.node 0xe52118bd6ac99e64 15864 (.node 0xd9f561153d8930e4 15831 (.node 0xd9f560c59a3878c4 15880 (.node 0xd9f560c53e2930e4 15838 .empty .empty) .empty) (.node 0xe521075d6969e6a4 15855 (.node 0xd9f56115999878c4 15873 .empty .empty) .empty)) (.node 0xe521196dcd78d644 15898 (.node 0xe521196d69699e64 17183 (.node 0xe52118bdced8d644 15907 .empty .empty) .empty) (.node 0xe5212d2d69694f64 17183 (.node 0xe5212cfda658d644 15889 .empty .empty) .empty))) (.node 0xe5c9196dcd78d104 15899 (.node 0xe5c918bd6ac99924 15863 (.node 0xe5c9068d6ac9e1e4 15862 (.node 0xe521331d696937a4 15858 .empty .empty) .empty) (.node 0xe5c9196d69699924 15856 (.node 0xe5c918bdced8d104 15908 .empty .empty) .empty)) (.node 0xe5c92d2da5f8d104 15883 (.node 0xe5c92cfda658d104 15890 (.node 0xe5c92cfd6ac94824 15865 .empty .empty) .empty) (.node 0xe5c932cd6ac930e4 15866 .empty .empty))))
private def branch5 : Index := (.node 0xd9f55555550930e4 15848 branch3 branch4)
private def branch6 : Index := (.node 0xd6056115a5f87f84 15886 branch2 branch5)
private def branch7 : Index := (.node 0xead1075df118a9c4 15914 (.node 0xea3932cd9a38ae84 15876 (.node 0xea39075df118ae84 15915 (.node 0xea39075d5509e6a4 15843 (.node 0xea39068df2b8ae84 15922 .empty .empty) .empty) (.node 0xea392d2d55094f64 15846 (.node 0xea39196d55099e64 15844 .empty .empty) .empty)) (.node 0xead1068d56a9e1e4 17183 (.node 0xea39331d9998ae84 15871 (.node 0xea39331d550937a4 15847 .empty .empty) .empty) (.node 0xead1075d5509e1e4 15842 (.node 0xead1068df2b8a9c4 15921 .empty .empty) .empty))) (.node 0xf019068df2b87f84 15923 (.node 0xead132cd56a930e4 17183 (.node 0xead12cfd56a94824 15852 (.node 0xead118bd56a99924 15851 .empty .empty) .empty) (.node 0xead1331d9998a9c4 15870 (.node 0xead132cd9a38a9c4 15875 .empty .empty) .empty)) (.node 0xf019196d3d899e64 15826 (.node 0xf019075df1187f84 15916 (.node 0xf019075d3d89e6a4 15825 .empty .empty) .empty) (.node 0xf01932cd3e2937a4 15837 (.node 0xf0192d2d3d894f64 15828 .empty .empty) .empty))))
private def branch8 : Index := (.node 0xff01075d01e9e6a4 15772 (.node 0xf0f118bd3e299924 15835 (.node 0xf0f1068d3e29e1e4 17183 (.node 0xf019331d99987f84 16988 (.node 0xf019331d3d8937a4 15830 .empty .empty) .empty) (.node 0xf0f1075df11878c4 15913 (.node 0xf0f1068df2b878c4 15920 .empty .empty) .empty)) (.node 0xf0f132cd9a3878c4 16988 (.node 0xf0f132cd3e2930e4 17183 (.node 0xf0f12cfd3e294824 15836 .empty .empty) .empty) (.node 0xf0f1331d999878c4 16988 (.node 0xf0f1331d3d8930e4 15829 .empty .empty) .empty))) (.node 0xff012d2d01e94f64 17183 (.node 0xff01196dcd780744 15897 (.node 0xff01196d01e99e64 17183 (.node 0xff0118bdced80744 15906 .empty .empty) .empty) (.node 0xff012cfda6580744 16988 (.node 0xff012cfd02494f64 15799 .empty .empty) .empty)) (.node 0xffe9068d0249e1e4 15789 (.node 0xff01331d01e937a4 15777 (.node 0xff012d2da5f80744 16988 .empty .empty) .empty) (.node 0xffe92cfd02494824 15798 (.node 0xffe918bd02499924 15793 .empty .empty) .empty))))
private def branch9 : Index := (.node 0xf01932cd9a387f84 16988 branch7 branch8)
private def branch10 : Index := (.node 0x6b02a5b280f4a410d645 15778 (.node 0x6666a55a8124cc90d105 15808 (.node 0x6612a55a8124cf30d105 15809 (.node 0x6612a55a8124cc90d645 15807 (.node 0xffe932cd024930e4 15803 .empty .empty) .empty) (.node 0x6612b0628124cf3078c5 15819 (.node 0x6612aa428124cf30a9c5 15814 .empty .empty) .empty)) (.node 0x6b02a55a8124a7b0d105 15806 (.node 0x6666b0628124cc9078c5 15818 (.node 0x6666aa428124cc90a9c5 15813 .empty .empty) .empty) (.node 0x6b02a55ad32c68800745 15891 (.node 0x6b02a55ab564a4100745 15867 .empty .empty) .empty))) (.node 0x6b02b062d32c3c600745 15894 (.node 0x6b02aa42d32c54e00745 15892 (.node 0x6b02aa428124a7b0a9c5 15812 (.node 0x6b02a5b2b4b4a4100745 15859 .empty .empty) .empty) (.node 0x6b02b0628124a7b078c5 15817 (.node 0x6b02aaaa80f4a410ae85 15779 .empty .empty) .empty)) (.node 0x6b02bf9280f4a4100745 15781 (.node 0x6b02bf7a8124a4100745 15820 (.node 0x6b02b08a80f4a4107f85 15780 .empty .empty) .empty) (.node 0x6b76aa428124a410a9c5 15811 (.node 0x6b76a55a8124a410d105 15805 .empty .empty) .empty))))
private def branch11 : Index := (.node 0x72e4996681249870d105 15802 (.node 0x72909696b4b4a4100745 15857 (.node 0x72908c5e8124cf30d105 15794 (.node 0x72908c5e8124cc90d645 15791 (.node 0x729083468124f0f0d645 15787 .empty .empty) .empty) (.node 0x7290969680f4a410d645 15774 (.node 0x7290967e8124a410d645 15796 .empty .empty) .empty)) (.node 0x72e48c5e8124cc90d105 15792 (.node 0x72e483468124f0f0d105 15788 (.node 0x7290996681249870d645 15801 .empty .empty) .empty) (.node 0x72e4969680f4a410d105 15775 (.node 0x72e4967e8124a410d105 15797 .empty .empty) .empty))) (.node 0x7f80969680f4a4100745 15773 (.node 0x7f8083468124f0f00745 15786 (.node 0x780c96969ec4a4100745 15827 (.node 0x751c9696aa84a4100745 15845 .empty .empty) .empty) (.node 0x7f80967e8124a4100745 15795 (.node 0x7f808c5e8124cc900745 15790 .empty .empty) .empty)) (.node 0x358155214092520854e00746 15810 (.node 0x358152ad4092520868800746 15804 (.node 0x7f809966812498700745 15800 .empty .empty) .empty) (.node 0x35815831409252083c600746 15815 .empty .empty))))
private def branch12 : Index := (.node 0x6b76b0628124a41078c5 15816 branch10 branch11)
private def branch13 : Index := (.node 0xffe92d2d01e94824 15776 branch9 branch12)
private def branch14 : Index := (.node 0xea39068d56a9e6a4 15850 branch6 branch13)
private def index : Index := branch14

private theorem incidence : coverTest (Archive.basis 2 118) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 118)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 118) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart118

namespace Levine.LowStarRows.Chart119

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [8749,8793,9633,9685,10913,10965,11565,11609,13107,13127,13503,13515,15295,15307,15411,15431,17331,17351,17471,17483,19263,19275,19635,19655,21165,21209,21793,21845,23073,23125,23981,24025]
  | 1 => [4382,4458,5778,5862,6546,6630,7710,7786,24990,25066,26130,26214,26898,26982,28318,28394]
  | 2 => [116,1932,2188,3956,28916,30476,30732,32756]
  | 3 => [2040,2296,30584,30840]
  | 7 => [28800,32640]
  | 8 => [3840]
  | _ => []

private def branch0 : Index := (.node 0xc3d5695569696924 15985 (.node 0xc33d68852ea9e6a4 15965 (.node 0x1ffd2225bbbf3 16023 (.node 0x1dde2663bbbf3 16024 (.node 0x1bbaaaaabbbf3 17228 (.node 0x1999aeecbbbf3 17228 .empty .empty) .empty) (.node 0x1ffd221fbbcb3 16029 .empty .empty)) (.node 0xc33d548556a9e6a4 16988 (.node 0x1ffd25a5b4bf3 16988 (.node 0x1ffd259fb4cb3 16988 .empty .empty) .empty) (.node 0xc33d55555509e6a4 16988 .empty .empty))) (.node 0xc3d5548556a9e1e4 16988 (.node 0xc33d6885e2387f84 17228 (.node 0xc33d6885a658f744 17228 (.node 0xc33d68856ac96e64 15990 .empty .empty) .empty) (.node 0xc33d69552d09e6a4 15957 .empty .empty)) (.node 0xc3d568852ea9e1e4 15964 (.node 0xc3d555555509e1e4 16988 .empty .empty) (.node 0xc3d569552d09e1e4 15956 .empty .empty)))) (.node 0xcccd4ab56ac99924 16988 (.node 0xcc2576b512c99e64 15949 (.node 0xcc254ab56ac99e64 16988 (.node 0xc3d56955e19878c4 16041 (.node 0xc3d56955a5f8f004 16010 .empty .empty) .empty) (.node 0xcc254b6569699e64 16988 .empty .empty)) (.node 0xcc2576b5de580744 16033 (.node 0xcc2576b59a388f84 16004 (.node 0xcc2576b556a916a4 15981 .empty .empty) .empty) (.node 0xcc25776511699e64 15939 .empty .empty))) (.node 0xcccd7765999888c4 17228 (.node 0xcccd776511699924 15938 (.node 0xcccd76b512c99924 15948 (.node 0xcccd4b6569699924 16988 .empty .empty) .empty) (.node 0xcccd7765550911e4 15976 .empty .empty)) (.node 0xd2254ab56ac96e64 15989 (.node 0xd2254ab52ea9e6a4 15960 .empty .empty) (.node 0xd2254ab5a658f744 17228 .empty .empty)))))
private def branch1 : Index := (.node 0xddd5555511699924 15935 (.node 0xd2cd776511696924 15936 (.node 0xd2cd4b652d09e1e4 15952 (.node 0xd225776511696e64 15937 (.node 0xd22576b512c96e64 15947 (.node 0xd2254b6569696e64 15984 .empty .empty) .empty) (.node 0xd2cd4ab56ac96924 15988 .empty .empty)) (.node 0xd2cd4b65e19878c4 16040 (.node 0xd2cd4b65a5f8f004 16009 (.node 0xd2cd4b6569696924 15983 .empty .empty) .empty) (.node 0xd2cd76b512c96924 15946 .empty .empty))) (.node 0xdd3d5555550916a4 15975 (.node 0xdd3d54859a388f84 16003 (.node 0xdd3d548556a916a4 15980 (.node 0xdd3d548512c99e64 15945 .empty .empty) .empty) (.node 0xdd3d5485de580744 16032 .empty .empty)) (.node 0xdd3d69552d0916a4 15955 (.node 0xdd3d68852ea916a4 15963 .empty .empty) (.node 0xddd5548556a911e4 15978 .empty .empty)))) (.node 0xe1012cfde2387f84 16046 (.node 0xe10110fdde58f744 16027 (.node 0xddd568852ea911e4 15961 (.node 0xddd55555999888c4 17228 (.node 0xddd55555550911e4 15973 .empty .empty) .empty) (.node 0xddd569552d0911e4 15953 .empty .empty)) (.node 0xe1012cfd6ac96e64 15987 (.node 0xe1012cfd2ea9e6a4 15959 (.node 0xe101112dddf8f744 16021 .empty .empty) .empty) (.node 0xe1012cfda658f744 16014 .empty .empty))) (.node 0xe1e92d2d2d09e1e4 17228 (.node 0xe1e9112dddf8f004 16022 (.node 0xe1e910fdde58f004 16028 (.node 0xe1012d2da5f8f744 16007 .empty .empty) .empty) (.node 0xe1e92cfda658f004 16015 .empty .empty)) (.node 0xe1e92d2da5f8f004 16008 (.node 0xe1e92d2d69696924 17228 .empty .empty) (.node 0xe1e92d2de19878c4 16039 .empty .empty)))))
private def branch2 : Index := (.node 0xd2254ab5e2387f84 17228 branch0 branch1)
private def branch3 : Index := (.node 0xf019331d99987f84 16988 (.node 0xeef1331d11699924 15934 (.node 0xee1932cdde580744 16030 (.node 0xee1932cd56a916a4 17228 (.node 0xee1932cd12c99e64 17228 (.node 0xee190f1de1988f84 16036 .empty .empty) .empty) (.node 0xee1932cd9a388f84 16001 .empty .empty)) (.node 0xeef10f1de19888c4 16035 (.node 0xeef10ecde23888c4 16043 (.node 0xee19331d99988f84 15997 .empty .empty) .empty) (.node 0xeef132cd9a3888c4 16000 .empty .empty))) (.node 0xf0190ecda658f744 16012 (.node 0xf0190ecd2ea9e6a4 15958 (.node 0xeef1331d999888c4 15996 (.node 0xeef1331d550911e4 15972 .empty .empty) .empty) (.node 0xf0190ecd6ac96e64 15986 .empty .empty)) (.node 0xf0190f1de1987f84 16037 (.node 0xf0190ecde2387f84 16045 .empty .empty) (.node 0xf01932cd9a387f84 16988 .empty .empty)))) (.node 0xff0110fd9a388f84 15999 (.node 0xf0f10f1de19878c4 16034 (.node 0xf0f10f1d69696924 17228 (.node 0xf0f10f1d2d09e1e4 17228 (.node 0xf0f10ecde23878c4 16042 .empty .empty) .empty) (.node 0xf0f10f1da5f8f004 16005 .empty .empty)) (.node 0xff0110fd12c99e64 17228 (.node 0xf0f1331d999878c4 16988 (.node 0xf0f132cd9a3878c4 16988 .empty .empty) .empty) (.node 0xff0110fd56a916a4 17228 .empty .empty))) (.node 0xffe9112d11699924 15933 (.node 0xff012cfda6580744 16988 (.node 0xff01112dddf80744 16020 (.node 0xff0110fdde580744 16026 .empty .empty) .empty) (.node 0xff012d2da5f80744 16988 .empty .empty)) (.node 0xffe9112d999888c4 15995 (.node 0xffe9112d550911e4 15970 .empty .empty) (.node 0x619eb442d32c78000745 16017 .empty .empty)))))
private def branch4 : Index := (.node 0x70808896eefc78000745 16019 (.node 0x6912b442d32c3c600745 16018 (.node 0x6612b44297548b5088c5 15962 (.node 0x6612aa42ef2c44600745 16031 (.node 0x6612aa42cd1c47c088c5 16002 (.node 0x6612aa42ab548b5088c5 15979 .empty .empty) .empty) (.node 0x6612aaaaaa848b5088c5 15974 .empty .empty)) (.node 0x6912a55ad32c78000745 16016 (.node 0x6666aa428964cc9088c5 15943 (.node 0x6612b4aa96848b5088c5 15954 .empty .empty) .empty) (.node 0x6912aa428964b73088c5 15942 .empty .empty))) (.node 0x7080887eef2c78000745 16025 (.node 0x7080887eab548b50f005 15977 (.node 0x7080887e8964cf30f005 15940 (.node 0x6966aa428964b49088c5 15941 .empty .empty) .empty) (.node 0x7080887ecd1c78008f85 15998 .empty .empty)) (.node 0x70808896aa8488f0f745 15968 (.node 0x7080889688b4cc90f745 15931 .empty .empty) (.node 0x70808896cccc7ba088c5 15993 .empty .empty)))) (.node 0x770c8896aa84cc900745 15971 (.node 0x70809696f0cc3c600745 16038 (.node 0x70809696b4b4b4900745 15982 (.node 0x708096969684f0f00745 15951 (.node 0x7080967ed32c78000745 16013 .empty .empty) .empty) (.node 0x70809696d2fc78000745 16006 .empty .empty)) (.node 0x70f48896aa8488f0f005 15969 (.node 0x70f4889688b4cc90f005 15932 .empty .empty) (.node 0x70f48896cccc780088c5 15994 .empty .empty))) (.node 0x7f808896cccc44600745 15992 (.node 0x7f80889688b4cc900745 15930 (.node 0x780c96969684b4900745 15950 (.node 0x780c8766d32c78000745 16011 .empty .empty) .empty) (.node 0x7f808896aa8488f00745 15967 .empty .empty)) (.node 0x3840444b5542447878000746 15966 (.node 0x3840444b445a664878000746 15929 .empty .empty) (.node 0x3840444b66663c0044600746 15991 .empty .empty)))))
private def branch5 : Index := (.node 0x6612aa428964cf3088c5 15944 branch3 branch4)
private def branch6 : Index := (.node 0xee190ecde2388f84 16044 branch2 branch5)
private def index : Index := branch6

private theorem incidence : coverTest (Archive.basis 2 119) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 119)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 119) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart119

namespace Levine.LowStarRows.Chart120

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [9151,9163,9267,9287,10913,10965,11565,11609,13107,13127,13503,13515,14893,14937,15777,15829,16929,16981,17837,17881,19263,19275,19635,19655,21165,21209,21793,21845,23475,23495,23615,23627]
  | 1 => [2334,2410,3730,3814,6546,6630,7710,7786,24990,25066,26130,26214,28946,29030,30366,30442]
  | 2 => [116,1932,4236,6004,26868,28428,30732,32756]
  | 3 => [2040,4344,28536,30840]
  | 7 => [26752,32640]
  | 8 => [5888]
  | _ => []

private def branch0 : Index := (.node 0xc3d55555d168e924 16143 (.node 0xc33d548556a9e6a4 16988 (.node 0x1ffd2e1fa3cb3 16063 (.node 0x1ffd259fb4cb3 16988 (.node 0x1dbaa59fbdd53 16163 (.node 0x1bde2de3b4bf3 16127 .empty .empty) .empty) (.node 0x1ffd25a5b4bf3 16988 .empty .empty)) (.node 0xc33d0885eea9e6a4 16162 (.node 0x1ffd2e25a3bf3 16053 .empty .empty) (.node 0xc33d0955ed09e6a4 16154 .empty .empty))) (.node 0xc3d50885eea9e1e4 16161 (.node 0xc33d55555509e6a4 16988 (.node 0xc33d5485d2c8ee64 16149 .empty .empty) (.node 0xc33d712d55097744 16094 .empty .empty)) (.node 0xc3d5548556a9e1e4 16988 (.node 0xc3d50955ed09e1e4 16153 .empty .empty) (.node 0xc3d555555509e1e4 16988 .empty .empty)))) (.node 0xcccd1765d1699924 16140 (.node 0xcc254ab5eea896a4 16164 (.node 0xcc251765d1699e64 16141 (.node 0xcc2516b5d2c99e64 16147 (.node 0xc3d570fd56a97004 16100 .empty .empty) .empty) (.node 0xcc254ab56ac99e64 16988 .empty .empty)) (.node 0xcc256f1d69690f84 16104 (.node 0xcc254b6569699e64 16988 .empty .empty) (.node 0xcccd16b5d2c99924 16146 .empty .empty))) (.node 0xcccd6ecd6ac908c4 16112 (.node 0xcccd4b6569699924 16988 (.node 0xcccd4ab56ac99924 16988 .empty .empty) (.node 0xcccd4b65ed0891e4 16157 .empty .empty)) (.node 0xd1012d2da5f97744 16125 (.node 0xd1012cfda6597744 16135 .empty .empty) (.node 0xd10155551df9e6a4 16048 .empty .empty)))))
private def branch1 : Index := (.node 0xdef14ab522399924 16084 (.node 0xde1932cd9a390f84 16120 (.node 0xd1e954851e59e1e4 16058 (.node 0xd1e92cfda6597004 16136 (.node 0xd101712d1df97744 16051 (.node 0xd10170fd9a387f84 16121 .empty .empty) .empty) (.node 0xd1e92d2da5f97004 16126 .empty .empty)) (.node 0xd1e9712d1df97004 16052 (.node 0xd1e970fd1e597004 16062 .empty .empty) (.node 0xd1e9712d999878c4 16117 .empty .empty))) (.node 0xde196ecda6580744 16137 (.node 0xde194b6521999e64 16071 (.node 0xde19331d99990f84 16115 .empty .empty) (.node 0xde196ecd22390f84 16087 .empty .empty)) (.node 0xdef132cd9a3908c4 16119 (.node 0xde196f1d21990f84 16074 .empty .empty) (.node 0xdef1331d999908c4 16114 .empty .empty)))) (.node 0xe2cd16b5d2c8e924 16144 (.node 0xe2251765d168ee64 16139 (.node 0xe22516b556a9e6a4 16096 (.node 0xdef16f1d219908c4 16073 (.node 0xdef16ecd223908c4 16086 .empty .empty) .empty) (.node 0xe22516b5d2c8ee64 16145 .empty .empty)) (.node 0xe2254ab56ac8ee64 16111 (.node 0xe225331dd1687f84 16142 .empty .empty) (.node 0xe2254b656968ee64 16103 .empty .empty))) (.node 0xe2cd4ab56ac8e924 16110 (.node 0xe2cd1765d168e924 16138 (.node 0xe2cd17655509e1e4 16089 .empty .empty) (.node 0xe2cd32cdd2c878c4 16148 .empty .empty)) (.node 0xed3d08856ac99e64 16109 (.node 0xe2cd4b656968e924 16102 .empty .empty) (.node 0xed3d0885eea896a4 16160 .empty .empty)))))
private def branch2 : Index := (.node 0xd10170fd1e597744 16061 branch0 branch1)
private def branch3 : Index := (.node 0xf0f1331d1df97004 16047 (.node 0xf01917659998ee64 16113 (.node 0xedd5095569699924 16101 (.node 0xed3d5555550896a4 16092 (.node 0xed3d548556a896a4 16099 (.node 0xed3d2d2ded080744 16156 .empty .empty) .empty) (.node 0xedd50885eea891e4 16158 .empty .empty)) (.node 0xedd5548556a891e4 16097 (.node 0xedd50955ed0891e4 16150 .empty .empty) (.node 0xedd55555550891e4 16090 .empty .empty))) (.node 0xf0196ecd22387f84 16088 (.node 0xf01932cd9a387f84 16988 (.node 0xf01932cd1e597744 16055 .empty .empty) (.node 0xf019331d99987f84 16988 .empty .empty)) (.node 0xf0f116b59a38e924 16118 (.node 0xf0196f1d21987f84 16075 .empty .empty) (.node 0xf0f132cd9a3878c4 16988 .empty .empty)))) (.node 0xff01712d1df80744 16050 (.node 0xff012cfd22390f84 16083 (.node 0xf0f16f1d219878c4 16072 (.node 0xf0f16ecd223878c4 16085 (.node 0xf0f1331d999878c4 16988 .empty .empty) .empty) (.node 0xff010955a5f896a4 16123 .empty .empty)) (.node 0xff012d2da5f80744 16988 (.node 0xff012cfda6580744 16988 .empty .empty) (.node 0xff0170fd1e580744 16060 .empty .empty))) (.node 0x66128442b564cf3108c5 16108 (.node 0xffe92d2d219908c4 16070 (.node 0xffe90885a65891e4 16132 .empty .empty) (.node 0x619eb896aa84b8000745 16093 .empty .empty)) (.node 0x661284aaf684846096a5 16151 (.node 0x66128442f754846096a5 16159 .empty .empty) (.node 0x66129696f68484600745 16155 .empty .empty)))))
private def branch4 : Index := (.node 0x6f788442911ccc9108c5 16079 (.node 0x6880aa428f2cf0f00745 16057 (.node 0x6880967e911cb8010f85 16082 (.node 0x68808442d32cbba091e5 16130 (.node 0x66668442b564cc9108c5 16107 (.node 0x6612aaaaaa84846096a5 16091 .empty .empty) .empty) (.node 0x688084aad2fcb80096a5 16122 .empty .empty)) (.node 0x6880969690ccbba108c5 16068 (.node 0x6880967ed32cb8000745 16134 .empty .empty) (.node 0x68809696d2fcb8000745 16124 .empty .empty))) (.node 0x68f48442d32cb80091e5 16131 (.node 0x6880b8968efcb8000745 16049 (.node 0x6880b87e8f2cb8000745 16059 .empty .empty) (.node 0x6880b896cccc3c600745 16116 .empty .empty)) (.node 0x6f0c8442911ccc910f85 16080 (.node 0x68f4969690ccb80108c5 16069 .empty .empty) (.node 0x6f0c8442d32ccc900745 16133 .empty .empty)))) (.node 0x7f808442911c87c091e5 16077 (.node 0x780c8442911ccc907f85 16081 (.node 0x7112b896aa843c600745 16095 (.node 0x71128442b5648460ee65 16106 .empty .empty) (.node 0x71668442b5648460e925 16105 .empty .empty)) (.node 0x780caa428f2c74900745 16056 (.node 0x780c99668f2cb8000745 16054 .empty .empty) (.node 0x78788442911ccc9078c5 16078 .empty .empty))) (.node 0x34404221488e5c0087c091e6 16076 (.node 0x7f8084aa90cc846096a5 16065 (.node 0x7f808442d32c48f00745 16129 .empty .empty) (.node 0x7f80969690cc84600745 16067 .empty .empty)) (.node 0x3440425548665c00846096a6 16064 (.node 0x3440422169965c0048f00746 16128 .empty .empty) (.node 0x34404b4b48665c0084600746 16066 .empty .empty)))))
private def branch5 : Index := (.node 0x6612aa42ab54846096a5 16098 branch3 branch4)
private def branch6 : Index := (.node 0xed3d0955ed0896a4 16152 branch2 branch5)
private def index : Index := branch6

private theorem incidence : coverTest (Archive.basis 2 120) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 120)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 120) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart120

namespace Levine.LowStarRows.Chart121

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10913,10943,10955,10965,11565,11571,11591,11609,13101,13107,13127,13145,13473,13503,13515,13525,19233,19263,19275,19285,19629,19635,19655,19673,21165,21171,21191,21209,21793,21823,21835,21845]
  | 1 => [30,106,1938,2022,6546,6630,7710,7786,24990,25066,26130,26214,30738,30822,32670,32746]
  | 2 => [116,1932,6540,7796,25076,26124,30732,32756]
  | 3 => [2040,6648,26232,30840]
  | 7 => [24960,32640]
  | 9 => [7680]
  | _ => []

private def branch0 : Index := (.node 0xc30154fd56a9e6a4 16231 (.node 0x1ffd2a9faacb3 16217 (.node 0x1ffaaaaaaabf3 17468 (.node 0x1ffaa5aab4bf3 16314 (.node 0x1ffaa59fb4d53 16348 .empty .empty) (.node 0x1ffaaa9faad53 17468 .empty .empty)) (.node 0x1ffd25a5b4bf3 16988 (.node 0x1ffd259fb4cb3 16988 .empty .empty) .empty)) (.node 0xc3012d2da5f9e744 16308 (.node 0xc3012cfda659e744 16328 (.node 0x1ffd2aa5aabf3 16195 .empty .empty) (.node 0xc3012cfda6a9e6a4 16346 .empty .empty)) (.node 0xc30154fd5659e744 16215 (.node 0xc3012d55a5f9e6a4 16312 .empty .empty) .empty))) (.node 0xc33d54855659e744 16209 (.node 0xc33d2c85a6a9e6a4 16343 (.node 0xc301555555f9e6a4 16197 (.node 0xc301552d55f9e744 16193 .empty .empty) (.node 0xc33d2c85a659e744 17468 .empty .empty)) (.node 0xc33d2d55a509e6a4 16306 (.node 0xc33d2d2da509e744 17468 .empty .empty) .empty)) (.node 0xc3d52c85a6a9e1e4 16342 (.node 0xc33d552d5509e744 16175 (.node 0xc33d548556a9e6a4 16988 .empty .empty) (.node 0xc33d55555509e6a4 16988 .empty .empty)) (.node 0xc3d52d55a509e1e4 16305 (.node 0xc3d52cfda6a9e004 16347 .empty .empty) .empty))))
private def branch1 : Index := (.node 0xcc1932cd9ac99e64 17468 (.node 0xc3e92d2da509e1e4 17468 (.node 0xc3d5555555f9e004 16198 (.node 0xc3d554fd56a9e004 16232 (.node 0xc3d5548556a9e1e4 16988 .empty .empty) (.node 0xc3d555555509e1e4 16988 .empty .empty)) (.node 0xc3e92cfda659e004 16329 (.node 0xc3e92c85a659e1e4 17468 .empty .empty) .empty)) (.node 0xc3e9552d5509e1e4 16173 (.node 0xc3e954855659e1e4 16207 (.node 0xc3e92d2da5f9e004 16309 .empty .empty) (.node 0xc3e954fd5659e004 16216 .empty .empty)) (.node 0xcc1932cd9a399f84 16274 (.node 0xc3e9552d55f9e004 16194 .empty .empty) .empty))) (.node 0xcc2532b59a399f84 16271 (.node 0xcc194acd6ac99e64 16254 (.node 0xcc19336599999e64 17468 (.node 0xcc19331d99999f84 16266 .empty .empty) (.node 0xcc194acd6a399f84 16249 .empty .empty)) (.node 0xcc194b6569999e64 16242 (.node 0xcc194b1d69999f84 16239 .empty .empty) .empty)) (.node 0xcc25336599699e64 16264 (.node 0xcc25331d99699f84 16259 (.node 0xcc2532b59ac99e64 16278 .empty .empty) .empty) (.node 0xcc254ab56ac99e64 16988 (.node 0xcc254ab56a399f84 16246 .empty .empty) .empty))))
private def branch2 : Index := (.node 0xc3d52d55a5f9e004 16313 branch0 branch1)
private def branch3 : Index := (.node 0xccf14ab56a399924 16245 (.node 0xcccd4acd6ac998c4 16255 (.node 0xcccd336599699924 16263 (.node 0xcccd32b59ac99924 16277 (.node 0xcc254b6569699e64 16988 .empty .empty) (.node 0xcccd32cd9ac998c4 17468 .empty .empty)) (.node 0xcccd4ab56ac99924 16988 (.node 0xcccd3365999998c4 17468 .empty .empty) .empty)) (.node 0xccf132cd9a3998c4 16273 (.node 0xcccd4b65699998c4 16243 (.node 0xcccd4b6569699924 16988 .empty .empty) (.node 0xccf132b59a399924 16270 .empty .empty)) (.node 0xccf1331d999998c4 16265 (.node 0xccf1331d99699924 16258 .empty .empty) .empty))) (.node 0xf019336599987e64 16267 (.node 0xf01932cd9a387f84 16988 (.node 0xccf14b1d69699924 16233 (.node 0xccf14acd6a3998c4 16248 .empty .empty) (.node 0xccf14b1d699998c4 16238 .empty .empty)) (.node 0xf019331d99987f84 16988 (.node 0xf01932cd9ac87e64 16279 .empty .empty) .empty)) (.node 0xf0194b1d69987f84 16240 (.node 0xf0194acd6ac87e64 16253 (.node 0xf0194acd6a387f84 16250 .empty .empty) .empty) (.node 0xf02532b59a387f84 16272 (.node 0xf0194b6569987e64 16241 .empty .empty) .empty))))
private def branch4 : Index := (.node 0xf0cd4b65699878c4 16244 (.node 0xf0cd32b59ac87924 16275 (.node 0xf0254ab56ac87e64 16252 (.node 0xf025336599687e64 16262 (.node 0xf025331d99687f84 16260 .empty .empty) (.node 0xf0254ab56a387f84 17468 .empty .empty)) (.node 0xf0254b6569687e64 16236 (.node 0xf0254b1d69687f84 17468 .empty .empty) .empty)) (.node 0xf0cd4ab56ac87924 16251 (.node 0xf0cd336599687924 16261 (.node 0xf0cd32cd9ac878c4 16280 .empty .empty) (.node 0xf0cd3365999878c4 16268 .empty .empty)) (.node 0xf0cd4b6569687924 16235 (.node 0xf0cd4acd6ac878c4 16256 .empty .empty) .empty))) (.node 0xf0f14b1d69687924 17468 (.node 0xf0f1331d999878c4 16988 (.node 0xf0f132cd9a3878c4 16988 (.node 0xf0f132b59a387924 16269 .empty .empty) (.node 0xf0f1331d99687924 16257 .empty .empty)) (.node 0xf0f14acd6a3878c4 16247 (.node 0xf0f14ab56a387924 17468 .empty .empty) .empty)) (.node 0xff012cfda6a806a4 16345 (.node 0xff012cfda6580744 16988 (.node 0xf0f14b1d699878c4 16237 .empty .empty) .empty) (.node 0xff012d55a5f806a4 16311 (.node 0xff012d2da5f80744 16988 .empty .empty) .empty))))
private def branch5 : Index := (.node 0xf02532b59ac87e64 16276 branch3 branch4)
private def branch6 : Index := (.node 0xcc254b1d69699f84 16234 branch2 branch5)
private def branch7 : Index := (.node 0xffd5548556a801e4 16222 (.node 0xff3d2d55a50806a4 16304 (.node 0xff3d2c85a6580744 16326 (.node 0xff01552d55f80744 16192 (.node 0xff0154fd56a806a4 17468 .empty .empty) (.node 0xff01555555f806a4 17468 .empty .empty)) (.node 0xff3d2d2da5080744 16292 (.node 0xff3d2c85a6a806a4 16341 .empty .empty) .empty)) (.node 0xff3d5555550806a4 16190 (.node 0xff3d548556a806a4 16229 (.node 0xff3d548556580744 16212 .empty .empty) (.node 0xff3d552d55080744 16178 .empty .empty)) (.node 0xffd52d55a50801e4 16297 (.node 0xffd52c85a6a801e4 16334 .empty .empty) .empty))) (.node 0x61809642d32cf3a001e5 16317 (.node 0xffe95485565801e4 16203 (.node 0xffe92c85a65801e4 16319 (.node 0xffd55555550801e4 16183 .empty .empty) (.node 0xffe92d2da50801e4 16285 .empty .empty)) (.node 0x61809642d32cf0f00745 16322 (.node 0xffe9552d550801e4 16169 .empty .empty) .empty)) (.node 0x6180967ed32cf0000745 16327 (.node 0x61809642d354f35001e5 16332 (.node 0x61809642d354f0f006a5 16337 .empty .empty) .empty) (.node 0x61809696d284f0f00745 16288 (.node 0x6180967ed354f00006a5 16344 .empty .empty) .empty))))
private def branch8 : Index := (.node 0x6180aaaaaa84f0f006a5 16186 (.node 0x6180aa42ab54f0f006a5 16225 (.node 0x618096aad2fcf00006a5 16310 (.node 0x618096aad284f0f006a5 16300 (.node 0x61809696d2fcf0000745 16307 .empty .empty) (.node 0x618096aad284f35001e5 16295 .empty .empty)) (.node 0x6180aa42ab2cf3a001e5 16201 (.node 0x6180aa42ab2cf0f00745 16206 .empty .empty) .empty)) (.node 0x6180aa96aa84f0f00745 16172 (.node 0x6180aa7eab2cf0000745 16213 (.node 0x6180aa42ab54f35001e5 16220 .empty .empty) (.node 0x6180aa7eab54f00006a5 16230 .empty .empty)) (.node 0x6180aa96aafcf0000745 16191 (.node 0x6180aa96aa84f3a001e5 16167 .empty .empty) .empty))) (.node 0x619eaa42ab2cf0000745 16208 (.node 0x619e9642d354f00006a5 16338 (.node 0x6180aaaaaafcf00006a5 16196 (.node 0x6180aaaaaa84f35001e5 16181 .empty .empty) (.node 0x619e9642d32cf0000745 16323 .empty .empty)) (.node 0x619e96aad284f00006a5 16301 (.node 0x619e9696d284f0000745 16289 .empty .empty) .empty)) (.node 0x619eaaaaaa84f00006a5 16187 (.node 0x619eaa96aa84f0000745 16174 (.node 0x619eaa42ab54f00006a5 16226 .empty .empty) .empty) (.node 0x61ea96aad284f00001e5 16296 (.node 0x61ea9642d354f00001e5 16333 .empty .empty) .empty))))
private def branch9 : Index := (.node 0x61809696d284f3a001e5 16283 branch7 branch8)
private def branch10 : Index := (.node 0x66129642d32ccc600745 16324 (.node 0x660c9642d354cc9006a5 16336 (.node 0x61f4aa42ab2cf00001e5 16202 (.node 0x61f49642d32cf00001e5 16318 (.node 0x61eaaaaaaa84f00001e5 16182 .empty .empty) (.node 0x61f49696d284f00001e5 16284 .empty .empty)) (.node 0x660c9642d32ccc900745 16321 (.node 0x61f4aa96aa84f00001e5 16168 .empty .empty) .empty)) (.node 0x660caa42ab54cc9006a5 16224 (.node 0x660c96aad284cc9006a5 16299 (.node 0x660c9696d284cc900745 16287 .empty .empty) (.node 0x660caa42ab2ccc900745 16205 .empty .empty)) (.node 0x660caaaaaa84cc9006a5 16185 (.node 0x660caa96aa84cc900745 16171 .empty .empty) .empty))) (.node 0x6612aaaaaa84cc6006a5 16188 (.node 0x6612aa42ab2ccc600745 16210 (.node 0x66129696d284cc600745 16290 (.node 0x66129642d354cc6006a5 16339 .empty .empty) (.node 0x661296aad284cc6006a5 16302 .empty .empty)) (.node 0x6612aa96aa84cc600745 16176 (.node 0x6612aa42ab54cc6006a5 16227 .empty .empty) .empty)) (.node 0x780c9696d2843c900745 16286 (.node 0x780c9642d3543c9006a5 16335 (.node 0x780c9642d32c3c900745 16320 .empty .empty) .empty) (.node 0x780caa42ab2c3c900745 16204 (.node 0x780c96aad2843c9006a5 16298 .empty .empty) .empty))))
private def branch11 : Index := (.node 0x7f8096aad284035001e5 16294 (.node 0x7812aa42ab2c3c600745 16211 (.node 0x78129642d3543c6006a5 16340 (.node 0x780caaaaaa843c9006a5 16184 (.node 0x780caa96aa843c900745 16170 .empty .empty) (.node 0x78129642d32c3c600745 16325 .empty .empty)) (.node 0x781296aad2843c6006a5 16303 (.node 0x78129696d2843c600745 16291 .empty .empty) .empty)) (.node 0x7f809642d32c03a001e5 16316 (.node 0x7812aa96aa843c600745 16177 (.node 0x7812aa42ab543c6006a5 16228 .empty .empty) (.node 0x7812aaaaaa843c6006a5 16189 .empty .empty)) (.node 0x7f809696d28403a001e5 16282 (.node 0x7f809642d354035001e5 16331 .empty .empty) .empty))) (.node 0x30c04b4b6942780003a001e6 16281 (.node 0x7f80aaaaaa84035001e5 16180 (.node 0x7f80aa42ab54035001e5 16219 (.node 0x7f80aa42ab2c03a001e5 16200 .empty .empty) (.node 0x7f80aa96aa8403a001e5 16166 .empty .empty)) (.node 0x30c04b2169aa7800035001e6 16330 (.node 0x30c04b216996780003a001e6 16315 .empty .empty) .empty)) (.node 0x30c0552155aa7800035001e6 16218 (.node 0x30c055215596780003a001e6 16199 (.node 0x30c04b5569427800035001e6 16293 .empty .empty) .empty) (.node 0x30c0555555427800035001e6 16179 (.node 0x30c0554b5542780003a001e6 16165 .empty .empty) .empty))))
private def branch12 : Index := (.node 0x780caa42ab543c9006a5 16223 branch10 branch11)
private def branch13 : Index := (.node 0x61eaaa42ab54f00001e5 16221 branch9 branch12)
private def branch14 : Index := (.node 0xff0154fd56580744 16214 branch6 branch13)
private def index : Index := branch14

private theorem incidence : coverTest (Archive.basis 2 121) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 121)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 121) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart121

namespace Levine.LowStarRows.Chart122

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10907,10913,10965,10991,11543,11565,11609,11619,13065,13107,13127,13181,13445,13503,13515,13553,19205,19263,19275,19313,19593,19635,19655,19709,21143,21165,21209,21219,21787,21793,21845,21871]
  | 1 => [58,78,1974,1986,6546,6630,7710,7786,24990,25066,26130,26214,30774,30786,32698,32718]
  | 2 => [116,1932,6620,7716,24996,26204,30732,32756]
  | 3 => [2040,6568,26152,30840]
  | 4 => [7760,25040]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc33d4ab56b19e504 17463 (.node 0x1ffd259fb4cb3 16988 (.node 0x1ff3a59fb4f13 16562 (.node 0x1feeaaaaaaef3 17458 (.node 0x1feea67eb3473 16494 (.node 0x1feea663b37d3 16504 .empty .empty) .empty) (.node 0x1feeaab7aad53 17458 .empty .empty)) (.node 0x1ff3a659b37d3 17463 (.node 0x1ff3a5b8b4bf3 16538 .empty .empty) (.node 0x1ff3a67eb3333 17463 .empty .empty))) (.node 0xc33d2c15a789e6a4 16558 (.node 0x1ffd2a8daaef3 16402 (.node 0x1ffd25a5b4bf3 16988 .empty .empty) (.node 0x1ffd2ab7aa9b3 16363 .empty .empty)) (.node 0xc33d2dc5a429e6a4 16528 (.node 0xc33d2d2da789e244 17458 .empty .empty) (.node 0xc33d2dc5a659e244 17458 .empty .empty)))) (.node 0xc3492d2da5f9e504 16534 (.node 0xc33d54855779e504 16405 (.node 0xc33d4b8d6ac9e244 16433 (.node 0xc33d4b8d6969e504 17463 (.node 0xc33d4b656b19e244 16443 .empty .empty) .empty) (.node 0xc33d548556a9e6a4 16988 .empty .empty)) (.node 0xc33d55bd5509e504 16386 (.node 0xc33d55555509e6a4 16988 .empty .empty) (.node 0xc3492cfda659e504 16547 .empty .empty))) (.node 0xc3494b6568b9e6a4 16412 (.node 0xc3492dc5a659e1e4 17458 (.node 0xc3492d2da789e1e4 17458 .empty .empty) (.node 0xc3494a5d6ac9e6a4 16426 .empty .empty)) (.node 0xc3494b8d6ac9e1e4 16432 (.node 0xc3494b656b19e1e4 16442 .empty .empty) (.node 0xc349546d56a9e6a4 16388 .empty .empty)))))
private def branch1 : Index := (.node 0xc3d52cfda429e504 16511 (.node 0xc3a14ab56b19e1e4 17463 (.node 0xc3a12cfda659e244 16546 (.node 0xc3a12c15a5f9e6a4 16530 (.node 0xc34955bd54d9e504 16362 (.node 0xc349555554d9e6a4 16358 .empty .empty) .empty) (.node 0xc3a12cfda429e6a4 16510 .empty .empty)) (.node 0xc3a14a5d6969e6a4 16419 (.node 0xc3a12d2da5f9e244 16533 .empty .empty) (.node 0xc3a14ab568b9e6a4 16409 .empty .empty))) (.node 0xc3a155bd54d9e244 16361 (.node 0xc3a1546d5779e244 16400 (.node 0xc3a14b8d6969e1e4 17463 .empty .empty) (.node 0xc3a154855779e1e4 16404 .empty .empty)) (.node 0xc3d52c15a5f9e504 16531 (.node 0xc3a155bd5509e1e4 16385 .empty .empty) (.node 0xc3d52c15a789e1e4 16557 .empty .empty)))) (.node 0xc3d5555554d9e244 16359 (.node 0xc3d54ab568b9e504 16410 (.node 0xc3d54a5d6969e504 16420 (.node 0xc3d52dc5a429e1e4 16527 .empty .empty) (.node 0xc3d54a5d6ac9e244 16427 .empty .empty)) (.node 0xc3d5546d56a9e244 16389 (.node 0xc3d54b6568b9e244 16413 .empty .empty) (.node 0xc3d5548556a9e1e4 16988 .empty .empty))) (.node 0xcc2533f598499e64 16468 (.node 0xcc2532259be99e64 16498 (.node 0xc3d555555509e1e4 16988 .empty .empty) (.node 0xcc25331d9be99a84 16503 .empty .empty)) (.node 0xcc254ab56ac99e64 16988 (.node 0xcc2533f59a399a84 16493 .empty .empty) (.node 0xcc254ab56b199dc4 16440 .empty .empty)))))
private def branch2 : Index := (.node 0xc349546d5779e504 16401 branch0 branch1)
private def branch3 : Index := (.node 0xcc5155bd56a99924 16397 (.node 0xcc5133f59a399924 16492 (.node 0xcc2555bd56a99a84 16398 (.node 0xcc25555557799a84 16408 (.node 0xcc25548557799dc4 16406 (.node 0xcc254b8d69699dc4 16424 .empty .empty) .empty) (.node 0xcc2555bd55099dc4 16387 .empty .empty)) (.node 0xcc51331d99999dc4 16476 (.node 0xcc5132cd9a399dc4 16489 .empty .empty) (.node 0xcc51331d9be99924 16502 .empty .empty))) (.node 0xcc514b8d68b99dc4 16416 (.node 0xcc514a5d6b199dc4 16436 (.node 0xcc514a5d6ac99e64 16425 .empty .empty) (.node 0xcc514b6568b99e64 16411 .empty .empty)) (.node 0xcc51555554d99e64 17463 (.node 0xcc51546d56a99e64 17463 .empty .empty) (.node 0xcc51555557799924 16407 .empty .empty)))) (.node 0xccb94b8d69699924 16423 (.node 0xccb9331d99999a84 16477 (.node 0xccb932cd98499e64 17458 (.node 0xccb9322599999e64 17458 .empty .empty) (.node 0xccb932cd9a399a84 16490 .empty .empty)) (.node 0xccb94ab56b199924 16439 (.node 0xccb94a5d6b199a84 16437 .empty .empty) (.node 0xccb94b8d68b99a84 16417 .empty .empty))) (.node 0xccb955bd55099924 16384 (.node 0xccb9548554d99e64 16354 (.node 0xccb9546d55099e64 16369 .empty .empty) (.node 0xccb9548557799924 16403 .empty .empty)) (.node 0xcccd32259be99924 16497 (.node 0xcccd322599999dc4 17458 .empty .empty) (.node 0xcccd32cd98499dc4 17458 .empty .empty)))))
private def branch4 : Index := (.node 0xf0194a5d6b187f84 16438 (.node 0xf0192cfda7887c24 16560 (.node 0xcccd546d55099dc4 16370 (.node 0xcccd4b6568b99a84 16414 (.node 0xcccd4ab56ac99924 16988 (.node 0xcccd4a5d6ac99a84 16428 .empty .empty) .empty) (.node 0xcccd4b6569699924 16988 .empty .empty)) (.node 0xcccd548554d99dc4 16355 (.node 0xcccd546d56a99a84 17463 .empty .empty) (.node 0xcccd555554d99a84 17463 .empty .empty))) (.node 0xf01932cd9a387f84 16988 (.node 0xf0192dc5a5f87c24 16536 (.node 0xf0192d2da7887b64 16563 .empty .empty) (.node 0xf0192dc5a6587b64 16548 .empty .empty)) (.node 0xf019331d99987f84 16988 (.node 0xf01932cd9be87c24 16499 .empty .empty) (.node 0xf01933f599987c24 16478 .empty .empty)))) (.node 0xf06d32259a387f84 16487 (.node 0xf06d2c15a6587f84 17463 (.node 0xf0194b8d68b87f84 16418 (.node 0xf0194b656b187b64 16441 .empty .empty) (.node 0xf0194b8d6ac87b64 16431 .empty .empty)) (.node 0xf06d2d2da78878c4 16564 (.node 0xf06d2d2da4287f84 17463 .empty .empty) (.node 0xf06d2dc5a65878c4 16549 .empty .empty))) (.node 0xf06d4ab56ac87c24 16430 (.node 0xf06d331d98487f84 16463 (.node 0xf06d32259be87c24 16496 .empty .empty) (.node 0xf06d33f598487c24 16466 .empty .empty)) (.node 0xf06d4b656b1878c4 16444 (.node 0xf06d4b6569687c24 16422 .empty .empty) (.node 0xf06d4b8d6ac878c4 16434 .empty .empty)))))
private def branch5 : Index := (.node 0xcccd33f598499924 16467 branch3 branch4)
private def branch6 : Index := (.node 0xcc254b6569699e64 16988 branch2 branch5)
private def branch7 : Index := (.node 0xf0f132cd9a3878c4 16988 (.node 0xf0854ab568b87f84 17458 (.node 0xf08532cd9be878c4 16500 (.node 0xf0852dc5a5f878c4 16537 (.node 0xf0852cfda78878c4 16561 (.node 0xf0852cfda4287f84 16512 .empty .empty) .empty) (.node 0xf08532259be87b64 16495 .empty .empty)) (.node 0xf08533f5999878c4 16479 (.node 0xf08533f598487b64 16465 .empty .empty) (.node 0xf0854a5d69687f84 17458 .empty .empty))) (.node 0xf0f12c15a6587b64 17463 (.node 0xf0854b6569687b64 16421 (.node 0xf0854ab56ac87b64 16429 .empty .empty) (.node 0xf0f12c15a5f87c24 16529 .empty .empty)) (.node 0xf0f12d2da4287b64 17463 (.node 0xf0f12cfda4287c24 16509 .empty .empty) (.node 0xf0f132259a387b64 16484 .empty .empty)))) (.node 0xff012cfda78804e4 16559 (.node 0xf0f14a5d6b1878c4 16435 (.node 0xf0f1331d999878c4 16988 (.node 0xf0f1331d98487b64 16460 .empty .empty) (.node 0xf0f14a5d69687c24 17458 .empty .empty)) (.node 0xf0f14b8d68b878c4 16415 (.node 0xf0f14ab568b87c24 17458 .empty .empty) (.node 0xff012cfda6580744 16988 .empty .empty))) (.node 0xff01331d9be803a4 16501 (.node 0xff012dc5a5f804e4 16535 (.node 0xff012d2da5f80744 16988 .empty .empty) (.node 0xff0132cd9be804e4 17463 .empty .empty)) (.node 0xff0133f59a3803a4 16491 (.node 0xff0133f5999804e4 17463 .empty .empty) (.node 0xff01546d57780744 16399 .empty .empty)))))
private def branch8 : Index := (.node 0xff9d548556a803a4 16393 (.node 0xff75548556a804e4 16396 (.node 0xff752d2da4280744 16519 (.node 0xff752c15a6580744 16545 (.node 0xff0155bd56a803a4 17458 (.node 0xff0155bd54d80744 16360 .empty .empty) .empty) (.node 0xff752c15a78804e4 16556 .empty .empty)) (.node 0xff7532259a380744 16488 (.node 0xff752dc5a42804e4 16526 .empty .empty) (.node 0xff75331d98480744 16464 .empty .empty))) (.node 0xff9d322599980744 16475 (.node 0xff9d2c15a78803a4 16553 (.node 0xff755555550804e4 16383 .empty .empty) (.node 0xff9d2dc5a42803a4 16523 .empty .empty)) (.node 0xff9d546d55080744 16372 (.node 0xff9d32cd98480744 16455 .empty .empty) (.node 0xff9d548554d80744 16357 .empty .empty)))) (.node 0xffe9546d550804e4 16367 (.node 0xffe93225999804e4 16472 (.node 0xffe92c15a65803a4 16542 (.node 0xff9d5555550803a4 16380 .empty .empty) (.node 0xffe92d2da42803a4 16516 .empty .empty)) (.node 0xffe932cd984804e4 16452 (.node 0xffe932259a3803a4 16483 .empty .empty) (.node 0xffe9331d984803a4 16459 .empty .empty))) (.node 0x61a49696d214f28003a5 16515 (.node 0x619eaa42aa84f28004e5 16375 (.node 0xffe9548554d804e4 16352 .empty .empty) (.node 0x61a4960ad32cf28003a5 16541 .empty .empty)) (.node 0x61a49912cd1cf28003a5 16482 (.node 0x61a49912ccccf28004e5 16471 .empty .empty) (.node 0x61a49966cc24f28004e5 16451 .empty .empty)))))
private def branch9 : Index := (.node 0xff015555577803a4 17458 branch7 branch8)
private def branch10 : Index := (.node 0x661296e2d214cd4004e5 16525 (.node 0x61d0998ecc24f12003a5 16457 (.node 0x61d09696d214f12003a5 16514 (.node 0x61d0960ad214f35003a5 16506 (.node 0x61a4aa42aa6cf28004e5 16351 (.node 0x61a4aa36aa84f28004e5 16366 .empty .empty) .empty) (.node 0x61d0960ad32cf12003a5 16540 .empty .empty)) (.node 0x61d09912cd1cf12003a5 16481 (.node 0x61d09912ccccf12004e5 16470 .empty .empty) (.node 0x61d09966cc24f12004e5 16450 .empty .empty))) (.node 0x61ea960ad214f28003a5 16507 (.node 0x61d0aa42aa6cf12004e5 16350 (.node 0x61d0aa36aa84f12004e5 16365 .empty .empty) (.node 0x61d0aa42aa84f0f004e5 16374 .empty .empty)) (.node 0x6612960ad3c4cd4004e5 16555 (.node 0x6612960ad32ccd400745 16544 .empty .empty) (.node 0x66129696d214cd400745 16518 .empty .empty)))) (.node 0x6628960ad3c4cc9004e5 16554 (.node 0x6612aa42aa84cee004e5 16376 (.node 0x66129912cd1ccd400745 16486 (.node 0x66129912cc24cf300745 16448 .empty .empty) (.node 0x6612998ecc24cd400745 16462 .empty .empty)) (.node 0x6612aaaaaa84cd4004e5 16382 (.node 0x6612aa42ab54cd4004e5 16395 .empty .empty) (.node 0x6628960ad32ccc900745 16543 .empty .empty))) (.node 0x6628998ecc24cc900745 16461 (.node 0x662896e2d214cc9004e5 16524 (.node 0x66289696d214cc900745 16517 .empty .empty) (.node 0x66289912cd1ccc900745 16485 .empty .empty)) (.node 0x6628aaaaaa84cc9004e5 16381 (.node 0x6628aa42ab54cc9004e5 16394 .empty .empty) (.node 0x665caa42aa84cc9004e5 16373 .empty .empty)))))
private def branch11 : Index := (.node 0x7842aa42aa6c3c600745 16356 (.node 0x78369912cc243e100745 16446 (.node 0x780caa36aa843e100745 16368 (.node 0x780c9912cccc3e100745 16473 (.node 0x780c96e2d2143e1003a5 16521 (.node 0x780c960ad3c43e1003a5 16551 .empty .empty) .empty) (.node 0x780c9966cc243e100745 16453 .empty .empty)) (.node 0x780caa42ab543e1003a5 16391 (.node 0x780caa42aa6c3e100745 16353 .empty .empty) (.node 0x780caaaaaa843e1003a5 16378 .empty .empty))) (.node 0x78429912cc243db00745 16445 (.node 0x7842960ad3c43c6003a5 16552 (.node 0x7842960ad2143fc003a5 16508 .empty .empty) (.node 0x784296e2d2143c6003a5 16522 .empty .empty)) (.node 0x78429966cc243c600745 16454 (.node 0x78429912cccc3c600745 16474 .empty .empty) (.node 0x7842aa36aa843c600745 16371 .empty .empty)))) (.node 0x7f809912cccc03a004e5 16469 (.node 0x7f80960ad32c03a003a5 16539 (.node 0x7842aaaaaa843c6003a5 16379 (.node 0x7842aa42ab543c6003a5 16392 .empty .empty) (.node 0x7878960ad2143e1003a5 16505 .empty .empty)) (.node 0x7f809696d21403a003a5 16513 (.node 0x7f80960ad3c4027003a5 16550 .empty .empty) (.node 0x7f8096e2d214027003a5 16520 .empty .empty))) (.node 0x7f80aa36aa8403a004e5 16364 (.node 0x7f809966cc2403a004e5 16449 (.node 0x7f809912cd1c03a003a5 16480 .empty .empty) (.node 0x7f80998ecc2403a003a5 16456 .empty .empty)) (.node 0x7f80aa42ab54027003a5 16390 (.node 0x7f80aa42aa6c03a004e5 16349 .empty .empty) (.node 0x7f80aaaaaa84027003a5 16377 .empty .empty)))))
private def branch12 : Index := (.node 0x66669912cc24cc900745 16447 branch10 branch11)
private def branch13 : Index := (.node 0x61a4998ecc24f28003a5 16458 branch9 branch12)
private def branch14 : Index := (.node 0xf0852c15a5f87f84 16532 branch6 branch13)
private def index : Index := branch14

private theorem incidence : coverTest (Archive.basis 2 122) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 122)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 122) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart122

namespace Levine.LowStarRows.Chart123

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [2995,3015,3135,3147,4641,4693,5549,5593,10913,10965,11565,11609,13107,13127,13503,13515,19263,19275,19635,19655,21165,21209,21793,21845,27181,27225,28065,28117,29631,29643,29747,29767]
  | 1 => [6546,6630,7710,7786,8466,8550,9886,9962,22814,22890,24210,24294,24990,25066,26130,26214]
  | 2 => [116,1932,14580,16140,16524,18292,30732,32756]
  | 3 => [2040,16248,16632,30840]
  | 7 => [14464,32640]
  | 8 => [18176]
  | _ => []

private def branch0 : Index := (.node 0x96971c01c7a34bf4 16677 (.node 0x1ffd25a5b4bf3 16988 (.node 0x1ceff6ea9e6a3 16702 (.node 0x1cefef732d593 16669 (.node 0x1cefe663bf783 16694 .empty .empty) .empty) (.node 0x1ffd259fb4cb3 16988 .empty .empty)) (.node 0x967f1c01c7a34cb4 16681 (.node 0x1ffd39e58c3f3 16590 (.node 0x1ffd39df8c4b3 16615 .empty .empty) .empty) (.node 0x967f1dd1c4034cb4 16682 .empty .empty))) (.node 0x998f03e1f8633334 16670 (.node 0x996703e1f8633474 16673 (.node 0x99670231fbc33474 16674 (.node 0x96971dd1c4034bf4 16678 .empty .empty) .empty) (.node 0x998f0231fbc33334 16671 .empty .empty)) (.node 0xaa432d2dc7a269e4 16688 (.node 0xa5b332cdf8621664 16691 (.node 0xa55b331dfbc21124 16693 .empty .empty) .empty) (.node 0xaaab2cfdc4026ea4 16685 .empty .empty))))
private def branch1 : Index := (.node 0xb23d1dd1a65aaa14 16652 branch0 (.node 0xbdcd4ab56aca1124 16667 (.node 0xb2d55555550a69e4 16654 (.node 0xb2d51c01a5faad54 16657 (.node 0xb23d5555550a6ea4 16655 (.node 0xb23d548556aa6ea4 16660 .empty .empty) .empty) (.node 0xb2d5548556aa69e4 16659 .empty .empty)) (.node 0xbd254b65696a1664 16664 (.node 0xbd254ab56aca1664 16668 (.node 0xbd2503e19a3ad2d4 16662 .empty .empty) .empty) (.node 0xbdcd0231999ad594 16666 .empty .empty))) (.node 0xc33d7b996ac92214 16620 (.node 0xc33d548556a9e6a4 16988 (.node 0xc33d331dfbc12214 16625 (.node 0xbdcd4b65696a1124 16663 .empty .empty) .empty) (.node 0xc33d55555509e6a4 16988 .empty .empty)) (.node 0xc3d5548556a9e1e4 16988 (.node 0xc3d532cdf8612554 16632 .empty .empty) (.node 0xc3d555555509e1e4 16988 .empty .empty)))))
private def branch2 : Index := (.node 0xd45b555537519924 16698 (.node 0xcccd2cfdc4015d94 16646 (.node 0xcc254b6569699e64 16988 (.node 0xcc254ab56ac99e64 16988 (.node 0xcc252d2dc7a15ad4 16640 .empty .empty) .empty) (.node 0xcc2565a956a95ad4 16638 .empty .empty)) (.node 0xcccd647955095d94 16645 (.node 0xcccd4b6569699924 16988 (.node 0xcccd4ab56ac99924 16988 .empty .empty) .empty) (.node 0xd45b1dd1a6599924 16684 .empty .empty))) (.node 0xd4b31c01a5f99e64 16679 (.node 0xd45b9848cf315d94 16648 (.node 0xd45b7b9908915d94 16649 (.node 0xd45b7a490b315d94 16650 .empty .empty) .empty) (.node 0xd45b9998cc915d94 16647 .empty .empty)) (.node 0xd4b37b9908915ad4 16643 (.node 0xd4b37a490b315ad4 16644 (.node 0xd4b3548534f19e64 16697 .empty .empty) .empty) (.node 0xd4b39848cf315ad4 16642 .empty .empty))))
private def branch3 : Index := (.node 0xd4b39998cc915ad4 16641 branch2 (.node 0xdbab65a934f12214 16629 (.node 0xdb438678f3512554 16635 (.node 0xdb43647937512554 16637 (.node 0xdb434b650b31e1e4 16696 (.node 0xdb4303e19a39e1e4 16675 .empty .empty) .empty) (.node 0xdb4365a934f12554 16636 .empty .empty)) (.node 0xdbab4ab50891e6a4 16695 (.node 0xdbab02319999e6a4 16672 (.node 0xdb4387a8f0f12554 16633 .empty .empty) .empty) (.node 0xdbab647937512214 16630 .empty .empty))) (.node 0xe7971c01c7a0c3f4 16588 (.node 0xe77f1c01c7a0c4b4 16613 (.node 0xdbab87a8f0f12214 16626 (.node 0xdbab8678f3512214 16628 .empty .empty) .empty) (.node 0xe77f1dd1c400c4b4 16614 .empty .empty)) (.node 0xe79732cdf8600744 16692 (.node 0xe7971dd1c400c3f4 16589 .empty .empty) (.node 0xe7977a4969680744 16665 .empty .empty)))))
private def branch4 : Index := (.node 0xc3d57a4969692554 16631 branch1 branch3)
private def branch5 : Index := (.node 0xe88fa8b4cc907f84 16699 (.node 0xe867a964cf3078c4 16700 (.node 0xe8672d2dc7a078c4 16690 (.node 0xe86703e1f860bc74 16577 (.node 0xe8670231fbc0bc74 16578 .empty .empty) .empty) (.node 0xe86765a956a878c4 16661 .empty .empty)) (.node 0xe88f2cfdc4007f84 16686 (.node 0xe88f03e1f860bb34 16570 (.node 0xe88f0231fbc0bb34 16571 .empty .empty) .empty) (.node 0xe88f647955087f84 16656 .empty .empty))) (.node 0xf0199998aec8bb34 16565 (.node 0xf019331d99987f84 16988 (.node 0xf01932cd9a387f84 16988 (.node 0xf0191dd1a658bb34 16567 .empty .empty) .empty) (.node 0xf01955553750bb34 16568 .empty .empty)) (.node 0xf0f11c01a5f8bc74 16574 (.node 0xf019d11c5d987f84 16572 (.node 0xf019d0cc5e387f84 16579 .empty .empty) .empty) (.node 0xf0f132cd9a3878c4 16988 .empty .empty))))
private def branch6 : Index := (.node 0xf0f1331d999878c4 16988 branch5 (.node 0xff01cefc62580744 16612 (.node 0xff0103e19a38c3f4 16583 (.node 0xf0f1d0cc5e3878c4 16576 (.node 0xf0f19848ad68bc74 16573 (.node 0xf0f1548534f0bc74 16575 .empty .empty) .empty) (.node 0xf0f1d11c5d9878c4 16569 .empty .empty)) (.node 0xff014b650b30c3f4 16585 (.node 0xff012d2da5f80744 16988 (.node 0xff012cfda6580744 16988 .empty .empty) .empty) (.node 0xff0187a892a8c3f4 16581 .empty .empty))) (.node 0x47008118e3d19998c4b5 16603 (.node 0xffe94ab50890c4b4 16610 (.node 0xffe902319998c4b4 16605 (.node 0xff01cf2c61f80744 16587 .empty .empty) .empty) (.node 0xffe986789108c4b4 16600 .empty .empty)) (.node 0x47748118e2019998c4b5 16604 (.node 0x470081f0e2019a38c3f5 16582 .empty .empty) (.node 0x4b3f8e00e201a6580745 16680 .empty .empty)))))
private def branch7 : Index := (.node 0x6da181188448f3512555 16634 (.node 0x5e928118b5650b312215 16619 (.node 0x52d98e00e2010b30c3f5 16584 (.node 0x52ad8e00e3d10890c4b5 16608 (.node 0x4cc781f0fc3108912215 16622 (.node 0x4cc78118fde108912215 16623 .empty .empty) .empty) (.node 0x52ad8ee8e2010890c4b5 16609 .empty .empty)) (.node 0x55558118aa850891e6a5 16653 (.node 0x55219696e20134f00745 16687 (.node 0x55218118ab550891e6a5 16658 .empty .empty) .empty) (.node 0x591e8e00d32d55080745 16651 .empty .empty))) (.node 0x66128118b564cf312215 16617 (.node 0x619e8ee8e2009108c4b5 16599 (.node 0x619e8e00e3d09108c4b5 16598 (.node 0x5ee68118b56508912215 16618 .empty .empty) .empty) (.node 0x61ea8e00e20092a8c3f5 16580 .empty .empty)) (.node 0x66668118b564cc912215 16616 (.node 0x66129696e200ad680745 16639 .empty .empty) (.node 0x6a2d8e00d32ccc900745 16683 .empty .empty)))) (.node 0x7f80c33c488462580745 16597 (.node 0x780c8e00d32c5d980745 16566 (.node 0x73cb8e00e20061f80745 16586 (.node 0x73bf8e00e20062580745 16611 (.node 0x6dd581188448f3512215 16627 .empty .empty) .empty) (.node 0x74339696e2003c600745 16689 .empty .empty)) (.node 0x7f808118cccc62580745 16602 (.node 0x7878998e8448910878c5 16621 (.node 0x780c998e844891087f85 16624 .empty .empty) .empty) (.node 0x7f80a55a844862580745 16607 .empty .empty))) (.node 0x2956c7007100844862580746 16606 (.node 0x2380408c71e884489108c4b6 16593 (.node 0x2380408c7100cccc62580746 16601 (.node 0x7ff4811884489108c4b5 16595 .empty .empty) .empty) (.node 0x23ba408c710084489108c4b6 16594 .empty .empty)) (.node 0x3fc0408c4224488462580746 16592 (.node 0x30cf47007100488462580746 16596 .empty .empty) (.node 0x11c0204638804224488462580747 16591 .empty .empty)))))
private def branch8 : Index := (.node 0x4b4b8e00e201a5f80745 16676 branch6 branch7)
private def branch9 : Index := (.node 0xe797b684f0f00744 16701 branch4 branch8)
private def index : Index := branch9

private theorem incidence : coverTest (Archive.basis 2 123) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 123)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 123) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart123

namespace Levine.LowStarRows.Chart124

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10417,10725,10965,11137,11385,11565,11805,12105,12291,12631,12903,13107,13515,13727,13999,14331,18555,18735,18975,19275,19635,19943,20183,20355,20681,20893,21165,21497,21505,21845,22117,22321]
  | 1 => [6322,6630,6870,7042,7290,7470,7710,8010,24778,24990,25262,25594,25602,25942,26214,26418]
  | 2 => [340,612,1436,1708,31020,31260,32228,32468]
  | 3 => [1224,2040,30840,31560]
  | 4 => [816,31920]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc55d55554589f4a4 16709 (.node 0xc1955cc56969ad64 16744 (.node 0x1fb52497b7fb3 16799 (.node 0x1e8726f3b7fb3 16801 (.node 0x1e4b276bb7fb3 16802 .empty .empty) (.node 0x1f79250fb7fb3 16800 .empty .empty)) (.node 0xc1955cc556a9d2e4 16722 (.node 0xc1955cc54f29e1e4 16716 .empty .empty) .empty)) (.node 0xc33d59955c09c7a4 16730 (.node 0xc33d59954589f4a4 16710 (.node 0xc1955cc570e99e64 16750 .empty .empty) .empty) (.node 0xc33d59957a498b24 16758 (.node 0xc33d599563c9b824 16738 .empty .empty) .empty))) (.node 0xc7f5500570e99e64 16749 (.node 0xc7f550054f29e1e4 16715 (.node 0xc55d555563c9b824 16737 (.node 0xc55d55555c09c7a4 16729 .empty .empty) (.node 0xc55d55557a498b24 16757 .empty .empty)) (.node 0xc7f550056969ad64 16743 (.node 0xc7f5500556a9d2e4 16721 .empty .empty) .empty)) (.node 0xc8054fe56969ad64 16741 (.node 0xc8054fe556a9d2e4 16719 (.node 0xc8054fe54f29e1e4 16713 .empty .empty) .empty) (.node 0xcaad4ab54589f4a4 16706 (.node 0xc8054fe570e99e64 16747 .empty .empty) .empty))))
private def branch1 : Index := (.node 0xf0f13e0dacf82644 16794 (.node 0xce6543254f29e1e4 16712 (.node 0xcccd46755c09c7a4 16724 (.node 0xcaad4ab57a498b24 16754 (.node 0xcaad4ab563c9b824 16734 .empty .empty) (.node 0xcccd46754589f4a4 16704 .empty .empty)) (.node 0xcccd46757a498b24 16752 (.node 0xcccd467563c9b824 16732 .empty .empty) .empty)) (.node 0xce65432570e99e64 16746 (.node 0xce6543256969ad64 16740 (.node 0xce65432556a9d2e4 16718 .empty .empty) .empty) (.node 0xf0f13e0d933859c4 16782 (.node 0xf0f13e0d8ab86ac4 16778 .empty .empty) .empty))) (.node 0xf439379d99984c84 16785 (.node 0xf2593b5d99984c84 16786 (.node 0xf2593b5d80187f84 16772 (.node 0xf0f13e0db5781544 16798 .empty .empty) .empty) (.node 0xf439379d80187f84 16770 (.node 0xf2593b5da6583304 16790 .empty .empty) .empty)) (.node 0xf69132cd933859c4 16781 (.node 0xf69132cd8ab86ac4 16777 (.node 0xf439379da6583304 16789 .empty .empty) .empty) (.node 0xf69132cdb5781544 16797 (.node 0xf69132cdacf82644 16793 .empty .empty) .empty))))
private def branch2 : Index := (.node 0xcaad4ab55c09c7a4 16726 branch0 branch1)
private def branch3 : Index := (.node 0xff0121edb5781544 16795 (.node 0xfda924bd80187f84 16762 (.node 0xfbc9287d80187f84 16764 (.node 0xf9612d2dacf82644 16792 (.node 0xf9612d2d933859c4 16780 .empty .empty) (.node 0xf9612d2db5781544 16796 .empty .empty)) (.node 0xfbc9287da6583304 16788 (.node 0xfbc9287d99984c84 16784 .empty .empty) .empty)) (.node 0xff0121ed8ab86ac4 16775 (.node 0xfda924bda6583304 16787 (.node 0xfda924bd99984c84 16783 .empty .empty) .empty) (.node 0xff0121edacf82644 16791 (.node 0xff0121ed933859c4 16779 .empty .empty) .empty))) (.node 0x619ea802ae04e3d02645 16727 (.node 0x60caa802b4b4d6b03305 16742 (.node 0x60caa802ab54e9703305 16720 (.node 0x60caa802a794f0f03305 16714 .empty .empty) .empty) (.node 0x619ea802a2c4fa502645 16707 (.node 0x60caa802b874cf303305 16748 .empty .empty) .empty)) (.node 0x62aea802a2c4fa501545 16708 (.node 0x619ea802bd24c5902645 16755 (.node 0x619ea802b1e4dc102645 16735 .empty .empty) .empty) (.node 0x62aea802b1e4dc101545 16736 (.node 0x62aea802ae04e3d01545 16728 .empty .empty) .empty))))
private def branch4 : Index := (.node 0x78789f06c00c2ce02645 16774 (.node 0x6402a33ab1e4dc102645 16731 (.node 0x6402a192b874cf303305 16745 (.node 0x6402a192ab54e9703305 16717 (.node 0x6402a192a794f0f03305 16711 .empty .empty) (.node 0x6402a192b4b4d6b03305 16739 .empty .empty)) (.node 0x6402a33aae04e3d02645 16723 (.node 0x6402a33aa2c4fa502645 16703 .empty .empty) .empty)) (.node 0x6402a55aae04e3d01545 16725 (.node 0x6402a55aa2c4fa501545 16705 (.node 0x6402a33abd24c5902645 16751 .empty .empty) .empty) (.node 0x6402a55abd24c5901545 16753 (.node 0x6402a55ab1e4dc101545 16733 .empty .empty) .empty))) (.node 0x7cb09696c00c2ce02645 16766 (.node 0x7a1c9bcec00c26403305 16769 (.node 0x792c9daec00c26403305 16771 (.node 0x78789f06c00c35601545 16773 .empty .empty) .empty) (.node 0x7b489966c00c35601545 16767 (.node 0x7b489966c00c2ce02645 16768 .empty .empty) .empty)) (.node 0x7ed4925ec00c26403305 16761 (.node 0x7de4943ec00c26403305 16763 (.node 0x7cb09696c00c35601545 16765 .empty .empty) .empty) (.node 0x7f8090f6c00c35601545 16759 (.node 0x7f8090f6c00c2ce02645 16760 .empty .empty) .empty))))
private def branch5 : Index := (.node 0x62aea802bd24c5901545 16756 branch3 branch4)
private def branch6 : Index := (.node 0xf9612d2d8ab86ac4 16776 branch2 branch5)
private def index : Index := branch6

private theorem incidence : coverTest (Archive.basis 2 124) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 124)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 124) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart124

namespace Levine.LowStarRows.Chart125

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10269,10569,10965,11137,11385,11565,11953,12261,12463,12795,12903,13107,13515,13727,13827,14167,18647,18819,18975,19275,19635,19943,20091,20271,20581,20785,21165,21497,21505,21845,22217,22429]
  | 1 => [6322,6630,6778,6958,7382,7554,7710,8010,24778,24990,25090,25430,25774,26106,26214,26418]
  | 2 => [340,924,1124,1708,31020,31716,31772,32468]
  | 3 => [712,2040,30840,32072]
  | 4 => [1328,31408]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xce655b2540e99e64 16814 (.node 0xc6ad4ab563c9d824 16836 (.node 0xc33d41957589f4a4 16846 (.node 0xc19544c57f29e1e4 16849 (.node 0x1fb52797b1fb3 16854 (.node 0x1ef9273db59f3 16864 .empty .empty) .empty) (.node 0xc19555557589b2e4 16848 .empty .empty)) (.node 0xc4054fe56969cd64 16840 (.node 0xc33d50057f29a7a4 16850 .empty .empty) (.node 0xc4055e7563c99e64 16838 .empty .empty))) (.node 0xcbf5500556a9b2e4 16827 (.node 0xc95d55555c09a7a4 16833 (.node 0xc95d44c556a9f4a4 16825 (.node 0xc6ad5b2569698b24 16845 .empty .empty) .empty) (.node 0xcbf541955c09e1e4 16829 .empty .empty)) (.node 0xcccd5e754a498b24 16824 (.node 0xcccd4fe540e9d824 16809 .empty .empty) (.node 0xce654ab54a49cd64 16817 .empty .empty)))) (.node 0xf839379d99982c84 16860 (.node 0xf5612d2dacf84644 16863 (.node 0xf259235db0187f84 16866 (.node 0xf0f1379db01839c4 16870 (.node 0xf0f1260dbab86ac4 16871 .empty .empty) .empty) (.node 0xf25932cdbab82c84 16872 .empty .empty)) (.node 0xf7c9287da6585304 16861 (.node 0xf5613cbda6581544 16862 .empty .empty) (.node 0xf839260d93387f84 16856 .empty .empty))) (.node 0xff0139ed85781544 16852 (.node 0xfda92d2d85785304 16851 (.node 0xfa9132cd933839c4 16857 (.node 0xfa91235d99986ac4 16858 .empty .empty) .empty) (.node 0xff01287d8fd84644 16853 .empty .empty)) (.node 0x60caa262ae04f0f04645 16830 (.node 0x60caa0caae04f0f05305 16828 .empty .empty) (.node 0x60caa802ab54d9705305 16826 .empty .empty)))))
private def branch1 : Index := (.node 0x64aea802ae04d3d01545 16832 (.node 0x6202a802a074cf307f85 16811 (.node 0x6202a262b4b4e6b02c85 16839 (.node 0x6202a0cab1e4ec1039c5 16834 (.node 0x6202a0caa074ec107f85 16804 (.node 0x619ea802ae04d3d04645 16831 .empty .empty) .empty) (.node 0x6202a262a524e6b06ac5 16815 .empty .empty)) (.node 0x6202a55ab1e4ec101545 16835 (.node 0x6202a55aa524e6b05305 16816 .empty .empty) (.node 0x6202a7f2a074ec104645 16808 .empty .empty))) (.node 0x6202ad92b4b4c5901545 16844 (.node 0x6202aaaab4b4c5902c85 16843 (.node 0x6202aaaaa524c5906ac5 16822 (.node 0x6202a802b1e4cf3039c5 16837 .empty .empty) .empty) (.node 0x6202ad92a074cf305305 16813 .empty .empty)) (.node 0x6356a802a524c5906ac5 16820 (.node 0x6202af3aa524c5904645 16823 .empty .empty) (.node 0x6356a802b4b4c5902c85 16842 .empty .empty)))) (.node 0x7c1c9306c99c29802c85 16855 (.node 0x78789306d80c232039c5 16868 (.node 0x6732a0caa074ec102c85 16805 (.node 0x6666a802a524c59039c5 16821 (.node 0x6666a262a074ec102c85 16807 .empty .empty) .empty) (.node 0x6732a802a074cf302c85 16812 .empty .empty)) (.node 0x792c91aed80c29802c85 16865 (.node 0x78789306d80c35601545 16867 .empty .empty) (.node 0x792c9966d80c16401545 16869 .empty .empty))) (.node 0x31015401503a679829802c86 16810 (.node 0x31015065503a760829802c86 16803 (.node 0x7c1c9306cccc23202c85 16859 .empty .empty) (.node 0x31015131503a760823202c86 16806 .empty .empty)) (.node 0x31015401529262c835601546 16818 (.node 0x31015401529262c8232039c6 16819 .empty .empty) (.node 0x310154015a5a62c816401546 16841 .empty .empty)))))
private def branch2 : Index := (.node 0x60caa802bac4d9701545 16847 branch0 branch1)
private def index : Index := branch2

private theorem incidence : coverTest (Archive.basis 2 125) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 125)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 125) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart125

namespace Levine.LowStarRows.Chart126

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [8415,8587,9843,10023,10965,11137,11385,11565,12903,13107,13515,13727,14445,14649,16065,16277,16405,16705,18105,18413,18975,19275,19635,19943,21165,21497,21505,21845,22695,23027,24075,24415]
  | 1 => [2570,2910,3238,3570,6322,6630,7710,8010,24778,24990,26214,26418,29298,29478,29918,30090]
  | 2 => [340,1708,5100,5140,27540,27756,31020,32468]
  | 3 => [2040,4792,27960,30840]
  | 6 => [5440,27328]
  | 7 => [32640]
  | _ => []

private def index : Index := .empty

private theorem incidence : coverTest (Archive.basis 2 126) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 126)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 126) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart126

namespace Levine.LowStarRows.Chart127

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [8335,8667,9763,10103,10965,11137,11385,11565,12903,13107,13515,13727,14397,14697,16017,16325,16453,16657,18153,18365,18975,19275,19635,19943,21165,21497,21505,21845,22775,22947,24155,24335]
  | 1 => [2650,2830,3318,3490,6322,6630,7710,8010,24778,24990,26214,26418,29218,29558,29838,30170]
  | 2 => [340,1708,5052,5188,27588,27708,31020,32468]
  | 3 => [2040,4840,28008,30840]
  | 4 => [5392,27280]
  | 7 => [32640]
  | _ => []

private def index : Index := .empty

private theorem incidence : coverTest (Archive.basis 2 127) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 127)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 127) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart127

namespace Levine.LowStarRows.Chart128

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [2737,3045,3101,3401,4611,4951,5295,5627,10965,11137,11385,11565,12903,13107,13515,13727,18975,19275,19635,19943,21165,21497,21505,21845,27259,27439,27863,28035,29385,29597,29797,30001]
  | 1 => [6322,6630,7710,8010,14550,14722,15994,16174,16558,16890,17922,18262,24778,24990,26214,26418]
  | 2 => [340,1708,8292,10140,22556,24548,31020,32468]
  | 3 => [2040,9928,22856,30840]
  | 4 => [8496,24240]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc1955555f970ab14 16879 (.node 0xa80307e9f972ad54 16931 (.node 0x1fb5359795fb3 16929 (.node 0x1b35e9fcbf2e3 16965 (.node 0x1a9eeff2359f3 16950 .empty .empty) (.node 0x1ce766f3be7a3 16962 .empty .empty)) (.node 0xa7f31809c6b2d2d4 16940 (.node 0xa55b1d59cc12c794 16938 .empty .empty) .empty)) (.node 0xb29132cd933a79c4 16943 (.node 0xb039379d999a6c84 16945 (.node 0xaaab02b9f3d2b814 16935 .empty .empty) .empty) (.node 0xbfc9287da65a1304 16947 (.node 0xbd612d2dacfa0644 16949 .empty .empty) .empty))) (.node 0xcccd60715c095fb4 16927 (.node 0xc33d7ac19338d494 16897 (.node 0xc1957f919998c1d4 16890 (.node 0xc1957ac169693574 16916 .empty .empty) (.node 0xc33d5005f3d0be54 16885 .empty .empty)) (.node 0xcccd4fe5cc10c1d4 16892 (.node 0xc33d7f9163c92034 16904 .empty .empty) .empty)) (.node 0xce656071a658be54 16882 (.node 0xce654ab5c6b0d494 16900 (.node 0xcccd6521acf8ab14 16876 .empty .empty) .empty) (.node 0xd4f750053ce19e64 16967 (.node 0xce65652156a94af4 16920 .empty .empty) .empty))))
private def branch1 : Index := (.node 0xe73b180963c99e64 16939 (.node 0xdb074fe50321e1e4 16966 (.node 0xd9af4ab50981f4a4 16963 (.node 0xd65f555536418b24 16972 (.node 0xd65f5005c6b07f84 16970 .empty .empty) (.node 0xd65f7ac1a6581544 16948 .empty .empty)) (.node 0xdb074ab5f3d01544 16964 (.node 0xd9af652199986ac4 16946 .empty .empty) .empty)) (.node 0xe59332cdf9701544 16959 (.node 0xe5931d5969698b24 16942 (.node 0xdb07607193387f84 16944 .empty .empty) .empty) (.node 0xe5939cc8cf30c1d4 16894 (.node 0xe593379d0981e1e4 16961 .empty .empty) .empty))) (.node 0xe8cb8678fa50ab14 16880 (.node 0xe8cb07e95c09e1e4 16936 (.node 0xe73b9998c590d494 16902 (.node 0xe73b32cd0321f4a4 16960 .empty .empty) .empty) (.node 0xe8cb2d2d3ce18b24 16957 (.node 0xe8cb287dcc107f84 16953 .empty .empty) .empty)) (.node 0xea632d2dc6b06ac4 16958 (.node 0xea63287d36419e64 16954 (.node 0xea6302b956a9f4a4 16932 .empty .empty) .empty) (.node 0xf0f11809acf8be54 16883 (.node 0xea638328f0f0be54 16886 .empty .empty) .empty))))
private def branch2 : Index := (.node 0xd4f75555cc106ac4 16971 branch0 branch1)
private def branch3 : Index := (.node 0xff01a9eca5781544 16924 (.node 0xfda902b99998d494 16898 (.node 0xf2591d59a658ab14 16874 (.node 0xf0f1b60c9ab86ac4 16918 (.node 0xf0f1379d3ce12034 16909 .empty .empty) (.node 0xf259180956a95fb4 16925 .empty .empty)) (.node 0xf259b35c90187f84 16912 (.node 0xf25932cd36413574 16917 .empty .empty) .empty)) (.node 0xff0102b963c93574 16915 (.node 0xfda92d2d09814af4 16923 (.node 0xfda907e969692034 16905 .empty .empty) .empty) (.node 0xff01287d03215fb4 16928 (.node 0xff0107e99338c1d4 16889 .empty .empty) .empty))) (.node 0x540183f4ae050321e1e5 16933 (.node 0x53f98c04e6090320c1d5 16891 (.node 0x52ad8c04e60963c81545 16937 (.node 0x52ad8c04e3590980d495 16899 .empty .empty) .empty) (.node 0x5401815cf9e95c081545 16934 (.node 0x5401815cab550981f4a5 16930 .empty .empty) .empty)) (.node 0x540196969e7103218b25 16955 (.node 0x5401943ee60903207f85 16952 (.node 0x5401943e9b2109819e65 16951 .empty .empty) .empty) (.node 0x581c8c04ae0503215fb5 16926 (.node 0x54019696e35909806ac5 16956 .empty .empty) .empty))))
private def branch4 : Index := (.node 0x6cd7b29084c090186ac5 16911 (.node 0x60cabd60b4b490181545 16906 (.node 0x594899669e7103212035 16908 (.node 0x59488c04ab5509814af5 16919 (.node 0x581c9bce9b2109812035 16910 .empty .empty) (.node 0x59488c04d67d0320ab15 16875 .empty .empty)) (.node 0x60caa802fcb855881545 16878 (.node 0x60caa80284c0f0f0be55 16884 .empty .empty) .empty)) (.node 0x619ebd6081909018d495 16896 (.node 0x619ea8028190fa50ab15 16877 (.node 0x60cabfc884c09018c1d5 16888 .empty .empty) .empty) (.node 0x6b2fa8029b20c5901545 16969 (.node 0x6a7ba802e60835601545 16968 .empty .empty) .empty))) (.node 0x7878db06480c35601545 16913 (.node 0x72c98c04b4b4c5901545 16941 (.node 0x72c98c0484c0cf30c1d5 16893 (.node 0x6d83b038819090187f85 16914 .empty .empty) .empty) (.node 0x78788c04ae04a5781545 16921 (.node 0x739d8c048190c590d495 16901 .empty .empty) .empty)) (.node 0x7ed4815c84c09018d495 16895 (.node 0x792c99669b2090181545 16907 (.node 0x792c8c04d32c55881545 16873 .empty .empty) .empty) (.node 0x7f8083f481909018c1d5 16887 (.node 0x7f80815cb1e490181545 16903 .empty .empty) .empty))))
private def branch5 : Index := (.node 0x581c8c04d32d0980be55 16881 branch3 branch4)
private def branch6 : Index := (.node 0xf0f11d595c094af4 16922 branch2 branch5)
private def index : Index := branch6

private theorem incidence : coverTest (Archive.basis 2 128) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 128)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 128) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart128
