program squares_sum
    implicit none
    integer :: n    !assume integer input

    do     !sentinel value
        print *, "Enter a number between 1 and 5:"
        read *, n
        if (n == 0) then
            exit
        else if (n >= 1 .and. n <= 5) then
            call print_squares(n)
        else
            print *, "NOOOOOOOOOOOOOO! Try again pleasae :)"
            
        end if
        
    end do
contains    !contains introduces the internal procedure  of a program where: print_squares is a subroutine and sum_of_squares is a function

    subroutine print_squares(n)
        implicit none
        integer, intent(in) :: n
        integer :: i, j

        do i = 1, n
            do j = 1, n
                print *, i, j, sum_of_squares(i, j)
            end do
        end do

    end subroutine print_squares


    integer function sum_of_squares(a, b)  !see page 28, lecture 4
        implicit none
        integer, intent(in) :: a, b

        sum_of_squares = a**2 + b**2

    end function sum_of_squares

end program squares_sum
