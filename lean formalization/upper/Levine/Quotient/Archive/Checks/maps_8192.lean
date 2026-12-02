import Levine.Quotient.Archive.Atlas
import Levine.Quotient.CensusActionsWide

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_maps_8192 : Holds (wideChecked groupMap groupEdge) 8192 8224 := @tile (wideChecked groupMap groupEdge) 8192 32 (by decide)

private theorem tile_maps_8224 : Holds (wideChecked groupMap groupEdge) 8224 8256 := @tile (wideChecked groupMap groupEdge) 8224 32 (by decide)

private theorem tile_maps_8256 : Holds (wideChecked groupMap groupEdge) 8256 8288 := @tile (wideChecked groupMap groupEdge) 8256 32 (by decide)

private theorem tile_maps_8288 : Holds (wideChecked groupMap groupEdge) 8288 8320 := @tile (wideChecked groupMap groupEdge) 8288 32 (by decide)

private theorem tile_maps_8320 : Holds (wideChecked groupMap groupEdge) 8320 8352 := @tile (wideChecked groupMap groupEdge) 8320 32 (by decide)

private theorem tile_maps_8352 : Holds (wideChecked groupMap groupEdge) 8352 8384 := @tile (wideChecked groupMap groupEdge) 8352 32 (by decide)

private theorem tile_maps_8384 : Holds (wideChecked groupMap groupEdge) 8384 8416 := @tile (wideChecked groupMap groupEdge) 8384 32 (by decide)

private theorem tile_maps_8416 : Holds (wideChecked groupMap groupEdge) 8416 8448 := @tile (wideChecked groupMap groupEdge) 8416 32 (by decide)

private theorem tile_maps_8448 : Holds (wideChecked groupMap groupEdge) 8448 8480 := @tile (wideChecked groupMap groupEdge) 8448 32 (by decide)

private theorem tile_maps_8480 : Holds (wideChecked groupMap groupEdge) 8480 8512 := @tile (wideChecked groupMap groupEdge) 8480 32 (by decide)

private theorem tile_maps_8512 : Holds (wideChecked groupMap groupEdge) 8512 8544 := @tile (wideChecked groupMap groupEdge) 8512 32 (by decide)

private theorem tile_maps_8544 : Holds (wideChecked groupMap groupEdge) 8544 8576 := @tile (wideChecked groupMap groupEdge) 8544 32 (by decide)

private theorem tile_maps_8576 : Holds (wideChecked groupMap groupEdge) 8576 8608 := @tile (wideChecked groupMap groupEdge) 8576 32 (by decide)

private theorem tile_maps_8608 : Holds (wideChecked groupMap groupEdge) 8608 8640 := @tile (wideChecked groupMap groupEdge) 8608 32 (by decide)

private theorem tile_maps_8640 : Holds (wideChecked groupMap groupEdge) 8640 8672 := @tile (wideChecked groupMap groupEdge) 8640 32 (by decide)

private theorem tile_maps_8672 : Holds (wideChecked groupMap groupEdge) 8672 8704 := @tile (wideChecked groupMap groupEdge) 8672 32 (by decide)

private theorem tile_maps_8704 : Holds (wideChecked groupMap groupEdge) 8704 8736 := @tile (wideChecked groupMap groupEdge) 8704 32 (by decide)

private theorem tile_maps_8736 : Holds (wideChecked groupMap groupEdge) 8736 8768 := @tile (wideChecked groupMap groupEdge) 8736 32 (by decide)

private theorem tile_maps_8768 : Holds (wideChecked groupMap groupEdge) 8768 8800 := @tile (wideChecked groupMap groupEdge) 8768 32 (by decide)

private theorem tile_maps_8800 : Holds (wideChecked groupMap groupEdge) 8800 8832 := @tile (wideChecked groupMap groupEdge) 8800 32 (by decide)

private theorem tile_maps_8832 : Holds (wideChecked groupMap groupEdge) 8832 8864 := @tile (wideChecked groupMap groupEdge) 8832 32 (by decide)

private theorem tile_maps_8864 : Holds (wideChecked groupMap groupEdge) 8864 8896 := @tile (wideChecked groupMap groupEdge) 8864 32 (by decide)

private theorem tile_maps_8896 : Holds (wideChecked groupMap groupEdge) 8896 8928 := @tile (wideChecked groupMap groupEdge) 8896 32 (by decide)

private theorem tile_maps_8928 : Holds (wideChecked groupMap groupEdge) 8928 8960 := @tile (wideChecked groupMap groupEdge) 8928 32 (by decide)

private theorem tile_maps_8960 : Holds (wideChecked groupMap groupEdge) 8960 8992 := @tile (wideChecked groupMap groupEdge) 8960 32 (by decide)

private theorem tile_maps_8992 : Holds (wideChecked groupMap groupEdge) 8992 9024 := @tile (wideChecked groupMap groupEdge) 8992 32 (by decide)

private theorem tile_maps_9024 : Holds (wideChecked groupMap groupEdge) 9024 9056 := @tile (wideChecked groupMap groupEdge) 9024 32 (by decide)

private theorem tile_maps_9056 : Holds (wideChecked groupMap groupEdge) 9056 9088 := @tile (wideChecked groupMap groupEdge) 9056 32 (by decide)

private theorem tile_maps_9088 : Holds (wideChecked groupMap groupEdge) 9088 9120 := @tile (wideChecked groupMap groupEdge) 9088 32 (by decide)

private theorem tile_maps_9120 : Holds (wideChecked groupMap groupEdge) 9120 9152 := @tile (wideChecked groupMap groupEdge) 9120 32 (by decide)

private theorem tile_maps_9152 : Holds (wideChecked groupMap groupEdge) 9152 9184 := @tile (wideChecked groupMap groupEdge) 9152 32 (by decide)

private theorem tile_maps_9184 : Holds (wideChecked groupMap groupEdge) 9184 9216 := @tile (wideChecked groupMap groupEdge) 9184 32 (by decide)

theorem maps_8192 : Holds (wideChecked groupMap groupEdge) 8192 9216 :=
  (join (join (join (join (join tile_maps_8192 tile_maps_8224) (join tile_maps_8256 tile_maps_8288)) (join (join tile_maps_8320 tile_maps_8352) (join tile_maps_8384 tile_maps_8416))) (join (join (join tile_maps_8448 tile_maps_8480) (join tile_maps_8512 tile_maps_8544)) (join (join tile_maps_8576 tile_maps_8608) (join tile_maps_8640 tile_maps_8672)))) (join (join (join (join tile_maps_8704 tile_maps_8736) (join tile_maps_8768 tile_maps_8800)) (join (join tile_maps_8832 tile_maps_8864) (join tile_maps_8896 tile_maps_8928))) (join (join (join tile_maps_8960 tile_maps_8992) (join tile_maps_9024 tile_maps_9056)) (join (join tile_maps_9088 tile_maps_9120) (join tile_maps_9152 tile_maps_9184)))))

private theorem tile_maps_9216 : Holds (wideChecked groupMap groupEdge) 9216 9248 := @tile (wideChecked groupMap groupEdge) 9216 32 (by decide)

private theorem tile_maps_9248 : Holds (wideChecked groupMap groupEdge) 9248 9280 := @tile (wideChecked groupMap groupEdge) 9248 32 (by decide)

private theorem tile_maps_9280 : Holds (wideChecked groupMap groupEdge) 9280 9312 := @tile (wideChecked groupMap groupEdge) 9280 32 (by decide)

private theorem tile_maps_9312 : Holds (wideChecked groupMap groupEdge) 9312 9344 := @tile (wideChecked groupMap groupEdge) 9312 32 (by decide)

private theorem tile_maps_9344 : Holds (wideChecked groupMap groupEdge) 9344 9376 := @tile (wideChecked groupMap groupEdge) 9344 32 (by decide)

private theorem tile_maps_9376 : Holds (wideChecked groupMap groupEdge) 9376 9408 := @tile (wideChecked groupMap groupEdge) 9376 32 (by decide)

private theorem tile_maps_9408 : Holds (wideChecked groupMap groupEdge) 9408 9440 := @tile (wideChecked groupMap groupEdge) 9408 32 (by decide)

private theorem tile_maps_9440 : Holds (wideChecked groupMap groupEdge) 9440 9472 := @tile (wideChecked groupMap groupEdge) 9440 32 (by decide)

private theorem tile_maps_9472 : Holds (wideChecked groupMap groupEdge) 9472 9504 := @tile (wideChecked groupMap groupEdge) 9472 32 (by decide)

private theorem tile_maps_9504 : Holds (wideChecked groupMap groupEdge) 9504 9536 := @tile (wideChecked groupMap groupEdge) 9504 32 (by decide)

private theorem tile_maps_9536 : Holds (wideChecked groupMap groupEdge) 9536 9568 := @tile (wideChecked groupMap groupEdge) 9536 32 (by decide)

private theorem tile_maps_9568 : Holds (wideChecked groupMap groupEdge) 9568 9600 := @tile (wideChecked groupMap groupEdge) 9568 32 (by decide)

private theorem tile_maps_9600 : Holds (wideChecked groupMap groupEdge) 9600 9632 := @tile (wideChecked groupMap groupEdge) 9600 32 (by decide)

private theorem tile_maps_9632 : Holds (wideChecked groupMap groupEdge) 9632 9664 := @tile (wideChecked groupMap groupEdge) 9632 32 (by decide)

private theorem tile_maps_9664 : Holds (wideChecked groupMap groupEdge) 9664 9696 := @tile (wideChecked groupMap groupEdge) 9664 32 (by decide)

private theorem tile_maps_9696 : Holds (wideChecked groupMap groupEdge) 9696 9728 := @tile (wideChecked groupMap groupEdge) 9696 32 (by decide)

private theorem tile_maps_9728 : Holds (wideChecked groupMap groupEdge) 9728 9760 := @tile (wideChecked groupMap groupEdge) 9728 32 (by decide)

private theorem tile_maps_9760 : Holds (wideChecked groupMap groupEdge) 9760 9792 := @tile (wideChecked groupMap groupEdge) 9760 32 (by decide)

private theorem tile_maps_9792 : Holds (wideChecked groupMap groupEdge) 9792 9824 := @tile (wideChecked groupMap groupEdge) 9792 32 (by decide)

private theorem tile_maps_9824 : Holds (wideChecked groupMap groupEdge) 9824 9856 := @tile (wideChecked groupMap groupEdge) 9824 32 (by decide)

private theorem tile_maps_9856 : Holds (wideChecked groupMap groupEdge) 9856 9888 := @tile (wideChecked groupMap groupEdge) 9856 32 (by decide)

private theorem tile_maps_9888 : Holds (wideChecked groupMap groupEdge) 9888 9920 := @tile (wideChecked groupMap groupEdge) 9888 32 (by decide)

private theorem tile_maps_9920 : Holds (wideChecked groupMap groupEdge) 9920 9952 := @tile (wideChecked groupMap groupEdge) 9920 32 (by decide)

private theorem tile_maps_9952 : Holds (wideChecked groupMap groupEdge) 9952 9984 := @tile (wideChecked groupMap groupEdge) 9952 32 (by decide)

private theorem tile_maps_9984 : Holds (wideChecked groupMap groupEdge) 9984 10016 := @tile (wideChecked groupMap groupEdge) 9984 32 (by decide)

private theorem tile_maps_10016 : Holds (wideChecked groupMap groupEdge) 10016 10048 := @tile (wideChecked groupMap groupEdge) 10016 32 (by decide)

private theorem tile_maps_10048 : Holds (wideChecked groupMap groupEdge) 10048 10080 := @tile (wideChecked groupMap groupEdge) 10048 32 (by decide)

private theorem tile_maps_10080 : Holds (wideChecked groupMap groupEdge) 10080 10112 := @tile (wideChecked groupMap groupEdge) 10080 32 (by decide)

private theorem tile_maps_10112 : Holds (wideChecked groupMap groupEdge) 10112 10144 := @tile (wideChecked groupMap groupEdge) 10112 32 (by decide)

private theorem tile_maps_10144 : Holds (wideChecked groupMap groupEdge) 10144 10176 := @tile (wideChecked groupMap groupEdge) 10144 32 (by decide)

private theorem tile_maps_10176 : Holds (wideChecked groupMap groupEdge) 10176 10208 := @tile (wideChecked groupMap groupEdge) 10176 32 (by decide)

private theorem tile_maps_10208 : Holds (wideChecked groupMap groupEdge) 10208 10240 := @tile (wideChecked groupMap groupEdge) 10208 32 (by decide)

theorem maps_9216 : Holds (wideChecked groupMap groupEdge) 9216 10240 :=
  (join (join (join (join (join tile_maps_9216 tile_maps_9248) (join tile_maps_9280 tile_maps_9312)) (join (join tile_maps_9344 tile_maps_9376) (join tile_maps_9408 tile_maps_9440))) (join (join (join tile_maps_9472 tile_maps_9504) (join tile_maps_9536 tile_maps_9568)) (join (join tile_maps_9600 tile_maps_9632) (join tile_maps_9664 tile_maps_9696)))) (join (join (join (join tile_maps_9728 tile_maps_9760) (join tile_maps_9792 tile_maps_9824)) (join (join tile_maps_9856 tile_maps_9888) (join tile_maps_9920 tile_maps_9952))) (join (join (join tile_maps_9984 tile_maps_10016) (join tile_maps_10048 tile_maps_10080)) (join (join tile_maps_10112 tile_maps_10144) (join tile_maps_10176 tile_maps_10208)))))

private theorem tile_maps_10240 : Holds (wideChecked groupMap groupEdge) 10240 10272 := @tile (wideChecked groupMap groupEdge) 10240 32 (by decide)

private theorem tile_maps_10272 : Holds (wideChecked groupMap groupEdge) 10272 10304 := @tile (wideChecked groupMap groupEdge) 10272 32 (by decide)

private theorem tile_maps_10304 : Holds (wideChecked groupMap groupEdge) 10304 10336 := @tile (wideChecked groupMap groupEdge) 10304 32 (by decide)

private theorem tile_maps_10336 : Holds (wideChecked groupMap groupEdge) 10336 10368 := @tile (wideChecked groupMap groupEdge) 10336 32 (by decide)

private theorem tile_maps_10368 : Holds (wideChecked groupMap groupEdge) 10368 10400 := @tile (wideChecked groupMap groupEdge) 10368 32 (by decide)

private theorem tile_maps_10400 : Holds (wideChecked groupMap groupEdge) 10400 10432 := @tile (wideChecked groupMap groupEdge) 10400 32 (by decide)

private theorem tile_maps_10432 : Holds (wideChecked groupMap groupEdge) 10432 10464 := @tile (wideChecked groupMap groupEdge) 10432 32 (by decide)

private theorem tile_maps_10464 : Holds (wideChecked groupMap groupEdge) 10464 10496 := @tile (wideChecked groupMap groupEdge) 10464 32 (by decide)

private theorem tile_maps_10496 : Holds (wideChecked groupMap groupEdge) 10496 10528 := @tile (wideChecked groupMap groupEdge) 10496 32 (by decide)

private theorem tile_maps_10528 : Holds (wideChecked groupMap groupEdge) 10528 10560 := @tile (wideChecked groupMap groupEdge) 10528 32 (by decide)

private theorem tile_maps_10560 : Holds (wideChecked groupMap groupEdge) 10560 10592 := @tile (wideChecked groupMap groupEdge) 10560 32 (by decide)

private theorem tile_maps_10592 : Holds (wideChecked groupMap groupEdge) 10592 10624 := @tile (wideChecked groupMap groupEdge) 10592 32 (by decide)

private theorem tile_maps_10624 : Holds (wideChecked groupMap groupEdge) 10624 10656 := @tile (wideChecked groupMap groupEdge) 10624 32 (by decide)

private theorem tile_maps_10656 : Holds (wideChecked groupMap groupEdge) 10656 10688 := @tile (wideChecked groupMap groupEdge) 10656 32 (by decide)

private theorem tile_maps_10688 : Holds (wideChecked groupMap groupEdge) 10688 10720 := @tile (wideChecked groupMap groupEdge) 10688 32 (by decide)

private theorem tile_maps_10720 : Holds (wideChecked groupMap groupEdge) 10720 10752 := @tile (wideChecked groupMap groupEdge) 10720 32 (by decide)

private theorem tile_maps_10752 : Holds (wideChecked groupMap groupEdge) 10752 10784 := @tile (wideChecked groupMap groupEdge) 10752 32 (by decide)

private theorem tile_maps_10784 : Holds (wideChecked groupMap groupEdge) 10784 10816 := @tile (wideChecked groupMap groupEdge) 10784 32 (by decide)

private theorem tile_maps_10816 : Holds (wideChecked groupMap groupEdge) 10816 10848 := @tile (wideChecked groupMap groupEdge) 10816 32 (by decide)

private theorem tile_maps_10848 : Holds (wideChecked groupMap groupEdge) 10848 10880 := @tile (wideChecked groupMap groupEdge) 10848 32 (by decide)

private theorem tile_maps_10880 : Holds (wideChecked groupMap groupEdge) 10880 10912 := @tile (wideChecked groupMap groupEdge) 10880 32 (by decide)

private theorem tile_maps_10912 : Holds (wideChecked groupMap groupEdge) 10912 10944 := @tile (wideChecked groupMap groupEdge) 10912 32 (by decide)

private theorem tile_maps_10944 : Holds (wideChecked groupMap groupEdge) 10944 10976 := @tile (wideChecked groupMap groupEdge) 10944 32 (by decide)

private theorem tile_maps_10976 : Holds (wideChecked groupMap groupEdge) 10976 11008 := @tile (wideChecked groupMap groupEdge) 10976 32 (by decide)

private theorem tile_maps_11008 : Holds (wideChecked groupMap groupEdge) 11008 11040 := @tile (wideChecked groupMap groupEdge) 11008 32 (by decide)

private theorem tile_maps_11040 : Holds (wideChecked groupMap groupEdge) 11040 11072 := @tile (wideChecked groupMap groupEdge) 11040 32 (by decide)

private theorem tile_maps_11072 : Holds (wideChecked groupMap groupEdge) 11072 11104 := @tile (wideChecked groupMap groupEdge) 11072 32 (by decide)

private theorem tile_maps_11104 : Holds (wideChecked groupMap groupEdge) 11104 11136 := @tile (wideChecked groupMap groupEdge) 11104 32 (by decide)

private theorem tile_maps_11136 : Holds (wideChecked groupMap groupEdge) 11136 11168 := @tile (wideChecked groupMap groupEdge) 11136 32 (by decide)

private theorem tile_maps_11168 : Holds (wideChecked groupMap groupEdge) 11168 11200 := @tile (wideChecked groupMap groupEdge) 11168 32 (by decide)

private theorem tile_maps_11200 : Holds (wideChecked groupMap groupEdge) 11200 11232 := @tile (wideChecked groupMap groupEdge) 11200 32 (by decide)

private theorem tile_maps_11232 : Holds (wideChecked groupMap groupEdge) 11232 11264 := @tile (wideChecked groupMap groupEdge) 11232 32 (by decide)

theorem maps_10240 : Holds (wideChecked groupMap groupEdge) 10240 11264 :=
  (join (join (join (join (join tile_maps_10240 tile_maps_10272) (join tile_maps_10304 tile_maps_10336)) (join (join tile_maps_10368 tile_maps_10400) (join tile_maps_10432 tile_maps_10464))) (join (join (join tile_maps_10496 tile_maps_10528) (join tile_maps_10560 tile_maps_10592)) (join (join tile_maps_10624 tile_maps_10656) (join tile_maps_10688 tile_maps_10720)))) (join (join (join (join tile_maps_10752 tile_maps_10784) (join tile_maps_10816 tile_maps_10848)) (join (join tile_maps_10880 tile_maps_10912) (join tile_maps_10944 tile_maps_10976))) (join (join (join tile_maps_11008 tile_maps_11040) (join tile_maps_11072 tile_maps_11104)) (join (join tile_maps_11136 tile_maps_11168) (join tile_maps_11200 tile_maps_11232)))))

private theorem tile_maps_11264 : Holds (wideChecked groupMap groupEdge) 11264 11296 := @tile (wideChecked groupMap groupEdge) 11264 32 (by decide)

private theorem tile_maps_11296 : Holds (wideChecked groupMap groupEdge) 11296 11328 := @tile (wideChecked groupMap groupEdge) 11296 32 (by decide)

private theorem tile_maps_11328 : Holds (wideChecked groupMap groupEdge) 11328 11360 := @tile (wideChecked groupMap groupEdge) 11328 32 (by decide)

private theorem tile_maps_11360 : Holds (wideChecked groupMap groupEdge) 11360 11392 := @tile (wideChecked groupMap groupEdge) 11360 32 (by decide)

private theorem tile_maps_11392 : Holds (wideChecked groupMap groupEdge) 11392 11424 := @tile (wideChecked groupMap groupEdge) 11392 32 (by decide)

private theorem tile_maps_11424 : Holds (wideChecked groupMap groupEdge) 11424 11456 := @tile (wideChecked groupMap groupEdge) 11424 32 (by decide)

private theorem tile_maps_11456 : Holds (wideChecked groupMap groupEdge) 11456 11488 := @tile (wideChecked groupMap groupEdge) 11456 32 (by decide)

private theorem tile_maps_11488 : Holds (wideChecked groupMap groupEdge) 11488 11520 := @tile (wideChecked groupMap groupEdge) 11488 32 (by decide)

private theorem tile_maps_11520 : Holds (wideChecked groupMap groupEdge) 11520 11552 := @tile (wideChecked groupMap groupEdge) 11520 32 (by decide)

private theorem tile_maps_11552 : Holds (wideChecked groupMap groupEdge) 11552 11584 := @tile (wideChecked groupMap groupEdge) 11552 32 (by decide)

private theorem tile_maps_11584 : Holds (wideChecked groupMap groupEdge) 11584 11616 := @tile (wideChecked groupMap groupEdge) 11584 32 (by decide)

private theorem tile_maps_11616 : Holds (wideChecked groupMap groupEdge) 11616 11648 := @tile (wideChecked groupMap groupEdge) 11616 32 (by decide)

private theorem tile_maps_11648 : Holds (wideChecked groupMap groupEdge) 11648 11680 := @tile (wideChecked groupMap groupEdge) 11648 32 (by decide)

private theorem tile_maps_11680 : Holds (wideChecked groupMap groupEdge) 11680 11712 := @tile (wideChecked groupMap groupEdge) 11680 32 (by decide)

private theorem tile_maps_11712 : Holds (wideChecked groupMap groupEdge) 11712 11744 := @tile (wideChecked groupMap groupEdge) 11712 32 (by decide)

private theorem tile_maps_11744 : Holds (wideChecked groupMap groupEdge) 11744 11776 := @tile (wideChecked groupMap groupEdge) 11744 32 (by decide)

private theorem tile_maps_11776 : Holds (wideChecked groupMap groupEdge) 11776 11808 := @tile (wideChecked groupMap groupEdge) 11776 32 (by decide)

private theorem tile_maps_11808 : Holds (wideChecked groupMap groupEdge) 11808 11840 := @tile (wideChecked groupMap groupEdge) 11808 32 (by decide)

private theorem tile_maps_11840 : Holds (wideChecked groupMap groupEdge) 11840 11872 := @tile (wideChecked groupMap groupEdge) 11840 32 (by decide)

private theorem tile_maps_11872 : Holds (wideChecked groupMap groupEdge) 11872 11904 := @tile (wideChecked groupMap groupEdge) 11872 32 (by decide)

private theorem tile_maps_11904 : Holds (wideChecked groupMap groupEdge) 11904 11936 := @tile (wideChecked groupMap groupEdge) 11904 32 (by decide)

private theorem tile_maps_11936 : Holds (wideChecked groupMap groupEdge) 11936 11968 := @tile (wideChecked groupMap groupEdge) 11936 32 (by decide)

private theorem tile_maps_11968 : Holds (wideChecked groupMap groupEdge) 11968 12000 := @tile (wideChecked groupMap groupEdge) 11968 32 (by decide)

private theorem tile_maps_12000 : Holds (wideChecked groupMap groupEdge) 12000 12032 := @tile (wideChecked groupMap groupEdge) 12000 32 (by decide)

private theorem tile_maps_12032 : Holds (wideChecked groupMap groupEdge) 12032 12064 := @tile (wideChecked groupMap groupEdge) 12032 32 (by decide)

private theorem tile_maps_12064 : Holds (wideChecked groupMap groupEdge) 12064 12096 := @tile (wideChecked groupMap groupEdge) 12064 32 (by decide)

private theorem tile_maps_12096 : Holds (wideChecked groupMap groupEdge) 12096 12128 := @tile (wideChecked groupMap groupEdge) 12096 32 (by decide)

private theorem tile_maps_12128 : Holds (wideChecked groupMap groupEdge) 12128 12160 := @tile (wideChecked groupMap groupEdge) 12128 32 (by decide)

private theorem tile_maps_12160 : Holds (wideChecked groupMap groupEdge) 12160 12192 := @tile (wideChecked groupMap groupEdge) 12160 32 (by decide)

private theorem tile_maps_12192 : Holds (wideChecked groupMap groupEdge) 12192 12224 := @tile (wideChecked groupMap groupEdge) 12192 32 (by decide)

private theorem tile_maps_12224 : Holds (wideChecked groupMap groupEdge) 12224 12256 := @tile (wideChecked groupMap groupEdge) 12224 32 (by decide)

private theorem tile_maps_12256 : Holds (wideChecked groupMap groupEdge) 12256 12288 := @tile (wideChecked groupMap groupEdge) 12256 32 (by decide)

theorem maps_11264 : Holds (wideChecked groupMap groupEdge) 11264 12288 :=
  (join (join (join (join (join tile_maps_11264 tile_maps_11296) (join tile_maps_11328 tile_maps_11360)) (join (join tile_maps_11392 tile_maps_11424) (join tile_maps_11456 tile_maps_11488))) (join (join (join tile_maps_11520 tile_maps_11552) (join tile_maps_11584 tile_maps_11616)) (join (join tile_maps_11648 tile_maps_11680) (join tile_maps_11712 tile_maps_11744)))) (join (join (join (join tile_maps_11776 tile_maps_11808) (join tile_maps_11840 tile_maps_11872)) (join (join tile_maps_11904 tile_maps_11936) (join tile_maps_11968 tile_maps_12000))) (join (join (join tile_maps_12032 tile_maps_12064) (join tile_maps_12096 tile_maps_12128)) (join (join tile_maps_12160 tile_maps_12192) (join tile_maps_12224 tile_maps_12256)))))

end Levine.SpaceCensus.Archive
