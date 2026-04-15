#import "@preview/fontawesome:0.6.0": *
#set page("us-letter")
#set document(title: "Mike Kutzma Resume")

#set page(margin: (top: 0.7in, bottom: 0.7in, left: 0.7in, right: 0.7in))
#set text(font: "New Computer Modern", size: 10pt, ligatures: false)

#let name-size = 18pt
#let section-size = 14pt
#let bold = (..args) => text(weight: "bold", ..args)
#let italic = (..args) => text(style: "italic", ..args)
#let spreadline(a, b) = {
grid(
    columns: (1fr, auto),
    a,
    b,
  )
}
#let job(company, location, title, dates) = {
grid(
    rows: (auto,) * 2,
    gutter: 8pt,
    // smallcaps(bold(company)),
    spreadline(bold(company), location),
    spreadline(title, dates),
  )
}

// #show heading: it => block[#smallcaps(bold(it.body))]

#show <name>: set align(center)
#show <title>: set align(center)

= Mike Kutzma <name>
== Director Data Engineering <title>
// #align(center, text(size: name-size, weight: "bold", "Mike Kutzma"))
// #align(center, text(size: section-size, weight: "bold", "Director Data Engineering"))
#align(center, [
  New York, NY
  • #link("mailto:michaelkutzma@gmail.com")
  • #link("https://github.com/mikekutzma")[#fa-icon("github") mikekutzma]
])

#line(length: 100%)

== Professional Experience


#job("Metropolitan Transportation Authority", "New York, NY", "Director Data Engineering", "2023-Present")

- Hired to start and lead the Data Engineering group within the Data & Analytics department.
- People manager of 4 and active code committer.
- Led design and implementation of cloud-based MTA Data Lake Platform (data lakehouse, data catalog, other supporting services), with an all-in-house team (no contractors).
- Active participant in firm-wide data strategy. Drove adoption of modern data practices across MTA agencies through our centralized platform.


#job("BlackRock", "New York, NY", "Software Engineer, Data", "2018-2023")
- Technical lead of Observability Platform Engineering.
- People manager of a team of 5 spread across NY and ATL, while picking up development tickets and pushing commits daily.
- Led design of real-time observability platform architecture, allowing monitoring and operations teams to see status of every aspect of the sprawling Data Factory.


#job("FJA US", "New York, NY", "Data Analyst", "2017-2018")
- Used Python (pandas, numpy) to analyze, manage, and transform data for downstream systems. Built in-house tools for myself and my team to aid in analysis and ingestion.


#job("Photonics Industries INC", "Ronkonkoma, NY", "Laser Engineer (R&D)", "2016-2017")
- Worked on the only fiber laser research project at the firm. Time was spent both in the lab (performing experiments, building prototypes, and taking data), and outside the lab (reading current research, analyzing data, strategizing with management, and contacting vendors).

== Education

#grid(
  columns: (1fr, auto),
  gutter: 8pt,
  bold([Stony Brook University]),
  [Stony Brook, NY]
)
#grid(
  columns: (1fr, auto),
  gutter: 8pt,
  [Bachelor of Science, Mathematics],
  [2012-2016]
)
#grid(
  columns: (1fr, auto),
  gutter: 8pt,
  [Bachelor of Science, Physics],
  [2012-2016]
)

== Awards

#spreadline(bold("NYC Hayes Innovation Prize in IT Leadership "), "2025")
- Recognized for building the MTA Data Lake, upon which modern analytics at MTA is built. The prize is presented by the NYC Office of Technology & Innovation and the Frederick O'Reilly Hayes Prize Foundation, recognizing City employees whose work has transformed government operations and improved life for New Yorkers.

== Additional Information

- Technical Skills: Data Engineering, Azure Cloud, System Architecture
- Personal Interests: Embedded Systems Development (ESP32, Raspberry Pi, etc), Government Ownership
