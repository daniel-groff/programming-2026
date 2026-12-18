module tools
    use types, only: ikind, rkind
    use records, only: measurement
    implicit none
    private
    public :: printmeasurements, totalvalue

contains

    subroutine printmeasurements(items)
        implicit none
        type(measurement), dimension(:), intent(in) :: items
        integer(kind=ikind) :: i

        do i = 1, ubound(items, 1)
            print *, items(i)%number, items(i)%result
        end do
    end subroutine printmeasurements

    function totalvalue(items) result(total)
        implicit none
        type(measurement), dimension(:), intent(in) :: items
        real(kind=rkind) :: total
        integer(kind=ikind) :: i

        total = 0.0_rkind

        do i = 1, ubound(items, 1)
            total = total + items(i)%result
        end do
    end function totalvalue

end module tools
