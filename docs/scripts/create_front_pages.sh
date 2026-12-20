#!/bin/bash

# Concatenate all Markdown files first, convert those to one PDF

build_folder=build

rm -rf build
mkdir build

if [ ! -d $build_folder ]; then 
  echo "Error: failed to create build folder"
  exit 1
fi

cp ../chapters/front_pages/*.* $build_folder
cd $build_folder

# Make the title and subtitle big. The cover image is shrunk a bit
# and the margins are narrower, so that everything fits on one page.
# This LaTeX header is created here and only lives in the build folder.
cat > front_page_header.tex <<'EOF_HEADER'
\makeatletter
\renewcommand\section{\@startsection{section}{1}{\z@}%
  {-2ex \@plus -1ex \@minus -.2ex}%
  {1.5ex \@plus .2ex}%
  {\normalfont\fontsize{40}{48}\selectfont\bfseries\raggedright\hyphenpenalty=10000}}
\def\maxheight{\ifdim\Gin@nat@height>0.5\textheight 0.5\textheight\else\Gin@nat@height\fi}
\makeatother
\usepackage{geometry}
\geometry{margin=1in}
EOF_HEADER

pandoc front_page_book_1.md -o ../../books/front_page_book_1.pdf --include-in-header=front_page_header.tex

