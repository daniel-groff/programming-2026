module mathfun
    use types, only: ikind
    implicit none
    private
    public :: add, swap
contains

    function add(a, b) result(s)
        implicit none
        integer(kind=ikind), intent(in) :: a, b
        integer(kind=ikind) :: s
        s = a + b
    end function add

    subroutine swap(x, y)
        implicit none
        integer(kind=ikind), intent(inout) :: x, y
        integer(kind=ikind) :: tmp
        tmp = x
        x = y
        y = tmp
    end subroutine swap

end module mathfun
