
library(here)
library(quarto)

# Re-render the pages that interpolate dates from class_dates.R.
# Run after editing class_dates.R.

pages <- c("homeworks.qmd", "schedule.qmd", "syllabus.qmd", "index.qmd",
           "quizzes.qmd",
           sprintf("homework/HW_%02d.qmd", 0:7),  # add 8 once the 2027 HW 8 exists (Phase 4)
           "homework/Final_Exam.qmd")
pages <- pages[file.exists(here(pages))]
for (p in pages) quarto_render(here(p))
