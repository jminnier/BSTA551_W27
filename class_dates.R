
library(dplyr)

# Winter 2027. Every date on the site comes from this file; never type a date
# into a .qmd. Indices count days from first_day (cal_dates[1] = Mon Jan 4).

# "Term begins" date in the OHSU academic calendar
first_day = as.Date("2027-01-04")
# "Term ends" date (Friday of finals week, Mar 15-19)
last_day = as.Date("2027-03-19")

cal_dates = seq(from = first_day, to = last_day, by = "day")

## Week 1
w1d1 = cal_dates[1]    # Mon Jan 4   meeting 1  (modules 01-02)
w1d2 = cal_dates[3]    # Wed Jan 6   meeting 2  (03-04)
hw0  = cal_dates[4]    # Thu Jan 7

## Week 2
w2d1 = cal_dates[8]    # Mon Jan 11  meeting 3  (05-06)
w2d2 = cal_dates[10]   # Wed Jan 13  meeting 4  (07-08)
hw1  = cal_dates[11]   # Thu Jan 14

## Week 3
w3d1 = cal_dates[15]   # Mon Jan 18  NO CLASS (MLK Day)
w3d2 = cal_dates[17]   # Wed Jan 20  meeting 5  (09-10)
hw2  = cal_dates[18]   # Thu Jan 21
q1_open  = cal_dates[17]  # Wed Jan 20, 3 pm (modules 01-08)
q1_close = cal_dates[21]  # Sun Jan 24, 11 pm

## Week 4
w4d1 = cal_dates[22]   # Mon Jan 25  meeting 6  (11-12)
w4d2 = cal_dates[24]   # Wed Jan 27  meeting 7  (13-14)
hw3  = cal_dates[25]   # Thu Jan 28

## Week 5
w5d1 = cal_dates[29]   # Mon Feb 1   meeting 8  (15-16)
w5d2 = cal_dates[31]   # Wed Feb 3   meeting 9  (17-18)
hw4  = cal_dates[32]   # Thu Feb 4
q2_open  = cal_dates[31]  # Wed Feb 3, 3 pm (modules 09-14)
q2_close = cal_dates[35]  # Sun Feb 7, 11 pm

## Week 6
w6d1 = cal_dates[36]   # Mon Feb 8   meeting 10 (19-20)
w6d2 = cal_dates[38]   # Wed Feb 10  meeting 11 (21-22)
hw5  = cal_dates[39]   # Thu Feb 11

## Week 7
w7d1 = cal_dates[43]   # Mon Feb 15  NO CLASS (Presidents' Day)
w7d2 = cal_dates[45]   # Wed Feb 17  meeting 12 (23-24)
hw6  = cal_dates[46]   # Thu Feb 18

## Week 8
w8d1 = cal_dates[50]   # Mon Feb 22  meeting 13 (25-26)
w8d2 = cal_dates[52]   # Wed Feb 24  meeting 14 (27-28)
q3_open  = cal_dates[52]  # Wed Feb 24, 3 pm (modules 15-22)
q3_close = cal_dates[56]  # Sun Feb 28, 11 pm

## Week 9
w9d1 = cal_dates[57]   # Mon Mar 1   meeting 15 (29-30)
w9d2 = cal_dates[59]   # Wed Mar 3   meeting 16 (31-32)
hw7  = cal_dates[60]   # Thu Mar 4

## Week 10
w10d1 = cal_dates[64]  # Mon Mar 8   meeting 17 (33-34)
w10d2 = cal_dates[66]  # Wed Mar 10  meeting 18 (35-36); last day of teaching
hw8   = cal_dates[67]  # Thu Mar 11
final_open = cal_dates[64]  # Mon Mar 8, after module 34

## Week 11 (finals week, no class meetings)
final_close = cal_dates[72]  # Tue Mar 16, 11 pm

## Meetings and holidays
no_class = c(w3d1, w7d1)
meetings = c(w1d1, w1d2, w2d1, w2d2, w3d2, w4d1, w4d2, w5d1, w5d2,
             w6d1, w6d2, w7d2, w8d1, w8d2, w9d1, w9d2, w10d1, w10d2)
n_meetings = length(meetings)

## Checks: fail loudly if an index lands on the wrong day
local({
  wd = function(x) format(x, "%u")  # 1 = Monday ... 7 = Sunday
  slots = mget(sprintf("w%dd%d", rep(1:10, each = 2), rep(1:2, 10)),
               envir = globalenv())
  for (nm in names(slots)) {
    want = if (endsWith(nm, "d1")) "1" else "3"
    if (wd(slots[[nm]]) != want)
      stop(nm, " = ", slots[[nm]], " is not a ", c("1" = "Monday", "3" = "Wednesday")[want])
  }
  stopifnot(
    n_meetings == 18,
    !any(meetings %in% no_class),
    no_class == as.Date(c("2027-01-18", "2027-02-15")),
    all(wd(c(hw0, hw1, hw2, hw3, hw4, hw5, hw6, hw7, hw8)) == "4"),  # Thursdays
    all(wd(c(q1_open, q2_open, q3_open)) == "3"),                    # Wednesdays
    all(wd(c(q1_close, q2_close, q3_close)) == "7"),                 # Sundays
    w10d2 == as.Date("2027-03-10"),
    final_open == as.Date("2027-03-08"),
    final_close == as.Date("2027-03-16")
  )
})
