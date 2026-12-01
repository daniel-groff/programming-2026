program readings_above_mean
    implicit none

    real, allocatable :: readings(:)
    real :: average
    integer :: n, i, count

    
    do                     ! read the nuumber of readings
        print *, "Type number of readings (1 to 20)"
        read *, n

        if (n >= 1 .and. n <= 20) exit
        print *, "Invalid number. Try again."
    end do

    
    allocate(readings(n))   !array allocation ( array size equal to nomber of readings )

    do i = 1, n
        print *, "Enter reading", i
        read *, readings(i)
    end do

   
    average = mean_of(readings) !calculation mean of the array. FUnction mean_of will be defined later.
    print *, "Mean =", average

    
    count = 0  !this count  the readings above the mean of array's elements

    do i = 1, size(readings)
        if (readings(i) > average) then ! condition to add values in counter
            print *, "Index:", i, "Value:", readings(i)
            count = count + 1
        end if
    end do

   
    print *,  count, "readings above the mean"

contains

    real function mean_of(x) result(avg) !definition of mean_of function
        implicit none
        real, intent(in) :: x(:) ! x is an array!!! therefore we use (:) 

        avg = sum(x) / size(x)
    end function mean_of

end program readings_above_mean
