module types
    implicit none
    integer, parameter :: ikind = selected_int_kind(9)
    integer, parameter :: rkind = selected_real_kind(15, 300)
end module types

module measurements
    use types, only: ikind, rkind
    implicit none

    type :: measurement_record
        integer(kind=ikind) :: identifier = 0_ikind
        real(kind=rkind) :: reading = 0.0_rkind
    end type measurement_record

end module measurements
