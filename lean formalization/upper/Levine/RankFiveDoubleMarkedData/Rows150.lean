import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p2979 : Holds shared 2979 3020 := @tile shared 2979 41 (by kernel_check_true)
private theorem p3020 : Holds shared 3020 3024 := @tile shared 3020 4 (by kernel_check_true)
private theorem p3024 : Holds shared 3024 3058 := @tile shared 3024 34 (by kernel_check_true)
private theorem p3058 : Holds shared 3058 3075 := @tile shared 3058 17 (by kernel_check_true)
private theorem p3075 : Holds shared 3075 3097 := @tile shared 3075 22 (by kernel_check_true)
private theorem p3097 : Holds shared 3097 3111 := @tile shared 3097 14 (by kernel_check_true)
private theorem p3111 : Holds shared 3111 3115 := @tile shared 3111 4 (by kernel_check_true)
private theorem p3115 : Holds shared 3115 3136 := @tile shared 3115 21 (by kernel_check_true)
private theorem p3136 : Holds shared 3136 3186 := @tile shared 3136 50 (by kernel_check_true)
private theorem p3186 : Holds shared 3186 3264 := @tile shared 3186 78 (by kernel_check_true)
private theorem p3264 : Holds shared 3264 3285 := @tile shared 3264 21 (by kernel_check_true)
private theorem p3285 : Holds shared 3285 3328 := @tile shared 3285 43 (by kernel_check_true)
private theorem p3328 : Holds shared 3328 3419 := @tile shared 3328 91 (by kernel_check_true)
private theorem p3419 : Holds shared 3419 3434 := @tile shared 3419 15 (by kernel_check_true)
private theorem p3434 : Holds shared 3434 3462 := @tile shared 3434 28 (by kernel_check_true)

theorem rows150 : Holds accept 2979 3462 := by
  rw [← shared_eq]
  exact (join (join (join p2979 (join p3020 p3024)) (join (join p3058 p3075) (join p3097 p3111))) (join (join (join p3115 p3136) (join p3186 p3264)) (join (join p3285 p3328) (join p3419 p3434))))

end Levine.RankFiveDoubleMarked
