resource "lab" "main" {
  title       = "Default branch test - RELEASE"
  description = "Throwaway lab for ticket 4760."
  layout      = resource.layout.main

  settings {
    timelimit {
      duration = "15m"
    }
  }

  content {
    chapter "intro" {
      title = "Intro"

      page "welcome" {
        reference = resource.page.welcome
      }
    }
  }
}

resource "layout" "main" {
  column {
    width = "100"
    instructions {}
  }
}

resource "page" "welcome" {
  title = "Welcome"
  file  = "instructions/welcome.md"
}
