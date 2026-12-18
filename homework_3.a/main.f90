program main
    use types, only: ikind, rkind
    use tools, only: printmatrix, carea, sarea
    use mathfun, only: add, swap
    implicit none

    integer(kind=ikind) :: x, y, sum_ab
    real(kind=rkind), dimension(2,3) :: matrix
    real(kind=rkind) :: circle_area, square_area

    matrix(1,:) = [1.0_rkind, 2.0_rkind, 3.0_rkind]
    matrix(2,:) = [4.0_rkind, 5.0_rkind, 6.0_rkind]
    call printmatrix(matrix)

    x = 3_ikind
    y = 4_ikind
    sum_ab = add(x, y)
    print *, "sum:", sum_ab

    call swap(x, y)
    print *, "swapped:", x, y

    circle_area = carea(3.0_rkind)
    print *, "Circle area:", circle_area

    square_area = sarea(4.0_rkind)
    print *, "Square area:", square_area

end program main
