compile:
    mkdir -p build
    typst compile --font-path=./fonts src/resume.typ build/MikeKutzmaResume.pdf

[default]
compile-and-open: compile
    open build/MikeKutzmaResume.pdf

download-fonts:
    mkdir -p fonts
    curl https://use.fontawesome.com/releases/v7.1.0/fontawesome-free-7.1.0-desktop.zip -L -o fonts/fontawesome-free-7.1.0-desktop.zip
    unzip -o fonts/fontawesome-free-7.1.0-desktop.zip -d fonts/

install-typst:
    cargo install --locked typst-cli

full-local-build: install-typst download-fonts compile-and-open

build-pipeline: download-fonts compile
