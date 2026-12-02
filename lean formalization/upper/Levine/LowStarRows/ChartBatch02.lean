import Levine.LowStarTable

namespace Levine.LowStarRows.Chart024

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10725,10737,10945,10965,11565,11577,11785,11805,12291,12311,13095,13107,13515,13535,14319,14331,18543,18555,19275,19295,19623,19635,20355,20375,20873,20893,21165,21177,21825,21845,22117,22129]
  | 1 => [6630,6642,6850,6870,7470,7482,7690,7710,24970,24990,25262,25274,25922,25942,26214,26226]
  | 2 => [20,804,1244,2028,30828,31580,31908,32660]
  | 3 => [1224,2040,30840,31560]
  | 4 => [816,31920]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc31559c556a9d2e4 3465 (.node 0x1fe52437b7fb3 3615 (.node 0x1ed72659b7ef3 17026 (.node 0x1e1e27cbb7ef3 17026 (.node 0x1e1b27cbb7fb3 3621 .empty .empty) (.node 0x1ed72653b7fb3 3619 .empty .empty)) (.node 0x1f2c25afb7ef3 3611 (.node 0x1f2925afb7fb3 3617 .empty .empty) .empty)) (.node 0xc315599569c9ad64 3487 (.node 0xc31559954f89e1e4 3443 (.node 0x1fe5243db7ef3 3609 .empty .empty) (.node 0xc315599556a9d3a4 3464 .empty .empty)) (.node 0xc31559c54f29e1e4 3433 (.node 0xc315599570e99f24 3508 .empty .empty) .empty))) (.node 0xc33d59c54f29e0a4 3432 (.node 0xc33d59955609d3a4 3457 (.node 0xc31559c570e99e64 3509 (.node 0xc31559c56969ad64 3475 .empty .empty) (.node 0xc33d59954f89e0a4 3442 .empty .empty)) (.node 0xc33d599570499f24 3500 (.node 0xc33d599569c9ac24 3486 .empty .empty) .empty)) (.node 0xc55d55054f89e1e4 3439 (.node 0xc33d59c56969ac24 17026 (.node 0xc33d59c55609d2e4 3459 .empty .empty) (.node 0xc33d59c570499e64 17026 .empty .empty)) (.node 0xc55d550569c9ad64 3483 (.node 0xc55d550556a9d3a4 3463 .empty .empty) .empty))))
private def branch1 : Index := (.node 0xca854ab556a9d3a4 17026 (.node 0xc57555056969ad64 3473 (.node 0xc55d555570499f24 3498 (.node 0xc55d55555609d3a4 3455 (.node 0xc55d55554f89e0a4 3440 .empty .empty) (.node 0xc55d555569c9ac24 3484 .empty .empty)) (.node 0xc575550556a9d2e4 3462 (.node 0xc57555054f29e1e4 3429 .empty .empty) .empty)) (.node 0xc57555556969ac24 17026 (.node 0xc57555554f29e0a4 3430 (.node 0xc575550570e99e64 3506 .empty .empty) (.node 0xc57555555609d2e4 3454 .empty .empty)) (.node 0xca854ab54f89e1e4 17026 (.node 0xc575555570499e64 17026 .empty .empty) .empty))) (.node 0xcaad4ab54f89e0a4 3437 (.node 0xca854ae556a9d2e4 3461 (.node 0xca854ab570e99f24 3504 (.node 0xca854ab569c9ad64 3481 .empty .empty) (.node 0xca854ae54f29e1e4 3427 .empty .empty)) (.node 0xca854ae570e99e64 3505 (.node 0xca854ae56969ad64 3471 .empty .empty) .empty)) (.node 0xcaad4ab570499f24 3493 (.node 0xcaad4ab569c9ac24 3480 (.node 0xcaad4ab55609d3a4 3449 .empty .empty) .empty) (.node 0xcaad4ae55609d2e4 3451 (.node 0xcaad4ae54f29e0a4 3426 .empty .empty) .empty))))
private def branch2 : Index := (.node 0xc55d550570e99f24 3507 branch0 branch1)
private def branch3 : Index := (.node 0xcce546754f29e0a4 3424 (.node 0xcccd46755609d3a4 3447 (.node 0xcccd462569c9ad64 3477 (.node 0xcccd46254f89e1e4 17026 (.node 0xcaad4ae570499e64 3495 .empty .empty) (.node 0xcccd462556a9d3a4 17026 .empty .empty)) (.node 0xcccd46754f89e0a4 3435 (.node 0xcccd462570e99f24 3503 .empty .empty) .empty)) (.node 0xcce5462556a9d2e4 3460 (.node 0xcccd467570499f24 3491 (.node 0xcccd467569c9ac24 3478 .empty .empty) (.node 0xcce546254f29e1e4 3423 .empty .empty)) (.node 0xcce5462570e99e64 3502 (.node 0xcce546256969ad64 3467 .empty .empty) .empty))) (.node 0xf0d93e0dbfd80144 3620 (.node 0xf0d93e0d80b87f84 3563 (.node 0xcce546756969ac24 3468 (.node 0xcce546755609d2e4 3446 .empty .empty) (.node 0xcce5467570499e64 3490 .empty .empty)) (.node 0xf0d93e0da6f83304 3607 (.node 0xf0d93e0d99984dc4 3584 .empty .empty) .empty)) (.node 0xf0d93e5da6583304 3599 (.node 0xf0d93e5d99984c84 3585 (.node 0xf0d93e5d80187f84 3549 .empty .empty) .empty) (.node 0xf0f13e0d99384dc4 3574 (.node 0xf0f13e0d80b87ec4 3561 .empty .empty) .empty))))
private def branch4 : Index := (.node 0xf6b9329d99984c84 3582 (.node 0xf691329da6f83304 3604 (.node 0xf0f13e5da6583244 17026 (.node 0xf0f13e5d80187ec4 3547 (.node 0xf0f13e0dbf780144 3613 .empty .empty) (.node 0xf0f13e5d99384c84 3575 .empty .empty)) (.node 0xf691329d99984dc4 3581 (.node 0xf691329d80b87f84 3557 .empty .empty) .empty)) (.node 0xf69132cda6f83244 3605 (.node 0xf69132cd80b87ec4 3559 (.node 0xf691329dbfd80144 3618 .empty .empty) (.node 0xf69132cd99384dc4 3571 .empty .empty)) (.node 0xf6b9329d80187f84 3534 (.node 0xf69132cdbf780144 3612 .empty .empty) .empty))) (.node 0xf9492d2da6f83304 3603 (.node 0xf6b932cda6583244 17026 (.node 0xf6b932cd80187ec4 3539 (.node 0xf6b9329da6583304 3595 .empty .empty) (.node 0xf6b932cd99384c84 3572 .empty .empty)) (.node 0xf9492d2d99984dc4 17026 (.node 0xf9492d2d80b87f84 17026 .empty .empty) .empty)) (.node 0xf9492d7d99984c84 3579 (.node 0xf9492d7d80187f84 3529 (.node 0xf9492d2dbfd80144 3616 .empty .empty) .empty) (.node 0xf9612d2d80b87ec4 3554 (.node 0xf9492d7da6583304 3593 .empty .empty) .empty))))
private def branch5 : Index := (.node 0xf0f13e0da6f83244 3606 branch3 branch4)
private def branch6 : Index := (.node 0xcaad4ae56969ac24 3470 branch2 branch5)
private def branch7 : Index := (.node 0xff2921bd80187f84 3514 (.node 0xff0121bd99984dc4 17026 (.node 0xf9612d7d99384c84 3569 (.node 0xf9612d2dbf780144 3610 (.node 0xf9612d2da6f83244 3602 .empty .empty) (.node 0xf9612d7d80187ec4 3527 .empty .empty)) (.node 0xff0121bd80b87f84 17026 (.node 0xf9612d7da6583244 3592 .empty .empty) .empty)) (.node 0xff0121ed99384dc4 3565 (.node 0xff0121bdbfd80144 3614 (.node 0xff0121bda6f83304 3600 .empty .empty) (.node 0xff0121ed80b87ec4 3552 .empty .empty)) (.node 0xff0121edbf780144 3608 (.node 0xff0121eda6f83244 3601 .empty .empty) .empty))) (.node 0x618aaccaab04e9d00145 3456 (.node 0xff2921ed99384c84 3566 (.node 0xff2921bda6583304 3587 (.node 0xff2921bd99984c84 3577 .empty .empty) (.node 0xff2921ed80187ec4 3519 .empty .empty)) (.node 0x618aaccaa7c4f0500145 3441 (.node 0xff2921eda6583244 3589 .empty .empty) .empty)) (.node 0x618aace2a794f0500145 3431 (.node 0x618aaccab824cf900145 3499 (.node 0x618aaccab4e4d6100145 3485 .empty .empty) .empty) (.node 0x618aace2b4b4d6100145 3474 (.node 0x618aace2ab04e9700145 3458 .empty .empty) .empty))))
private def branch8 : Index := (.node 0x6542a572ab04e9700145 3450 (.node 0x62baaa82b4b4d6100145 3472 (.node 0x62aeaa82b824cf900145 3497 (.node 0x62aeaa82ab04e9d00145 3453 (.node 0x62aeaa82a7c4f0500145 3438 .empty .empty) (.node 0x62aeaa82b4e4d6100145 3482 .empty .empty)) (.node 0x62baaa82ab04e9700145 3452 (.node 0x62baaa82a794f0500145 3428 .empty .empty) .empty)) (.node 0x6542a55ab4e4d6100145 3479 (.node 0x6542a55aa7c4f0500145 3436 (.node 0x62baaa82b824cf300145 3496 .empty .empty) (.node 0x6542a55aab04e9d00145 3448 .empty .empty)) (.node 0x6542a572a794f0500145 3425 (.node 0x6542a55ab824cf900145 3492 .empty .empty) .empty))) (.node 0x6672a312a794f0500145 3422 (.node 0x6666a312ab04e9d00145 3445 (.node 0x6542a572b824cf300145 3494 (.node 0x6542a572b4b4d6100145 3469 .empty .empty) (.node 0x6666a312a7c4f0500145 3434 .empty .empty)) (.node 0x6666a312b824cf900145 3489 (.node 0x6666a312b4e4d6100145 3476 .empty .empty) .empty)) (.node 0x6672a312b824cf300145 3488 (.node 0x6672a312b4b4d6100145 3466 (.node 0x6672a312ab04e9700145 3444 .empty .empty) .empty) (.node 0x786c9f06c00c3fc00145 3543 (.node 0x786c9f06c00c26e03305 3545 .empty .empty) .empty))))
private def branch9 : Index := (.node 0x618aace2b824cf300145 3501 branch7 branch8)
private def branch10 : Index := (.node 0x7b48994ed32c19800145 3594 (.node 0x78789f06cc9c26400145 3573 (.node 0x78789f06c00c26e03245 3544 (.node 0x786c9f06d32c19800145 3598 (.node 0x786c9f06cccc26400145 3583 .empty .empty) (.node 0x786c9f2ec00c26403305 3548 .empty .empty)) (.node 0x78789f06c05c26403245 3560 (.node 0x78789f06c00c3f600145 3541 .empty .empty) .empty)) (.node 0x7b48994ec00c3fc00145 3531 (.node 0x78789f2ec00c26403245 3546 (.node 0x78789f06d32c19200145 3597 .empty .empty) (.node 0x7b48994ec00c26e03305 3532 .empty .empty)) (.node 0x7b48994ecccc26400145 3580 (.node 0x7b48994ec05c26403305 3556 .empty .empty) .empty))) (.node 0x7b5c9966c00c26403245 3538 (.node 0x7b489966cc9c26400145 3570 (.node 0x7b489966c00c3f600145 3536 (.node 0x7b489966c00c26e03245 3537 .empty .empty) (.node 0x7b489966c05c26403245 3558 .empty .empty)) (.node 0x7b5c994ec00c26403305 3533 (.node 0x7b489966d32c19200145 3596 .empty .empty) .empty)) (.node 0x7ca49696c05c26403305 3555 (.node 0x7ca49696c00c3fc00145 3523 (.node 0x7ca49696c00c26e03305 3525 .empty .empty) .empty) (.node 0x7ca49696d32c19800145 3591 (.node 0x7ca49696cccc26400145 3578 .empty .empty) .empty))))
private def branch11 : Index := (.node 0x7f8090f6c05c26403245 3551 (.node 0x7f8090dec00c26e03305 3512 (.node 0x7cb09696cc9c26400145 3567 (.node 0x7cb09696c00c3f600145 3521 (.node 0x7cb09696c00c26e03245 3524 .empty .empty) (.node 0x7cb09696c05c26403245 3553 .empty .empty)) (.node 0x7cb096bec00c26403245 3526 (.node 0x7cb09696d32c19200145 3590 .empty .empty) .empty)) (.node 0x7f8090ded32c19800145 3586 (.node 0x7f8090dec05c26403305 3550 (.node 0x7f8090dec00c3fc00145 3511 .empty .empty) (.node 0x7f8090decccc26400145 3576 .empty .empty)) (.node 0x7f8090f6c00c3f600145 3516 (.node 0x7f8090f6c00c26e03245 3517 .empty .empty) .empty))) (.node 0x3da44ca76006132019800146 3530 (.node 0x7f9490f6c00c26403245 3518 (.node 0x7f8090f6d32c19200145 3588 (.node 0x7f8090f6cc9c26400145 3564 .empty .empty) (.node 0x7f9490dec00c26403305 3513 .empty .empty)) (.node 0x3c3c4f836006132019200146 3540 (.node 0x3c364f836006132019800146 3542 .empty .empty) .empty)) (.node 0x3e584b4b6006132019200146 3520 (.node 0x3e524b4b6006132019800146 3522 (.node 0x3da44cb36006132019200146 3535 .empty .empty) .empty) (.node 0x3fc0487b6006132019200146 3515 (.node 0x3fc0486f6006132019800146 3510 .empty .empty) .empty))))
private def branch12 : Index := (.node 0x7ca496bec00c26403305 3528 branch10 branch11)
private def branch13 : Index := (.node 0x786c9f06c05c26403305 3562 branch9 branch12)
private def branch14 : Index := (.node 0xf9612d2d99384dc4 3568 branch6 branch13)
private def index : Index := branch14

private theorem incidence : coverTest (Archive.basis 2 24) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 24)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 24) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart024

namespace Levine.LowStarRows.Chart025

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10625,10645,10945,10965,11565,11577,11885,11897,12391,12403,13095,13107,13515,13535,14219,14239,18443,18463,19275,19295,19623,19635,20455,20467,20973,20985,21165,21177,21825,21845,22017,22037]
  | 1 => [6630,6642,6822,6834,7498,7518,7690,7710,24970,24990,25290,25310,25894,25906,26214,26226]
  | 2 => [20,852,1196,2028,30828,31532,31956,32660]
  | 3 => [1208,2040,30840,31544]
  | 6 => [832,31936]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc595555569c9aa64 3651 (.node 0xc315585573699f24 3660 (.node 0x1ece27f3b4df3 3711 (.node 0x1e1e27f3b79f3 17032 (.node 0x1e1b27f9b79f3 3721 .empty .empty) (.node 0x1ecb27f9b4df3 3712 .empty .empty)) (.node 0xc315555573c9aa64 3663 (.node 0xc31555557369ab24 3657 .empty .empty) .empty)) (.node 0xc33d580573699f24 3659 (.node 0xc33d55057369ab24 3656 (.node 0xc315585573c99e64 3665 .empty .empty) (.node 0xc33d550573c9aa64 3662 .empty .empty)) (.node 0xc59555556969ab24 17032 (.node 0xc33d580573c99e64 17032 .empty .empty) .empty))) (.node 0xca4d47e55609e1e4 3636 (.node 0xc5bd550569c9aa64 3650 (.node 0xc595585569c99e64 3654 (.node 0xc595585569699f24 3648 .empty .empty) (.node 0xc5bd55056969ab24 3645 .empty .empty)) (.node 0xc5bd580569c99e64 3653 (.node 0xc5bd580569699f24 3647 .empty .empty) .empty)) (.node 0xca6547b55609e1e4 3634 (.node 0xca4d4ae55609d5e4 3640 (.node 0xca4d47e556a9e0a4 3642 .empty .empty) (.node 0xca4d4ae556a9d4a4 3643 .empty .empty)) (.node 0xca654ab55609d5e4 3638 (.node 0xca6547b556a9e0a4 3641 .empty .empty) .empty))))
private def branch1 : Index := (.node 0xf0f13f9dbc580144 3717 (.node 0xcce54ab54c09d5e4 3626 (.node 0xcccd4ae54ca9d4a4 3632 (.node 0xcccd47e54ca9e0a4 3630 (.node 0xcccd47e54c09e1e4 17032 .empty .empty) (.node 0xcccd4ae54c09d5e4 3628 .empty .empty)) (.node 0xcce547b54ca9e0a4 3629 (.node 0xcce547b54c09e1e4 3623 .empty .empty) .empty)) (.node 0xf0d93fcdbc580144 3718 (.node 0xf0d932cdbc583544 3716 (.node 0xcce54ab54ca9d4a4 3631 .empty .empty) (.node 0xf0d932cdbcf83404 3720 .empty .empty)) (.node 0xf0f1329dbcf83404 3719 (.node 0xf0f1329dbc583544 3714 .empty .empty) .empty))) (.node 0xf981207d99387f84 3691 (.node 0xf671329da6583544 3705 (.node 0xf65932cda6f83404 3710 (.node 0xf65932cda6583544 17032 .empty .empty) (.node 0xf6593fcda6580144 3708 .empty .empty)) (.node 0xf6713f9da6580144 3707 (.node 0xf671329da6f83404 3709 .empty .empty) .empty)) (.node 0xf9812d7d99984ac4 3703 (.node 0xf9812d7d99384b84 3694 (.node 0xf981207d99987ec4 3701 .empty .empty) .empty) (.node 0xf9a9202d99987ec4 3699 (.node 0xf9a9202d99387f84 3689 .empty .empty) .empty))))
private def branch2 : Index := (.node 0xca654ab556a9d4a4 17032 branch0 branch1)
private def branch3 : Index := (.node 0x62caaa82b4b4d5900145 3644 (.node 0xff29202d83987ec4 3679 (.node 0xff012d7d83384b84 3674 (.node 0xff01207d83387f84 17032 (.node 0xf9a92d2d99984ac4 17032 .empty .empty) (.node 0xff01207d83987ec4 3681 .empty .empty)) (.node 0xff29202d83387f84 3670 (.node 0xff012d7d83984ac4 3684 .empty .empty) .empty)) (.node 0x618aaa82b9e4d5300145 3661 (.node 0xff292d2d83984ac4 3683 (.node 0xff292d2d83384b84 3673 .empty .empty) (.node 0x618aaa82b9b4d5900145 3655 .empty .empty)) (.node 0x618aac02b9e4cf300145 3664 (.node 0x618aac02b9b4cf900145 3658 .empty .empty) .empty))) (.node 0x6532a55aab04ea500145 3637 (.node 0x6526a3f2ab04f0500145 3635 (.node 0x62caac02b4b4cf900145 3646 (.node 0x62caaa82b4e4d5300145 3649 .empty .empty) (.node 0x62caac02b4e4cf300145 3652 .empty .empty)) (.node 0x6532a3daab04f0500145 3633 (.node 0x6526a572ab04ea500145 3639 .empty .empty) .empty)) (.node 0x6672a3daa604f0500145 3622 (.node 0x6666a572a604ea500145 3627 (.node 0x6666a3f2a604f0500145 3624 .empty .empty) .empty) (.node 0x786c9966de2c1a000145 3715 (.node 0x6672a55aa604ea500145 3625 .empty .empty) .empty))))
private def branch4 : Index := (.node 0x7f809016c19c3fc00145 3667 (.node 0x7cc0903ecc9c25c03405 3690 (.node 0x7cc09016cc9c3fc00145 3686 (.node 0x7b38994ed32c1a000145 3704 (.node 0x7b2c9966d32c1a000145 3706 .empty .empty) (.node 0x7cc09016cc9c25c03545 3687 .empty .empty)) (.node 0x7cc09016cccc3f600145 3696 (.node 0x7cc09016cccc25603545 3697 .empty .empty) .empty)) (.node 0x7cd49016cc9c25c03405 3688 (.node 0x7cc09696cc9c25c00145 3692 (.node 0x7cc0903ecccc25603405 3700 .empty .empty) (.node 0x7cc09696cccc25600145 3702 .empty .empty)) (.node 0x7f809016c19c25c03545 3668 (.node 0x7cd49016cccc25603405 3698 .empty .empty) .empty))) (.node 0x7f949016c19c25c03405 3669 (.node 0x7f80903ec1cc25603405 3680 (.node 0x7f809016c1cc3f600145 3676 (.node 0x7f809016c1cc25603545 3677 .empty .empty) (.node 0x7f80903ec19c25c03405 3671 .empty .empty)) (.node 0x7f809696c1cc25600145 3682 (.node 0x7f809696c19c25c00145 3672 .empty .empty) .empty)) (.node 0x3e60480b666612b01a000146 3695 (.node 0x3e60480b664e12e01a000146 3685 (.node 0x7f949016c1cc25603405 3678 .empty .empty) .empty) (.node 0x3fc0480b60e612b01a000146 3675 (.node 0x3fc0480b60ce12e01a000146 3666 .empty .empty) .empty))))
private def branch5 : Index := (.node 0x7878994ede2c1a000145 3713 branch3 branch4)
private def branch6 : Index := (.node 0xf9a92d2d99384b84 3693 branch2 branch5)
private def index : Index := branch6

private theorem incidence : coverTest (Archive.basis 2 25) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 25)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 25) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart025

namespace Levine.LowStarRows.Chart026

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10629,10641,10945,10965,11565,11577,11881,11901,12387,12407,13095,13107,13515,13535,14223,14235,18447,18459,19275,19295,19623,19635,20451,20471,20969,20989,21165,21177,21825,21845,22021,22033]
  | 1 => [6630,6642,6818,6838,7502,7514,7690,7710,24970,24990,25294,25306,25890,25910,26214,26226]
  | 2 => [20,836,1212,2028,30828,31548,31940,32660]
  | 3 => [1192,2040,30840,31528]
  | 4 => [848,31952]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc59d550569c9ab64 3752 (.node 0xc315555573e9aa24 3769 (.node 0x1ecf27f1b4df3 3820 (.node 0x1e1e27fbb78f3 17030 (.node 0x1e1b27fbb79b3 3829 .empty .empty) (.node 0x1eca27fbb4df3 3821 .empty .empty)) (.node 0xc315550573e9ab64 3768 (.node 0x1ecf27fbb4cb3 17030 .empty .empty) (.node 0xc31555557349ab64 3762 .empty .empty))) (.node 0xc33d550573e9aa24 3767 (.node 0xc315584573e99e64 3771 (.node 0xc315581573e99f24 3770 .empty .empty) (.node 0xc33d55057349ab64 3760 .empty .empty)) (.node 0xc33d581573499f24 3764 (.node 0xc33d55557349aa24 17030 .empty .empty) (.node 0xc33d584573499e64 17030 .empty .empty)))) (.node 0xc5b5581569c99e64 3754 (.node 0xc59d584569c99e64 3756 (.node 0xc59d581569c99f24 3755 (.node 0xc59d555569c9aa24 3753 .empty .empty) (.node 0xc59d584569699f24 3750 .empty .empty)) (.node 0xc5b555556969aa24 17030 (.node 0xc5b555056969ab64 3748 .empty .empty) (.node 0xc5b5581569699f24 3749 .empty .empty))) (.node 0xca4547f556a9e0a4 3745 (.node 0xca4547a556a9e1e4 17030 (.node 0xc5b5584569699e64 17030 .empty .empty) (.node 0xca4547f55609e1e4 3738 .empty .empty)) (.node 0xca454ae556a9d4e4 3746 (.node 0xca454ab556a9d5a4 17030 .empty .empty) (.node 0xca6d47a55609e1e4 3735 .empty .empty)))))
private def branch1 : Index := (.node 0xf0d932cdbcd83444 3827 (.node 0xcccd4ae54c89d4e4 3731 (.node 0xcccd47a54c89e1e4 17030 (.node 0xca6d4ab55609d5a4 3740 (.node 0xca6d47f55609e0a4 3737 .empty .empty) (.node 0xca6d4ae55609d4e4 3742 .empty .empty)) (.node 0xcccd4ab54c89d5a4 17030 (.node 0xcccd47f54c89e0a4 3729 .empty .empty) (.node 0xcccd4ae54c29d5a4 3727 .empty .empty))) (.node 0xcce54ab54c89d4e4 3730 (.node 0xcce547f54c29e0a4 3724 (.node 0xcce547a54c29e1e4 3723 .empty .empty) (.node 0xcce54ab54c29d5a4 3725 .empty .empty)) (.node 0xf0d9329dbcd83504 3826 (.node 0xcce54ae54c29d4e4 3726 .empty .empty) (.node 0xf0d932cdbc783504 3823 .empty .empty)))) (.node 0xf6513f8da6f80144 3819 (.node 0xf0f132cdbc783444 17030 (.node 0xf0f1329dbc783504 3822 (.node 0xf0d93f8dbcd80144 3828 .empty .empty) (.node 0xf0f1329dbcd83444 3825 .empty .empty)) (.node 0xf651329da6f83504 3817 (.node 0xf0f13f8dbc780144 3824 .empty .empty) (.node 0xf65132cda6f83444 3818 .empty .empty))) (.node 0xf6793f8da6580144 3815 (.node 0xf679329da6583504 3812 (.node 0xf6513fdda6580144 3816 .empty .empty) (.node 0xf67932cda6583444 17030 .empty .empty)) (.node 0xf989206d99387f84 3800 (.node 0xf989203d99987f84 17030 .empty .empty) .empty))))
private def branch2 : Index := (.node 0xca6d47a556a9e0a4 3744 branch0 branch1)
private def branch3 : Index := (.node 0xff292d2d83b84a84 3793 (.node 0xff01203d83b87f84 17030 (.node 0xf9a1203d99987ec4 3805 (.node 0xf9892d7d99984a84 3810 (.node 0xf9892d2d99984bc4 17030 .empty .empty) (.node 0xf9a1203d99387f84 3796 .empty .empty)) (.node 0xf9a12d2d99384bc4 3802 (.node 0xf9a1206d99387ec4 3798 .empty .empty) (.node 0xf9a12d7d99384a84 3803 .empty .empty))) (.node 0xff012d7d83b84a84 3794 (.node 0xff012d2d83b84bc4 17030 (.node 0xff01206d83b87ec4 3791 .empty .empty) (.node 0xff012d7d83184bc4 3787 .empty .empty)) (.node 0xff29206d83187ec4 3781 (.node 0xff29203d83187f84 3776 .empty .empty) (.node 0xff292d2d83184bc4 3785 .empty .empty)))) (.node 0x62ceaa82b4e4d5100145 3751 (.node 0x618aaaaab9a4d5100145 3761 (.node 0x618aaa82b9a4d5b00145 3759 (.node 0xff292d7d83184a84 3788 .empty .empty) (.node 0x618aaa82b9f4d5100145 3766 .empty .empty)) (.node 0x618aac22b9a4cf300145 3765 (.node 0x618aac0ab9a4cf900145 3763 .empty .empty) (.node 0x619eaa82b9a4d5100145 3758 .empty .empty))) (.node 0x6522a3faab04f0500145 3736 (.node 0x6522a3d2ab04f0f00145 3734 (.node 0x62daaa82b4b4d5100145 3747 .empty .empty) (.node 0x6522a3d2ab54f0500145 3743 .empty .empty)) (.node 0x6522a572ab04ea700145 3741 (.node 0x6522a55aab04ead00145 3739 .empty .empty) .empty))))
private def branch4 : Index := (.node 0x7f80901ec1dc25403505 3789 (.node 0x7cc49036cccc25403445 3807 (.node 0x7b289966d32c1a200145 3813 (.node 0x6672a3d2a614f0500145 3722 (.node 0x6666a3d2a644f0500145 3728 .empty .empty) (.node 0x7b28994ed32c1a800145 3811 .empty .empty)) (.node 0x7cc4901ecccc25403505 3806 (.node 0x7b289fc6d32c00a00145 3814 .empty .empty) (.node 0x7cc49036cc9c25403505 3799 .empty .empty))) (.node 0x7cd09036cc9c25403445 3797 (.node 0x7cd0901ecc9c25403505 3795 (.node 0x7cc49696cccc25400145 3809 .empty .empty) (.node 0x7cd0901ecccc25403445 3804 .empty .empty)) (.node 0x7f80901ec18c25e03505 3774 (.node 0x7cd09696cc9c25400145 3801 .empty .empty) (.node 0x7f80901ec18c3fc00145 3773 .empty .empty)))) (.node 0x7f949036c18c25403445 3780 (.node 0x7f809696c18c25e00145 3783 (.node 0x7f809036c18c3f600145 3778 (.node 0x7f809036c18c25e03445 3779 .empty .empty) (.node 0x7f809036c1dc25403445 3790 .empty .empty)) (.node 0x7f8096bec18c25400145 3786 (.node 0x7f809696c1dc25400145 3792 .empty .empty) (.node 0x7f94901ec18c25403505 3775 .empty .empty))) (.node 0x3fc0480f60c612a01a800146 3772 (.node 0x30c555415cd26a8800a00146 3757 (.node 0x7f949696c18c25400145 3784 .empty .empty) (.node 0x329151e95582782800a00146 3732 .empty .empty)) (.node 0x3fc04b4b60c612a000a00146 3782 (.node 0x3fc0481b60c612a01a200146 3777 .empty .empty) .empty))))
private def branch5 : Index := (.node 0x6536a3d2ab04f0500145 3733 branch3 branch4)
private def branch6 : Index := (.node 0xf989206d99987ec4 3808 branch2 branch5)
private def index : Index := branch6

private theorem incidence : coverTest (Archive.basis 2 26) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 26)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 26) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart026

namespace Levine.LowStarRows.Chart027

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10349,10361,10945,10965,11565,11577,12161,12181,12683,12703,13095,13107,13515,13535,13927,13939,18919,18931,19275,19295,19623,19635,19979,19999,20481,20501,21165,21177,21825,21845,22509,22521]
  | 1 => [6630,6642,6986,7006,7334,7346,7690,7710,24970,24990,25382,25394,25802,25822,26214,26226]
  | 2 => [20,684,1364,2028,30828,31444,32044,32660]
  | 3 => [696,2040,30840,32056]
  | 6 => [1344,31424]
  | 7 => [32640]
  | _ => []

private def index : Index := .empty

private theorem incidence : coverTest (Archive.basis 2 27) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 27)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 27) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart027

namespace Levine.LowStarRows.Chart028

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10345,10365,10945,10965,11565,11577,12165,12177,12687,12699,13095,13107,13515,13535,13923,13943,18915,18935,19275,19295,19623,19635,19983,19995,20485,20497,21165,21177,21825,21845,22505,22525]
  | 1 => [6630,6642,6990,7002,7330,7350,7690,7710,24970,24990,25378,25398,25806,25818,26214,26226]
  | 2 => [20,700,1348,2028,30828,31428,32060,32660]
  | 3 => [680,2040,30840,32040]
  | 4 => [1360,31440]
  | 7 => [32640]
  | _ => []

private def index : Index := .empty

private theorem incidence : coverTest (Archive.basis 2 28) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 28)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 28) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart028

namespace Levine.LowStarRows.Chart029

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10317,10329,10945,10965,11565,11577,12193,12213,12715,12735,13095,13107,13515,13535,13895,13907,18887,18899,19275,19295,19623,19635,20011,20031,20513,20533,21165,21177,21825,21845,22477,22489]
  | 1 => [6630,6642,7018,7038,7302,7314,7690,7710,24970,24990,25350,25362,25834,25854,26214,26226]
  | 2 => [20,652,1396,2028,30828,31476,32012,32660]
  | 3 => [664,2040,30840,32024]
  | 5 => [1376,31456]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0x6312a042a134e4907ec5 3835 (.node 0x619ea042ab54f0505605 3861 (.node 0x618aa06aab04f0f05605 3858 (.node 0x618aa042ab54f0f05605 3862 (.node 0x618aa042ab54f0505745 3860 (.node 0x618aa042ab04f0f05745 3853 .empty .empty) .empty) (.node 0x618aa06aab04f0505745 3856 .empty .empty)) (.node 0x619ea042ab04f0505745 3851 (.node 0x618aa06aab54f0505605 3863 .empty .empty) (.node 0x619ea042ab04f0f05605 3854 .empty .empty))) (.node 0x6306a55aa164e4905605 3846 (.node 0x6306a042a164e4307f85 3840 (.node 0x6306a042a134e4907f85 3833 (.node 0x619ea06aab04f0505605 3857 .empty .empty) .empty) (.node 0x6306a042a164e4907ec5 3844 .empty .empty)) (.node 0x6306a572a164e4305605 3847 (.node 0x6306a572a134e4905605 3838 .empty .empty) (.node 0x6312a042a134e4307f85 3831 .empty .empty)))) (.node 0x30cf5021558278282b000146 3850 (.node 0x30c55021558278282ba00146 3849 (.node 0x6312a55aa164e4305605 3845 (.node 0x6312a55aa134e4905605 3836 (.node 0x6312a042a164e4307ec5 3842 .empty .empty) .empty) (.node 0x6312a572a134e4305605 3837 .empty .empty)) (.node 0x30c5502155aa78282b000146 3859 (.node 0x30c55021558278782b000146 3852 .empty .empty) (.node 0x30c55035558278282b000146 3855 .empty .empty))) (.node 0x31895021509a72182b002986 3830 (.node 0x3183502150b272182b002986 3839 (.node 0x31835021509a72482b002986 3832 .empty .empty) (.node 0x3183502150b272482b0028c6 3843 .empty .empty)) (.node 0x3189502150b272182b0028c6 3841 (.node 0x31895021509a72482b0028c6 3834 .empty .empty) (.node 0x1862a810aac13c14158000a00147 3848 .empty .empty)))))
private def index : Index := branch0

private theorem incidence : coverTest (Archive.basis 2 29) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 29)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 29) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart029

namespace Levine.LowStarRows.Chart030

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [10313,10333,10945,10965,11565,11577,12197,12209,12719,12731,13095,13107,13515,13535,13891,13911,18883,18903,19275,19295,19623,19635,20015,20027,20517,20529,21165,21177,21825,21845,22473,22493]
  | 1 => [6630,6642,7022,7034,7298,7318,7690,7710,24970,24990,25346,25366,25838,25850,26214,26226]
  | 2 => [20,668,1380,2028,30828,31460,32028,32660]
  | 3 => [648,2040,30840,32008]
  | 4 => [1392,31472]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0x6316a572a124e4105645 3881 (.node 0x6302a062a124e4b07ec5 3876 (.node 0x619ea04aab04f0505705 3890 (.node 0x618aa062ab04f0f05645 3894 (.node 0x618aa04aab54f0505705 3895 (.node 0x618aa04aab04f0f05705 3891 .empty .empty) .empty) (.node 0x618aa062ab54f0505645 3896 .empty .empty)) (.node 0x6302a04aa124e4b07f85 3870 (.node 0x619ea062ab04f0505645 3893 .empty .empty) (.node 0x6302a04aa174e4107f85 3884 .empty .empty))) (.node 0x6302a572a174e4105645 3888 (.node 0x6302a55aa174e4105705 3887 (.node 0x6302a55aa124e4b05705 3879 (.node 0x6302a062a174e4107ec5 3886 .empty .empty) .empty) (.node 0x6302a572a124e4b05645 3882 .empty .empty)) (.node 0x6316a062a124e4107ec5 3874 (.node 0x6316a04aa124e4107f85 3868 .empty .empty) (.node 0x6316a55aa124e4105705 3878 .empty .empty)))) (.node 0x31815031509272582b202886 3875 (.node 0x31815025509272582b802886 3869 (.node 0x31815025509272082b8029c6 3866 (.node 0x30c55031558278282b200146 3892 (.node 0x30c55025558278282b800146 3889 .empty .empty) .empty) (.node 0x31815025509272083fc00146 3865 .empty .empty)) (.node 0x31815031509272082b2029c6 17066 (.node 0x3181502550ba72082b802886 3883 .empty .empty) (.node 0x31815031509272083f600146 3872 .empty .empty))) (.node 0x318b5025509272082b802886 3867 (.node 0x318152ad509272082b800146 3877 (.node 0x3181503150ba72082b202886 3885 .empty .empty) (.node 0x318152b9509272082b200146 3880 .empty .empty)) (.node 0x18c0a812a849390415c014400147 3864 (.node 0x318b5031509272082b202886 3873 .empty .empty) (.node 0x18c0a818a8493904159014400147 3871 .empty .empty)))))
private def index : Index := branch0

private theorem incidence : coverTest (Archive.basis 2 30) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 30)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 30) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart030

namespace Levine.LowStarRows.Chart031

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [8385,8405,10029,10041,10945,10965,11565,11577,13095,13107,13515,13535,14631,14643,16075,16095,16715,16735,18087,18099,19275,19295,19623,19635,21165,21177,21825,21845,22701,22713,24385,24405]
  | 1 => [5094,5106,5130,5150,6630,6642,7690,7710,24970,24990,26214,26226,27530,27550,27750,27762]
  | 2 => [20,2028,2580,3564,29292,30100,30828,32660]
  | 3 => [2040,3576,29304,30840]
  | 7 => [30080,32640]
  | 9 => [2560]
  | _ => []

private def index : Index := .empty

private theorem incidence : coverTest (Archive.basis 2 31) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 31)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 31) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart031

namespace Levine.LowStarRows.Chart032

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [8389,8401,10025,10045,10945,10965,11565,11577,13095,13107,13515,13535,14627,14647,16079,16091,16719,16731,18083,18103,19275,19295,19623,19635,21165,21177,21825,21845,22697,22717,24389,24401]
  | 1 => [5090,5110,5134,5146,6630,6642,7690,7710,24970,24990,26214,26226,27534,27546,27746,27766]
  | 2 => [20,2028,2564,3580,29308,30084,30828,32660]
  | 3 => [2040,3560,29288,30840]
  | 4 => [2576,30096]
  | 7 => [32640]
  | _ => []

private def index : Index := .empty

private theorem incidence : coverTest (Archive.basis 2 32) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 32)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 32) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart032

namespace Levine.LowStarRows.Chart033

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [8417,8437,9997,10009,10945,10965,11565,11577,13095,13107,13515,13535,14599,14611,16107,16127,16747,16767,18055,18067,19275,19295,19623,19635,21165,21177,21825,21845,22669,22681,24417,24437]
  | 1 => [5062,5074,5162,5182,6630,6642,7690,7710,24970,24990,26214,26226,27562,27582,27718,27730]
  | 2 => [20,2028,2612,3532,29260,30132,30828,32660]
  | 3 => [2040,3544,29272,30840]
  | 5 => [2592,30112]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0x1d6d25afbeeb3 4179 (.node 0x1aefaaa0beff3 4200 (.node 0x1867afbabeeb3 17137 (.node 0x1867afb0beff3 17140 (.node 0x1862afbabeff3 4203 .empty .empty) .empty) (.node 0x1aeaafbab4df3 4148 (.node 0x1aeaaaaabeff3 17140 .empty .empty) .empty)) (.node 0x1aefafbab4cb3 17137 (.node 0x1aefafb0b4df3 4146 (.node 0x1aefaaaabeeb3 17137 .empty .empty) .empty) (.node 0x1d6d25a5beff3 17140 (.node 0x1d6825afbeff3 4195 .empty .empty) .empty))) (.node 0xc3155555f7f8a204 4201 (.node 0x1fe520bfbeeb3 4175 (.node 0x1fe520b5beff3 4193 (.node 0x1fe020bfbeff3 17140 .empty .empty) .empty) (.node 0xc3155555f758a344 4187 (.node 0xc3155505f7f8a344 4197 .empty .empty) .empty)) (.node 0xc3157d85a6f8a344 4143 (.node 0xc3157d8556a943e4 4046 (.node 0xc3157d8507a9e1e4 3959 .empty .empty) .empty) (.node 0xc3157d85f7f80144 4202 .empty .empty))))
private def branch1 : Index := (.node 0xc33d7d85560943e4 4026 (.node 0xc3157dd5f7580144 4191 (.node 0xc3157dd556a942a4 4047 (.node 0xc3157dd5560943e4 4029 (.node 0xc3157dd507a9e0a4 3960 .empty .empty) .empty) (.node 0xc3157dd5a6f8a204 4147 (.node 0xc3157dd5a658a344 4124 .empty .empty) .empty)) (.node 0xc33d5555f758a204 17137 (.node 0xc33d5505f7f8a204 4198 (.node 0xc33d5505f758a344 4183 .empty .empty) .empty) (.node 0xc33d7d8507a9e0a4 3958 (.node 0xc33d7d850709e1e4 17140 .empty .empty) .empty))) (.node 0xc33d7dd5560942a4 4028 (.node 0xc33d7d85a6f8a204 4144 (.node 0xc33d7d85a658a344 17140 (.node 0xc33d7d8556a942a4 17140 .empty .empty) .empty) (.node 0xc33d7dd50709e0a4 3937 (.node 0xc33d7d85f7580144 4190 .empty .empty) .empty)) (.node 0xcccd4ae5c838dd84 4154 (.node 0xcccd4ab5c898dd84 17137 (.node 0xc33d7dd5a658a204 17137 .empty .empty) .empty) (.node 0xcccd4ae5c898dcc4 4168 .empty .empty))))
private def branch2 : Index := (.node 0xc3157dd50709e1e4 3938 branch0 branch1)
private def branch3 : Index := (.node 0xcce54ab5c838dd84 4153 (.node 0xcccd626569693d24 17140 (.node 0xcccd6235c8987f84 17137 (.node 0xcccd62359998dd84 17137 (.node 0xcccd623569c93d24 4069 .empty .empty) .empty) (.node 0xcccd626538c99e64 17140 (.node 0xcccd626538699f24 3972 .empty .empty) .empty)) (.node 0xcccd62659998dcc4 17140 (.node 0xcccd62659938dd84 4082 (.node 0xcccd626569c93c64 4070 .empty .empty) .empty) (.node 0xcccd6265c8987ec4 4171 (.node 0xcccd6265c8387f84 17140 .empty .empty) .empty))) (.node 0xcce5623569c93c64 4068 (.node 0xcce5623538699f24 3970 (.node 0xcce54ae5c838dcc4 4155 (.node 0xcce54ab5c898dcc4 4166 .empty .empty) .empty) (.node 0xcce5623569693d24 4054 (.node 0xcce5623538c99e64 3982 .empty .empty) .empty)) (.node 0xcce56235c8387f84 4158 (.node 0xcce562359998dcc4 4091 (.node 0xcce562359938dd84 4080 .empty .empty) .empty) (.node 0xcce56235c8987ec4 4170 .empty .empty))))
private def branch4 : Index := (.node 0xd7555555a658a344 17140 (.node 0xd7555505a6f8a344 4138 (.node 0xcce56265c8387ec4 4159 (.node 0xcce562659938dcc4 4083 (.node 0xcce5626569693c64 4055 .empty .empty) .empty) (.node 0xd755550556a943e4 4043 (.node 0xd755550507a9e1e4 3954 .empty .empty) .empty)) (.node 0xd755555507a9e0a4 3956 (.node 0xd75555550709e1e4 17140 (.node 0xd7555505f7f80144 4199 .empty .empty) .empty) (.node 0xd755555556a942a4 17140 (.node 0xd7555555560943e4 4022 .empty .empty) .empty))) (.node 0xd77d550507a9e0a4 3952 (.node 0xd7557d85a6f80144 4145 (.node 0xd7555555f7580144 4188 (.node 0xd7555555a6f8a204 4141 .empty .empty) .empty) (.node 0xd77d55050709e1e4 3926 (.node 0xd7557dd5a6580144 4125 .empty .empty) .empty)) (.node 0xd77d5505a658a344 4114 (.node 0xd77d550556a942a4 4041 (.node 0xd77d5505560943e4 4015 .empty .empty) .empty) (.node 0xd77d5505a6f8a204 4139 .empty .empty))))
private def branch5 : Index := (.node 0xcce5626538699e64 3971 branch3 branch4)
private def branch6 : Index := (.node 0xcccd623538c99f24 3983 branch2 branch5)
private def branch7 : Index := (.node 0xd88d4ae569c93c64 4067 (.node 0xd88d4ab569c93d24 4066 (.node 0xd77d5555a658a204 17137 (.node 0xd77d5555560942a4 4020 (.node 0xd77d55550709e0a4 3931 .empty .empty) .empty) (.node 0xd88d4ab538c99f24 3980 (.node 0xd77d7d85a6580144 4122 .empty .empty) .empty)) (.node 0xd88d4ae538699f24 3969 (.node 0xd88d4ab5c8987f84 17137 (.node 0xd88d4ab59998dd84 17137 .empty .empty) .empty) (.node 0xd88d4ae569693d24 4053 (.node 0xd88d4ae538c99e64 3981 .empty .empty) .empty))) (.node 0xd88d626599387f84 4084 (.node 0xd88d4ae5c8387f84 4156 (.node 0xd88d4ae59998dcc4 4090 (.node 0xd88d4ae59938dd84 4078 .empty .empty) .empty) (.node 0xd88d623599987f84 17137 (.node 0xd88d4ae5c8987ec4 4169 .empty .empty) .empty)) (.node 0xd8a54ab538c99e64 17140 (.node 0xd8a54ab538699f24 3967 (.node 0xd88d626599987ec4 4093 .empty .empty) .empty) (.node 0xd8a54ab569693d24 17140 .empty .empty))))
private def branch8 : Index := (.node 0xe4991a1d69c99f24 4059 (.node 0xd8a54ae569693c64 4052 (.node 0xd8a54ab5c8387f84 17140 (.node 0xd8a54ab59998dcc4 17140 (.node 0xd8a54ab59938dd84 4077 .empty .empty) .empty) (.node 0xd8a54ae538699e64 3968 (.node 0xd8a54ab5c8987ec4 4167 .empty .empty) .empty)) (.node 0xd8a5623599387f84 4081 (.node 0xd8a54ae5c8387ec4 4157 (.node 0xd8a54ae59938dcc4 4079 .empty .empty) .empty) (.node 0xd8a5626599387ec4 4085 (.node 0xd8a5623599987ec4 4092 .empty .empty) .empty))) (.node 0xe499329dc8987f84 4164 (.node 0xe499329d38c99f24 3978 (.node 0xe4991a4d69c99e64 4061 (.node 0xe4991a4d69699f24 4050 .empty .empty) .empty) (.node 0xe499329d9998dd84 4089 (.node 0xe499329d69c93d24 4063 .empty .empty) .empty)) (.node 0xe49932cd69693d24 17140 (.node 0xe49932cd38c99e64 17140 (.node 0xe49932cd38699f24 3966 .empty .empty) .empty) (.node 0xe49932cd69c93c64 4064 .empty .empty))))
private def branch9 : Index := (.node 0xd8a54ab569c93c64 4065 branch7 branch8)
private def branch10 : Index := (.node 0xe4b1329d9998dcc4 4088 (.node 0xe4b11a4d69699e64 17137 (.node 0xe49932cdc8987ec4 4165 (.node 0xe49932cdc8387f84 17140 (.node 0xe49932cd9998dcc4 17140 .empty .empty) .empty) (.node 0xe4b11a1d69c99e64 4058 (.node 0xe4b11a1d69699f24 4048 .empty .empty) .empty)) (.node 0xe4b1329d69693d24 4051 (.node 0xe4b1329d38c99e64 3977 (.node 0xe4b1329d38699f24 3964 .empty .empty) .empty) (.node 0xe4b1329d9938dd84 4074 (.node 0xe4b1329d69c93c64 4062 .empty .empty) .empty))) (.node 0xe4b132cdc8387ec4 4152 (.node 0xe4b132cd38699e64 17137 (.node 0xe4b1329dc8987ec4 4163 (.node 0xe4b1329dc8387f84 4151 .empty .empty) .empty) (.node 0xe4b132cd9938dcc4 4075 (.node 0xe4b132cd69693c64 17137 .empty .empty) .empty)) (.node 0xeb4105fd56a9e0a4 4034 (.node 0xeb4105fd5609e1e4 3997 (.node 0xeb4105ad56a9e1e4 17137 .empty .empty) .empty) (.node 0xeb412d2d07a9e1e4 17137 .empty .empty))))
private def branch11 : Index := (.node 0xeb6905ad56a9e0a4 4033 (.node 0xeb412d7d56a942a4 4036 (.node 0xeb412d7d0709e1e4 3915 (.node 0xeb412d2df7f80144 4194 (.node 0xeb412d2da6f8a344 4131 .empty .empty) .empty) (.node 0xeb412d7d560943e4 4004 (.node 0xeb412d7d07a9e0a4 3947 .empty .empty) .empty)) (.node 0xeb412d7df7580144 4178 (.node 0xeb412d7da6f8a204 4133 (.node 0xeb412d7da658a344 4104 .empty .empty) .empty) (.node 0xeb6905ad5609e1e4 3991 .empty .empty))) (.node 0xeb692d2da658a344 17140 (.node 0xeb692d2d07a9e0a4 3945 (.node 0xeb692d2d0709e1e4 17140 (.node 0xeb6905fd5609e0a4 3996 .empty .empty) .empty) (.node 0xeb692d2d56a942a4 17140 (.node 0xeb692d2d560943e4 4001 .empty .empty) .empty)) (.node 0xeb692d7d0709e0a4 3914 (.node 0xeb692d2df7580144 4177 (.node 0xeb692d2da6f8a204 4132 .empty .empty) .empty) (.node 0xeb692d7d560942a4 4003 .empty .empty))))
private def branch12 : Index := (.node 0xeb412d2d56a943e4 17137 branch10 branch11)
private def branch13 : Index := (.node 0xe49932cd9938dd84 4076 branch9 branch12)
private def branch14 : Index := (.node 0xd77d5505f7580144 4185 branch6 branch13)
private def branch15 : Index := (.node 0xf0d91a4dc8987ec4 4162 (.node 0xf0d91a4d38c99e64 3974 (.node 0xf0d91a1d9998dd84 4086 (.node 0xf0d91a1d69c93d24 4057 (.node 0xf0d91a1d38c99f24 3973 .empty .empty) .empty) (.node 0xf0d91a4d38699f24 3962 (.node 0xf0d91a1dc8987f84 4161 .empty .empty) .empty)) (.node 0xf0d91a4d9938dd84 4073 (.node 0xf0d91a4d69c93c64 4060 (.node 0xf0d91a4d69693d24 4049 .empty .empty) .empty) (.node 0xf0d91a4dc8387f84 4150 (.node 0xf0d91a4d9998dcc4 4087 .empty .empty) .empty))) (.node 0xf0f11a1d69693d24 17140 (.node 0xf0d932cd38c93c64 3979 (.node 0xf0d932cd38693d24 3965 (.node 0xf0d9329d38c93d24 3976 .empty .empty) .empty) (.node 0xf0f11a1d38c99e64 17140 (.node 0xf0f11a1d38699f24 3961 .empty .empty) .empty)) (.node 0xf0f11a1d9998dcc4 17140 (.node 0xf0f11a1d9938dd84 4071 (.node 0xf0f11a1d69c93c64 4056 .empty .empty) .empty) (.node 0xf0f11a1dc8387f84 17140 .empty .empty))))
private def branch16 : Index := (.node 0xff0105fd0709e1e4 17140 (.node 0xf0f1329d38c93c64 3975 (.node 0xf0f11a4d9938dcc4 4072 (.node 0xf0f11a4d69693c64 17137 (.node 0xf0f11a4d38699e64 17137 .empty .empty) .empty) (.node 0xf0f1329d38693d24 3963 (.node 0xf0f11a4dc8387ec4 4149 .empty .empty) .empty)) (.node 0xff0105ad56a943e4 17137 (.node 0xff0105ad07a9e1e4 17137 (.node 0xf0f132cd38693c64 17137 .empty .empty) .empty) (.node 0xff0105adf7f80144 4192 (.node 0xff0105ada6f8a344 4127 .empty .empty) .empty))) (.node 0xff0105fdf7580144 4174 (.node 0xff0105fd56a942a4 17140 (.node 0xff0105fd560943e4 3994 (.node 0xff0105fd07a9e0a4 3941 .empty .empty) .empty) (.node 0xff0105fda6f8a204 4129 (.node 0xff0105fda658a344 17140 .empty .empty) .empty)) (.node 0xff012d7d07a942a4 3946 (.node 0xff012d7d070943e4 3912 (.node 0xff012d2d07a943e4 17137 .empty .empty) .empty) (.node 0xff2905ad0709e1e4 3900 .empty .empty))))
private def branch17 : Index := (.node 0xf0f11a1dc8987ec4 4160 branch15 branch16)
private def branch18 : Index := (.node 0x618aaa828384f0f0a345 3923 (.node 0xff2905fd0709e0a4 3902 (.node 0xff2905ada658a344 4097 (.node 0xff2905ad56a942a4 4031 (.node 0xff2905ad560943e4 3987 .empty .empty) .empty) (.node 0xff2905adf7580144 4173 (.node 0xff2905ada6f8a204 4128 .empty .empty) .empty)) (.node 0xff292d2d070943e4 3906 (.node 0xff2905fda658a204 4099 (.node 0xff2905fd560942a4 3993 .empty .empty) .empty) (.node 0xff292d7d070942a4 3911 (.node 0xff292d2d07a942a4 3943 .empty .empty) .empty))) (.node 0x618aaa82d32c51a0a345 4108 (.node 0x618aaa82ab04a1f0a345 4012 (.node 0x618aaa8283d4f0f0a205 3953 (.node 0x618aaa8283d4f050a345 3949 .empty .empty) .empty) (.node 0x618aaa82ab54a1f0a205 4042 (.node 0x618aaa82ab54a150a345 4038 .empty .empty) .empty)) (.node 0x618aaa82fbfc51000145 4196 (.node 0x618aaa82fbac51a00145 4181 (.node 0x618aaa82d37c51a0a205 4135 .empty .empty) .empty) (.node 0x618aaaaa8384f050a345 3928 .empty .empty))))
private def branch19 : Index := (.node 0x618abec2ab54a1500145 4045 (.node 0x618aaaaad37c5100a205 4140 (.node 0x618aaaaaab04a1f0a205 4021 (.node 0x618aaaaaab04a150a345 4017 (.node 0x618aaaaa83d4f050a205 3955 .empty .empty) .empty) (.node 0x618aaaaad32c51a0a205 4116 (.node 0x618aaaaaab54a150a205 4044 .empty .empty) .empty)) (.node 0x618abec283d4f0500145 3957 (.node 0x618abec28384f0f00145 3935 (.node 0x618aaaaafbac51000145 4186 .empty .empty) .empty) (.node 0x618abec2ab04a1f00145 4025 .empty .empty))) (.node 0x618abeead32c51000145 4123 (.node 0x618abec2fbac00a00145 4189 (.node 0x618abec2d37c51000145 4142 (.node 0x618abec2d32c51a00145 4119 .empty .empty) .empty) (.node 0x618abeeaab04a1500145 4027 (.node 0x618abeea8384f0500145 3936 .empty .empty) .empty)) (.node 0x619eaa8283d4f050a205 3950 (.node 0x619eaa828384f0f0a205 3924 (.node 0x619eaa828384f050a345 3919 .empty .empty) .empty) (.node 0x619eaa82ab04a150a345 4008 .empty .empty))))
private def branch20 : Index := (.node 0x618aaaaa8384f0f0a205 3932 branch18 branch19)
private def branch21 : Index := (.node 0xff2905ad07a9e0a4 3940 branch17 branch20)
private def branch22 : Index := (.node 0x6baaaa8283d4f0500145 3951 (.node 0x619eaaaaab04a150a205 4018 (.node 0x619eaa82d37c5100a205 4136 (.node 0x619eaa82d32c51a0a205 4110 (.node 0x619eaa82ab54a150a205 4039 .empty .empty) .empty) (.node 0x619eaaaa8384f050a205 3929 (.node 0x619eaa82fbac51000145 4182 .empty .empty) .empty)) (.node 0x619ebec2ab04a1500145 4024 (.node 0x619ebec28384f0500145 3934 (.node 0x619eaaaad32c5100a205 17137 .empty .empty) .empty) (.node 0x6baaaa828384f0f00145 3925 (.node 0x619ebec2d32c51000145 4120 .empty .empty) .empty))) (.node 0x6baaaaaa8384f0500145 3930 (.node 0x6baaaa82d32c51a00145 4112 (.node 0x6baaaa82ab54a1500145 4040 (.node 0x6baaaa82ab04a1f00145 4014 .empty .empty) .empty) (.node 0x6baaaa82fbac00a00145 4184 (.node 0x6baaaa82d37c51000145 4137 .empty .empty) .empty)) (.node 0x6baabec2d32c00a00145 4121 (.node 0x6baaaaaad32c51000145 4117 (.node 0x6baaaaaaab04a1500145 4019 .empty .empty) .empty) (.node 0x6bbeaa828384f0500145 3921 .empty .empty))))
private def branch23 : Index := (.node 0x75a096be8384f0500145 3913 (.node 0x75a0969683d4f0500145 3944 (.node 0x75a082d6ab54f0500145 4032 (.node 0x75a082d6ab04f0f00145 3990 (.node 0x6bbeaa82d32c51000145 4113 .empty .empty) .empty) (.node 0x75a096968384f0f00145 3909 (.node 0x75a082feab04f0500145 3995 .empty .empty) .empty)) (.node 0x75a09696d32c51a00145 4101 (.node 0x75a09696ab54a1500145 4035 (.node 0x75a09696ab04a1f00145 4000 .empty .empty) .empty) (.node 0x75a09696fbac00a00145 4176 (.node 0x75a09696d37c51000145 4130 .empty .empty) .empty))) (.node 0x75b49696d32c51000145 4102 (.node 0x75b482d6ab04f0500145 3989 (.node 0x75a096bed32c51000145 4103 (.node 0x75a096beab04a1500145 4002 .empty .empty) .empty) (.node 0x75b49696ab04a1500145 3999 (.node 0x75b496968384f0500145 3908 .empty .empty) .empty)) (.node 0x7f8082d6ab04a1f00145 3986 (.node 0x7f8082d683d4f0500145 3939 (.node 0x7f8082d68384f0f00145 3899 .empty .empty) .empty) (.node 0x7f8082d6ab54a1500145 4030 .empty .empty))))
private def branch24 : Index := (.node 0x6bbeaa82ab04a1500145 4010 branch22 branch23)
private def branch25 : Index := (.node 0x7f9496968384a1500145 3904 (.node 0x7f8096968384a1f00145 3905 (.node 0x7f8082fe8384f0500145 3901 (.node 0x7f8082d6fbac00a00145 4172 (.node 0x7f8082d6d37c51000145 4126 .empty .empty) .empty) (.node 0x7f8082fed32c51000145 4098 (.node 0x7f8082feab04a1500145 3992 .empty .empty) .empty)) (.node 0x7f9482d68384f0500145 3898 (.node 0x7f8096be8384a1500145 3910 (.node 0x7f80969683d4a1500145 3942 .empty .empty) .empty) (.node 0x7f9482d6d32c51000145 4096 (.node 0x7f9482d6ab04a1500145 3985 .empty .empty) .empty))) (.node 0x30c5554155aa50a851000146 4037 (.node 0x30c5554141ea782851000146 3948 (.node 0x30c5554141c2787851000146 3922 (.node 0x30c5554141c2782851a00146 3917 .empty .empty) .empty) (.node 0x30c55541558250f851000146 4011 (.node 0x30c55541558250a851a00146 4006 .empty .empty) .empty)) (.node 0x30c555417dd6288000a00146 4180 (.node 0x30c5554169be288051000146 4134 (.node 0x30c55541699628d051000146 4107 .empty .empty) .empty) (.node 0x30c5555541c2782851000146 3927 .empty .empty))))
private def branch26 : Index := (.node 0x3ad0416b5582782800a00146 3988 (.node 0x30cf5541558250a851000146 4007 (.node 0x30c55f61558250a800a00146 4023 (.node 0x30c55f6141c2782800a00146 3933 (.node 0x30c555556996288051000146 4115 .empty .empty) .empty) (.node 0x30cf554141c2782851000146 3918 (.node 0x30c55f616996288000a00146 4118 .empty .empty) .empty)) (.node 0x35d55541558250a800a00146 4009 (.node 0x35d5554141c2782800a00146 3920 (.node 0x30cf55416996288051000146 4109 .empty .empty) .empty) (.node 0x35d555416996288000a00146 4111 .empty .empty))) (.node 0x3fc0416b6996288000a00146 4094 (.node 0x3ad04b4b6996288000a00146 4100 (.node 0x3ad04b4b558250a800a00146 3998 (.node 0x3ad04b4b41c2782800a00146 3907 .empty .empty) .empty) (.node 0x3fc0416b558250a800a00146 3984 (.node 0x3fc0416b41c2782800a00146 3897 .empty .empty) .empty)) (.node 0x1862aaa0aac12854288000a00147 4005 (.node 0x1862aaa0a0e13c14288000a00147 3916 (.node 0x3fc04b4b41c250a800a00146 3903 .empty .empty) .empty) (.node 0x1862aaa0b4cb1440288000a00147 4106 .empty .empty))))
private def branch27 : Index := (.node 0x30c55555558250a851000146 4016 branch25 branch26)
private def branch28 : Index := (.node 0x7f8082d6d32c51a00145 4095 branch24 branch27)
private def branch29 : Index := (.node 0x619eaa82ab04a1f0a205 4013 branch21 branch28)
private def branch30 : Index := (.node 0xeb692d7da658a204 4105 branch14 branch29)
private def index : Index := branch30

private theorem incidence : coverTest (Archive.basis 2 33) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 33)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 33) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart033

namespace Levine.LowStarRows.Chart034

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [8421,8433,9993,10013,10945,10965,11565,11577,13095,13107,13515,13535,14595,14615,16111,16123,16751,16763,18051,18071,19275,19295,19623,19635,21165,21177,21825,21845,22665,22685,24421,24433]
  | 1 => [5058,5078,5166,5178,6630,6642,7690,7710,24970,24990,26214,26226,27566,27578,27714,27734]
  | 2 => [20,2028,2596,3548,29276,30116,30828,32660]
  | 3 => [2040,3528,29256,30840]
  | 4 => [2608,30128]
  | 7 => [32640]
  | _ => []

private def branch0 : Index := (.node 0xc3157d95f7d80144 4421 (.node 0x1d6c25afbeef3 4407 (.node 0x1aebafb8b4df3 4377 (.node 0x1867afb8beef3 17138 (.node 0x1867afb2befb3 17139 .empty .empty) (.node 0x1aebaaaabefb3 17139 .empty .empty)) (.node 0x1aeeafb2b4df3 4375 (.node 0x1aeeaaaabeef3 17138 .empty .empty) (.node 0x1d6925afbefb3 4416 .empty .empty))) (.node 0xc3155555f7d8a244 4420 (.node 0x1fe520bdbeef3 4405 (.node 0x1fe520b7befb3 4414 .empty .empty) (.node 0xc3155555f778a304 4411 .empty .empty)) (.node 0xc3157d9556a943a4 4296 (.node 0xc3157d950789e1e4 4237 .empty .empty) (.node 0xc3157d95a6f8a304 4374 .empty .empty)))) (.node 0xc33d7d95560943a4 4287 (.node 0xc3157dc5f7780144 4412 (.node 0xc3157dc556a942e4 4297 (.node 0xc3157dc50729e1e4 4220 .empty .empty) (.node 0xc3157dc5a6f8a244 4376 .empty .empty)) (.node 0xc33d5505f7d8a244 4418 (.node 0xc33d5505f778a304 4409 .empty .empty) (.node 0xc33d7d950789e0a4 4236 .empty .empty))) (.node 0xc33d7dc5a658a244 17138 (.node 0xc33d7dc50729e0a4 4219 (.node 0xc33d7d95a658a304 17139 .empty .empty) (.node 0xc33d7dc5560942e4 4289 .empty .empty)) (.node 0xcccd4ae5c8b8dc84 4401 (.node 0xcccd4ae5c818ddc4 4390 .empty .empty) (.node 0xcccd622538e99f24 4263 .empty .empty)))))
private def branch1 : Index := (.node 0xcce56275c8187ec4 4395 (.node 0xcce54ab5c8b8dc84 4400 (.node 0xcccd627569c93c24 4323 (.node 0xcccd6225c8b87f84 17138 (.node 0xcccd62259998ddc4 17138 .empty .empty) (.node 0xcccd627538499f24 4255 .empty .empty)) (.node 0xcccd6275c8187f84 17139 (.node 0xcccd62759998dc84 17139 .empty .empty) (.node 0xcce54ab5c818ddc4 4387 .empty .empty))) (.node 0xcce56225c8b87ec4 4403 (.node 0xcce5622569693d64 4307 (.node 0xcce5622538e99e64 4262 .empty .empty) (.node 0xcce562259938ddc4 4334 .empty .empty)) (.node 0xcce5627569693c24 4308 (.node 0xcce5627538499e64 4254 .empty .empty) (.node 0xcce562759938dc84 4337 .empty .empty)))) (.node 0xd75d7dc5a6580144 4366 (.node 0xd75d5505f7d80144 4419 (.node 0xd75d550556a943a4 4295 (.node 0xd75d55050789e1e4 4232 .empty .empty) (.node 0xd75d5505a6f8a304 4372 .empty .empty)) (.node 0xd75d5555560943a4 4285 (.node 0xd75d55550789e0a4 4234 .empty .empty) (.node 0xd75d5555a658a304 17139 .empty .empty))) (.node 0xd7755505f7780144 4410 (.node 0xd775550556a942e4 4293 (.node 0xd77555050729e1e4 4215 .empty .empty) (.node 0xd7755505a6f8a244 4373 .empty .empty)) (.node 0xd7755555560942e4 4283 (.node 0xd77555550729e0a4 4217 .empty .empty) .empty))))
private def branch2 : Index := (.node 0xcccd622569c93d64 4322 branch0 branch1)
private def branch3 : Index := (.node 0xd8ad4ae538499e64 4251 (.node 0xd8854ae59938ddc4 4331 (.node 0xd8854ab59998ddc4 17138 (.node 0xd8854ab538e99f24 4260 (.node 0xd7757d95a6580144 4364 .empty .empty) (.node 0xd8854ab569c93d64 4320 .empty .empty)) (.node 0xd8854ae538e99e64 4261 (.node 0xd8854ab5c8b87f84 17138 .empty .empty) (.node 0xd8854ae569693d64 4305 .empty .empty))) (.node 0xd8ad4ab538499f24 4249 (.node 0xd885627599387f84 4338 (.node 0xd8854ae5c8b87ec4 4402 .empty .empty) (.node 0xd885627599987ec4 4349 .empty .empty)) (.node 0xd8ad4ab59998dc84 17139 (.node 0xd8ad4ab569c93c24 4319 .empty .empty) (.node 0xd8ad4ab5c8187f84 17139 .empty .empty)))) (.node 0xe491329d38e99f24 4258 (.node 0xd8ad622599387f84 4336 (.node 0xd8ad4ae59938dc84 4332 (.node 0xd8ad4ae569693c24 4304 .empty .empty) (.node 0xd8ad4ae5c8187ec4 4392 .empty .empty)) (.node 0xe4911a5d69699f24 4301 (.node 0xd8ad622599987ec4 4348 .empty .empty) (.node 0xe4911a5d69c99e64 4314 .empty .empty))) (.node 0xe49132cd38e99e64 17139 (.node 0xe491329d9998ddc4 4343 (.node 0xe491329d69c93d64 4317 .empty .empty) (.node 0xe491329dc8b87f84 4398 .empty .empty)) (.node 0xe49132cd9938ddc4 4328 (.node 0xe49132cd69693d64 17139 .empty .empty) (.node 0xe49132cdc8b87ec4 4399 .empty .empty)))))
private def branch4 : Index := (.node 0xeb492d7d0789e0a4 4227 (.node 0xe4b932cd9938dc84 4329 (.node 0xe4b9329d9998dc84 4344 (.node 0xe4b9329d38499f24 4244 (.node 0xe4b91a0d69c99e64 4312 .empty .empty) (.node 0xe4b9329d69c93c24 4316 .empty .empty)) (.node 0xe4b932cd38499e64 17138 (.node 0xe4b9329dc8187f84 4383 .empty .empty) (.node 0xe4b932cd69693c24 17138 .empty .empty))) (.node 0xeb492d2d0789e1e4 17138 (.node 0xeb4905ed5609e1e4 4271 (.node 0xe4b932cdc8187ec4 4385 .empty .empty) (.node 0xeb4905ed56a9e0a4 4291 .empty .empty)) (.node 0xeb492d2da6f8a304 4370 (.node 0xeb492d2d56a943a4 17138 .empty .empty) (.node 0xeb492d2df7d80144 4415 .empty .empty)))) (.node 0xeb612d2df7780144 4406 (.node 0xeb6105bd56a9e0a4 4290 (.node 0xeb492d7da658a304 4357 (.node 0xeb492d7d560943a4 4275 .empty .empty) (.node 0xeb6105bd5609e1e4 4267 .empty .empty)) (.node 0xeb612d2d56a942e4 17139 (.node 0xeb612d2d0729e1e4 17139 .empty .empty) (.node 0xeb612d2da6f8a244 4369 .empty .empty))) (.node 0xf0d91a0d38e99f24 4256 (.node 0xeb612d7d560942e4 4274 (.node 0xeb612d7d0729e0a4 4210 .empty .empty) (.node 0xeb612d7da658a244 4356 .empty .empty)) (.node 0xf0d91a0d9998ddc4 4340 (.node 0xf0d91a0d69c93d64 4310 .empty .empty) .empty))))
private def branch5 : Index := (.node 0xe4b91a0d69699f24 4300 branch3 branch4)
private def branch6 : Index := (.node 0xd7755555a658a244 17138 branch2 branch5)
private def branch7 : Index := (.node 0xf0f1329d38e93c24 4257 (.node 0xf0f11a0d69693d64 17139 (.node 0xf0d91a5dc8187f84 4381 (.node 0xf0d91a5d69c93c24 4313 (.node 0xf0d91a5d38499f24 4240 .empty .empty) (.node 0xf0d91a5d9998dc84 4341 .empty .empty)) (.node 0xf0d932cd38e93c24 4259 (.node 0xf0d932cd38493d64 4246 .empty .empty) (.node 0xf0f11a0d38e99e64 17139 .empty .empty))) (.node 0xf0f11a5d69693c24 17138 (.node 0xf0f11a0dc8b87ec4 4396 (.node 0xf0f11a0d9938ddc4 4325 .empty .empty) (.node 0xf0f11a5d38499e64 17138 .empty .empty)) (.node 0xf0f11a5dc8187ec4 4380 (.node 0xf0f11a5d9938dc84 4326 .empty .empty) (.node 0xf0f1329d38493d64 4242 .empty .empty)))) (.node 0xff0105edf7780144 4404 (.node 0xff0105bdf7d80144 4413 (.node 0xff0105bd56a943a4 17138 (.node 0xff0105bd0789e1e4 17138 .empty .empty) (.node 0xff0105bda6f8a304 4367 .empty .empty)) (.node 0xff0105ed56a942e4 17139 (.node 0xff0105ed0729e1e4 17139 .empty .empty) (.node 0xff0105eda6f8a244 4368 .empty .empty))) (.node 0xff2905bd560943a4 4265 (.node 0xff012d7d078942e4 4226 (.node 0xff012d7d072943a4 4209 .empty .empty) (.node 0xff2905bd0789e0a4 4222 .empty .empty)) (.node 0xff2905ed0729e0a4 4205 (.node 0xff2905bda658a304 4351 .empty .empty) (.node 0xff2905ed560942e4 4269 .empty .empty)))))
private def branch8 : Index := (.node 0x618abecaab04a1d00145 4286 (.node 0x618aaa82fbbc51800145 4408 (.node 0x618aaa8283c4f0f0a245 4231 (.node 0xff292d2d078942e4 4224 (.node 0xff292d2d072943a4 4207 .empty .empty) (.node 0x618aaa828394f0f0a305 4214 .empty .empty)) (.node 0x618aaa82ab54a1d0a245 4294 (.node 0x618aaa82ab54a170a305 4292 .empty .empty) (.node 0x618aaa82d37c5180a245 4371 .empty .empty))) (.node 0x618aaaaaab04a170a305 4282 (.node 0x618aaaaa8394f050a305 4216 (.node 0x618aaa82fbec51200145 4417 .empty .empty) (.node 0x618aaaaa83c4f050a245 4233 .empty .empty)) (.node 0x618aaaaad32c5180a245 4362 (.node 0x618aaaaaab04a1d0a245 4284 .empty .empty) (.node 0x618abeca83c4f0500145 4235 .empty .empty)))) (.node 0x619eaa82ab04a1d0a245 4280 (.node 0x618abee2d32c51200145 4365 (.node 0x618abee28394f0500145 4218 (.node 0x618abecad32c51800145 4363 .empty .empty) (.node 0x618abee2ab04a1700145 4288 .empty .empty)) (.node 0x619eaa8283c4f050a245 4229 (.node 0x619eaa828394f050a305 4212 .empty .empty) (.node 0x619eaa82ab04a170a305 4277 .empty .empty))) (.node 0x6666b112b4e49e100145 4321 (.node 0x6666a572e40c6e400145 4389 (.node 0x619eaa82d32c5180a245 4359 .empty .empty) (.node 0x6666b1129c24cf900145 4253 .empty .empty)) (.node 0x6666b112e40c3fc00145 4393 (.node 0x6666b112cccc6e400145 4346 .empty .empty) .empty))))
private def branch9 : Index := (.node 0xff2905eda658a244 4353 branch7 branch8)
private def branch10 : Index := (.node 0x6c42a572b4b49e100145 4303 (.node 0x6bbaaa828394f0500145 4213 (.node 0x6672b112e40c3f600145 4394 (.node 0x6672b112b4b49e100145 4306 (.node 0x6672b1129c24cf300145 4252 .empty .empty) (.node 0x6672b112cc9c6e400145 4333 .empty .empty)) (.node 0x6baeaa82ab04a1d00145 4281 (.node 0x6baeaa8283c4f0500145 4230 .empty .empty) (.node 0x6baeaa82d32c51800145 4360 .empty .empty))) (.node 0x6c42a55ab4e49e100145 4318 (.node 0x6bbaaa82d32c51200145 4361 (.node 0x6bbaaa82ab04a1700145 4278 .empty .empty) (.node 0x6c42a55a9c24cf900145 4248 .empty .empty)) (.node 0x6c42a55ae40c3fc00145 4388 (.node 0x6c42a55acccc6e400145 4345 .empty .empty) (.node 0x6c42a5729c24cf300145 4250 .empty .empty)))) (.node 0x7248994eb4e49e100145 4315 (.node 0x6c42b112cccc3f600145 4347 (.node 0x6c42a572e40c3f600145 4391 (.node 0x6c42a572cc9c6e400145 4330 .empty .empty) (.node 0x6c42b112cc9c3fc00145 4335 .empty .empty)) (.node 0x72488d06b4e4cf300145 4311 (.node 0x72488d06b4b4cf900145 4299 .empty .empty) (.node 0x7248994e9c24cf900145 4243 .empty .empty))) (.node 0x72489966b4b49e100145 4302 (.node 0x7248994ee40c3fc00145 4382 (.node 0x7248994ecccc6e400145 4342 .empty .empty) (.node 0x724899669c24cf300145 4247 .empty .empty)) (.node 0x72489966e40c3f600145 4384 (.node 0x72489966cc9c6e400145 4327 .empty .empty) .empty))))
private def branch11 : Index := (.node 0x78788d06e40c3f600145 4378 (.node 0x786c8d069c24cf900145 4239 (.node 0x75b082deab04f0500145 4266 (.node 0x75a49696ab04a1d00145 4273 (.node 0x75a4969683c4f0500145 4225 .empty .empty) (.node 0x75a49696d32c51800145 4355 .empty .empty)) (.node 0x75b09696ab04a1700145 4272 (.node 0x75b096968394f0500145 4208 .empty .empty) (.node 0x75b09696d32c51200145 4354 .empty .empty))) (.node 0x786c99669c249e100145 4245 (.node 0x786c8d06cccc6e400145 4339 (.node 0x786c8d06b4e49e100145 4309 .empty .empty) (.node 0x786c8d06e40c3fc00145 4379 .empty .empty)) (.node 0x78788d06b4b49e100145 4298 (.node 0x78788d069c24cf300145 4238 .empty .empty) (.node 0x78788d06cc9c6e400145 4324 .empty .empty)))) (.node 0x7f8096968394a1d00145 4206 (.node 0x7f8082ded32c51800145 4350 (.node 0x7f8082de83c4f0500145 4221 (.node 0x7878994e9c249e100145 4241 .empty .empty) (.node 0x7f8082deab04a1d00145 4264 .empty .empty)) (.node 0x7f8082f6ab04a1700145 4268 (.node 0x7f8082f68394f0500145 4204 .empty .empty) (.node 0x7f8082f6d32c51200145 4352 .empty .empty))) (.node 0x30c55541558250b851800146 4276 (.node 0x30c5554141ca782851800146 4211 (.node 0x7f80969683c4a1700145 4223 .empty .empty) (.node 0x30c5554141e2782851200146 4228 .empty .empty)) (.node 0x30c55541699628c051200146 4358 (.node 0x30c55541558250e851200146 4279 .empty .empty) .empty))))
private def branch12 : Index := (.node 0x75a482f6ab04f0500145 4270 branch10 branch11)
private def branch13 : Index := (.node 0x6672a55ae40c6e400145 4386 branch9 branch12)
private def branch14 : Index := (.node 0xf0d91a0dc8b87f84 4397 branch6 branch13)
private def index : Index := branch14

private theorem incidence : coverTest (Archive.basis 2 34) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 34)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 34) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart034

namespace Levine.LowStarRows.Chart035

open LowStarTable SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def bySlot : ℕ → List ℕ
  | 0 => [8321,8341,10093,10105,10945,10965,11565,11577,13095,13107,13515,13535,14695,14707,16011,16031,16651,16671,18151,18163,19275,19295,19623,19635,21165,21177,21825,21845,22765,22777,24321,24341]
  | 1 => [5030,5042,5194,5214,6630,6642,7690,7710,24970,24990,26214,26226,27594,27614,27686,27698]
  | 2 => [20,2028,2644,3500,29228,30164,30828,32660]
  | 3 => [2040,3512,29240,30840]
  | 6 => [2624,30144]
  | 7 => [32640]
  | _ => []

private def index : Index := .empty

private theorem incidence : coverTest (Archive.basis 2 35) bySlot=true := by kernel_check_true
private theorem enumeration : LowStarSearch.visit bySlot (recognize index) 30 0 0 15 0 []=true := by kernel_check_true
private theorem tickets : index.validate (Archive.basis 2 35)=true := by kernel_check_true

theorem covered : ChartCovered (Archive.basis 2 35) := LowStarTable.covered _ index bySlot incidence enumeration tickets

end Levine.LowStarRows.Chart035
