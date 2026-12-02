import Levine.Quotient.CensusBoolean
import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows4_3840 : Holds (rowTest 4) 3840 3848 := @tile (rowTest 4) 3840 8 (by kernel_check_true)

private theorem tile_rows4_3848 : Holds (rowTest 4) 3848 3856 := @tile (rowTest 4) 3848 8 (by kernel_check_true)

private theorem tile_rows4_3856 : Holds (rowTest 4) 3856 3864 := @tile (rowTest 4) 3856 8 (by kernel_check_true)

private theorem tile_rows4_3864 : Holds (rowTest 4) 3864 3872 := @tile (rowTest 4) 3864 8 (by kernel_check_true)

private theorem tile_rows4_3872 : Holds (rowTest 4) 3872 3880 := @tile (rowTest 4) 3872 8 (by kernel_check_true)

private theorem tile_rows4_3880 : Holds (rowTest 4) 3880 3888 := @tile (rowTest 4) 3880 8 (by kernel_check_true)

private theorem tile_rows4_3888 : Holds (rowTest 4) 3888 3896 := @tile (rowTest 4) 3888 8 (by kernel_check_true)

private theorem tile_rows4_3896 : Holds (rowTest 4) 3896 3904 := @tile (rowTest 4) 3896 8 (by kernel_check_true)

private theorem tile_rows4_3904 : Holds (rowTest 4) 3904 3912 := @tile (rowTest 4) 3904 8 (by kernel_check_true)

private theorem tile_rows4_3912 : Holds (rowTest 4) 3912 3920 := @tile (rowTest 4) 3912 8 (by kernel_check_true)

private theorem tile_rows4_3920 : Holds (rowTest 4) 3920 3928 := @tile (rowTest 4) 3920 8 (by kernel_check_true)

private theorem tile_rows4_3928 : Holds (rowTest 4) 3928 3936 := @tile (rowTest 4) 3928 8 (by kernel_check_true)

private theorem tile_rows4_3936 : Holds (rowTest 4) 3936 3944 := @tile (rowTest 4) 3936 8 (by kernel_check_true)

private theorem tile_rows4_3944 : Holds (rowTest 4) 3944 3952 := @tile (rowTest 4) 3944 8 (by kernel_check_true)

private theorem tile_rows4_3952 : Holds (rowTest 4) 3952 3960 := @tile (rowTest 4) 3952 8 (by kernel_check_true)

private theorem tile_rows4_3960 : Holds (rowTest 4) 3960 3968 := @tile (rowTest 4) 3960 8 (by kernel_check_true)

private theorem tile_rows4_3968 : Holds (rowTest 4) 3968 3976 := @tile (rowTest 4) 3968 8 (by kernel_check_true)

private theorem tile_rows4_3976 : Holds (rowTest 4) 3976 3984 := @tile (rowTest 4) 3976 8 (by kernel_check_true)

private theorem tile_rows4_3984 : Holds (rowTest 4) 3984 3992 := @tile (rowTest 4) 3984 8 (by kernel_check_true)

private theorem tile_rows4_3992 : Holds (rowTest 4) 3992 4000 := @tile (rowTest 4) 3992 8 (by kernel_check_true)

private theorem tile_rows4_4000 : Holds (rowTest 4) 4000 4008 := @tile (rowTest 4) 4000 8 (by kernel_check_true)

private theorem tile_rows4_4008 : Holds (rowTest 4) 4008 4016 := @tile (rowTest 4) 4008 8 (by kernel_check_true)

private theorem tile_rows4_4016 : Holds (rowTest 4) 4016 4024 := @tile (rowTest 4) 4016 8 (by kernel_check_true)

private theorem tile_rows4_4024 : Holds (rowTest 4) 4024 4032 := @tile (rowTest 4) 4024 8 (by kernel_check_true)

private theorem tile_rows4_4032 : Holds (rowTest 4) 4032 4040 := @tile (rowTest 4) 4032 8 (by kernel_check_true)

private theorem tile_rows4_4040 : Holds (rowTest 4) 4040 4048 := @tile (rowTest 4) 4040 8 (by kernel_check_true)

private theorem tile_rows4_4048 : Holds (rowTest 4) 4048 4056 := @tile (rowTest 4) 4048 8 (by kernel_check_true)

private theorem tile_rows4_4056 : Holds (rowTest 4) 4056 4064 := @tile (rowTest 4) 4056 8 (by kernel_check_true)

private theorem tile_rows4_4064 : Holds (rowTest 4) 4064 4072 := @tile (rowTest 4) 4064 8 (by kernel_check_true)

private theorem tile_rows4_4072 : Holds (rowTest 4) 4072 4080 := @tile (rowTest 4) 4072 8 (by kernel_check_true)

private theorem tile_rows4_4080 : Holds (rowTest 4) 4080 4088 := @tile (rowTest 4) 4080 8 (by kernel_check_true)

private theorem tile_rows4_4088 : Holds (rowTest 4) 4088 4096 := @tile (rowTest 4) 4088 8 (by kernel_check_true)

private theorem tile_rows4_4096 : Holds (rowTest 4) 4096 4104 := @tile (rowTest 4) 4096 8 (by kernel_check_true)

private theorem tile_rows4_4104 : Holds (rowTest 4) 4104 4112 := @tile (rowTest 4) 4104 8 (by kernel_check_true)

private theorem tile_rows4_4112 : Holds (rowTest 4) 4112 4120 := @tile (rowTest 4) 4112 8 (by kernel_check_true)

private theorem tile_rows4_4120 : Holds (rowTest 4) 4120 4128 := @tile (rowTest 4) 4120 8 (by kernel_check_true)

private theorem tile_rows4_4128 : Holds (rowTest 4) 4128 4136 := @tile (rowTest 4) 4128 8 (by kernel_check_true)

private theorem tile_rows4_4136 : Holds (rowTest 4) 4136 4144 := @tile (rowTest 4) 4136 8 (by kernel_check_true)

private theorem tile_rows4_4144 : Holds (rowTest 4) 4144 4152 := @tile (rowTest 4) 4144 8 (by kernel_check_true)

private theorem tile_rows4_4152 : Holds (rowTest 4) 4152 4160 := @tile (rowTest 4) 4152 8 (by kernel_check_true)

theorem rows4_3840 : Holds (rowTest 4) 3840 4160 :=
  (join (join (join (join (join tile_rows4_3840 tile_rows4_3848) (join tile_rows4_3856 (join tile_rows4_3864 tile_rows4_3872))) (join (join tile_rows4_3880 tile_rows4_3888) (join tile_rows4_3896 (join tile_rows4_3904 tile_rows4_3912)))) (join (join (join tile_rows4_3920 tile_rows4_3928) (join tile_rows4_3936 (join tile_rows4_3944 tile_rows4_3952))) (join (join tile_rows4_3960 tile_rows4_3968) (join tile_rows4_3976 (join tile_rows4_3984 tile_rows4_3992))))) (join (join (join (join tile_rows4_4000 tile_rows4_4008) (join tile_rows4_4016 (join tile_rows4_4024 tile_rows4_4032))) (join (join tile_rows4_4040 tile_rows4_4048) (join tile_rows4_4056 (join tile_rows4_4064 tile_rows4_4072)))) (join (join (join tile_rows4_4080 tile_rows4_4088) (join tile_rows4_4096 (join tile_rows4_4104 tile_rows4_4112))) (join (join tile_rows4_4120 tile_rows4_4128) (join tile_rows4_4136 (join tile_rows4_4144 tile_rows4_4152))))))

private theorem tile_rows4_4160 : Holds (rowTest 4) 4160 4168 := @tile (rowTest 4) 4160 8 (by kernel_check_true)

private theorem tile_rows4_4168 : Holds (rowTest 4) 4168 4176 := @tile (rowTest 4) 4168 8 (by kernel_check_true)

private theorem tile_rows4_4176 : Holds (rowTest 4) 4176 4184 := @tile (rowTest 4) 4176 8 (by kernel_check_true)

private theorem tile_rows4_4184 : Holds (rowTest 4) 4184 4192 := @tile (rowTest 4) 4184 8 (by kernel_check_true)

private theorem tile_rows4_4192 : Holds (rowTest 4) 4192 4200 := @tile (rowTest 4) 4192 8 (by kernel_check_true)

private theorem tile_rows4_4200 : Holds (rowTest 4) 4200 4208 := @tile (rowTest 4) 4200 8 (by kernel_check_true)

private theorem tile_rows4_4208 : Holds (rowTest 4) 4208 4216 := @tile (rowTest 4) 4208 8 (by kernel_check_true)

private theorem tile_rows4_4216 : Holds (rowTest 4) 4216 4224 := @tile (rowTest 4) 4216 8 (by kernel_check_true)

private theorem tile_rows4_4224 : Holds (rowTest 4) 4224 4232 := @tile (rowTest 4) 4224 8 (by kernel_check_true)

private theorem tile_rows4_4232 : Holds (rowTest 4) 4232 4240 := @tile (rowTest 4) 4232 8 (by kernel_check_true)

private theorem tile_rows4_4240 : Holds (rowTest 4) 4240 4248 := @tile (rowTest 4) 4240 8 (by kernel_check_true)

private theorem tile_rows4_4248 : Holds (rowTest 4) 4248 4256 := @tile (rowTest 4) 4248 8 (by kernel_check_true)

private theorem tile_rows4_4256 : Holds (rowTest 4) 4256 4264 := @tile (rowTest 4) 4256 8 (by kernel_check_true)

private theorem tile_rows4_4264 : Holds (rowTest 4) 4264 4272 := @tile (rowTest 4) 4264 8 (by kernel_check_true)

private theorem tile_rows4_4272 : Holds (rowTest 4) 4272 4280 := @tile (rowTest 4) 4272 8 (by kernel_check_true)

private theorem tile_rows4_4280 : Holds (rowTest 4) 4280 4288 := @tile (rowTest 4) 4280 8 (by kernel_check_true)

private theorem tile_rows4_4288 : Holds (rowTest 4) 4288 4296 := @tile (rowTest 4) 4288 8 (by kernel_check_true)

private theorem tile_rows4_4296 : Holds (rowTest 4) 4296 4304 := @tile (rowTest 4) 4296 8 (by kernel_check_true)

private theorem tile_rows4_4304 : Holds (rowTest 4) 4304 4312 := @tile (rowTest 4) 4304 8 (by kernel_check_true)

private theorem tile_rows4_4312 : Holds (rowTest 4) 4312 4320 := @tile (rowTest 4) 4312 8 (by kernel_check_true)

private theorem tile_rows4_4320 : Holds (rowTest 4) 4320 4328 := @tile (rowTest 4) 4320 8 (by kernel_check_true)

private theorem tile_rows4_4328 : Holds (rowTest 4) 4328 4336 := @tile (rowTest 4) 4328 8 (by kernel_check_true)

private theorem tile_rows4_4336 : Holds (rowTest 4) 4336 4344 := @tile (rowTest 4) 4336 8 (by kernel_check_true)

private theorem tile_rows4_4344 : Holds (rowTest 4) 4344 4352 := @tile (rowTest 4) 4344 8 (by kernel_check_true)

private theorem tile_rows4_4352 : Holds (rowTest 4) 4352 4360 := @tile (rowTest 4) 4352 8 (by kernel_check_true)

private theorem tile_rows4_4360 : Holds (rowTest 4) 4360 4368 := @tile (rowTest 4) 4360 8 (by kernel_check_true)

private theorem tile_rows4_4368 : Holds (rowTest 4) 4368 4376 := @tile (rowTest 4) 4368 8 (by kernel_check_true)

private theorem tile_rows4_4376 : Holds (rowTest 4) 4376 4384 := @tile (rowTest 4) 4376 8 (by kernel_check_true)

private theorem tile_rows4_4384 : Holds (rowTest 4) 4384 4392 := @tile (rowTest 4) 4384 8 (by kernel_check_true)

private theorem tile_rows4_4392 : Holds (rowTest 4) 4392 4400 := @tile (rowTest 4) 4392 8 (by kernel_check_true)

private theorem tile_rows4_4400 : Holds (rowTest 4) 4400 4408 := @tile (rowTest 4) 4400 8 (by kernel_check_true)

private theorem tile_rows4_4408 : Holds (rowTest 4) 4408 4416 := @tile (rowTest 4) 4408 8 (by kernel_check_true)

private theorem tile_rows4_4416 : Holds (rowTest 4) 4416 4424 := @tile (rowTest 4) 4416 8 (by kernel_check_true)

private theorem tile_rows4_4424 : Holds (rowTest 4) 4424 4432 := @tile (rowTest 4) 4424 8 (by kernel_check_true)

private theorem tile_rows4_4432 : Holds (rowTest 4) 4432 4440 := @tile (rowTest 4) 4432 8 (by kernel_check_true)

private theorem tile_rows4_4440 : Holds (rowTest 4) 4440 4448 := @tile (rowTest 4) 4440 8 (by kernel_check_true)

private theorem tile_rows4_4448 : Holds (rowTest 4) 4448 4456 := @tile (rowTest 4) 4448 8 (by kernel_check_true)

private theorem tile_rows4_4456 : Holds (rowTest 4) 4456 4464 := @tile (rowTest 4) 4456 8 (by kernel_check_true)

private theorem tile_rows4_4464 : Holds (rowTest 4) 4464 4472 := @tile (rowTest 4) 4464 8 (by kernel_check_true)

private theorem tile_rows4_4472 : Holds (rowTest 4) 4472 4480 := @tile (rowTest 4) 4472 8 (by kernel_check_true)

theorem rows4_4160 : Holds (rowTest 4) 4160 4480 :=
  (join (join (join (join (join tile_rows4_4160 tile_rows4_4168) (join tile_rows4_4176 (join tile_rows4_4184 tile_rows4_4192))) (join (join tile_rows4_4200 tile_rows4_4208) (join tile_rows4_4216 (join tile_rows4_4224 tile_rows4_4232)))) (join (join (join tile_rows4_4240 tile_rows4_4248) (join tile_rows4_4256 (join tile_rows4_4264 tile_rows4_4272))) (join (join tile_rows4_4280 tile_rows4_4288) (join tile_rows4_4296 (join tile_rows4_4304 tile_rows4_4312))))) (join (join (join (join tile_rows4_4320 tile_rows4_4328) (join tile_rows4_4336 (join tile_rows4_4344 tile_rows4_4352))) (join (join tile_rows4_4360 tile_rows4_4368) (join tile_rows4_4376 (join tile_rows4_4384 tile_rows4_4392)))) (join (join (join tile_rows4_4400 tile_rows4_4408) (join tile_rows4_4416 (join tile_rows4_4424 tile_rows4_4432))) (join (join tile_rows4_4440 tile_rows4_4448) (join tile_rows4_4456 (join tile_rows4_4464 tile_rows4_4472))))))

end Levine.SpaceCensus.Archive
