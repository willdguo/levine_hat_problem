import Levine.LowStarTable

namespace Levine.LowStarRows.Chart073

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10657,10741,10881,10965,11565,11641,11789,11865,12307,12359,13107,13159,13471,13515,14271,14315,18495,18539,19231,19275,19635,19687,20371,20423,20877,20953,21165,21241,21761,21845,22049,22133]
  | 1 => [6578,6630,6802,6854,7486,7530,7710,7754,24990,25034,25278,25322,25874,25926,26162,26214]
  | 2 => [84,884,1164,1964,30764,31500,31988,32724]
  | 3 => [1240,2040,30840,31576]
  | 5 => [800,31904]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc39559d570699b24 10367 (.node 0xc33d58856bc9ac64 10359 (.node 0x1ff5241fb7eb3 10433 (.node 0x1f3d258fb7eb3 10435 (.node 0x1ed62673b7bf3 10431 (.node 0x1e1e27e3b7bf3 17036 .empty .empty) .empty) (.node 0x1f3d25a5b7bf3 17036 .empty .empty)) (.node 0xc33d58854fa9e4a4 10331 (.node 0x1ff52435b7bf3 10429 .empty .empty) (.node 0xc33d588556a9d6a4 17036 .empty .empty))) (.node 0xc395588556a9d3e4 10347 (.node 0xc33d59d55409d6a4 10343 (.node 0xc33d59d54d09e4a4 10325 (.node 0xc33d588572c99e64 17036 .empty .empty) .empty) (.node 0xc39558854fa9e1e4 10330 .empty .empty)) (.node 0xc39559d55409d3e4 10342 (.node 0xc39559d54d09e1e4 10324 .empty .empty) (.node 0xc39559d56969a924 10353 .empty .empty)))) (.node 0xc5d555554d09e1e4 17036 (.node 0xc57d55554d09e4a4 10321 (.node 0xc57d54056bc9ac64 10358 (.node 0xc57d540556a9d6a4 10346 (.node 0xc57d54054fa9e4a4 10329 .empty .empty) .empty) (.node 0xc57d540572c99e64 10371 .empty .empty)) (.node 0xc5d554054fa9e1e4 10328 (.node 0xc57d55555409d6a4 10339 .empty .empty) (.node 0xc5d5540556a9d3e4 10345 .empty .empty))) (.node 0xca254ab54fa9e4a4 10327 (.node 0xc5d555556969a924 17036 (.node 0xc5d555555409d3e4 10338 .empty .empty) (.node 0xc5d5555570699b24 10365 .empty .empty)) (.node 0xca254ab56bc9ac64 10357 (.node 0xca254ab556a9d6a4 17036 .empty .empty) (.node 0xca254ab572c99e64 17036 .empty .empty)))))
private def branch1 : Index := (.node 0xcccd47656969a924 17036 (.node 0xcc65463556a9d6a4 10344 (.node 0xca8d4be55409d3e4 10335 (.node 0xca8d4ab572c99b24 10370 (.node 0xca8d4ab56bc9a924 10356 (.node 0xca254be570699e64 10363 .empty .empty) .empty) (.node 0xca8d4be54d09e1e4 10318 .empty .empty)) (.node 0xca8d4be570699b24 10362 (.node 0xca8d4be56969a924 10349 .empty .empty) (.node 0xcc6546354fa9e4a4 10326 .empty .empty))) (.node 0xcccd46356bc9a924 10354 (.node 0xcc6547656969ac64 10348 (.node 0xcc65463572c99e64 10369 (.node 0xcc6546356bc9ac64 10355 .empty .empty) .empty) (.node 0xcc65476570699e64 10361 .empty .empty)) (.node 0xcccd47654d09e1e4 17036 (.node 0xcccd463572c99b24 10368 .empty .empty) (.node 0xcccd47655409d3e4 10333 .empty .empty)))) (.node 0xf0f13e4d9b3848c4 10410 (.node 0xf0593e4dbf580544 10437 (.node 0xf0593e4d9b384d84 10411 (.node 0xf0593e4d82387f84 10399 (.node 0xcccd476570699b24 10360 .empty .empty) .empty) (.node 0xf0593e4da6583744 10427 .empty .empty)) (.node 0xf0593f1d99984d84 10405 (.node 0xf0593f1d80987f84 10389 .empty .empty) (.node 0xf0f13e4d82387ac4 10397 .empty .empty))) (.node 0xf61932cd82387f84 17036 (.node 0xf0f13f1d999848c4 17036 (.node 0xf0f13f1d80987ac4 10387 .empty .empty) (.node 0xf0f13f1da4f83204 10419 .empty .empty)) (.node 0xf61932cda6583744 17036 (.node 0xf61932cd9b384d84 10409 .empty .empty) (.node 0xf61932cdbf580544 10436 .empty .empty)))))
private def branch2 : Index := (.node 0xca254be56969ac64 10350 branch0 branch1)
private def branch3 : Index := (.node 0xff0120fd9b384d84 10406 (.node 0xf9412c7da6583744 10423 (.node 0xf6b1339d999848c4 10403 (.node 0xf6b132cd9b3848c4 10408 (.node 0xf6b132cd82387ac4 10394 (.node 0xf619339d99984d84 10404 .empty .empty) .empty) (.node 0xf6b1339d80987ac4 10383 .empty .empty)) (.node 0xf9412c7d82387f84 10392 (.node 0xf6b1339da4f83204 10418 .empty .empty) (.node 0xf9412c7d9b384d84 10407 .empty .empty))) (.node 0xf9e92d2d80987ac4 10381 (.node 0xf9412d2dbdf80544 10430 (.node 0xf9412d2da4f83744 10416 (.node 0xf9412c7dbf580544 10434 .empty .empty) .empty) (.node 0xf9e92c7da6583204 10424 .empty .empty)) (.node 0xf9e92d2da4f83204 10417 (.node 0xf9e92d2d999848c4 17036 .empty .empty) (.node 0xff0120fd82387f84 17036 .empty .empty)))) (.node 0x619eac42a684f2500545 10323 (.node 0xffa920fda6583204 10421 (.node 0xff0121ada4f83744 10413 (.node 0xff0120fdbf580544 10432 (.node 0xff0120fda6583744 17036 .empty .empty) .empty) (.node 0xff0121adbdf80544 10428 .empty .empty)) (.node 0xffa921ad999848c4 10401 (.node 0xffa921ad80987ac4 10376 .empty .empty) (.node 0xffa921ada4f83204 10414 .empty .empty))) (.node 0x61caac42b4b4d4900545 10352 (.node 0x61caac42a684f0f00545 10322 (.node 0x619eac42aa04eb500545 10341 .empty .empty) (.node 0x61caac42aa04e9f00545 10340 .empty .empty)) (.node 0x62beaa02a684f2500545 10320 (.node 0x61caac42b834cd900545 10366 .empty .empty) (.node 0x62beaa02aa04eb500545 10337 .empty .empty)))))
private def branch4 : Index := (.node 0x7b5899cec04c24603205 10382 (.node 0x782c9f26d32c19000545 10426 (.node 0x6512a55aaa04eb500545 10334 (.node 0x62eaaa02b834cd900545 10364 (.node 0x62eaaa02b4b4d4900545 10351 (.node 0x62eaaa02aa04e9f00545 10336 .empty .empty) .empty) (.node 0x6512a55aa684f2500545 10317 .empty .empty)) (.node 0x6632a31aaa04eb500545 10332 (.node 0x6632a31aa684f2500545 10316 .empty .empty) (.node 0x782c9f26c11c26c03205 10398 .empty .empty))) (.node 0x7b0c9966c11c26c03205 10395 (.node 0x78789f26c11c24603205 10396 (.node 0x782c9f8ec04c26c03205 10388 .empty .empty) (.node 0x78789f8ec04c24603205 10386 .empty .empty)) (.node 0x7b0c99cec04c26c03205 10384 (.node 0x7b0c9966d32c19000545 10425 .empty .empty) (.node 0x7b589966c11c24603205 10393 .empty .empty)))) (.node 0x7f80907ed32c19000545 10420 (.node 0x7ca09696cccc24600545 10402 (.node 0x7ca09696c04c24603745 10379 (.node 0x7ca0963ed32c19000545 10422 (.node 0x7ca0963ec11c26c03205 10391 .empty .empty) .empty) (.node 0x7ca09696c04c3d600545 10378 .empty .empty)) (.node 0x7cf49696c04c24603205 10380 (.node 0x7ca09696d27c19000545 10415 .empty .empty) (.node 0x7f80907ec11c26c03205 10390 .empty .empty))) (.node 0x7f8090d6d27c19000545 10412 (.node 0x7f8090d6c04c3d600545 10373 (.node 0x7f8090d6c04c24603745 10374 .empty .empty) (.node 0x7f8090d6cccc24600545 10400 .empty .empty)) (.node 0x3e504b4b6026123019000546 10377 (.node 0x7fd490d6c04c24603205 10375 .empty .empty) (.node 0x3fc0486b6026123019000546 10372 .empty .empty)))))
private def branch5 : Index := (.node 0x62eaaa02a684f0f00545 10319 branch3 branch4)
private def branch6 : Index := (.node 0xf619339d80987f84 10385 branch2 branch5)
private def index : Index := branch6

private theorem incidence : coverTest (Archive.basis 2 73) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 73)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 73) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart073

namespace Levine.LowStarRows.Chart074

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10673,10725,10881,10965,11565,11641,11805,11849,12291,12375,13107,13159,13471,13515,14255,14331,18479,18555,19231,19275,19635,19687,20355,20439,20893,20937,21165,21241,21761,21845,22065,22117]
  | 1 => [6578,6630,6786,6870,7470,7546,7710,7754,24990,25034,25262,25338,25858,25942,26162,26214]
  | 2 => [84,868,1180,1964,30764,31516,31972,32724]
  | 3 => [1224,2040,30840,31560]
  | 4 => [816,31920]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc395599570e99b24 10490 (.node 0xc33d59954d89e4a4 10444 (.node 0x1ff52417b7fb3 10563 (.node 0x1ec72673b7fb3 10565 (.node 0x1e1e27ebb7af3 17034 (.node 0x1e0b27ebb7fb3 10567 .empty .empty) .empty) (.node 0x1f39258fb7fb3 10564 .empty .empty)) (.node 0xc33d58c54f29e4a4 10450 (.node 0x1ff5243db7af3 10558 .empty .empty) (.node 0xc33d58c572499e64 17034 .empty .empty))) (.node 0xc39558c556a9d2e4 10467 (.node 0xc33d599572499b24 10497 (.node 0xc33d59956bc9a824 10484 (.node 0xc33d59955409d7a4 10462 .empty .empty) .empty) (.node 0xc39558c54f29e1e4 10449 .empty .empty)) (.node 0xc39558c570e99e64 10489 (.node 0xc39558c56969ad64 10476 .empty .empty) (.node 0xc39559954d89e1e4 10443 .empty .empty)))) (.node 0xc5f554056969ad64 10474 (.node 0xc55d55556bc9a824 10483 (.node 0xc55d55554d89e4a4 10442 (.node 0xc55d54056bc9ad64 10482 (.node 0xc55d540556a9d7a4 10466 .empty .empty) .empty) (.node 0xc55d55555409d7a4 10460 .empty .empty)) (.node 0xc5f554054f29e1e4 10448 (.node 0xc55d555572499b24 10496 .empty .empty) (.node 0xc5f5540556a9d2e4 10465 .empty .empty))) (.node 0xca054ab556a9d7a4 17034 (.node 0xc5f555555409d2e4 10459 (.node 0xc5f5540570e99e64 10488 .empty .empty) (.node 0xc5f555556969a824 17034 .empty .empty)) (.node 0xca054be54f29e1e4 10447 (.node 0xca054ab56bc9ad64 10480 .empty .empty) (.node 0xca054be556a9d2e4 10464 .empty .empty)))))
private def branch1 : Index := (.node 0xcccd47254d89e1e4 17034 (.node 0xcc65467572499e64 10492 (.node 0xcaad4ab572499b24 10494 (.node 0xcaad4ab55409d7a4 10454 (.node 0xcaad4ab54d89e4a4 10440 (.node 0xca054be570e99e64 10487 .empty .empty) .empty) (.node 0xcaad4ab56bc9a824 10479 .empty .empty)) (.node 0xcaad4be56969a824 10471 (.node 0xcaad4be55409d2e4 10456 .empty .empty) (.node 0xcc6546754f29e4a4 10445 .empty .empty))) (.node 0xcccd46754d89e4a4 10438 (.node 0xcc6547256969ad64 10469 (.node 0xcc65472556a9d2e4 10463 (.node 0xcc6547254f29e1e4 10446 .empty .empty) .empty) (.node 0xcc65472570e99e64 10486 .empty .empty)) (.node 0xcccd46756bc9a824 10477 (.node 0xcccd46755409d7a4 10451 .empty .empty) (.node 0xcccd467572499b24 10491 .empty .empty)))) (.node 0xf0f13e0da4f83644 10549 (.node 0xf0593f5d99984c84 10537 (.node 0xf0593e0dbfd80544 10566 (.node 0xf0593e0d82b87f84 10530 (.node 0xcccd472570e99b24 10485 .empty .empty) .empty) (.node 0xf0593f5d80187f84 10523 .empty .empty)) (.node 0xf0f13e0d82b87ac4 10528 (.node 0xf0593f5da6583304 10556 .empty .empty) (.node 0xf0f13e0d9b3849c4 10543 .empty .empty))) (.node 0xf63932cda6583644 17034 (.node 0xf0f13f5d80187ac4 10521 (.node 0xf0f13e0dbd780544 10561 .empty .empty) (.node 0xf63932cd9b384c84 10542 .empty .empty)) (.node 0xf639339d99984c84 10535 (.node 0xf639339d80187f84 10516 .empty .empty) (.node 0xf639339da6583304 10554 .empty .empty)))))
private def branch2 : Index := (.node 0xca054be56969ad64 10472 branch0 branch1)
private def branch3 : Index := (.node 0xff0120bdbfd80544 10562 (.node 0xf9612d2d9b3849c4 10540 (.node 0xf691339da4f83304 10548 (.node 0xf69132cdbd780544 10560 (.node 0xf69132cda4f83644 10547 (.node 0xf69132cd9b3849c4 10541 .empty .empty) .empty) (.node 0xf691339d999849c4 10534 .empty .empty)) (.node 0xf9612c7da6583644 10552 (.node 0xf9612c7d9b384c84 10539 .empty .empty) (.node 0xf9612d2d82b87ac4 10526 .empty .empty))) (.node 0xf9c92c7da6583304 10553 (.node 0xf9c92c7d80187f84 10507 (.node 0xf9612d2dbd780544 10559 (.node 0xf9612d2da4f83644 10545 .empty .empty) .empty) (.node 0xf9c92c7d99984c84 10533 .empty .empty)) (.node 0xf9c92d2da4f83304 10546 (.node 0xf9c92d2d999849c4 17034 .empty .empty) (.node 0xff0120bd82b87f84 17034 .empty .empty)))) (.node 0x61caac62aa04e9700545 10461 (.node 0xffa920bd80187f84 10501 (.node 0xff0121eda4f83644 10544 (.node 0xff0121ed9b3849c4 10538 (.node 0xff0121ed82b87ac4 10525 .empty .empty) .empty) (.node 0xff0121edbd780544 10557 .empty .empty)) (.node 0xffa920bda6583304 10551 (.node 0xffa920bd99984c84 10532 .empty .empty) (.node 0xffa921ed80187ac4 10504 .empty .empty))) (.node 0x62aeaa02b5e4d4100545 10481 (.node 0x62aeaa02a6c4f2500545 10441 (.node 0x61caac62b4b4d4100545 10475 .empty .empty) (.node 0x62aeaa02aa04ebd00545 10458 .empty .empty)) (.node 0x62faaa02aa04e9700545 10457 (.node 0x62aeaa02b924cd900545 10495 .empty .empty) (.node 0x62faaa02b4b4d4100545 10473 .empty .empty)))))
private def branch4 : Index := (.node 0x7b489966c00c24e03645 10512 (.node 0x782c9f06c15c26403305 10529 (.node 0x6502a5f2b4b4d4100545 10470 (.node 0x6502a55ab924cd900545 10493 (.node 0x6502a55ab5e4d4100545 10478 (.node 0x6502a55aaa04ebd00545 10453 .empty .empty) .empty) (.node 0x6502a5f2aa04e9700545 10455 .empty .empty)) (.node 0x6632a392b4b4d4100545 10468 (.node 0x6632a392aa04e9700545 10452 .empty .empty) (.node 0x782c9f06c00c3fc00545 10519 .empty .empty))) (.node 0x78789f06c00c24e03645 10520 (.node 0x782c9f06d32c19800545 10555 (.node 0x782c9f06cccc26400545 10536 .empty .empty) (.node 0x782c9faec00c26403305 10522 .empty .empty)) (.node 0x7b1c9966c00c26403645 10513 (.node 0x78789f06c00c3d600545 10517 .empty .empty) (.node 0x7b1c99cec00c26403305 10515 .empty .empty)))) (.node 0x7f80905ec15c26403305 10524 (.node 0x7cb09696c00c3d600545 10508 (.node 0x7cb0963ec00c26403645 10505 (.node 0x7b4899cec00c24e03305 10514 (.node 0x7b489966c00c3d600545 10511 .empty .empty) .empty) (.node 0x7cb09696c00c24e03645 10509 .empty .empty)) (.node 0x7ce49696c00c24e03305 10510 (.node 0x7ce4963ec00c26403305 10506 .empty .empty) (.node 0x7f80905ec00c3fc00545 10499 .empty .empty))) (.node 0x7f8090f6c00c3d600545 10502 (.node 0x7f80905ed32c19800545 10550 (.node 0x7f80905ecccc26400545 10531 .empty .empty) (.node 0x7f8090f6c00c24e03645 10503 .empty .empty)) (.node 0x3c164f836006132019800546 10518 (.node 0x7fd4905ec00c26403305 10500 .empty .empty) (.node 0x3fc0482f6006132019800546 10498 .empty .empty)))))
private def branch5 : Index := (.node 0x6502a55aa6c4f2500545 10439 branch3 branch4)
private def branch6 : Index := (.node 0xf69132cd82b87ac4 10527 branch2 branch5)
private def index : Index := branch6

private theorem incidence : coverTest (Archive.basis 2 74) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 74)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 74) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart074

namespace Levine.LowStarRows.Chart075

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10677,10721,10881,10965,11565,11641,11801,11853,12295,12371,13107,13159,13471,13515,14251,14335,18475,18559,19231,19275,19635,19687,20359,20435,20889,20941,21165,21241,21761,21845,22069,22113]
  | 1 => [6578,6630,6790,6866,7466,7550,7710,7754,24990,25034,25258,25342,25862,25938,26162,26214]
  | 2 => [84,820,1228,1964,30764,31564,31924,32724]
  | 3 => [1176,2040,30840,31512]
  | 5 => [864,31968]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc33d59854f09e1e4 17028 (.node 0x1f38258fb7ff3 10714 (.node 0x1ec62673b7ff3 10715 (.node 0x1e1e27c3b7ff3 17028 (.node 0x1e0b27e9b7ff3 10716 .empty .empty) .empty) (.node 0x1f2d25a5b7ff3 17028 (.node 0x1ed32659b7ff3 17028 .empty .empty) .empty)) (.node 0x1ff5243fb7ab3 10705 (.node 0x1ff52415b7ff3 10713 (.node 0x1fe0243fb7ff3 17028 .empty .empty) .empty) (.node 0xc33d59854da9e4a4 10577 (.node 0xc33d58d54f09e4a4 10583 .empty .empty) .empty))) (.node 0xc33d598572699b24 10640 (.node 0xc33d59856969ad24 17028 (.node 0xc33d598556a9d2a4 17028 (.node 0xc33d59855409d7e4 10602 .empty .empty) .empty) (.node 0xc33d598570c99e64 17028 (.node 0xc33d59856bc9a864 10624 .empty .empty) .empty)) (.node 0xc39558d55409d7e4 10600 (.node 0xc39558d54f09e1e4 10582 (.node 0xc39558d54da9e4a4 10575 .empty .empty) .empty) (.node 0xc39558d556a9d2a4 10608 .empty .empty))))
private def branch1 : Index := (.node 0xc555555570c99e64 17028 (.node 0xc55555554da9e4a4 10574 (.node 0xc39558d572699b24 10639 (.node 0xc39558d570c99e64 10630 (.node 0xc39558d56bc9a864 10623 .empty .empty) .empty) (.node 0xc555540556a9d7e4 10607 (.node 0xc39559854da9e1e4 10576 .empty .empty) .empty)) (.node 0xc555555556a9d2a4 17028 (.node 0xc55555555409d7e4 10598 (.node 0xc55555554f09e1e4 17028 .empty .empty) .empty) (.node 0xc55555556bc9a864 10622 (.node 0xc55555556969ad24 17028 .empty .empty) .empty))) (.node 0xc5fd54056969ad24 10613 (.node 0xc5fd54054f09e1e4 10581 (.node 0xc5fd54054da9e4a4 10573 (.node 0xc555555572699b24 10638 .empty .empty) .empty) (.node 0xc5fd540556a9d2a4 10606 (.node 0xc5fd54055409d7e4 10595 .empty .empty) .empty)) (.node 0xc5fd540572699b24 10637 (.node 0xc5fd540570c99e64 10629 (.node 0xc5fd54056bc9a864 10621 .empty .empty) .empty) (.node 0xc5fd55555409d2a4 10597 .empty .empty))))
private def branch2 : Index := (.node 0xc39558d56969ad24 10614 branch0 branch1)
private def branch3 : Index := (.node 0xcaa54ab556a9d2a4 17028 (.node 0xca0d4be56bc9a864 10619 (.node 0xca0d4be55409d7e4 10591 (.node 0xca0d4be54f09e1e4 10579 (.node 0xca0d4be54da9e4a4 10571 .empty .empty) .empty) (.node 0xca0d4be56969ad24 10611 (.node 0xca0d4be556a9d2a4 10604 .empty .empty) .empty)) (.node 0xcaa54ab54da9e4a4 10570 (.node 0xca0d4be572699b24 10635 (.node 0xca0d4be570c99e64 10627 .empty .empty) .empty) (.node 0xcaa54ab55409d7e4 10589 (.node 0xcaa54ab54f09e1e4 17028 .empty .empty) .empty))) (.node 0xcc65466572699e64 10632 (.node 0xcaa54ab570c99e64 17028 (.node 0xcaa54ab56bc9a864 10617 (.node 0xcaa54ab56969ad24 17028 .empty .empty) .empty) (.node 0xcaa54be56969a864 10610 (.node 0xcaa54ab572699b24 10634 .empty .empty) .empty)) (.node 0xcc6547355409d7e4 10587 (.node 0xcc6547354f09e1e4 10578 (.node 0xcc6547354da9e4a4 10569 .empty .empty) .empty) (.node 0xcc65473556a9d2a4 10603 .empty .empty))))
private def branch4 : Index := (.node 0xcccd466572699b24 10631 (.node 0xcccd46655409d7e4 10585 (.node 0xcc65473572699b24 10633 (.node 0xcc65473570c99e64 10626 (.node 0xcc6547356bc9a864 10616 .empty .empty) .empty) (.node 0xcccd46654f09e1e4 17028 (.node 0xcccd46654da9e4a4 10568 .empty .empty) .empty)) (.node 0xcccd46656bc9a864 10615 (.node 0xcccd46656969ad24 17028 (.node 0xcccd466556a9d2a4 17028 .empty .empty) .empty) (.node 0xcccd466570c99e64 17028 .empty .empty))) (.node 0xf0593f4d9b384984 10685 (.node 0xf0593f4d80387f84 10657 (.node 0xf0593e1d82987f84 10668 (.node 0xcccd473570c99b24 10625 .empty .empty) .empty) (.node 0xf0593f4d99984cc4 10675 (.node 0xf0593f4d82987ac4 10669 .empty .empty) .empty)) (.node 0xf0593f4dbd580544 10711 (.node 0xf0593f4da6583344 10701 (.node 0xf0593f4da4f83604 10695 .empty .empty) .empty) (.node 0xf0f13e1d80387f84 17028 .empty .empty))))
private def branch5 : Index := (.node 0xcc6547356969ad24 10609 branch3 branch4)
private def branch6 : Index := (.node 0xca0d4ab56bc9ad24 10618 branch2 branch5)
private def branch7 : Index := (.node 0xf631339da4f83604 10693 (.node 0xf0f13f4d80387ac4 10655 (.node 0xf0f13e1da4f83604 10694 (.node 0xf0f13e1d9b384984 10684 (.node 0xf0f13e1d99984cc4 17028 .empty .empty) .empty) (.node 0xf0f13e1dbd580544 10710 (.node 0xf0f13e1da6583344 17028 .empty .empty) .empty)) (.node 0xf631339d82987ac4 10665 (.node 0xf631339d80387f84 10653 (.node 0xf63132cd9b384cc4 10681 .empty .empty) .empty) (.node 0xf631339d9b384984 10683 (.node 0xf631339d99984cc4 10673 .empty .empty) .empty))) (.node 0xf69932cd9b384984 10682 (.node 0xf69932cd80387f84 17028 (.node 0xf631339dbd580544 10709 (.node 0xf631339da6583344 10700 .empty .empty) .empty) (.node 0xf69932cd99984cc4 17028 (.node 0xf69932cd82987ac4 10664 .empty .empty) .empty)) (.node 0xf69932cdbd580544 10708 (.node 0xf69932cda6583344 17028 (.node 0xf69932cda4f83604 10692 .empty .empty) .empty) (.node 0xf699339d99984984 10674 .empty .empty))))
private def branch8 : Index := (.node 0xf9c12c7da4f83604 10689 (.node 0xf9692d2da6583344 17028 (.node 0xf9692d2d99984cc4 17028 (.node 0xf9692d2d82987ac4 10663 (.node 0xf9692d2d80387f84 17028 .empty .empty) .empty) (.node 0xf9692d2da4f83604 10691 (.node 0xf9692d2d9b384984 10680 .empty .empty) .empty)) (.node 0xf9c12c7d82987ac4 10662 (.node 0xf9c12c7d80387f84 10647 (.node 0xf9692d2dbd580544 10707 .empty .empty) .empty) (.node 0xf9c12c7d9b384984 10679 (.node 0xf9c12c7d99984cc4 10672 .empty .empty) .empty))) (.node 0xff0121fd82987ac4 10661 (.node 0xf9c12d2da4f83344 10690 (.node 0xf9c12c7dbd580544 10706 (.node 0xf9c12c7da6583344 10698 .empty .empty) .empty) (.node 0xff0121fd80387f84 17028 (.node 0xff0120adbff80544 10712 .empty .empty) .empty)) (.node 0xff0121fda4f83604 10688 (.node 0xff0121fd9b384984 10678 (.node 0xff0121fd99984cc4 17028 .empty .empty) .empty) (.node 0xff0121fda6583344 17028 .empty .empty))))
private def branch9 : Index := (.node 0xf9692c7da6583604 10699 branch7 branch8)
private def branch10 : Index := (.node 0x62aaaa02aa04ebf00545 10594 (.node 0xffa920ada6583344 10697 (.node 0xffa920ad99984cc4 10671 (.node 0xffa920ad82987ac4 10660 (.node 0xffa920ad80387f84 10644 .empty .empty) .empty) (.node 0xffa920ada4f83604 10687 (.node 0xffa920ad9b384984 10677 .empty .empty) .empty)) (.node 0x61caac6aaa04e9500545 10599 (.node 0x619eacc2aa04e9500545 10601 (.node 0xffa920adbd580544 10703 .empty .empty) .empty) (.node 0x62aaaa02a784f0f00545 10580 (.node 0x62aaaa02a6d4f2500545 10572 .empty .empty) .empty))) (.node 0x62aaaaaaaa04e9500545 10596 (.node 0x62aaaa02b5e4d4300545 10620 (.node 0x62aaaa02b4b4d6900545 10612 (.node 0x62aaaa02ab54e9500545 10605 .empty .empty) .empty) (.node 0x62aaaa02b934cd900545 10636 (.node 0x62aaaa02b864cf300545 10628 .empty .empty) .empty)) (.node 0x6552a55aaa04e9500545 10588 (.node 0x6506a5f2aa04e9500545 10590 (.node 0x62feaa02aa04e9500545 10593 .empty .empty) .empty) (.node 0x6632a39aaa04e9500545 10586 .empty .empty))))
private def branch11 : Index := (.node 0x7f809056c14c26603345 10659 (.node 0x7b4c9966c01c24c03605 10651 (.node 0x78789f0ec01c24c03605 10654 (.node 0x782c9fa6c01c24c03605 10656 (.node 0x782c9f0ec14c24c03605 10667 .empty .empty) .empty) (.node 0x7b1899cec01c24c03605 10652 (.node 0x7b189966c01c26603605 10650 .empty .empty) .empty)) (.node 0x7ce09696c01c24c03345 10648 (.node 0x7ce0963ec01c24c03605 10646 (.node 0x7cb49696c01c24c03605 10649 .empty .empty) .empty) (.node 0x7f809056c01c3fc00545 10642 .empty .empty))) (.node 0x7f809056deac02a00545 10702 (.node 0x7f809056cd9c24c00545 10676 (.node 0x7f809056cccc26600545 10670 (.node 0x7f809056c14c3d600545 10658 .empty .empty) .empty) (.node 0x7f809056d32c19a00545 10696 (.node 0x7f809056d27c1b000545 10686 .empty .empty) .empty)) (.node 0x31555501550274a802a00546 10592 (.node 0x7fd49056c01c24c03605 10643 (.node 0x7f8090fec01c24c03605 10645 .empty .empty) .empty) (.node 0x3fc0482b600e12601b000546 10641 .empty .empty))))
private def branch12 : Index := (.node 0x6666a332aa04e9500545 10584 branch10 branch11)
private def branch13 : Index := (.node 0xff0121fdbd580544 10704 branch9 branch12)
private def branch14 : Index := (.node 0xf0f13e1d82987ac4 10666 branch6 branch13)
private def index : Index := branch14

private theorem incidence : coverTest (Archive.basis 2 75) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 75)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 75) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart075

namespace Levine.LowStarRows.Chart076

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10281,10365,10881,10965,11565,11641,12165,12241,12699,12751,13107,13159,13471,13515,13879,13923,18871,18915,19231,19275,19635,19687,19995,20047,20485,20561,21165,21241,21761,21845,22441,22525]
  | 1 => [6578,6630,6938,6990,7350,7394,7710,7754,24990,25034,25398,25442,25754,25806,26162,26214]
  | 2 => [84,764,1284,1964,30764,31364,32124,32724]
  | 3 => [680,2040,30840,32040]
  | 4 => [1360,31440]
  | 7 => [32640]
  | _ => []

private def index : Index := .empty

private theorem incidence : coverTest (Archive.basis 2 76) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 76)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 76) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart076

namespace Levine.LowStarRows.Chart077

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10301,10345,10881,10965,11565,11641,12177,12229,12687,12763,13107,13159,13471,13515,13859,13943,18851,18935,19231,19275,19635,19687,19983,20059,20497,20549,21165,21241,21761,21845,22461,22505]
  | 1 => [6578,6630,6926,7002,7330,7414,7710,7754,24990,25034,25378,25462,25742,25818,26162,26214]
  | 2 => [84,700,1348,1964,30764,31428,32060,32724]
  | 3 => [744,2040,30840,32104]
  | 4 => [1296,31376]
  | 7 => [32640]
  | _ => []

private def index : Index := .empty

private theorem incidence : coverTest (Archive.basis 2 77) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 77)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 77) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart077

namespace Levine.LowStarRows.Chart078

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10253,10329,10881,10965,11565,11641,12193,12277,12735,12779,13107,13159,13471,13515,13843,13895,18835,18887,19231,19275,19635,19687,20031,20075,20513,20597,21165,21241,21761,21845,22413,22489]
  | 1 => [6578,6630,6974,7018,7314,7366,7710,7754,24990,25034,25362,25414,25790,25834,26162,26214]
  | 2 => [84,652,1396,1964,30764,31476,32012,32724]
  | 3 => [728,2040,30840,32088]
  | 5 => [1312,31392]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xcccd5f6540699b24 10725 (.node 0xc68d4ab56bc9c924 10757 (.node 0xc39540857fa9e1e4 10763 (.node 0xc33d40857fa9e4a4 10764 (.node 0x1ff52735b1bf3 10766 (.node 0x1ff5271fb1eb3 10768 .empty .empty) .empty) (.node 0xc33d41d57d09e4a4 10762 .empty .empty)) (.node 0xc6254ab56bc9cc64 10758 (.node 0xc39541d57d09e1e4 10761 .empty .empty) (.node 0xc6254be56969cc64 10754 .empty .empty))) (.node 0xc9d555555409b3e4 10745 (.node 0xc97d55555409b6a4 10746 (.node 0xc97d540556a9b6a4 10750 (.node 0xc68d4be56969c924 10753 .empty .empty) .empty) (.node 0xc9d5540556a9b3e4 10749 .empty .empty)) (.node 0xcc655f6540699e64 10726 (.node 0xcc655e3542c99e64 10736 .empty .empty) (.node 0xcccd5e3542c99b24 10735 .empty .empty)))) (.node 0xfa1932cd9b382d84 10772 (.node 0xf5412c7da6585744 10777 (.node 0xf0f1264db2387ac4 10784 (.node 0xf059271db0987f84 10782 (.node 0xf059264db2387f84 10786 .empty .empty) .empty) (.node 0xf0f1271db0987ac4 10780 .empty .empty)) (.node 0xf5e92c7da6585204 10778 (.node 0xf5412d2da4f85744 10774 .empty .empty) (.node 0xf5e92d2da4f85204 10775 .empty .empty))) (.node 0xff0139ad8df80544 10765 (.node 0xfab1339d999828c4 10769 (.node 0xfab132cd9b3828c4 10771 (.node 0xfa19339d99982d84 10770 .empty .empty) .empty) (.node 0xff0138fd8f580544 10767 .empty .empty)) (.node 0x619ea042ab54f2505205 10748 (.node 0x619ea042aa04f2505745 10740 .empty .empty) (.node 0x619ea042be84f2500545 10760 .empty .empty)))))
private def branch1 : Index := (.node 0x64eaaa02aa04d9f00545 10743 (.node 0x6312a55aa164e6305205 10732 (.node 0x6312a042a034e6307f85 10720 (.node 0x61caa042be84f0f00545 10759 (.node 0x61caa042ab54f0f05205 10747 (.node 0x61caa042aa04f0f05745 10738 .empty .empty) .empty) (.node 0x61caa0eaaa04f0f05205 10741 .empty .empty)) (.node 0x6312a042b4b4e6302d85 10752 (.node 0x6312a042a164e6307ac5 10730 .empty .empty) (.node 0x6312a042b5e4e63028c5 10756 .empty .empty))) (.node 0x6346a042b5e4e49028c5 10755 (.node 0x6346a042a164e4907ac5 10728 (.node 0x6346a042a034e4907f85 10718 (.node 0x6312a5f2a034e6305205 10722 .empty .empty) .empty) (.node 0x6346a042b4b4e4902d85 10751 .empty .empty)) (.node 0x6346a5f2a034e4905205 10721 (.node 0x6346a55aa164e4905205 10731 .empty .empty) (.node 0x64beaa02aa04db500545 10744 .empty .empty)))) (.node 0x7aa0963ed32c29000545 10776 (.node 0x782c9326d91c29002d85 10785 (.node 0x6666aa02a034cd902d85 10723 (.node 0x6632aa02a164cf3028c5 10734 (.node 0x6632aa02a034cf302d85 10724 .empty .empty) .empty) (.node 0x6666aa02a164cd9028c5 10733 .empty .empty)) (.node 0x78789326d91c290028c5 10783 (.node 0x782c938ed84c29002d85 10781 .empty .empty) (.node 0x7878938ed84c290028c5 10779 .empty .empty))) (.node 0x31895021501a731829002d86 10719 (.node 0x30cf50215502792829000546 10739 (.node 0x7aa09696d27c29000545 10773 .empty .empty) (.node 0x30e550215502787829000546 10737 .empty .empty)) (.node 0x31a35021501a724829002d86 10717 (.node 0x3189502150b27318290028c6 10729 .empty .empty) (.node 0x31a3502150b27248290028c6 10727 .empty .empty)))))
private def branch2 : Index := (.node 0x619ea0eaaa04f2505205 10742 branch0 branch1)
private def index : Index := branch2

private theorem incidence : coverTest (Archive.basis 2 78) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 78)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 78) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart078

namespace Levine.LowStarRows.Chart079

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10269,10313,10881,10965,11565,11641,12209,12261,12719,12795,13107,13159,13471,13515,13827,13911,18819,18903,19231,19275,19635,19687,20015,20091,20529,20581,21165,21241,21761,21845,22429,22473]
  | 1 => [6578,6630,6958,7034,7298,7382,7710,7754,24990,25034,25346,25430,25774,25850,26162,26214]
  | 2 => [84,668,1380,1964,30764,31460,32028,32724]
  | 3 => [712,2040,30840,32072]
  | 4 => [1328,31408]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xcccd5e7542499b24 10804 (.node 0xc6ad4ab56bc9c824 10824 (.node 0xc39540c57f29e1e4 10828 (.node 0xc33d40c57f29e4a4 10829 (.node 0x1ff5273db1af3 10831 (.node 0x1ff52717b1fb3 10833 .empty .empty) .empty) (.node 0xc33d41957d89e4a4 10827 .empty .empty)) (.node 0xc6054ab56bc9cd64 10825 (.node 0xc39541957d89e1e4 10826 .empty .empty) (.node 0xc6054be56969cd64 10821 .empty .empty))) (.node 0xc9f5540556a9b2e4 10814 (.node 0xc95d540556a9b7a4 10815 (.node 0xc6ad4be56969c824 10820 .empty .empty) (.node 0xc95d55555409b7a4 10813 .empty .empty)) (.node 0xcc655e7542499e64 10805 (.node 0xc9f555555409b2e4 10812 .empty .empty) (.node 0xcc655f2540e99e64 10794 .empty .empty)))) (.node 0xf5c92d2da4f85304 10839 (.node 0xf0f1275db0187ac4 10846 (.node 0xf059275db0187f84 10848 (.node 0xf059260db2b87f84 10851 (.node 0xcccd5f2540e99b24 10793 .empty .empty) .empty) (.node 0xf0f1260db2b87ac4 10849 .empty .empty)) (.node 0xf5612d2da4f85644 10838 (.node 0xf5612c7da6585644 10840 .empty .empty) (.node 0xf5c92c7da6585304 10841 .empty .empty))) (.node 0xfa91339d999829c4 10834 (.node 0xfa39339d99982c84 10835 (.node 0xfa3932cd9b382c84 10837 .empty .empty) (.node 0xfa9132cd9b3829c4 10836 .empty .empty)) (.node 0xff0139ed8d780544 10830 (.node 0xff0138bd8fd80544 10832 .empty .empty) (.node 0x619ea062aa04f2505645 10807 .empty .empty)))))
private def branch1 : Index := (.node 0x6632aa02a124cf3029c5 10803 (.node 0x6302a5f2a074e4105645 10790 (.node 0x6302a0caa074e4107f85 10789 (.node 0x6302a062a124e6b07ac5 10797 (.node 0x61caa0caaa04f0f05305 10808 (.node 0x61caa062aa04f0f05645 10806 .empty .empty) .empty) (.node 0x6302a062b4b4e6b02c85 10818 .empty .empty)) (.node 0x6302a55aa124e6b05305 10801 (.node 0x6302a0cab5e4e41029c5 10822 .empty .empty) (.node 0x6302a55ab5e4e4100545 10823 .empty .empty))) (.node 0x6356a55aa124e4105305 10800 (.node 0x6356a062a124e4107ac5 10796 (.node 0x6302a5f2b4b4e4100545 10819 .empty .empty) (.node 0x6356a062b4b4e4102c85 10817 .empty .empty)) (.node 0x64faaa02aa04d9700545 10810 (.node 0x64aeaa02aa04dbd00545 10811 .empty .empty) (.node 0x6632aa02a074cf302c85 10792 .empty .empty)))) (.node 0x31815031503a72082b202c86 10787 (.node 0x782c9306d95c29802c85 10850 (.node 0x6666aa02a124cd9029c5 10802 (.node 0x6666aa02a074cd902c85 10791 .empty .empty) (.node 0x782c9306d80c3fc00545 10844 .empty .empty)) (.node 0x78789306d80c2b2029c5 10845 (.node 0x782c93aed80c29802c85 10847 .empty .empty) (.node 0x78789306d80c3d600545 10842 .empty .empty))) (.node 0x31815065503a720829802c86 10788 (.node 0x31815031509272083d600546 10795 (.node 0x31815031509272082b2029c6 17066 .empty .empty) (.node 0x318150315a5a720816400546 10816 .empty .empty)) (.node 0x318152ad5092720829800546 10799 (.node 0x3181506550927208298029c6 10798 .empty .empty) (.node 0x3c1649836c0614c016400546 10843 .empty .empty)))))
private def branch2 : Index := (.node 0x619ea0caaa04f2505305 10809 branch0 branch1)
private def index : Index := branch2

private theorem incidence : coverTest (Archive.basis 2 79) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 79)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 79) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart079

namespace Levine.LowStarRows.Chart080

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10265,10317,10881,10965,11565,11641,12213,12257,12715,12799,13107,13159,13471,13515,13831,13907,18823,18899,19231,19275,19635,19687,20011,20095,20533,20577,21165,21241,21761,21845,22425,22477]
  | 1 => [6578,6630,6954,7038,7302,7378,7710,7754,24990,25034,25350,25426,25770,25854,26162,26214]
  | 2 => [84,716,1332,1964,30764,31412,32076,32724]
  | 3 => [664,2040,30840,32024]
  | 5 => [1376,31456]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc60d4ab56bc9cd24 10892 (.node 0xc33d41857da9e4a4 10896 (.node 0x1ff5273fb1ab3 10902 (.node 0x1ff52715b1ff3 10904 (.node 0x1fe0273fb1ff3 17060 .empty .empty) .empty) (.node 0xc33d40d57f09e4a4 10898 .empty .empty)) (.node 0xc39540d57f09e1e4 10897 (.node 0xc39540d57da9e4a4 10894 (.node 0xc33d41857f09e1e4 17060 .empty .empty) .empty) (.node 0xc39541857da9e1e4 10895 .empty .empty))) (.node 0xc6a54be56969c864 10888 (.node 0xc6a54ab56969cd24 17060 (.node 0xc60d4be56bc9c864 10893 (.node 0xc60d4be56969cd24 10889 .empty .empty) .empty) (.node 0xc6a54ab56bc9c864 10891 .empty .empty)) (.node 0xc955555556a9b2a4 17060 (.node 0xc95555555409b7e4 10882 (.node 0xc955540556a9b7e4 10885 .empty .empty) .empty) (.node 0xc9fd54055409b7e4 10879 .empty .empty))))
private def branch1 : Index := (.node 0xf059274db2987ac4 10922 (.node 0xcccd5e6540c99e64 17060 (.node 0xcc655f3540c99e64 10863 (.node 0xcc655e6542699e64 10868 (.node 0xc9fd55555409b2a4 10881 .empty .empty) .empty) (.node 0xcc655f3542699b24 10869 .empty .empty)) (.node 0xf059261db2987f84 10921 (.node 0xcccd5f3540c99b24 10862 (.node 0xcccd5e6542699b24 10867 .empty .empty) .empty) (.node 0xf059274db0387f84 10918 .empty .empty))) (.node 0xf5692d2da4f85604 10912 (.node 0xf0f1274db0387ac4 10916 (.node 0xf0f1261db2987ac4 10919 (.node 0xf0f1261db0387f84 17060 .empty .empty) .empty) (.node 0xf5692c7da6585604 10914 .empty .empty)) (.node 0xf5c12c7da6585344 10913 (.node 0xf5c12c7da4f85604 10910 (.node 0xf5692d2da6585344 17060 .empty .empty) .empty) (.node 0xf5c12d2da4f85344 10911 .empty .empty))))
private def branch2 : Index := (.node 0xc9fd540556a9b2a4 10884 branch0 branch1)
private def branch3 : Index := (.node 0x619ea0c2aa04f0f05605 10873 (.node 0xfa99339d99982984 10906 (.node 0xfa9932cd99982cc4 17060 (.node 0xfa31339d9b382984 10909 (.node 0xfa31339d99982cc4 10905 .empty .empty) .empty) (.node 0xfa9932cd9b382984 10908 .empty .empty)) (.node 0xffa938ad8d580544 10900 (.node 0xff0139fd8d580544 10901 (.node 0xff0138ad8ff80544 10903 .empty .empty) .empty) (.node 0x619ea06aaa04f2505605 10871 .empty .empty))) (.node 0x6306a0c2a064e4307f85 10853 (.node 0x61caa06aaa04f2505345 10872 (.node 0x61caa06aaa04f0f05605 10870 (.node 0x619ea0c2aa04f2505345 10875 .empty .empty) .empty) (.node 0x61caa0c2aa04f0f05345 10874 .empty .empty)) (.node 0x6306a0c2b5e4e4302985 10890 (.node 0x6306a0c2b4b4e6902985 10887 (.node 0x6306a0c2a064e6907ac5 10855 .empty .empty) .empty) (.node 0x6306a55aa064e6905605 10857 .empty .empty))))
private def branch4 : Index := (.node 0x6632aa02a134cf302985 10866 (.node 0x64aaaa02ab54d9500545 10883 (.node 0x6352a55aa064e4305605 10856 (.node 0x6352a0c2b4b4e4302985 10886 (.node 0x6352a0c2a064e4307ac5 10854 .empty .empty) .empty) (.node 0x64aaaa02aa04dbf00545 10878 .empty .empty)) (.node 0x6632aa02a064cf302cc5 10860 (.node 0x64feaa02aa04d9500545 10877 (.node 0x64aaaaaaaa04d9500545 10880 .empty .empty) .empty) (.node 0x6632aa02a134cd902cc5 10864 .empty .empty))) (.node 0x782c93a6d81c2b002985 10917 (.node 0x6666aa02a134cd902985 10865 (.node 0x6666aa02a064cf302985 10861 (.node 0x6666aa02a064cd902cc5 10859 .empty .empty) .empty) (.node 0x782c930ed94c2b002985 10920 .empty .empty)) (.node 0x31835061503272182b002986 10852 (.node 0x7f809c56c6ac02a00545 10899 (.node 0x7878930ed81c2b002985 10915 .empty .empty) .empty) (.node 0x3255550155026ca802a00546 10876 .empty .empty))))
private def branch5 : Index := (.node 0x6306a5f2a064e4305605 10858 branch3 branch4)
private def branch6 : Index := (.node 0xfa3132cd9b382cc4 10907 branch2 branch5)
private def index : Index := branch6

private theorem incidence : coverTest (Archive.basis 2 80) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 80)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 80) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart080

namespace Levine.LowStarRows.Chart081

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10881,10965,11049,11133,11397,11473,11565,11641,12955,13007,13107,13159,13471,13515,13623,13667,19127,19171,19231,19275,19635,19687,19739,19791,21165,21241,21253,21329,21673,21757,21761,21845]
  | 1 => [6170,6222,6578,6630,7710,7754,8118,8162,24630,24674,24990,25034,26162,26214,26522,26574]
  | 2 => [84,508,1540,1964,30764,31108,32380,32724]
  | 3 => [424,2040,30840,32296]
  | 4 => [1616,31184]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0x6062a6a2b214c0d07ac5 10951 (.node 0x6036aa02ab54f2501a85 10947 (.node 0x6036aa02aa04c2707f85 10929 (.node 0x6036a6a2b214f2501a85 10955 (.node 0x6036a60ab344f2501a85 10961 .empty .empty) .empty) (.node 0x6036aa02aa04f2501fc5 10935 .empty .empty)) (.node 0x6062a60ab344c0d07ac5 10957 (.node 0x6062a60ab214c0d07f85 10949 (.node 0x6036aaaaaa04f2501a85 10941 .empty .empty) .empty) (.node 0x6062a60ab344f0f01a85 10960 .empty .empty))) (.node 0x6062aaaaaa04c0d07ac5 10937 (.node 0x6062aa02ab54c0d07ac5 10943 (.node 0x6062aa02aa04f0f01fc5 10933 (.node 0x6062a6a2b214f0f01a85 10954 .empty .empty) .empty) (.node 0x6062aa02ab54f0f01a85 10946 .empty .empty)) (.node 0x6632a6a2b214c2701a85 10953 (.node 0x6632a60ab344c2701a85 10959 (.node 0x6062aaaaaa04f0f01a85 10940 .empty .empty) .empty) (.node 0x6632aa02aa04c2701fc5 10931 .empty .empty))))
private def branch1 : Index := (.node 0x3031530559a2606830201a86 10956 (.node 0x6666aa02ab54c0d01a85 10944 (.node 0x6666a6a2b214c0d01a85 10952 (.node 0x6666a60ab344c0d01a85 10958 (.node 0x6632aaaaaa04c2701a85 10939 .empty .empty) .empty) (.node 0x6666aa02aa04c0d01fc5 10927 .empty .empty)) (.node 0x301b5501550279280d400546 10934 (.node 0x301b55015502613832801a86 10928 (.node 0x6666aaaaaa04c0d01a85 10938 .empty .empty) .empty) (.node 0x30315305590a606832801a86 10948 .empty .empty))) (.node 0x3031550155aa606830201a86 10942 (.node 0x30315501550260683d600546 10924 (.node 0x303155015502606830201fc6 10925 (.node 0x30315351590a606830201a86 10950 .empty .empty) .empty) (.node 0x30315501550278780d400546 10932 .empty .empty)) (.node 0x33335501550260680d400546 10926 (.node 0x33195501550261380d400546 10930 (.node 0x303155555502606830201a86 10936 .empty .empty) .empty) (.node 0x1818aa80aa81303418100d400547 10923 .empty .empty))))
private def branch2 : Index := (.node 0x6632aa02ab54c2701a85 10945 branch0 branch1)
private def index : Index := branch2

private theorem incidence : coverTest (Archive.basis 2 81) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 81)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 81) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart081

namespace Levine.LowStarRows.Chart082

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10881,10965,11021,11097,11425,11509,11565,11641,12991,13035,13107,13159,13471,13515,13587,13639,19091,19143,19231,19275,19635,19687,19775,19819,21165,21241,21281,21365,21645,21721,21761,21845]
  | 1 => [6206,6250,6578,6630,7710,7754,8082,8134,24594,24646,24990,25034,26162,26214,26558,26602]
  | 2 => [84,396,1652,1964,30764,31220,32268,32724]
  | 3 => [472,2040,30840,32344]
  | 5 => [1568,31136]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xcfd55555540983e4 10976 (.node 0xc3954c8567a9e1e4 11004 (.node 0xc08d4ab56bc9f924 11009 (.node 0xc0254ab56bc9fc64 11010 (.node 0x1ff526b5b2bf3 11012 (.node 0x1ff5269fb2eb3 11014 .empty .empty) .empty) (.node 0xc0254be56969fc64 11008 .empty .empty)) (.node 0xc33d4c8567a9e4a4 11006 (.node 0xc08d4be56969f924 11007 .empty .empty) (.node 0xc33d4dd56509e4a4 11003 .empty .empty))) (.node 0xcccd536558699b24 10990 (.node 0xcc65536558699e64 10992 (.node 0xcc6552355ac99e64 10996 (.node 0xc3954dd56509e1e4 11001 .empty .empty) .empty) (.node 0xcccd52355ac99b24 10994 .empty .empty)) (.node 0xcf7d5555540986a4 10981 (.node 0xcf7d540556a986a4 10988 .empty .empty) (.node 0xcfd5540556a983e4 10983 .empty .empty)))) (.node 0xfc1932cd9b381d84 11018 (.node 0xf3412c7da6586744 11023 (.node 0xf0f12a4daa387ac4 11030 (.node 0xf0592b1da8987f84 11028 (.node 0xf0592a4daa387f84 11032 .empty .empty) .empty) (.node 0xf0f12b1da8987ac4 11026 .empty .empty)) (.node 0xf3e92c7da6586204 11024 (.node 0xf3412d2da4f86744 11020 .empty .empty) (.node 0xf3e92d2da4f86204 11021 .empty .empty))) (.node 0xff0135ad95f80544 11011 (.node 0xfcb1339d999818c4 11015 (.node 0xfcb132cd9b3818c4 11017 (.node 0xfc19339d99981d84 11016 .empty .empty) .empty) (.node 0xff0134fd97580544 11013 .empty .empty)) (.node 0x6012a6eab284f25018c5 11002 (.node 0x6012a642b3d4f25018c5 11005 .empty .empty) (.node 0x6012a91aad64cf306205 10995 .empty .empty)))))
private def branch1 : Index := (.node 0x67beaa02aa04c3500545 10974 (.node 0x619eaa02ab54c3506205 10986 (.node 0x6046a9b2ac34cd906205 10989 (.node 0x6046a642b284f0f01d85 10997 (.node 0x6012aaaaaa04c3507ac5 10978 (.node 0x6012aa02ab54c3507ac5 10985 .empty .empty) .empty) (.node 0x6046a91aad64cd906205 10993 .empty .empty)) (.node 0x619ea642b284f2500545 11000 (.node 0x6046aa02aa04c1f07f85 10963 .empty .empty) (.node 0x619eaa02aa04c3506745 10972 .empty .empty))) (.node 0x61caaaaaaa04c1f06205 10975 (.node 0x61caaa02aa04c1f06745 10965 (.node 0x61caa642b284f0f00545 10998 (.node 0x619eaaaaaa04c3506205 10979 .empty .empty) .empty) (.node 0x61caaa02ab54c1f06205 10982 .empty .empty)) (.node 0x6632aaaaaa04c35018c5 10980 (.node 0x6632aa02ab54c35018c5 10987 .empty .empty) (.node 0x6666aa02aa04c1f01d85 10966 .empty .empty)))) (.node 0x30095501550261a833a018c6 10970 (.node 0x7878958ed44c310018c5 11025 (.node 0x782c958ed44c31001d85 11027 (.node 0x782c9526d51c31001d85 11031 (.node 0x67eaaa02aa04c1f00545 10967 .empty .empty) .empty) (.node 0x78789526d51c310018c5 11029 .empty .empty)) (.node 0x79a09696d27c31000545 11019 (.node 0x79a0963ed32c31000545 11022 .empty .empty) (.node 0x30095321594279280c600546 10999 .empty .empty))) (.node 0x30cf5501550261a831000546 10971 (.node 0x30095555550261a8310018c6 10977 (.node 0x3009550155aa61a8310018c6 10984 (.node 0x30095501550261a83d600546 10969 .empty .empty) .empty) (.node 0x30235501550260f831001d86 10962 .empty .empty)) (.node 0x33195501550261a80c600546 10973 (.node 0x30e55501550260f831000546 10964 .empty .empty) (.node 0x1804aa80aa8130d418800c600547 10968 .empty .empty)))))
private def branch2 : Index := (.node 0x6012a9b2ac34cf306205 10991 branch0 branch1)
private def index : Index := branch2

private theorem incidence : coverTest (Archive.basis 2 82) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 82)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 82) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart082

namespace Levine.LowStarRows.Chart083

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10881,10965,11033,11085,11445,11489,11565,11641,12971,13055,13107,13159,13471,13515,13575,13651,19079,19155,19231,19275,19635,19687,19755,19839,21165,21241,21301,21345,21657,21709,21761,21845]
  | 1 => [6186,6270,6578,6630,7710,7754,8070,8146,24582,24658,24990,25034,26162,26214,26538,26622]
  | 2 => [84,460,1588,1964,30764,31156,32332,32724]
  | 3 => [408,2040,30840,32280]
  | 5 => [1632,31200]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc33d4d856709e1e4 17076 (.node 0xc00d4be56bc9f864 11092 (.node 0x1ff526bfb2ab3 11096 (.node 0x1ff52695b2ff3 11098 (.node 0x1fe026bfb2ff3 17076 .empty .empty) .empty) (.node 0xc00d4be56969fd24 11089 (.node 0xc00d4ab56bc9fd24 11091 .empty .empty) .empty)) (.node 0xc0a54be56969f864 11088 (.node 0xc0a54ab56bc9f864 11090 (.node 0xc0a54ab56969fd24 17076 .empty .empty) .empty) (.node 0xc33d4d8565a9e4a4 11083 (.node 0xc33d4cd56709e4a4 11086 .empty .empty) .empty))) (.node 0xcc6553355a699b24 11079 (.node 0xc3954d8565a9e1e4 11081 (.node 0xc3954cd56709e1e4 11084 (.node 0xc3954cd565a9e4a4 11080 .empty .empty) .empty) (.node 0xcc65533558c99e64 11075 (.node 0xcc6552655a699e64 11078 .empty .empty) .empty)) (.node 0xcccd533558c99b24 11074 (.node 0xcccd52655a699b24 11077 (.node 0xcccd526558c99e64 17076 .empty .empty) .empty) (.node 0xcf555555540987e4 11061 (.node 0xcf55540556a987e4 11071 .empty .empty) .empty))))
private def branch1 : Index := (.node 0xf3692d2da6586344 17076 (.node 0xf0592b4daa987ac4 11116 (.node 0xcffd5555540982a4 11060 (.node 0xcffd540556a982a4 11070 (.node 0xcffd5405540987e4 11051 .empty .empty) .empty) (.node 0xf0592b4da8387f84 11112 (.node 0xf0592a1daa987f84 11115 .empty .empty) .empty)) (.node 0xf0f12b4da8387ac4 11110 (.node 0xf0f12a1daa987ac4 11113 (.node 0xf0f12a1da8387f84 17076 .empty .empty) .empty) (.node 0xf3692d2da4f86604 11106 (.node 0xf3692c7da6586604 11108 .empty .empty) .empty))) (.node 0xfc31339d9b381984 11103 (.node 0xf3c12d2da4f86344 11105 (.node 0xf3c12c7da6586344 11107 (.node 0xf3c12c7da4f86604 11104 .empty .empty) .empty) (.node 0xfc31339d99981cc4 11099 (.node 0xfc3132cd9b381cc4 11101 .empty .empty) .empty)) (.node 0xfc99339d99981984 11100 (.node 0xfc9932cd9b381984 11102 (.node 0xfc9932cd99981cc4 17076 .empty .empty) .empty) (.node 0xff0134ad97f80544 11097 .empty .empty))))
private def branch2 : Index := (.node 0xcf55555556a982a4 17076 branch0 branch1)
private def branch3 : Index := (.node 0x6052aa02ab54c1507ac5 11064 (.node 0x6006a932ad34cd906605 11076 (.node 0x6006a6c2b2d4f2501985 11082 (.node 0x6006a66ab384f2501985 11085 (.node 0xffa934ad95580544 11094 .empty .empty) .empty) (.node 0x6006a932ac64cf306605 11072 (.node 0x6006a6c2b384f0f01985 11087 .empty .empty) .empty)) (.node 0x6006aa02ab54c1507f85 11063 (.node 0x6006aa02aa04c3f07f85 11044 (.node 0x6006a99aac64cd906605 11073 .empty .empty) .empty) (.node 0x6052aa02aa04c3f07ac5 11045 (.node 0x6006aaaaaa04c1507f85 11053 .empty .empty) .empty))) (.node 0x61caaa02ab54c1506345 11066 (.node 0x619eaa02ab54c1506605 11065 (.node 0x619eaa02aa04c3f06605 11046 (.node 0x6052aaaaaa04c1507ac5 11054 .empty .empty) .empty) (.node 0x61caaa02aa04c3f06345 11047 (.node 0x619eaaaaaa04c1506605 11055 .empty .empty) .empty)) (.node 0x6632aa02ab54c1501cc5 11067 (.node 0x6632aa02aa04c3f01cc5 11048 (.node 0x61caaaaaaa04c1506345 11056 .empty .empty) .empty) (.node 0x6632aaaaaa04c1501cc5 11057 .empty .empty))))
private def branch4 : Index := (.node 0x30035501550261f833001986 11043 (.node 0x67feaa02aa04c1500545 11042 (.node 0x67aaaa02aa04c3f00545 11050 (.node 0x6666aaaaaa04c1501985 11058 (.node 0x6666aa02ab54c1501985 11068 .empty .empty) .empty) (.node 0x67aaaaaaaa04c1500545 11059 (.node 0x67aaaa02ab54c1500545 11069 .empty .empty) .empty)) (.node 0x7878950ed41c33001985 11109 (.node 0x782c95a6d41c33001985 11111 (.node 0x782c950ed54c33001985 11114 .empty .empty) .empty) (.node 0x30035501550260a83fc00546 11034 (.node 0x7f809a56caac02a00545 11093 .empty .empty) .empty))) (.node 0x30e55501550260a831a00546 11038 (.node 0x30295501550260a831a01cc6 11036 (.node 0x30035555550260a833001986 11052 (.node 0x3003550155aa60a833001986 11062 .empty .empty) .empty) (.node 0x30cf5501550260a833000546 11037 (.node 0x30295501550260a83d600546 11035 .empty .empty) .empty)) (.node 0x33d55501550260a802a00546 11041 (.node 0x33335501550260a80cc00546 11040 (.node 0x33195501550260a80e600546 11039 .empty .empty) .empty) (.node 0x1801aa80aa81305419800cc00547 11033 .empty .empty))))
private def branch5 : Index := (.node 0x6666aa02aa04c3f01985 11049 branch3 branch4)
private def branch6 : Index := (.node 0xff0135fd95580544 11095 branch2 branch5)
private def index : Index := branch6

private theorem incidence : coverTest (Archive.basis 2 83) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 83)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 83) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart083

namespace Levine.LowStarRows.Chart084

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10793,10877,10881,10965,11565,11641,11653,11729,13107,13159,13211,13263,13367,13411,13471,13515,19231,19275,19383,19427,19483,19535,19635,19687,20997,21073,21165,21241,21761,21845,21929,22013]
  | 1 => [6426,6478,6578,6630,7710,7754,7862,7906,24886,24930,24990,25034,26162,26214,26266,26318]
  | 2 => [84,252,1796,1964,30764,30852,32636,32724]
  | 3 => [168,2040,30840,32552]
  | 4 => [1872,30928]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc33d49456969ee24 17086 (.node 0xc26d56a556a9e4a4 11152 (.node 0x1fdf2673b39b3 11188 (.node 0x1fdf25f1b49f3 11206 (.node 0x1fdf25dbb4cb3 17086 .empty .empty) (.node 0x1fdf2659b3cf3 17086 .empty .empty)) (.node 0xc26d4be56c29e4a4 11166 (.node 0xc26d4ab56e89e4a4 11172 .empty .empty) .empty)) (.node 0xc2c556a556a9e1e4 17086 (.node 0xc2c54ab56e89e1e4 17086 (.node 0xc26d57f55409e4a4 11146 .empty .empty) (.node 0xc2c54be56c29e1e4 11165 .empty .empty)) (.node 0xc33d48156bc9ee24 11158 (.node 0xc2c557f55409e1e4 11145 .empty .empty) .empty))) (.node 0xcc654ab56e8994e4 11171 (.node 0xc39549456969eb64 11154 (.node 0xc33d55555149ee24 17086 (.node 0xc33d540553e9ee24 11126 .empty .empty) (.node 0xc39548156bc9eb64 11157 .empty .empty)) (.node 0xc39555555149eb64 11122 (.node 0xc395540553e9eb64 11125 .empty .empty) .empty)) (.node 0xcccd4ab56e8991a4 17086 (.node 0xcc6556a556a994e4 11151 (.node 0xcc654be56c2994e4 11164 .empty .empty) (.node 0xcc6557f5540994e4 11144 .empty .empty)) (.node 0xcccd56a556a991a4 17086 (.node 0xcccd4be56c2991a4 11163 .empty .empty) .empty))))
private def branch1 : Index := (.node 0xf0f12f8da4f87044 11204 (.node 0xcd9d540553e99b24 11123 (.node 0xcd35555551499e64 17086 (.node 0xcd35494569699e64 17086 (.node 0xcd3548156bc99e64 11156 .empty .empty) (.node 0xcd35540553e99e64 11124 .empty .empty)) (.node 0xcd9d494569699b24 11153 (.node 0xcd9d48156bc99b24 11155 .empty .empty) .empty)) (.node 0xf05932cd9e787504 11190 (.node 0xf0592edda6587504 11208 (.node 0xcd9d555551499b24 11121 .empty .empty) (.node 0xf0592f8da4f87504 11205 .empty .empty)) (.node 0xf0f12edda6587044 17086 (.node 0xf059339d9cd87504 11187 .empty .empty) .empty))) (.node 0xf1a12c7da3187ac4 11199 (.node 0xf1092d2da1b87f84 17086 (.node 0xf0f1339d9cd87044 11186 (.node 0xf0f132cd9e787044 17086 .empty .empty) (.node 0xf1092c7da3187f84 11201 .empty .empty)) (.node 0xf109313d99987f84 17086 (.node 0xf109306d9b387f84 11183 .empty .empty) .empty)) (.node 0xf1a1313d99987ac4 11175 (.node 0xf1a1306d9b387ac4 11181 (.node 0xf1a12d2da1b87ac4 11193 .empty .empty) .empty) (.node 0xfe512f8da4f80544 11203 (.node 0xfe512edda6580544 11207 .empty .empty) .empty))))
private def branch2 : Index := (.node 0xcccd57f5540991a4 11143 branch0 branch1)
private def branch3 : Index := (.node 0x6136aaaaaa04f2500a85 11138 (.node 0xffa92d2da1b80a84 11195 (.node 0xff01306d9b380fc4 11179 (.node 0xff012c7da3180fc4 11197 (.node 0xfe51339d9cd80544 11185 .empty .empty) (.node 0xff012d2da1b80fc4 17086 .empty .empty)) (.node 0xffa92c7da3180a84 11202 (.node 0xff01313d99980fc4 17086 .empty .empty) .empty)) (.node 0x6136a4a2b614f2500a85 11162 (.node 0xffa9313d99980a84 11177 (.node 0xffa9306d9b380a84 11184 .empty .empty) (.node 0x6136a40ab744f2500a85 11170 .empty .empty)) (.node 0x6136aa02ab54f2500a85 11150 (.node 0x6136aa02aa04f2500fc5 11134 .empty .empty) .empty))) (.node 0x6162ab52aa04f0f00545 11141 (.node 0x6162aa02aa04f0f00fc5 11132 (.node 0x6162a40ab744f0f00a85 11169 (.node 0x6136ab52aa04f2500545 11142 .empty .empty) (.node 0x6162a4a2b614f0f00a85 11161 .empty .empty)) (.node 0x6162aaaaaa04f0f00a85 11137 (.node 0x6162aa02ab54f0f00a85 11149 .empty .empty) .empty)) (.node 0x6632a40ab744ca700a85 11168 (.node 0x61caaa02a8a4f5b00545 11119 (.node 0x619eaa02a8a4f7100545 11120 .empty .empty) .empty) (.node 0x6632aa02aa04ca700fc5 11130 (.node 0x6632a4a2b614ca700a85 11160 .empty .empty) .empty))))
private def branch4 : Index := (.node 0x7884989ecccc3a800a85 11176 (.node 0x6666aaaaaa04c8d00a85 11135 (.node 0x6666a4a2b614c8d00a85 11159 (.node 0x6632ab52aa04ca700545 11140 (.node 0x6632aaaaaa04ca700a85 11136 .empty .empty) (.node 0x6666a40ab744c8d00a85 11167 .empty .empty)) (.node 0x6666aa02ab54c8d00a85 11147 (.node 0x6666aa02aa04c8d00fc5 11128 .empty .empty) .empty)) (.node 0x7884963ed18c3a800a85 11200 (.node 0x669aaa02a8a4cf300545 11118 (.node 0x6666ab52aa04c8d00545 11139 .empty .empty) (.node 0x66ceaa02a8a4cd900545 11117 .empty .empty)) (.node 0x78849836cd9c3a800a85 11182 (.node 0x78849696d0dc3a800a85 11194 .empty .empty) .empty))) (.node 0x7f809836cd9c05400545 11178 (.node 0x78d0989ecccc38200a85 11174 (.node 0x78d09696d0dc38200a85 11192 (.node 0x78d0963ed18c38200a85 11198 .empty .empty) (.node 0x78d09836cd9c38200a85 11180 .empty .empty)) (.node 0x7f809696d0dc05400545 11191 (.node 0x7f80963ed18c05400545 11196 .empty .empty) .empty)) (.node 0x30b155015502787805400546 11131 (.node 0x309b55015502792805400546 11133 (.node 0x7f80989ecccc05400545 11173 .empty .empty) .empty) (.node 0x333355015502646805400546 11127 (.node 0x331955015502653805400546 11129 .empty .empty) .empty))))
private def branch5 : Index := (.node 0x6632aa02ab54ca700a85 11148 branch3 branch4)
private def branch6 : Index := (.node 0xfe5132cd9e780544 11189 branch2 branch5)
private def index : Index := branch6

private theorem incidence : coverTest (Archive.basis 2 84) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 84)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 84) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart084

namespace Levine.LowStarRows.Chart085

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10813,10857,10881,10965,11565,11641,11665,11717,13107,13159,13199,13275,13347,13431,13471,13515,19231,19275,19363,19447,19471,19547,19635,19687,21009,21061,21165,21241,21761,21845,21949,21993]
  | 1 => [6414,6490,6578,6630,7710,7754,7842,7926,24866,24950,24990,25034,26162,26214,26254,26330]
  | 2 => [84,188,1860,1964,30764,30916,32572,32724]
  | 3 => [232,2040,30840,32616]
  | 4 => [1808,30864]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc33d54055349ef64 11215 (.node 0xc24557a556a9e1e4 17094 (.node 0x1fda25fbb49f3 11284 (.node 0x1fcf2673b3db3 11269 (.node 0x1fcf25fbb4cb3 17094 .empty .empty) .empty) (.node 0xc24556f556a9e4a4 11235 (.node 0xc2454be56e29e1e4 11255 .empty .empty) .empty)) (.node 0xc2ed57a55409e1e4 11231 (.node 0xc2ed56f55409e4a4 11228 (.node 0xc2ed4ab56c89e4a4 11248 .empty .empty) .empty) (.node 0xc33d49156bc9ea24 11242 .empty .empty))) (.node 0xcc654be56e2990e4 11254 (.node 0xc395540551e9ef64 11211 (.node 0xc39548456969ef64 11238 (.node 0xc33d55555349ea24 17094 .empty .empty) .empty) (.node 0xcc654ab56e2995a4 11253 (.node 0xc395555551e9ea24 11212 .empty .empty) .empty)) (.node 0xcccd4be56c8990e4 11249 (.node 0xcccd4ab56c8995a4 17094 (.node 0xcc6557a556a990e4 11236 .empty .empty) .empty) (.node 0xcccd56f5540995a4 11226 .empty .empty))))
private def branch1 : Index := (.node 0xf0f1339d9c787104 11266 (.node 0xf0592fdda6587104 11287 (.node 0xcdb5484569699e64 17094 (.node 0xcd1d555553499b24 11216 (.node 0xcd1d49156bc99b24 11241 .empty .empty) .empty) (.node 0xcdb5540551e99e64 11209 (.node 0xcdb5491569699b24 11239 .empty .empty) .empty)) (.node 0xf0f12e8da4f87444 11283 (.node 0xf059339d9ed87104 11268 (.node 0xf05932cd9ed87444 11267 .empty .empty) .empty) (.node 0xf0f132cd9c787444 17094 .empty .empty))) (.node 0xf189316d99987ac4 11260 (.node 0xf121316d9b387ac4 11264 (.node 0xf121303d9b387f84 11262 (.node 0xf1212d2da3b87ac4 11281 .empty .empty) .empty) (.node 0xf189303d99987f84 17094 (.node 0xf1892c7da1187f84 11273 .empty .empty) .empty)) (.node 0xfed132cd9c780544 11265 (.node 0xfed12e8da4f80544 11282 (.node 0xfe792e8da6580544 11286 .empty .empty) .empty) (.node 0xff012c7da3b80e84 11280 .empty .empty))))
private def branch2 : Index := (.node 0xcd1d48456bc99e64 11240 branch0 branch1)
private def branch3 : Index := (.node 0x6122aa02ab54f2500bc5 11234 (.node 0x6122a422b714f2500bc5 11252 (.node 0xffa92d2da1180bc4 11279 (.node 0xffa92c7da1180e84 11274 (.node 0xff01316d9b380bc4 11263 .empty .empty) .empty) (.node 0x6122a422b714f0f00e85 11251 (.node 0xffa9303d99980e84 11259 .empty .empty) .empty)) (.node 0x6122a55ab644f2500545 11247 (.node 0x6122a48ab644f2500bc5 11246 (.node 0x6122a48ab644f0f00e85 11245 .empty .empty) .empty) (.node 0x6122aa02ab54f0f00e85 11233 .empty .empty))) (.node 0x6176aa02aa04f2500bc5 11222 (.node 0x6122ab7aaa04f2500545 11227 (.node 0x6122aaaaaa04f2500bc5 11225 (.node 0x6122aaaaaa04f0f00e85 11224 .empty .empty) .empty) (.node 0x6176aa02aa04f0f00e85 11220 (.node 0x6122abd2aa04f0f00545 11230 .empty .empty) .empty)) (.node 0x61caaa02a8f4f5100545 11210 (.node 0x61caa422b4b4f5100545 11237 (.node 0x619eaa02a9a4f5100545 11214 .empty .empty) .empty) (.node 0x6632a422b714c8700e85 11250 .empty .empty))))
private def branch4 : Index := (.node 0x7890981ecccc3a200e85 11257 (.node 0x668eaa02a9a4cd900545 11213 (.node 0x6632abd2aa04c8700545 11229 (.node 0x6632aaaaaa04c8700e85 11223 (.node 0x6632aa02ab54c8700e85 11232 .empty .empty) .empty) (.node 0x6666aa02aa04cad00bc5 11218 (.node 0x6666a422b644c8700e85 11243 .empty .empty) .empty)) (.node 0x78909696d08c3a200bc5 11277 (.node 0x7890963ed08c3a200e85 11271 (.node 0x782c9746d32c38800545 11285 .empty .empty) .empty) (.node 0x78909696d08c3d600545 11276 .empty .empty))) (.node 0x7f809696d08c05e00545 11275 (.node 0x78c49696d08c38800bc5 11278 (.node 0x78c4963ed08c38800e85 11272 (.node 0x7890981ecd9c38800e85 11261 .empty .empty) .empty) (.node 0x7f80963ed08c07400545 11270 (.node 0x78c4981ecccc38800e85 11258 .empty .empty) .empty)) (.node 0x309155015502792805e00546 11221 (.node 0x309155015502787807400546 11219 (.node 0x7f80981ecccc07400545 11256 .empty .empty) .empty) (.node 0x331955015502643807400546 11217 .empty .empty))))
private def branch5 : Index := (.node 0x6632a48ab644c8700e85 11244 branch3 branch4)
private def branch6 : Index := (.node 0xff012d2da3b80bc4 17094 branch2 branch5)
private def index : Index := branch6

private theorem incidence : coverTest (Archive.basis 2 85) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 85)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 85) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart085

namespace Levine.LowStarRows.Chart086

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [8357,8433,9993,10077,10881,10965,11565,11641,13107,13159,13471,13515,14615,14659,16059,16111,16699,16751,18071,18115,19231,19275,19635,19687,21165,21241,21761,21845,22665,22749,24357,24433]
  | 1 => [5014,5058,5178,5230,6578,6630,7710,7754,24990,25034,26162,26214,27578,27630,27670,27714]
  | 2 => [84,1964,2596,3548,29276,30116,30764,32724]
  | 3 => [2040,3464,29192,30840]
  | 4 => [2672,30192]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc33d7c95a658a704 17147 (.node 0x1d7c258fbeef3 11416 (.node 0x1afbaaaabebb3 17147 (.node 0x1aeeaaaabeef3 17138 (.node 0x1867afb8beef3 17138 .empty .empty) .empty) (.node 0x1afbafb8b49f3 11385 .empty .empty)) (.node 0xc33d5405f778a704 11417 (.node 0x1ff520b7bebb3 11408 (.node 0x1ff5209dbeef3 11415 .empty .empty) .empty) (.node 0xc33d7c950789e4a4 11305 .empty .empty))) (.node 0xc3957c950789e1e4 11304 (.node 0xc33d7dc5a658a244 17138 (.node 0xc33d7dc5540946e4 11340 (.node 0xc33d7dc50529e4a4 11298 .empty .empty) .empty) (.node 0xc3955555f5d8a244 11412 .empty .empty)) (.node 0xc3957c95f5d80544 11413 (.node 0xc3957c95a4f8a704 11383 (.node 0xc3957c9556a943a4 11345 .empty .empty) .empty) (.node 0xc3957dc50529e1e4 11297 .empty .empty))))
private def branch1 : Index := (.node 0xc3957dc5a4f8a244 11384 branch0 (.node 0xcccd62256bc93964 11359 (.node 0xcc65637569693c24 11352 (.node 0xcc6562259b38ddc4 11375 (.node 0xcc6562253ae99e64 11323 (.node 0xcc654ab5ca18ddc4 11403 .empty .empty) .empty) (.node 0xcc65637538499e64 11317 .empty .empty)) (.node 0xcccd4be5c8b8d884 11396 (.node 0xcc656375ca187ac4 11406 (.node 0xcc6563759b38d884 11377 .empty .empty) .empty) (.node 0xcccd62253ae99b24 11322 .empty .empty))) (.node 0xd775540556a946e4 11344 (.node 0xcccd637538499b24 11316 (.node 0xcccd6225c8b87f84 17138 (.node 0xcccd62259998ddc4 17138 .empty .empty) .empty) (.node 0xcccd63759998d884 17147 .empty .empty)) (.node 0xd77555550529e4a4 11296 (.node 0xd7755405f7780544 11418 .empty .empty) (.node 0xd7755555540946e4 11338 .empty .empty)))))
private def branch2 : Index := (.node 0xd82d4be569693c24 11350 (.node 0xd7dd5405f5d80544 11411 (.node 0xd7dd540556a943a4 11343 (.node 0xd7dd54050789e1e4 11302 (.node 0xd7757c95a6580544 11392 .empty .empty) .empty) (.node 0xd7dd5405a4f8a704 11382 .empty .empty)) (.node 0xd82d4ab5ca187f84 17147 (.node 0xd82d4ab56bc93c24 11358 (.node 0xd7dd5555540943a4 11337 .empty .empty) .empty) (.node 0xd82d4be538499e64 11313 .empty .empty))) (.node 0xd8854ab56bc93964 11357 (.node 0xd82d62259b387f84 11376 (.node 0xd82d4be5ca187ac4 11404 (.node 0xd82d4be59b38d884 11373 .empty .empty) .empty) (.node 0xd8854ab53ae99b24 11321 .empty .empty)) (.node 0xd8854be569693964 11349 (.node 0xd8854ab5c8b87f84 17138 (.node 0xd8854ab59998ddc4 17138 .empty .empty) .empty) (.node 0xd8854be5c8b87ac4 11397 .empty .empty))))
private def branch3 : Index := (.node 0xd885637599987ac4 11368 branch2 (.node 0xe4b932cd69693c24 17138 (.node 0xe411339d6bc93964 11356 (.node 0xe41132cd9b38ddc4 11371 (.node 0xe41132cd3ae99e64 17147 (.node 0xe4111a5d6bc99e64 11354 .empty .empty) .empty) (.node 0xe411339d3ae99b24 11320 .empty .empty)) (.node 0xe4b91b0d69699b24 11347 (.node 0xe411339dc8b87f84 11395 (.node 0xe411339d9998ddc4 11363 .empty .empty) .empty) (.node 0xe4b932cd38499e64 17138 .empty .empty))) (.node 0xeb4904ed56a9e4a4 11341 (.node 0xe4b9339d38499b24 11311 (.node 0xe4b932cdca187ac4 11401 (.node 0xe4b932cd9b38d884 11372 .empty .empty) .empty) (.node 0xe4b9339d9998d884 11364 .empty .empty)) (.node 0xeb492c7da658a704 11389 (.node 0xeb492c7d0789e4a4 11300 .empty .empty) (.node 0xeb492d2d0789e1e4 17138 .empty .empty)))))
private def branch4 : Index := (.node 0xd7755555a658a244 17138 branch1 branch3)
private def branch5 : Index := (.node 0xf0591a5dca187f84 11399 (.node 0xebe12c7d540946e4 11330 (.node 0xebe105bd5409e1e4 11329 (.node 0xeb492d2df5d80544 11409 (.node 0xeb492d2da4f8a704 11380 .empty .empty) .empty) (.node 0xebe12c7d0529e4a4 11290 .empty .empty)) (.node 0xebe12d2da4f8a244 11379 (.node 0xebe12d2d0529e1e4 17147 (.node 0xebe12c7da658a244 11388 .empty .empty) .empty) (.node 0xf0591a5d6bc93c24 11353 .empty .empty))) (.node 0xf05932cd3ae93c24 11319 (.node 0xf0591b0d9998ddc4 11361 (.node 0xf0591b0d6bc93964 11355 (.node 0xf0591b0d3ae99b24 11318 .empty .empty) .empty) (.node 0xf0591b0dc8b87f84 11394 .empty .empty)) (.node 0xf0f11a5d9b38d884 11369 (.node 0xf0f11a5d69693c24 17138 (.node 0xf0f11a5d38499e64 17138 .empty .empty) .empty) (.node 0xf0f11a5dca187ac4 11398 .empty .empty))))
private def branch6 : Index := (.node 0xf0f11b0d69693964 17147 branch5 (.node 0xffa904ed0529e4a4 11289 (.node 0xff0105bd0789e1e4 17138 (.node 0xff0104ed56a946e4 17147 (.node 0xf0f1339d38493964 11309 (.node 0xf0f11b0dc8b87ac4 11393 .empty .empty) .empty) (.node 0xff0104edf7780544 11414 .empty .empty)) (.node 0xff0105bdf5d80544 11407 (.node 0xff0105bda4f8a704 11378 (.node 0xff0105bd56a943a4 17138 .empty .empty) .empty) (.node 0xff012c7d078946e4 11299 .empty .empty))) (.node 0x619eaa028294f250a705 11294 (.node 0xffa905bd540943a4 11328 (.node 0xffa904eda658a244 11387 (.node 0xffa904ed540946e4 11325 .empty .empty) .empty) (.node 0xffa92d2d052943a4 11292 .empty .empty)) (.node 0x619eaa02aa04a370a705 11334 (.node 0x619eaa0283c4f250a245 11303 .empty .empty) (.node 0x619eaa02d32c5380a245 11390 .empty .empty)))))
private def branch7 : Index := (.node 0x6632b112cd9c6c400545 11374 (.node 0x61caaaaaaa04a1d0a245 11336 (.node 0x61caaa02d27c5380a245 11381 (.node 0x61caaa02ab54a1d0a245 11342 (.node 0x61caaa0283c4f0f0a245 11301 .empty .empty) .empty) (.node 0x61caaa02faec51200545 11410 .empty .empty)) (.node 0x6632b1129c24cf300545 11315 (.node 0x6632a55ae50c6c400545 11402 (.node 0x61cabe4aaa04a1d00545 11339 .empty .empty) .empty) (.node 0x6632b112b4b49e100545 11351 .empty .empty))) (.node 0x6bbaaa02aa04a3700545 11335 (.node 0x6666b112cccc6c400545 11366 (.node 0x6666b1129c24cd900545 11314 (.node 0x6632b112e50c3d600545 11405 .empty .empty) .empty) (.node 0x6bbaaa028294f2500545 11295 .empty .empty)) (.node 0x6c42a55a9c24cd900545 11312 (.node 0x6beeaa02aa04a1d00545 11333 (.node 0x6bbaaa02d32c51200545 11391 .empty .empty) .empty) (.node 0x6c42a55acccc6c400545 11365 .empty .empty))))
private def branch8 : Index := (.node 0x6c42b112cccc3d600545 11367 branch7 (.node 0x782c8d869c24cd900545 11306 (.node 0x72089966e50c3d600545 11400 (.node 0x72089966b4b49e100545 11348 (.node 0x720899669c24cf300545 11308 (.node 0x72088d86b4b4cd900545 11346 .empty .empty) .empty) (.node 0x72089966cd9c6c400545 11370 .empty .empty)) (.node 0x75a48276aa04f2500545 11326 (.node 0x720899cecccc6c400545 11362 (.node 0x720899ce9c24cd900545 11310 .empty .empty) .empty) (.node 0x75a49696aa04a1d00545 11331 .empty .empty))) (.node 0x7f808276d32c51200545 11386 (.node 0x7f8082768294f2500545 11288 (.node 0x782c99669c249e100545 11307 (.node 0x782c8d86cccc6c400545 11360 .empty .empty) .empty) (.node 0x7f808276aa04a3700545 11324 .empty .empty)) (.node 0x7f8096968294a1d00545 11291 (.node 0x7f8082deaa04a1d00545 11327 .empty .empty) (.node 0x30e55501550250e851200546 11332 .empty .empty)))))
private def branch9 : Index := (.node 0x61caaa028294f0f0a705 11293 branch6 branch8)
private def branch10 : Index := (.node 0xeb492d2d56a943a4 17138 branch4 branch9)
private def index : Index := branch10

private theorem incidence : coverTest (Archive.basis 2 86) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 86)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 86) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart086
