program main
    use types, only: rkind
    use records, only: measurement
    use tools, only: totalvalue
    implicit none

    type(measurement), dimension(:), allocatable :: items

    allocate(items(1))
    items(1)%result = 10.0_rkind
    print *, totalvalue(items)
    deallocate(items)

    allocate(items(3))
    items%result = [5.0_rkind, 10.0_rkind, 15.0_rkind]
    print *, totalvalue(items)

    items%result = [-5.0_rkind, 20.0_rkind, 30.0_rkind]
    print *, totalvalue(items)

    items%result = 0.0_rkind
    print *, totalvalue(items)
    deallocate(items)

end program main
