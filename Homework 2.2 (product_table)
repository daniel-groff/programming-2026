program product_table
    implicit none

    integer, dimension(:,:), allocatable :: a(:,:)
    integer :: n, m, i, j


    do                         ! read and validate #rows ...
        print *, "type number of rows (1 to 5):"
        read *, n
        if (n >= 1 .and. n <= 5) exit
        print *, "Invalid number. Try again."
    end do

    
    do                          ! read and validate #columns
        print *, "type number of columns (1 to 5):"
        read *, m
        if (m >= 1 .and. m <= 5) exit
        print *, "Invalid number. Try again."
    end do

    
    allocate(a(n,m))   !matrix allocation ( array size equal to number of rows and columns )

  
    do i = 1, ubound(a, 1)  !fill the array with the product of row and column indices by using nested loops 
        do j = 1, ubound(a, 2)
            a(i,j) = i * j
        end do
    end do

    
    call print_row_totals(a) ! print the total of each row by calling subroutine (will be defined later)

    deallocate(a)

contains

    subroutine print_row_totals(a) !subroutine definition to print the total of each row
        implicit none
        integer, dimension(:,:), intent(in) :: a
        integer :: i

        do i = 1, ubound(a, 1)
            print *, "row", i, ":", a(i,:)
            print *, "total:", sum(a(i,:))
        end do
    end subroutine print_row_totals

end program product_table 
