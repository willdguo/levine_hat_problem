import Levine.BookJoint.SeatSegments

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem bound113 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats113_0000 : interval 0 148 113 5 47185 bound113 0 32=true := by kernel_check_true

private theorem seats113_0032 : interval 0 148 113 5 47185 bound113 32 32=true := by kernel_check_true

private theorem seats113_0064 : interval 0 148 113 5 47185 bound113 64 32=true := by kernel_check_true

private theorem seats113_0096 : interval 0 148 113 5 47185 bound113 96 32=true := by kernel_check_true

private theorem seats113_0128 : interval 0 148 113 5 47185 bound113 128 32=true := by kernel_check_true

private theorem seats113_0160 : interval 0 148 113 5 47185 bound113 160 32=true := by kernel_check_true

private theorem seats113_0192 : interval 0 148 113 5 47185 bound113 192 32=true := by kernel_check_true

private theorem seats113_0224 : interval 0 148 113 5 47185 bound113 224 32=true := by kernel_check_true

private theorem seats113_0256 : interval 0 148 113 5 47185 bound113 256 32=true := by kernel_check_true

private theorem seats113_0288 : interval 0 148 113 5 47185 bound113 288 32=true := by kernel_check_true

private theorem seats113_0320 : interval 0 148 113 5 47185 bound113 320 32=true := by kernel_check_true

private theorem seats113_0352 : interval 0 148 113 5 47185 bound113 352 32=true := by kernel_check_true

private theorem seats113_0384 : interval 0 148 113 5 47185 bound113 384 32=true := by kernel_check_true

private theorem seats113_0416 : interval 0 148 113 5 47185 bound113 416 32=true := by kernel_check_true

private theorem seats113_0448 : interval 0 148 113 5 47185 bound113 448 32=true := by kernel_check_true

private theorem seats113_0480 : interval 0 148 113 5 47185 bound113 480 21=true := by kernel_check_true

private theorem right113 : quick 0 148 113=true :=
  @quick_of_interval 0 148 113 5 20417730 47185 501 bound113
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 113 5 47185 bound113 0 256 245 (@interval_join 0 148 113 5 47185 bound113 0 128 128 (@interval_join 0 148 113 5 47185 bound113 0 64 64 (@interval_join 0 148 113 5 47185 bound113 0 32 32 seats113_0000 seats113_0032) (@interval_join 0 148 113 5 47185 bound113 64 32 32 seats113_0064 seats113_0096)) (@interval_join 0 148 113 5 47185 bound113 128 64 64 (@interval_join 0 148 113 5 47185 bound113 128 32 32 seats113_0128 seats113_0160) (@interval_join 0 148 113 5 47185 bound113 192 32 32 seats113_0192 seats113_0224))) (@interval_join 0 148 113 5 47185 bound113 256 128 117 (@interval_join 0 148 113 5 47185 bound113 256 64 64 (@interval_join 0 148 113 5 47185 bound113 256 32 32 seats113_0256 seats113_0288) (@interval_join 0 148 113 5 47185 bound113 320 32 32 seats113_0320 seats113_0352)) (@interval_join 0 148 113 5 47185 bound113 384 64 53 (@interval_join 0 148 113 5 47185 bound113 384 32 32 seats113_0384 seats113_0416) (@interval_join 0 148 113 5 47185 bound113 448 32 21 seats113_0448 seats113_0480))))

private theorem part113 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 113 114 :=
  by
    intro z lower upper
    have eq : z=113 := by omega
    subst z
    exact right113

private theorem bound114 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats114_0000 : interval 0 148 114 5 47686 bound114 0 32=true := by kernel_check_true

private theorem seats114_0032 : interval 0 148 114 5 47686 bound114 32 32=true := by kernel_check_true

private theorem seats114_0064 : interval 0 148 114 5 47686 bound114 64 32=true := by kernel_check_true

private theorem seats114_0096 : interval 0 148 114 5 47686 bound114 96 32=true := by kernel_check_true

private theorem seats114_0128 : interval 0 148 114 5 47686 bound114 128 32=true := by kernel_check_true

private theorem seats114_0160 : interval 0 148 114 5 47686 bound114 160 32=true := by kernel_check_true

private theorem seats114_0192 : interval 0 148 114 5 47686 bound114 192 32=true := by kernel_check_true

private theorem seats114_0224 : interval 0 148 114 5 47686 bound114 224 32=true := by kernel_check_true

private theorem seats114_0256 : interval 0 148 114 5 47686 bound114 256 32=true := by kernel_check_true

private theorem seats114_0288 : interval 0 148 114 5 47686 bound114 288 32=true := by kernel_check_true

private theorem seats114_0320 : interval 0 148 114 5 47686 bound114 320 32=true := by kernel_check_true

private theorem seats114_0352 : interval 0 148 114 5 47686 bound114 352 32=true := by kernel_check_true

private theorem seats114_0384 : interval 0 148 114 5 47686 bound114 384 32=true := by kernel_check_true

private theorem seats114_0416 : interval 0 148 114 5 47686 bound114 416 32=true := by kernel_check_true

private theorem seats114_0448 : interval 0 148 114 5 47686 bound114 448 32=true := by kernel_check_true

private theorem seats114_0480 : interval 0 148 114 5 47686 bound114 480 21=true := by kernel_check_true

private theorem right114 : quick 0 148 114=true :=
  @quick_of_interval 0 148 114 5 20417730 47686 501 bound114
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 114 5 47686 bound114 0 256 245 (@interval_join 0 148 114 5 47686 bound114 0 128 128 (@interval_join 0 148 114 5 47686 bound114 0 64 64 (@interval_join 0 148 114 5 47686 bound114 0 32 32 seats114_0000 seats114_0032) (@interval_join 0 148 114 5 47686 bound114 64 32 32 seats114_0064 seats114_0096)) (@interval_join 0 148 114 5 47686 bound114 128 64 64 (@interval_join 0 148 114 5 47686 bound114 128 32 32 seats114_0128 seats114_0160) (@interval_join 0 148 114 5 47686 bound114 192 32 32 seats114_0192 seats114_0224))) (@interval_join 0 148 114 5 47686 bound114 256 128 117 (@interval_join 0 148 114 5 47686 bound114 256 64 64 (@interval_join 0 148 114 5 47686 bound114 256 32 32 seats114_0256 seats114_0288) (@interval_join 0 148 114 5 47686 bound114 320 32 32 seats114_0320 seats114_0352)) (@interval_join 0 148 114 5 47686 bound114 384 64 53 (@interval_join 0 148 114 5 47686 bound114 384 32 32 seats114_0384 seats114_0416) (@interval_join 0 148 114 5 47686 bound114 448 32 21 seats114_0448 seats114_0480))))

private theorem part114 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 114 115 :=
  by
    intro z lower upper
    have eq : z=114 := by omega
    subst z
    exact right114

private theorem part115 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 115 116 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 115 1 (by kernel_check_true)

private theorem bound116 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats116_0000 : interval 0 148 116 5 48187 bound116 0 32=true := by kernel_check_true

private theorem seats116_0032 : interval 0 148 116 5 48187 bound116 32 32=true := by kernel_check_true

private theorem seats116_0064 : interval 0 148 116 5 48187 bound116 64 32=true := by kernel_check_true

private theorem seats116_0096 : interval 0 148 116 5 48187 bound116 96 32=true := by kernel_check_true

private theorem seats116_0128 : interval 0 148 116 5 48187 bound116 128 32=true := by kernel_check_true

private theorem seats116_0160 : interval 0 148 116 5 48187 bound116 160 32=true := by kernel_check_true

private theorem seats116_0192 : interval 0 148 116 5 48187 bound116 192 32=true := by kernel_check_true

private theorem seats116_0224 : interval 0 148 116 5 48187 bound116 224 32=true := by kernel_check_true

private theorem seats116_0256 : interval 0 148 116 5 48187 bound116 256 32=true := by kernel_check_true

private theorem seats116_0288 : interval 0 148 116 5 48187 bound116 288 32=true := by kernel_check_true

private theorem seats116_0320 : interval 0 148 116 5 48187 bound116 320 32=true := by kernel_check_true

private theorem seats116_0352 : interval 0 148 116 5 48187 bound116 352 32=true := by kernel_check_true

private theorem seats116_0384 : interval 0 148 116 5 48187 bound116 384 32=true := by kernel_check_true

private theorem seats116_0416 : interval 0 148 116 5 48187 bound116 416 32=true := by kernel_check_true

private theorem seats116_0448 : interval 0 148 116 5 48187 bound116 448 32=true := by kernel_check_true

private theorem seats116_0480 : interval 0 148 116 5 48187 bound116 480 21=true := by kernel_check_true

private theorem right116 : quick 0 148 116=true :=
  @quick_of_interval 0 148 116 5 20417730 48187 501 bound116
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 116 5 48187 bound116 0 256 245 (@interval_join 0 148 116 5 48187 bound116 0 128 128 (@interval_join 0 148 116 5 48187 bound116 0 64 64 (@interval_join 0 148 116 5 48187 bound116 0 32 32 seats116_0000 seats116_0032) (@interval_join 0 148 116 5 48187 bound116 64 32 32 seats116_0064 seats116_0096)) (@interval_join 0 148 116 5 48187 bound116 128 64 64 (@interval_join 0 148 116 5 48187 bound116 128 32 32 seats116_0128 seats116_0160) (@interval_join 0 148 116 5 48187 bound116 192 32 32 seats116_0192 seats116_0224))) (@interval_join 0 148 116 5 48187 bound116 256 128 117 (@interval_join 0 148 116 5 48187 bound116 256 64 64 (@interval_join 0 148 116 5 48187 bound116 256 32 32 seats116_0256 seats116_0288) (@interval_join 0 148 116 5 48187 bound116 320 32 32 seats116_0320 seats116_0352)) (@interval_join 0 148 116 5 48187 bound116 384 64 53 (@interval_join 0 148 116 5 48187 bound116 384 32 32 seats116_0384 seats116_0416) (@interval_join 0 148 116 5 48187 bound116 448 32 21 seats116_0448 seats116_0480))))

private theorem part116 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 116 117 :=
  by
    intro z lower upper
    have eq : z=116 := by omega
    subst z
    exact right116

theorem checked148From113 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 113 117 :=
  (join (join part113 part114) (join part115 part116))

end Levine.BookPair.Joint
