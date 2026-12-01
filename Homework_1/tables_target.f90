program tables
implicit none
integer :: target  

do
    print *, "Enter a target between 1 and 25. If you want to quit enter 0:"
    read *, target

    if (target == 0) then
        exit
    else if (target >= 1 .and. target <= 25) then
        call find_pairs(target)
    else
        print *, "NOOOOOOOOOOOO! Try again please :)"
    end if

end do

contains

subroutine find_pairs(target)
    implicit none
    integer, intent(in) :: target
    integer :: i, j, count

    count = 0

    do i = 1, 5
        do j = 1, 5

            if (multiply(i, j) == target) then
                print *, i, j
                count = count + 1   !running sum. See lecture 2, page 32
            end if

        end do
    end do

    print *, "Number of matching pairs:", count

    if (count == 0) then
        print *, "No pairs found."
    end if

end subroutine find_pairs


integer function multiply(a, b)
    implicit none
    integer, intent(in) :: a, b

    multiply = a * b

end function multiply

end program tables
