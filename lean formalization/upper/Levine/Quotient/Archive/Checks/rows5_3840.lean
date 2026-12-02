import Levine.Quotient.CensusBoolean
import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows5_3840 : Holds (rowTest 5) 3840 3848 := @tile (rowTest 5) 3840 8 (by kernel_check_true)

private theorem tile_rows5_3848 : Holds (rowTest 5) 3848 3856 := @tile (rowTest 5) 3848 8 (by kernel_check_true)

private theorem tile_rows5_3856 : Holds (rowTest 5) 3856 3864 := @tile (rowTest 5) 3856 8 (by kernel_check_true)

private theorem tile_rows5_3864 : Holds (rowTest 5) 3864 3872 := @tile (rowTest 5) 3864 8 (by kernel_check_true)

private theorem tile_rows5_3872 : Holds (rowTest 5) 3872 3880 := @tile (rowTest 5) 3872 8 (by kernel_check_true)

private theorem tile_rows5_3880 : Holds (rowTest 5) 3880 3888 := @tile (rowTest 5) 3880 8 (by kernel_check_true)

private theorem tile_rows5_3888 : Holds (rowTest 5) 3888 3896 := @tile (rowTest 5) 3888 8 (by kernel_check_true)

private theorem tile_rows5_3896 : Holds (rowTest 5) 3896 3904 := @tile (rowTest 5) 3896 8 (by kernel_check_true)

private theorem tile_rows5_3904 : Holds (rowTest 5) 3904 3912 := @tile (rowTest 5) 3904 8 (by kernel_check_true)

private theorem tile_rows5_3912 : Holds (rowTest 5) 3912 3920 := @tile (rowTest 5) 3912 8 (by kernel_check_true)

private theorem tile_rows5_3920 : Holds (rowTest 5) 3920 3928 := @tile (rowTest 5) 3920 8 (by kernel_check_true)

private theorem tile_rows5_3928 : Holds (rowTest 5) 3928 3936 := @tile (rowTest 5) 3928 8 (by kernel_check_true)

private theorem tile_rows5_3936 : Holds (rowTest 5) 3936 3944 := @tile (rowTest 5) 3936 8 (by kernel_check_true)

private theorem tile_rows5_3944 : Holds (rowTest 5) 3944 3952 := @tile (rowTest 5) 3944 8 (by kernel_check_true)

private theorem tile_rows5_3952 : Holds (rowTest 5) 3952 3960 := @tile (rowTest 5) 3952 8 (by kernel_check_true)

private theorem tile_rows5_3960 : Holds (rowTest 5) 3960 3968 := @tile (rowTest 5) 3960 8 (by kernel_check_true)

private theorem tile_rows5_3968 : Holds (rowTest 5) 3968 3976 := @tile (rowTest 5) 3968 8 (by kernel_check_true)

private theorem tile_rows5_3976 : Holds (rowTest 5) 3976 3984 := @tile (rowTest 5) 3976 8 (by kernel_check_true)

private theorem tile_rows5_3984 : Holds (rowTest 5) 3984 3992 := @tile (rowTest 5) 3984 8 (by kernel_check_true)

private theorem tile_rows5_3992 : Holds (rowTest 5) 3992 4000 := @tile (rowTest 5) 3992 8 (by kernel_check_true)

private theorem tile_rows5_4000 : Holds (rowTest 5) 4000 4008 := @tile (rowTest 5) 4000 8 (by kernel_check_true)

private theorem tile_rows5_4008 : Holds (rowTest 5) 4008 4016 := @tile (rowTest 5) 4008 8 (by kernel_check_true)

private theorem tile_rows5_4016 : Holds (rowTest 5) 4016 4024 := @tile (rowTest 5) 4016 8 (by kernel_check_true)

private theorem tile_rows5_4024 : Holds (rowTest 5) 4024 4032 := @tile (rowTest 5) 4024 8 (by kernel_check_true)

private theorem tile_rows5_4032 : Holds (rowTest 5) 4032 4040 := @tile (rowTest 5) 4032 8 (by kernel_check_true)

private theorem tile_rows5_4040 : Holds (rowTest 5) 4040 4048 := @tile (rowTest 5) 4040 8 (by kernel_check_true)

private theorem tile_rows5_4048 : Holds (rowTest 5) 4048 4056 := @tile (rowTest 5) 4048 8 (by kernel_check_true)

private theorem tile_rows5_4056 : Holds (rowTest 5) 4056 4064 := @tile (rowTest 5) 4056 8 (by kernel_check_true)

private theorem tile_rows5_4064 : Holds (rowTest 5) 4064 4072 := @tile (rowTest 5) 4064 8 (by kernel_check_true)

private theorem tile_rows5_4072 : Holds (rowTest 5) 4072 4080 := @tile (rowTest 5) 4072 8 (by kernel_check_true)

private theorem tile_rows5_4080 : Holds (rowTest 5) 4080 4088 := @tile (rowTest 5) 4080 8 (by kernel_check_true)

private theorem tile_rows5_4088 : Holds (rowTest 5) 4088 4096 := @tile (rowTest 5) 4088 8 (by kernel_check_true)

private theorem tile_rows5_4096 : Holds (rowTest 5) 4096 4104 := @tile (rowTest 5) 4096 8 (by kernel_check_true)

private theorem tile_rows5_4104 : Holds (rowTest 5) 4104 4112 := @tile (rowTest 5) 4104 8 (by kernel_check_true)

private theorem tile_rows5_4112 : Holds (rowTest 5) 4112 4120 := @tile (rowTest 5) 4112 8 (by kernel_check_true)

private theorem tile_rows5_4120 : Holds (rowTest 5) 4120 4128 := @tile (rowTest 5) 4120 8 (by kernel_check_true)

private theorem tile_rows5_4128 : Holds (rowTest 5) 4128 4136 := @tile (rowTest 5) 4128 8 (by kernel_check_true)

private theorem tile_rows5_4136 : Holds (rowTest 5) 4136 4144 := @tile (rowTest 5) 4136 8 (by kernel_check_true)

private theorem tile_rows5_4144 : Holds (rowTest 5) 4144 4152 := @tile (rowTest 5) 4144 8 (by kernel_check_true)

private theorem tile_rows5_4152 : Holds (rowTest 5) 4152 4160 := @tile (rowTest 5) 4152 8 (by kernel_check_true)

theorem rows5_3840 : Holds (rowTest 5) 3840 4160 :=
  (join (join (join (join (join tile_rows5_3840 tile_rows5_3848) (join tile_rows5_3856 (join tile_rows5_3864 tile_rows5_3872))) (join (join tile_rows5_3880 tile_rows5_3888) (join tile_rows5_3896 (join tile_rows5_3904 tile_rows5_3912)))) (join (join (join tile_rows5_3920 tile_rows5_3928) (join tile_rows5_3936 (join tile_rows5_3944 tile_rows5_3952))) (join (join tile_rows5_3960 tile_rows5_3968) (join tile_rows5_3976 (join tile_rows5_3984 tile_rows5_3992))))) (join (join (join (join tile_rows5_4000 tile_rows5_4008) (join tile_rows5_4016 (join tile_rows5_4024 tile_rows5_4032))) (join (join tile_rows5_4040 tile_rows5_4048) (join tile_rows5_4056 (join tile_rows5_4064 tile_rows5_4072)))) (join (join (join tile_rows5_4080 tile_rows5_4088) (join tile_rows5_4096 (join tile_rows5_4104 tile_rows5_4112))) (join (join tile_rows5_4120 tile_rows5_4128) (join tile_rows5_4136 (join tile_rows5_4144 tile_rows5_4152))))))

private theorem tile_rows5_4160 : Holds (rowTest 5) 4160 4168 := @tile (rowTest 5) 4160 8 (by kernel_check_true)

private theorem tile_rows5_4168 : Holds (rowTest 5) 4168 4176 := @tile (rowTest 5) 4168 8 (by kernel_check_true)

private theorem tile_rows5_4176 : Holds (rowTest 5) 4176 4184 := @tile (rowTest 5) 4176 8 (by kernel_check_true)

private theorem tile_rows5_4184 : Holds (rowTest 5) 4184 4192 := @tile (rowTest 5) 4184 8 (by kernel_check_true)

private theorem tile_rows5_4192 : Holds (rowTest 5) 4192 4200 := @tile (rowTest 5) 4192 8 (by kernel_check_true)

private theorem tile_rows5_4200 : Holds (rowTest 5) 4200 4208 := @tile (rowTest 5) 4200 8 (by kernel_check_true)

private theorem tile_rows5_4208 : Holds (rowTest 5) 4208 4216 := @tile (rowTest 5) 4208 8 (by kernel_check_true)

private theorem tile_rows5_4216 : Holds (rowTest 5) 4216 4224 := @tile (rowTest 5) 4216 8 (by kernel_check_true)

private theorem tile_rows5_4224 : Holds (rowTest 5) 4224 4232 := @tile (rowTest 5) 4224 8 (by kernel_check_true)

private theorem tile_rows5_4232 : Holds (rowTest 5) 4232 4240 := @tile (rowTest 5) 4232 8 (by kernel_check_true)

private theorem tile_rows5_4240 : Holds (rowTest 5) 4240 4248 := @tile (rowTest 5) 4240 8 (by kernel_check_true)

private theorem tile_rows5_4248 : Holds (rowTest 5) 4248 4256 := @tile (rowTest 5) 4248 8 (by kernel_check_true)

private theorem tile_rows5_4256 : Holds (rowTest 5) 4256 4264 := @tile (rowTest 5) 4256 8 (by kernel_check_true)

private theorem tile_rows5_4264 : Holds (rowTest 5) 4264 4272 := @tile (rowTest 5) 4264 8 (by kernel_check_true)

private theorem tile_rows5_4272 : Holds (rowTest 5) 4272 4280 := @tile (rowTest 5) 4272 8 (by kernel_check_true)

private theorem tile_rows5_4280 : Holds (rowTest 5) 4280 4288 := @tile (rowTest 5) 4280 8 (by kernel_check_true)

private theorem tile_rows5_4288 : Holds (rowTest 5) 4288 4296 := @tile (rowTest 5) 4288 8 (by kernel_check_true)

private theorem tile_rows5_4296 : Holds (rowTest 5) 4296 4304 := @tile (rowTest 5) 4296 8 (by kernel_check_true)

private theorem tile_rows5_4304 : Holds (rowTest 5) 4304 4312 := @tile (rowTest 5) 4304 8 (by kernel_check_true)

private theorem tile_rows5_4312 : Holds (rowTest 5) 4312 4320 := @tile (rowTest 5) 4312 8 (by kernel_check_true)

private theorem tile_rows5_4320 : Holds (rowTest 5) 4320 4328 := @tile (rowTest 5) 4320 8 (by kernel_check_true)

private theorem tile_rows5_4328 : Holds (rowTest 5) 4328 4336 := @tile (rowTest 5) 4328 8 (by kernel_check_true)

private theorem tile_rows5_4336 : Holds (rowTest 5) 4336 4344 := @tile (rowTest 5) 4336 8 (by kernel_check_true)

private theorem tile_rows5_4344 : Holds (rowTest 5) 4344 4349 := @tile (rowTest 5) 4344 5 (by kernel_check_true)

theorem rows5_4160 : Holds (rowTest 5) 4160 4349 :=
  (join (join (join (join tile_rows5_4160 (join tile_rows5_4168 tile_rows5_4176)) (join tile_rows5_4184 (join tile_rows5_4192 tile_rows5_4200))) (join (join tile_rows5_4208 (join tile_rows5_4216 tile_rows5_4224)) (join tile_rows5_4232 (join tile_rows5_4240 tile_rows5_4248)))) (join (join (join tile_rows5_4256 (join tile_rows5_4264 tile_rows5_4272)) (join tile_rows5_4280 (join tile_rows5_4288 tile_rows5_4296))) (join (join tile_rows5_4304 (join tile_rows5_4312 tile_rows5_4320)) (join tile_rows5_4328 (join tile_rows5_4336 tile_rows5_4344)))))

end Levine.SpaceCensus.Archive
