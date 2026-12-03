import Levine.LowUnsignedPriceMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem rowAtFrom0 : Covers rowAt 0 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom8 : Covers rowAt 8 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom16 : Covers rowAt 16 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom24 : Covers rowAt 24 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom32 : Covers rowAt 32 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom40 : Covers rowAt 40 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom48 : Covers rowAt 48 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom56 : Covers rowAt 56 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom64 : Covers rowAt 64 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom72 : Covers rowAt 72 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom80 : Covers rowAt 80 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom88 : Covers rowAt 88 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom96 : Covers rowAt 96 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom104 : Covers rowAt 104 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom112 : Covers rowAt 112 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom120 : Covers rowAt 120 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom128 : Covers rowAt 128 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom136 : Covers rowAt 136 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom144 : Covers rowAt 144 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom152 : Covers rowAt 152 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom160 : Covers rowAt 160 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom168 : Covers rowAt 168 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom176 : Covers rowAt 176 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom184 : Covers rowAt 184 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom192 : Covers rowAt 192 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom200 : Covers rowAt 200 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom208 : Covers rowAt 208 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom216 : Covers rowAt 216 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom224 : Covers rowAt 224 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom232 : Covers rowAt 232 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom240 : Covers rowAt 240 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom248 : Covers rowAt 248 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom256 : Covers rowAt 256 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom264 : Covers rowAt 264 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom272 : Covers rowAt 272 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom280 : Covers rowAt 280 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom288 : Covers rowAt 288 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom296 : Covers rowAt 296 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom304 : Covers rowAt 304 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom312 : Covers rowAt 312 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom320 : Covers rowAt 320 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom328 : Covers rowAt 328 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom336 : Covers rowAt 336 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom344 : Covers rowAt 344 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom352 : Covers rowAt 352 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom360 : Covers rowAt 360 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom368 : Covers rowAt 368 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom376 : Covers rowAt 376 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom384 : Covers rowAt 384 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom392 : Covers rowAt 392 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom400 : Covers rowAt 400 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom408 : Covers rowAt 408 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom416 : Covers rowAt 416 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom424 : Covers rowAt 424 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom432 : Covers rowAt 432 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom440 : Covers rowAt 440 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom448 : Covers rowAt 448 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom456 : Covers rowAt 456 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom464 : Covers rowAt 464 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom472 : Covers rowAt 472 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom480 : Covers rowAt 480 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom488 : Covers rowAt 488 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom496 : Covers rowAt 496 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom504 : Covers rowAt 504 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom512 : Covers rowAt 512 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom520 : Covers rowAt 520 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom528 : Covers rowAt 528 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom536 : Covers rowAt 536 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom544 : Covers rowAt 544 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom552 : Covers rowAt 552 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom560 : Covers rowAt 560 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom568 : Covers rowAt 568 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom576 : Covers rowAt 576 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom584 : Covers rowAt 584 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom592 : Covers rowAt 592 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom600 : Covers rowAt 600 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom608 : Covers rowAt 608 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom616 : Covers rowAt 616 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom624 : Covers rowAt 624 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom632 : Covers rowAt 632 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom640 : Covers rowAt 640 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom648 : Covers rowAt 648 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom656 : Covers rowAt 656 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom664 : Covers rowAt 664 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom672 : Covers rowAt 672 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom680 : Covers rowAt 680 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom688 : Covers rowAt 688 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom696 : Covers rowAt 696 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom704 : Covers rowAt 704 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom712 : Covers rowAt 712 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom720 : Covers rowAt 720 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom728 : Covers rowAt 728 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom736 : Covers rowAt 736 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom744 : Covers rowAt 744 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom752 : Covers rowAt 752 8 :=
  covers_checked (by decide +kernel)

private theorem rowAtFrom760 : Covers rowAt 760 8 :=
  covers_checked (by decide +kernel)

theorem rowAtPart000 : Covers rowAt 0 768 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join rowAtFrom0 (covers_join rowAtFrom8 rowAtFrom16)) (covers_join rowAtFrom24 (covers_join rowAtFrom32 rowAtFrom40))) (covers_join (covers_join rowAtFrom48 (covers_join rowAtFrom56 rowAtFrom64)) (covers_join rowAtFrom72 (covers_join rowAtFrom80 rowAtFrom88)))) (covers_join (covers_join (covers_join rowAtFrom96 (covers_join rowAtFrom104 rowAtFrom112)) (covers_join rowAtFrom120 (covers_join rowAtFrom128 rowAtFrom136))) (covers_join (covers_join rowAtFrom144 (covers_join rowAtFrom152 rowAtFrom160)) (covers_join rowAtFrom168 (covers_join rowAtFrom176 rowAtFrom184))))) (covers_join (covers_join (covers_join (covers_join rowAtFrom192 (covers_join rowAtFrom200 rowAtFrom208)) (covers_join rowAtFrom216 (covers_join rowAtFrom224 rowAtFrom232))) (covers_join (covers_join rowAtFrom240 (covers_join rowAtFrom248 rowAtFrom256)) (covers_join rowAtFrom264 (covers_join rowAtFrom272 rowAtFrom280)))) (covers_join (covers_join (covers_join rowAtFrom288 (covers_join rowAtFrom296 rowAtFrom304)) (covers_join rowAtFrom312 (covers_join rowAtFrom320 rowAtFrom328))) (covers_join (covers_join rowAtFrom336 (covers_join rowAtFrom344 rowAtFrom352)) (covers_join rowAtFrom360 (covers_join rowAtFrom368 rowAtFrom376)))))) (covers_join (covers_join (covers_join (covers_join (covers_join rowAtFrom384 (covers_join rowAtFrom392 rowAtFrom400)) (covers_join rowAtFrom408 (covers_join rowAtFrom416 rowAtFrom424))) (covers_join (covers_join rowAtFrom432 (covers_join rowAtFrom440 rowAtFrom448)) (covers_join rowAtFrom456 (covers_join rowAtFrom464 rowAtFrom472)))) (covers_join (covers_join (covers_join rowAtFrom480 (covers_join rowAtFrom488 rowAtFrom496)) (covers_join rowAtFrom504 (covers_join rowAtFrom512 rowAtFrom520))) (covers_join (covers_join rowAtFrom528 (covers_join rowAtFrom536 rowAtFrom544)) (covers_join rowAtFrom552 (covers_join rowAtFrom560 rowAtFrom568))))) (covers_join (covers_join (covers_join (covers_join rowAtFrom576 (covers_join rowAtFrom584 rowAtFrom592)) (covers_join rowAtFrom600 (covers_join rowAtFrom608 rowAtFrom616))) (covers_join (covers_join rowAtFrom624 (covers_join rowAtFrom632 rowAtFrom640)) (covers_join rowAtFrom648 (covers_join rowAtFrom656 rowAtFrom664)))) (covers_join (covers_join (covers_join rowAtFrom672 (covers_join rowAtFrom680 rowAtFrom688)) (covers_join rowAtFrom696 (covers_join rowAtFrom704 rowAtFrom712))) (covers_join (covers_join rowAtFrom720 (covers_join rowAtFrom728 rowAtFrom736)) (covers_join rowAtFrom744 (covers_join rowAtFrom752 rowAtFrom760)))))))

end Levine.LowUnsigned
