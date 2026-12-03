import Levine.BookJoint.SeatSegments

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem bound149 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats149_0000 : interval 0 148 149 5 28018 bound149 0 32=true := by kernel_check_true

private theorem seats149_0032 : interval 0 148 149 5 28018 bound149 32 32=true := by kernel_check_true

private theorem seats149_0064 : interval 0 148 149 5 28018 bound149 64 32=true := by kernel_check_true

private theorem seats149_0096 : interval 0 148 149 5 28018 bound149 96 32=true := by kernel_check_true

private theorem seats149_0128 : interval 0 148 149 5 28018 bound149 128 32=true := by kernel_check_true

private theorem seats149_0160 : interval 0 148 149 5 28018 bound149 160 32=true := by kernel_check_true

private theorem seats149_0192 : interval 0 148 149 5 28018 bound149 192 32=true := by kernel_check_true

private theorem seats149_0224 : interval 0 148 149 5 28018 bound149 224 32=true := by kernel_check_true

private theorem seats149_0256 : interval 0 148 149 5 28018 bound149 256 32=true := by kernel_check_true

private theorem seats149_0288 : interval 0 148 149 5 28018 bound149 288 32=true := by kernel_check_true

private theorem seats149_0320 : interval 0 148 149 5 28018 bound149 320 32=true := by kernel_check_true

private theorem seats149_0352 : interval 0 148 149 5 28018 bound149 352 32=true := by kernel_check_true

private theorem seats149_0384 : interval 0 148 149 5 28018 bound149 384 32=true := by kernel_check_true

private theorem seats149_0416 : interval 0 148 149 5 28018 bound149 416 32=true := by kernel_check_true

private theorem seats149_0448 : interval 0 148 149 5 28018 bound149 448 32=true := by kernel_check_true

private theorem seats149_0480 : interval 0 148 149 5 28018 bound149 480 32=true := by kernel_check_true

private theorem seats149_0512 : interval 0 148 149 5 28018 bound149 512 32=true := by kernel_check_true

private theorem seats149_0544 : interval 0 148 149 5 28018 bound149 544 32=true := by kernel_check_true

private theorem seats149_0576 : interval 0 148 149 5 28018 bound149 576 32=true := by kernel_check_true

private theorem seats149_0608 : interval 0 148 149 5 28018 bound149 608 32=true := by kernel_check_true

private theorem seats149_0640 : interval 0 148 149 5 28018 bound149 640 32=true := by kernel_check_true

private theorem seats149_0672 : interval 0 148 149 5 28018 bound149 672 32=true := by kernel_check_true

private theorem seats149_0704 : interval 0 148 149 5 28018 bound149 704 32=true := by kernel_check_true

private theorem seats149_0736 : interval 0 148 149 5 28018 bound149 736 32=true := by kernel_check_true

private theorem seats149_0768 : interval 0 148 149 5 28018 bound149 768 32=true := by kernel_check_true

private theorem seats149_0800 : interval 0 148 149 5 28018 bound149 800 32=true := by kernel_check_true

private theorem seats149_0832 : interval 0 148 149 5 28018 bound149 832 32=true := by kernel_check_true

private theorem seats149_0864 : interval 0 148 149 5 28018 bound149 864 32=true := by kernel_check_true

private theorem seats149_0896 : interval 0 148 149 5 28018 bound149 896 32=true := by kernel_check_true

private theorem seats149_0928 : interval 0 148 149 5 28018 bound149 928 32=true := by kernel_check_true

private theorem seats149_0960 : interval 0 148 149 5 28018 bound149 960 32=true := by kernel_check_true

private theorem seats149_0992 : interval 0 148 149 5 28018 bound149 992 32=true := by kernel_check_true

private theorem seats149_1024 : interval 0 148 149 5 28018 bound149 1024 32=true := by kernel_check_true

private theorem seats149_1056 : interval 0 148 149 5 28018 bound149 1056 32=true := by kernel_check_true

private theorem seats149_1088 : interval 0 148 149 5 28018 bound149 1088 32=true := by kernel_check_true

private theorem seats149_1120 : interval 0 148 149 5 28018 bound149 1120 32=true := by kernel_check_true

private theorem seats149_1152 : interval 0 148 149 5 28018 bound149 1152 32=true := by kernel_check_true

private theorem seats149_1184 : interval 0 148 149 5 28018 bound149 1184 32=true := by kernel_check_true

private theorem seats149_1216 : interval 0 148 149 5 28018 bound149 1216 32=true := by kernel_check_true

private theorem seats149_1248 : interval 0 148 149 5 28018 bound149 1248 32=true := by kernel_check_true

private theorem seats149_1280 : interval 0 148 149 5 28018 bound149 1280 32=true := by kernel_check_true

private theorem seats149_1312 : interval 0 148 149 5 28018 bound149 1312 32=true := by kernel_check_true

private theorem seats149_1344 : interval 0 148 149 5 28018 bound149 1344 32=true := by kernel_check_true

private theorem seats149_1376 : interval 0 148 149 5 28018 bound149 1376 32=true := by kernel_check_true

private theorem seats149_1408 : interval 0 148 149 5 28018 bound149 1408 32=true := by kernel_check_true

private theorem seats149_1440 : interval 0 148 149 5 28018 bound149 1440 32=true := by kernel_check_true

private theorem seats149_1472 : interval 0 148 149 5 28018 bound149 1472 32=true := by kernel_check_true

private theorem seats149_1504 : interval 0 148 149 5 28018 bound149 1504 32=true := by kernel_check_true

private theorem seats149_1536 : interval 0 148 149 5 28018 bound149 1536 10=true := by kernel_check_true

private theorem right149 : quick 0 148 149=true :=
  @quick_of_interval 0 148 149 5 20417730 28018 1546 bound149
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 149 5 28018 bound149 0 768 778 (@interval_join 0 148 149 5 28018 bound149 0 384 384 (@interval_join 0 148 149 5 28018 bound149 0 192 192 (@interval_join 0 148 149 5 28018 bound149 0 96 96 (@interval_join 0 148 149 5 28018 bound149 0 32 64 seats149_0000 (@interval_join 0 148 149 5 28018 bound149 32 32 32 seats149_0032 seats149_0064)) (@interval_join 0 148 149 5 28018 bound149 96 32 64 seats149_0096 (@interval_join 0 148 149 5 28018 bound149 128 32 32 seats149_0128 seats149_0160))) (@interval_join 0 148 149 5 28018 bound149 192 96 96 (@interval_join 0 148 149 5 28018 bound149 192 32 64 seats149_0192 (@interval_join 0 148 149 5 28018 bound149 224 32 32 seats149_0224 seats149_0256)) (@interval_join 0 148 149 5 28018 bound149 288 32 64 seats149_0288 (@interval_join 0 148 149 5 28018 bound149 320 32 32 seats149_0320 seats149_0352)))) (@interval_join 0 148 149 5 28018 bound149 384 192 192 (@interval_join 0 148 149 5 28018 bound149 384 96 96 (@interval_join 0 148 149 5 28018 bound149 384 32 64 seats149_0384 (@interval_join 0 148 149 5 28018 bound149 416 32 32 seats149_0416 seats149_0448)) (@interval_join 0 148 149 5 28018 bound149 480 32 64 seats149_0480 (@interval_join 0 148 149 5 28018 bound149 512 32 32 seats149_0512 seats149_0544))) (@interval_join 0 148 149 5 28018 bound149 576 96 96 (@interval_join 0 148 149 5 28018 bound149 576 32 64 seats149_0576 (@interval_join 0 148 149 5 28018 bound149 608 32 32 seats149_0608 seats149_0640)) (@interval_join 0 148 149 5 28018 bound149 672 32 64 seats149_0672 (@interval_join 0 148 149 5 28018 bound149 704 32 32 seats149_0704 seats149_0736))))) (@interval_join 0 148 149 5 28018 bound149 768 384 394 (@interval_join 0 148 149 5 28018 bound149 768 192 192 (@interval_join 0 148 149 5 28018 bound149 768 96 96 (@interval_join 0 148 149 5 28018 bound149 768 32 64 seats149_0768 (@interval_join 0 148 149 5 28018 bound149 800 32 32 seats149_0800 seats149_0832)) (@interval_join 0 148 149 5 28018 bound149 864 32 64 seats149_0864 (@interval_join 0 148 149 5 28018 bound149 896 32 32 seats149_0896 seats149_0928))) (@interval_join 0 148 149 5 28018 bound149 960 96 96 (@interval_join 0 148 149 5 28018 bound149 960 32 64 seats149_0960 (@interval_join 0 148 149 5 28018 bound149 992 32 32 seats149_0992 seats149_1024)) (@interval_join 0 148 149 5 28018 bound149 1056 32 64 seats149_1056 (@interval_join 0 148 149 5 28018 bound149 1088 32 32 seats149_1088 seats149_1120)))) (@interval_join 0 148 149 5 28018 bound149 1152 192 202 (@interval_join 0 148 149 5 28018 bound149 1152 96 96 (@interval_join 0 148 149 5 28018 bound149 1152 32 64 seats149_1152 (@interval_join 0 148 149 5 28018 bound149 1184 32 32 seats149_1184 seats149_1216)) (@interval_join 0 148 149 5 28018 bound149 1248 32 64 seats149_1248 (@interval_join 0 148 149 5 28018 bound149 1280 32 32 seats149_1280 seats149_1312))) (@interval_join 0 148 149 5 28018 bound149 1344 96 106 (@interval_join 0 148 149 5 28018 bound149 1344 32 64 seats149_1344 (@interval_join 0 148 149 5 28018 bound149 1376 32 32 seats149_1376 seats149_1408)) (@interval_join 0 148 149 5 28018 bound149 1440 64 42 (@interval_join 0 148 149 5 28018 bound149 1440 32 32 seats149_1440 seats149_1472) (@interval_join 0 148 149 5 28018 bound149 1504 32 10 seats149_1504 seats149_1536))))))

private theorem part149 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 149 150 :=
  by
    intro z lower upper
    have eq : z=149 := by omega
    subst z
    exact right149

theorem checked148From149 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 149 150 :=
  part149

end Levine.BookPair.Joint
