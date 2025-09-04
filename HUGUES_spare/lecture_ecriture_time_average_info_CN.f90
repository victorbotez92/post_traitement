program lecture_ecriture_time_average_info_CN
  IMPLICIT NONE
  INTEGER :: time_avg_counter, nb
  REAL(KIND=8) :: time, avg_kin_ener, URMS, avg_delta, avg_delta_sq
! REAL(KIND=8) :: avg_torque, avg_torque_top, avg_torque_bot
  REAL(KIND=8) :: real1, real2, real3, real4, real5, real6, real7

  OPEN(UNIT = 10, FILE = 'time_average_info_new', POSITION='append', &
                   FORM = 'formatted', STATUS = 'replace')
  CLOSE(10)
  OPEN(unit=12,file='toto1',form='formatted',status='unknown')
  OPEN(unit=13,file='toto2',form='formatted',status='unknown')
! OPEN(unit=14,file='toto3',form='formatted',status='unknown')

  !===fort.97
  READ(12,*) time, time_avg_counter, real1, real2, real3, URMS, &
             real4, avg_kin_ener, real5
  CLOSE(12)

  !===fort.99
  READ(13,*) time, time_avg_counter, real1, avg_delta, avg_delta_sq, &
             real2, real3, real4, real5, real6, real7
  CLOSE(13)

! !===fort.667
! READ(14,*) time, time_avg_counter, avg_torque, avg_torque_top, avg_torque_bot
! CLOSE(14)

  WRITE(*,*) 'how many digits for Time average counter ? (betweem 1 and 8)'
  READ (*,*) nb
  !======output
  OPEN(UNIT = 10, FILE = 'time_average_info_new', POSITION='append', &
          FORM = 'formatted', STATUS = 'unknown')
  WRITE(10,'(A)') '===Time average counter'

  IF (nb==1) THEN
  WRITE(10,'(I1)') time_avg_counter
  ELSEIF (nb==2) THEN
  WRITE(10,'(I2)') time_avg_counter
  ELSEIF (nb==3) THEN
  WRITE(10,'(I3)') time_avg_counter
  ELSEIF (nb==4) THEN
  WRITE(10,'(I4)') time_avg_counter
  ELSEIF (nb==5) THEN
  WRITE(10,'(I5)') time_avg_counter
  ELSEIF (nb==6) THEN
  WRITE(10,'(I6)') time_avg_counter
  ELSEIF (nb==7) THEN
  WRITE(10,'(I7)') time_avg_counter
  ELSEIF (nb==8) THEN
  WRITE(10,'(I8)') time_avg_counter
  END IF

  WRITE(10,'(A)') '===Average Kinetic Energy'
  WRITE(10,'(e15.9)') avg_kin_ener 
  WRITE(10,'(A)') '===URMS'
  WRITE(10,'(e15.9)') URMS
  WRITE(10,'(A)') '===Avg Delta'
  WRITE(10,'(e15.9)') avg_delta
  WRITE(10,'(A)') '===Avg Delta Squared'
  WRITE(10,'(e15.9)') avg_delta_sq
! WRITE(10,'(A)') '===Avg torque'
! WRITE(10,'(e15.9)') avg_torque
! WRITE(10,'(A)') '===Avg torque top'
! WRITE(10,'(e15.9)') avg_torque_top
! WRITE(10,'(A)') '===Avg torque bot'
! WRITE(10,'(e15.9)') avg_torque_bot
  CLOSE(10)
  
end program lecture_ecriture_time_average_info_CN
