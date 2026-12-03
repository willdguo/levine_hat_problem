import Levine.BookJoint.SeatSegments

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem bound133 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats133_0000 : interval 0 148 133 5 54700 bound133 0 32=true := by kernel_check_true

private theorem seats133_0032 : interval 0 148 133 5 54700 bound133 32 32=true := by kernel_check_true

private theorem seats133_0064 : interval 0 148 133 5 54700 bound133 64 32=true := by kernel_check_true

private theorem seats133_0096 : interval 0 148 133 5 54700 bound133 96 32=true := by kernel_check_true

private theorem seats133_0128 : interval 0 148 133 5 54700 bound133 128 32=true := by kernel_check_true

private theorem seats133_0160 : interval 0 148 133 5 54700 bound133 160 32=true := by kernel_check_true

private theorem seats133_0192 : interval 0 148 133 5 54700 bound133 192 32=true := by kernel_check_true

private theorem seats133_0224 : interval 0 148 133 5 54700 bound133 224 32=true := by kernel_check_true

private theorem seats133_0256 : interval 0 148 133 5 54700 bound133 256 32=true := by kernel_check_true

private theorem seats133_0288 : interval 0 148 133 5 54700 bound133 288 32=true := by kernel_check_true

private theorem seats133_0320 : interval 0 148 133 5 54700 bound133 320 32=true := by kernel_check_true

private theorem seats133_0352 : interval 0 148 133 5 54700 bound133 352 32=true := by kernel_check_true

private theorem seats133_0384 : interval 0 148 133 5 54700 bound133 384 32=true := by kernel_check_true

private theorem seats133_0416 : interval 0 148 133 5 54700 bound133 416 32=true := by kernel_check_true

private theorem seats133_0448 : interval 0 148 133 5 54700 bound133 448 32=true := by kernel_check_true

private theorem seats133_0480 : interval 0 148 133 5 54700 bound133 480 21=true := by kernel_check_true

private theorem right133 : quick 0 148 133=true :=
  @quick_of_interval 0 148 133 5 20417730 54700 501 bound133
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 133 5 54700 bound133 0 256 245 (@interval_join 0 148 133 5 54700 bound133 0 128 128 (@interval_join 0 148 133 5 54700 bound133 0 64 64 (@interval_join 0 148 133 5 54700 bound133 0 32 32 seats133_0000 seats133_0032) (@interval_join 0 148 133 5 54700 bound133 64 32 32 seats133_0064 seats133_0096)) (@interval_join 0 148 133 5 54700 bound133 128 64 64 (@interval_join 0 148 133 5 54700 bound133 128 32 32 seats133_0128 seats133_0160) (@interval_join 0 148 133 5 54700 bound133 192 32 32 seats133_0192 seats133_0224))) (@interval_join 0 148 133 5 54700 bound133 256 128 117 (@interval_join 0 148 133 5 54700 bound133 256 64 64 (@interval_join 0 148 133 5 54700 bound133 256 32 32 seats133_0256 seats133_0288) (@interval_join 0 148 133 5 54700 bound133 320 32 32 seats133_0320 seats133_0352)) (@interval_join 0 148 133 5 54700 bound133 384 64 53 (@interval_join 0 148 133 5 54700 bound133 384 32 32 seats133_0384 seats133_0416) (@interval_join 0 148 133 5 54700 bound133 448 32 21 seats133_0448 seats133_0480))))

private theorem part133 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 133 134 :=
  by
    intro z lower upper
    have eq : z=133 := by omega
    subst z
    exact right133

private theorem part134 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 134 136 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 134 2 (by kernel_check_true)

private theorem bound136 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats136_0000 : interval 0 148 136 5 55201 bound136 0 32=true := by kernel_check_true

private theorem seats136_0032 : interval 0 148 136 5 55201 bound136 32 32=true := by kernel_check_true

private theorem seats136_0064 : interval 0 148 136 5 55201 bound136 64 32=true := by kernel_check_true

private theorem seats136_0096 : interval 0 148 136 5 55201 bound136 96 32=true := by kernel_check_true

private theorem seats136_0128 : interval 0 148 136 5 55201 bound136 128 32=true := by kernel_check_true

private theorem seats136_0160 : interval 0 148 136 5 55201 bound136 160 32=true := by kernel_check_true

private theorem seats136_0192 : interval 0 148 136 5 55201 bound136 192 32=true := by kernel_check_true

private theorem seats136_0224 : interval 0 148 136 5 55201 bound136 224 32=true := by kernel_check_true

private theorem seats136_0256 : interval 0 148 136 5 55201 bound136 256 32=true := by kernel_check_true

private theorem seats136_0288 : interval 0 148 136 5 55201 bound136 288 32=true := by kernel_check_true

private theorem seats136_0320 : interval 0 148 136 5 55201 bound136 320 32=true := by kernel_check_true

private theorem seats136_0352 : interval 0 148 136 5 55201 bound136 352 32=true := by kernel_check_true

private theorem seats136_0384 : interval 0 148 136 5 55201 bound136 384 32=true := by kernel_check_true

private theorem seats136_0416 : interval 0 148 136 5 55201 bound136 416 32=true := by kernel_check_true

private theorem seats136_0448 : interval 0 148 136 5 55201 bound136 448 32=true := by kernel_check_true

private theorem seats136_0480 : interval 0 148 136 5 55201 bound136 480 21=true := by kernel_check_true

private theorem right136 : quick 0 148 136=true :=
  @quick_of_interval 0 148 136 5 20417730 55201 501 bound136
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 136 5 55201 bound136 0 256 245 (@interval_join 0 148 136 5 55201 bound136 0 128 128 (@interval_join 0 148 136 5 55201 bound136 0 64 64 (@interval_join 0 148 136 5 55201 bound136 0 32 32 seats136_0000 seats136_0032) (@interval_join 0 148 136 5 55201 bound136 64 32 32 seats136_0064 seats136_0096)) (@interval_join 0 148 136 5 55201 bound136 128 64 64 (@interval_join 0 148 136 5 55201 bound136 128 32 32 seats136_0128 seats136_0160) (@interval_join 0 148 136 5 55201 bound136 192 32 32 seats136_0192 seats136_0224))) (@interval_join 0 148 136 5 55201 bound136 256 128 117 (@interval_join 0 148 136 5 55201 bound136 256 64 64 (@interval_join 0 148 136 5 55201 bound136 256 32 32 seats136_0256 seats136_0288) (@interval_join 0 148 136 5 55201 bound136 320 32 32 seats136_0320 seats136_0352)) (@interval_join 0 148 136 5 55201 bound136 384 64 53 (@interval_join 0 148 136 5 55201 bound136 384 32 32 seats136_0384 seats136_0416) (@interval_join 0 148 136 5 55201 bound136 448 32 21 seats136_0448 seats136_0480))))

private theorem part136 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 136 137 :=
  by
    intro z lower upper
    have eq : z=136 := by omega
    subst z
    exact right136

private theorem bound137 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats137_0000 : interval 0 148 137 5 55702 bound137 0 32=true := by kernel_check_true

private theorem seats137_0032 : interval 0 148 137 5 55702 bound137 32 32=true := by kernel_check_true

private theorem seats137_0064 : interval 0 148 137 5 55702 bound137 64 32=true := by kernel_check_true

private theorem seats137_0096 : interval 0 148 137 5 55702 bound137 96 32=true := by kernel_check_true

private theorem seats137_0128 : interval 0 148 137 5 55702 bound137 128 32=true := by kernel_check_true

private theorem seats137_0160 : interval 0 148 137 5 55702 bound137 160 32=true := by kernel_check_true

private theorem seats137_0192 : interval 0 148 137 5 55702 bound137 192 32=true := by kernel_check_true

private theorem seats137_0224 : interval 0 148 137 5 55702 bound137 224 32=true := by kernel_check_true

private theorem seats137_0256 : interval 0 148 137 5 55702 bound137 256 32=true := by kernel_check_true

private theorem seats137_0288 : interval 0 148 137 5 55702 bound137 288 32=true := by kernel_check_true

private theorem seats137_0320 : interval 0 148 137 5 55702 bound137 320 32=true := by kernel_check_true

private theorem seats137_0352 : interval 0 148 137 5 55702 bound137 352 32=true := by kernel_check_true

private theorem seats137_0384 : interval 0 148 137 5 55702 bound137 384 32=true := by kernel_check_true

private theorem seats137_0416 : interval 0 148 137 5 55702 bound137 416 32=true := by kernel_check_true

private theorem seats137_0448 : interval 0 148 137 5 55702 bound137 448 32=true := by kernel_check_true

private theorem seats137_0480 : interval 0 148 137 5 55702 bound137 480 21=true := by kernel_check_true

private theorem right137 : quick 0 148 137=true :=
  @quick_of_interval 0 148 137 5 20417730 55702 501 bound137
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 137 5 55702 bound137 0 256 245 (@interval_join 0 148 137 5 55702 bound137 0 128 128 (@interval_join 0 148 137 5 55702 bound137 0 64 64 (@interval_join 0 148 137 5 55702 bound137 0 32 32 seats137_0000 seats137_0032) (@interval_join 0 148 137 5 55702 bound137 64 32 32 seats137_0064 seats137_0096)) (@interval_join 0 148 137 5 55702 bound137 128 64 64 (@interval_join 0 148 137 5 55702 bound137 128 32 32 seats137_0128 seats137_0160) (@interval_join 0 148 137 5 55702 bound137 192 32 32 seats137_0192 seats137_0224))) (@interval_join 0 148 137 5 55702 bound137 256 128 117 (@interval_join 0 148 137 5 55702 bound137 256 64 64 (@interval_join 0 148 137 5 55702 bound137 256 32 32 seats137_0256 seats137_0288) (@interval_join 0 148 137 5 55702 bound137 320 32 32 seats137_0320 seats137_0352)) (@interval_join 0 148 137 5 55702 bound137 384 64 53 (@interval_join 0 148 137 5 55702 bound137 384 32 32 seats137_0384 seats137_0416) (@interval_join 0 148 137 5 55702 bound137 448 32 21 seats137_0448 seats137_0480))))

private theorem part137 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 137 138 :=
  by
    intro z lower upper
    have eq : z=137 := by omega
    subst z
    exact right137

theorem checked148From133 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 133 138 :=
  (join (join part133 part134) (join part136 part137))

end Levine.BookPair.Joint
