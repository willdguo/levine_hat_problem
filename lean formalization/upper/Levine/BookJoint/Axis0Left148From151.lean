import Levine.BookJoint.SeatSegments

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem bound151 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats151_0000 : interval 0 148 151 5 31110 bound151 0 32=true := by kernel_check_true

private theorem seats151_0032 : interval 0 148 151 5 31110 bound151 32 32=true := by kernel_check_true

private theorem seats151_0064 : interval 0 148 151 5 31110 bound151 64 32=true := by kernel_check_true

private theorem seats151_0096 : interval 0 148 151 5 31110 bound151 96 32=true := by kernel_check_true

private theorem seats151_0128 : interval 0 148 151 5 31110 bound151 128 32=true := by kernel_check_true

private theorem seats151_0160 : interval 0 148 151 5 31110 bound151 160 32=true := by kernel_check_true

private theorem seats151_0192 : interval 0 148 151 5 31110 bound151 192 32=true := by kernel_check_true

private theorem seats151_0224 : interval 0 148 151 5 31110 bound151 224 32=true := by kernel_check_true

private theorem seats151_0256 : interval 0 148 151 5 31110 bound151 256 32=true := by kernel_check_true

private theorem seats151_0288 : interval 0 148 151 5 31110 bound151 288 32=true := by kernel_check_true

private theorem seats151_0320 : interval 0 148 151 5 31110 bound151 320 32=true := by kernel_check_true

private theorem seats151_0352 : interval 0 148 151 5 31110 bound151 352 32=true := by kernel_check_true

private theorem seats151_0384 : interval 0 148 151 5 31110 bound151 384 32=true := by kernel_check_true

private theorem seats151_0416 : interval 0 148 151 5 31110 bound151 416 32=true := by kernel_check_true

private theorem seats151_0448 : interval 0 148 151 5 31110 bound151 448 32=true := by kernel_check_true

private theorem seats151_0480 : interval 0 148 151 5 31110 bound151 480 32=true := by kernel_check_true

private theorem seats151_0512 : interval 0 148 151 5 31110 bound151 512 32=true := by kernel_check_true

private theorem seats151_0544 : interval 0 148 151 5 31110 bound151 544 32=true := by kernel_check_true

private theorem seats151_0576 : interval 0 148 151 5 31110 bound151 576 32=true := by kernel_check_true

private theorem seats151_0608 : interval 0 148 151 5 31110 bound151 608 32=true := by kernel_check_true

private theorem seats151_0640 : interval 0 148 151 5 31110 bound151 640 32=true := by kernel_check_true

private theorem seats151_0672 : interval 0 148 151 5 31110 bound151 672 32=true := by kernel_check_true

private theorem seats151_0704 : interval 0 148 151 5 31110 bound151 704 32=true := by kernel_check_true

private theorem seats151_0736 : interval 0 148 151 5 31110 bound151 736 32=true := by kernel_check_true

private theorem seats151_0768 : interval 0 148 151 5 31110 bound151 768 32=true := by kernel_check_true

private theorem seats151_0800 : interval 0 148 151 5 31110 bound151 800 32=true := by kernel_check_true

private theorem seats151_0832 : interval 0 148 151 5 31110 bound151 832 32=true := by kernel_check_true

private theorem seats151_0864 : interval 0 148 151 5 31110 bound151 864 32=true := by kernel_check_true

private theorem seats151_0896 : interval 0 148 151 5 31110 bound151 896 32=true := by kernel_check_true

private theorem seats151_0928 : interval 0 148 151 5 31110 bound151 928 32=true := by kernel_check_true

private theorem seats151_0960 : interval 0 148 151 5 31110 bound151 960 32=true := by kernel_check_true

private theorem seats151_0992 : interval 0 148 151 5 31110 bound151 992 32=true := by kernel_check_true

private theorem seats151_1024 : interval 0 148 151 5 31110 bound151 1024 32=true := by kernel_check_true

private theorem seats151_1056 : interval 0 148 151 5 31110 bound151 1056 32=true := by kernel_check_true

private theorem seats151_1088 : interval 0 148 151 5 31110 bound151 1088 32=true := by kernel_check_true

private theorem seats151_1120 : interval 0 148 151 5 31110 bound151 1120 32=true := by kernel_check_true

private theorem seats151_1152 : interval 0 148 151 5 31110 bound151 1152 32=true := by kernel_check_true

private theorem seats151_1184 : interval 0 148 151 5 31110 bound151 1184 32=true := by kernel_check_true

private theorem seats151_1216 : interval 0 148 151 5 31110 bound151 1216 32=true := by kernel_check_true

private theorem seats151_1248 : interval 0 148 151 5 31110 bound151 1248 32=true := by kernel_check_true

private theorem seats151_1280 : interval 0 148 151 5 31110 bound151 1280 32=true := by kernel_check_true

private theorem seats151_1312 : interval 0 148 151 5 31110 bound151 1312 32=true := by kernel_check_true

private theorem seats151_1344 : interval 0 148 151 5 31110 bound151 1344 32=true := by kernel_check_true

private theorem seats151_1376 : interval 0 148 151 5 31110 bound151 1376 32=true := by kernel_check_true

private theorem seats151_1408 : interval 0 148 151 5 31110 bound151 1408 32=true := by kernel_check_true

private theorem seats151_1440 : interval 0 148 151 5 31110 bound151 1440 32=true := by kernel_check_true

private theorem seats151_1472 : interval 0 148 151 5 31110 bound151 1472 32=true := by kernel_check_true

private theorem seats151_1504 : interval 0 148 151 5 31110 bound151 1504 32=true := by kernel_check_true

private theorem seats151_1536 : interval 0 148 151 5 31110 bound151 1536 10=true := by kernel_check_true

private theorem right151 : quick 0 148 151=true :=
  @quick_of_interval 0 148 151 5 20417730 31110 1546 bound151
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 151 5 31110 bound151 0 768 778 (@interval_join 0 148 151 5 31110 bound151 0 384 384 (@interval_join 0 148 151 5 31110 bound151 0 192 192 (@interval_join 0 148 151 5 31110 bound151 0 96 96 (@interval_join 0 148 151 5 31110 bound151 0 32 64 seats151_0000 (@interval_join 0 148 151 5 31110 bound151 32 32 32 seats151_0032 seats151_0064)) (@interval_join 0 148 151 5 31110 bound151 96 32 64 seats151_0096 (@interval_join 0 148 151 5 31110 bound151 128 32 32 seats151_0128 seats151_0160))) (@interval_join 0 148 151 5 31110 bound151 192 96 96 (@interval_join 0 148 151 5 31110 bound151 192 32 64 seats151_0192 (@interval_join 0 148 151 5 31110 bound151 224 32 32 seats151_0224 seats151_0256)) (@interval_join 0 148 151 5 31110 bound151 288 32 64 seats151_0288 (@interval_join 0 148 151 5 31110 bound151 320 32 32 seats151_0320 seats151_0352)))) (@interval_join 0 148 151 5 31110 bound151 384 192 192 (@interval_join 0 148 151 5 31110 bound151 384 96 96 (@interval_join 0 148 151 5 31110 bound151 384 32 64 seats151_0384 (@interval_join 0 148 151 5 31110 bound151 416 32 32 seats151_0416 seats151_0448)) (@interval_join 0 148 151 5 31110 bound151 480 32 64 seats151_0480 (@interval_join 0 148 151 5 31110 bound151 512 32 32 seats151_0512 seats151_0544))) (@interval_join 0 148 151 5 31110 bound151 576 96 96 (@interval_join 0 148 151 5 31110 bound151 576 32 64 seats151_0576 (@interval_join 0 148 151 5 31110 bound151 608 32 32 seats151_0608 seats151_0640)) (@interval_join 0 148 151 5 31110 bound151 672 32 64 seats151_0672 (@interval_join 0 148 151 5 31110 bound151 704 32 32 seats151_0704 seats151_0736))))) (@interval_join 0 148 151 5 31110 bound151 768 384 394 (@interval_join 0 148 151 5 31110 bound151 768 192 192 (@interval_join 0 148 151 5 31110 bound151 768 96 96 (@interval_join 0 148 151 5 31110 bound151 768 32 64 seats151_0768 (@interval_join 0 148 151 5 31110 bound151 800 32 32 seats151_0800 seats151_0832)) (@interval_join 0 148 151 5 31110 bound151 864 32 64 seats151_0864 (@interval_join 0 148 151 5 31110 bound151 896 32 32 seats151_0896 seats151_0928))) (@interval_join 0 148 151 5 31110 bound151 960 96 96 (@interval_join 0 148 151 5 31110 bound151 960 32 64 seats151_0960 (@interval_join 0 148 151 5 31110 bound151 992 32 32 seats151_0992 seats151_1024)) (@interval_join 0 148 151 5 31110 bound151 1056 32 64 seats151_1056 (@interval_join 0 148 151 5 31110 bound151 1088 32 32 seats151_1088 seats151_1120)))) (@interval_join 0 148 151 5 31110 bound151 1152 192 202 (@interval_join 0 148 151 5 31110 bound151 1152 96 96 (@interval_join 0 148 151 5 31110 bound151 1152 32 64 seats151_1152 (@interval_join 0 148 151 5 31110 bound151 1184 32 32 seats151_1184 seats151_1216)) (@interval_join 0 148 151 5 31110 bound151 1248 32 64 seats151_1248 (@interval_join 0 148 151 5 31110 bound151 1280 32 32 seats151_1280 seats151_1312))) (@interval_join 0 148 151 5 31110 bound151 1344 96 106 (@interval_join 0 148 151 5 31110 bound151 1344 32 64 seats151_1344 (@interval_join 0 148 151 5 31110 bound151 1376 32 32 seats151_1376 seats151_1408)) (@interval_join 0 148 151 5 31110 bound151 1440 64 42 (@interval_join 0 148 151 5 31110 bound151 1440 32 32 seats151_1440 seats151_1472) (@interval_join 0 148 151 5 31110 bound151 1504 32 10 seats151_1504 seats151_1536))))))

private theorem part151 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 151 152 :=
  by
    intro z lower upper
    have eq : z=151 := by omega
    subst z
    exact right151

private theorem part152 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 152 155 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 152 3 (by kernel_check_true)

theorem checked148From151 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 151 155 :=
  (join part151 part152)

end Levine.BookPair.Joint
