module types
    implicit none
    integer, parameter :: ikind = selected_int_kind(9)
    integer, parameter :: rkind = selected_real_kind(15, 300)
end module types

module records
    use types, only: ikind, rkind
    implicit none
    private
    public :: measurement

    type :: measurement
        integer(kind=ikind) :: number = 0_ikind
        real(kind=rkind) :: result = 0.0_rkind
    end type measurement
end module records
