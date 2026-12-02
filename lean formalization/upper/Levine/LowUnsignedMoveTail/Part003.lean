import Levine.LowUnsignedMoveMachine
import Levine.LowUnsignedWindow

namespace Levine.LowUnsigned
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 64000000

private theorem from15360 : Covers moveAt 15360 32 :=
  covers_checked (by decide +kernel)

private theorem from15392 : Covers moveAt 15392 32 :=
  covers_checked (by decide +kernel)

private theorem from15424 : Covers moveAt 15424 32 :=
  covers_checked (by decide +kernel)

private theorem from15456 : Covers moveAt 15456 32 :=
  covers_checked (by decide +kernel)

private theorem from15488 : Covers moveAt 15488 32 :=
  covers_checked (by decide +kernel)

private theorem from15520 : Covers moveAt 15520 32 :=
  covers_checked (by decide +kernel)

private theorem from15552 : Covers moveAt 15552 32 :=
  covers_checked (by decide +kernel)

private theorem from15584 : Covers moveAt 15584 32 :=
  covers_checked (by decide +kernel)

private theorem from15616 : Covers moveAt 15616 32 :=
  covers_checked (by decide +kernel)

private theorem from15648 : Covers moveAt 15648 32 :=
  covers_checked (by decide +kernel)

private theorem from15680 : Covers moveAt 15680 32 :=
  covers_checked (by decide +kernel)

private theorem from15712 : Covers moveAt 15712 32 :=
  covers_checked (by decide +kernel)

private theorem from15744 : Covers moveAt 15744 32 :=
  covers_checked (by decide +kernel)

private theorem from15776 : Covers moveAt 15776 32 :=
  covers_checked (by decide +kernel)

private theorem from15808 : Covers moveAt 15808 32 :=
  covers_checked (by decide +kernel)

private theorem from15840 : Covers moveAt 15840 32 :=
  covers_checked (by decide +kernel)

private theorem from15872 : Covers moveAt 15872 32 :=
  covers_checked (by decide +kernel)

private theorem from15904 : Covers moveAt 15904 32 :=
  covers_checked (by decide +kernel)

private theorem from15936 : Covers moveAt 15936 32 :=
  covers_checked (by decide +kernel)

private theorem from15968 : Covers moveAt 15968 32 :=
  covers_checked (by decide +kernel)

private theorem from16000 : Covers moveAt 16000 32 :=
  covers_checked (by decide +kernel)

private theorem from16032 : Covers moveAt 16032 32 :=
  covers_checked (by decide +kernel)

private theorem from16064 : Covers moveAt 16064 32 :=
  covers_checked (by decide +kernel)

private theorem from16096 : Covers moveAt 16096 32 :=
  covers_checked (by decide +kernel)

private theorem from16128 : Covers moveAt 16128 32 :=
  covers_checked (by decide +kernel)

private theorem from16160 : Covers moveAt 16160 32 :=
  covers_checked (by decide +kernel)

private theorem from16192 : Covers moveAt 16192 32 :=
  covers_checked (by decide +kernel)

private theorem from16224 : Covers moveAt 16224 32 :=
  covers_checked (by decide +kernel)

private theorem from16256 : Covers moveAt 16256 32 :=
  covers_checked (by decide +kernel)

private theorem from16288 : Covers moveAt 16288 32 :=
  covers_checked (by decide +kernel)

private theorem from16320 : Covers moveAt 16320 32 :=
  covers_checked (by decide +kernel)

private theorem from16352 : Covers moveAt 16352 32 :=
  covers_checked (by decide +kernel)

private theorem from16384 : Covers moveAt 16384 32 :=
  covers_checked (by decide +kernel)

private theorem from16416 : Covers moveAt 16416 32 :=
  covers_checked (by decide +kernel)

private theorem from16448 : Covers moveAt 16448 32 :=
  covers_checked (by decide +kernel)

private theorem from16480 : Covers moveAt 16480 32 :=
  covers_checked (by decide +kernel)

private theorem from16512 : Covers moveAt 16512 32 :=
  covers_checked (by decide +kernel)

private theorem from16544 : Covers moveAt 16544 32 :=
  covers_checked (by decide +kernel)

private theorem from16576 : Covers moveAt 16576 32 :=
  covers_checked (by decide +kernel)

private theorem from16608 : Covers moveAt 16608 32 :=
  covers_checked (by decide +kernel)

private theorem from16640 : Covers moveAt 16640 32 :=
  covers_checked (by decide +kernel)

private theorem from16672 : Covers moveAt 16672 32 :=
  covers_checked (by decide +kernel)

private theorem from16704 : Covers moveAt 16704 32 :=
  covers_checked (by decide +kernel)

private theorem from16736 : Covers moveAt 16736 32 :=
  covers_checked (by decide +kernel)

private theorem from16768 : Covers moveAt 16768 32 :=
  covers_checked (by decide +kernel)

private theorem from16800 : Covers moveAt 16800 32 :=
  covers_checked (by decide +kernel)

private theorem from16832 : Covers moveAt 16832 32 :=
  covers_checked (by decide +kernel)

private theorem from16864 : Covers moveAt 16864 32 :=
  covers_checked (by decide +kernel)

private theorem from16896 : Covers moveAt 16896 32 :=
  covers_checked (by decide +kernel)

private theorem from16928 : Covers moveAt 16928 32 :=
  covers_checked (by decide +kernel)

private theorem from16960 : Covers moveAt 16960 13 :=
  covers_checked (by decide +kernel)

theorem groupedMoves003 : Covers moveAt 15360 1613 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join from15360 (covers_join from15392 from15424)) (covers_join from15456 (covers_join from15488 from15520))) (covers_join (covers_join from15552 (covers_join from15584 from15616)) (covers_join from15648 (covers_join from15680 from15712)))) (covers_join (covers_join (covers_join from15744 (covers_join from15776 from15808)) (covers_join from15840 (covers_join from15872 from15904))) (covers_join (covers_join from15936 (covers_join from15968 from16000)) (covers_join (covers_join from16032 from16064) (covers_join from16096 from16128))))) (covers_join (covers_join (covers_join (covers_join from16160 (covers_join from16192 from16224)) (covers_join from16256 (covers_join from16288 from16320))) (covers_join (covers_join from16352 (covers_join from16384 from16416)) (covers_join (covers_join from16448 from16480) (covers_join from16512 from16544)))) (covers_join (covers_join (covers_join from16576 (covers_join from16608 from16640)) (covers_join from16672 (covers_join from16704 from16736))) (covers_join (covers_join from16768 (covers_join from16800 from16832)) (covers_join (covers_join from16864 from16896) (covers_join from16928 from16960))))))

end Levine.LowUnsigned
