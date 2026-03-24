
% Identification part
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{org-article-cn}[2010/09/21 0.2 (TSD)]
% End of the identification part
%
% Initial code part

\RequirePackage{ifthen}
\RequirePackage{calc}
\RequirePackage{ifpdf}
\RequirePackage{remreset}
\RequirePackage{pgfopts}
% End of initial code part
% Declaration of options part
% Org-mode default packages
\newboolean{ORGART@nofontenc}
\DeclareOption{nofontenc}{\setboolean{ORGART@nofontenc}{true}}
\newboolean{ORGART@nofixltx2e}
\DeclareOption{nofixltx2e}{\setboolean{ORGART@nofixltx2e}{true}}
\newboolean{ORGART@nographicx}
\DeclareOption{nographicx}{\setboolean{ORGART@nographicx}{true}}
\newboolean{ORGART@nolongtable}
\DeclareOption{nolongtable}{\setboolean{ORGART@nolongtable}{true}}
\newboolean{ORGART@nofloat}
\DeclareOption{nofloat}{\setboolean{ORGART@nofloat}{true}}
\newboolean{ORGART@nowrapfig}
\DeclareOption{nowrapfig}{\setboolean{ORGART@nowrapfig}{true}}
\newboolean{ORGART@nosoul}
\DeclareOption{nosoul}{\setboolean{ORGART@nosoul}{true}}
\newboolean{ORGART@notextcomp}
\DeclareOption{notextcomp}{\setboolean{ORGART@notextcomp}{true}}
\newboolean{ORGART@nomarvosym}
\DeclareOption{nomarvosym}{\setboolean{ORGART@nomarvosym}{true}}
\newboolean{ORGART@nowasysym}
\DeclareOption{nowasysym}{\setboolean{ORGART@nowasysym}{true}}
\newboolean{ORGART@integrals}
\DeclareOption{integrals}{\setboolean{ORGART@integrals}{true}}
\newboolean{ORGART@nointegrals}
\DeclareOption{nointegrals}{\setboolean{ORGART@nointegrals}{true}}
\newboolean{ORGART@nolatexsym}
\DeclareOption{nolatexsym}{\setboolean{ORGART@nolatexsym}{true}}
\newboolean{ORGART@noamssymb}
\DeclareOption{noamssymb}{\setboolean{ORGART@noamssymb}{true}}
\newboolean{ORGART@nohyperref}
\DeclareOption{nohyperref}{\setboolean{ORGART@nohyperref}{true}}

% Font options
\newboolean{ORGART@times}
\DeclareOption{times}{\setboolean{ORGART@times}{true}}
\newboolean{ORGART@garamond}
\DeclareOption{garamond}{\setboolean{ORGART@garamond}{true}}
\newboolean{ORGART@palatino}
\DeclareOption{palatino}{\setboolean{ORGART@palatino}{true}}
\newboolean{ORGART@utopia}
\DeclareOption{utopia}{\setboolean{ORGART@utopia}{true}}
\newboolean{ORGART@charter}
\DeclareOption{charter}{\setboolean{ORGART@charter}{true}}
\newboolean{ORGART@ctex}
\DeclareOption{ctex}{\setboolean{ORGART@ctex}{true}}
% Base class options
\newboolean{koma}
\DeclareOption{koma}{\setboolean{koma}{true}}
\newboolean{article}
\DeclareOption{article}{\setboolean{article}{true}}
\DeclareOption{tocdepths}{\AtBeginDocument{\setcounter{tocdepth}{1}}}
\DeclareOption{tocdepthss}{\AtBeginDocument{\setcounter{tocdepth}{2}}}
\DeclareOption{tocdepthsss}{\AtBeginDocument{\setcounter{tocdepth}{3}}}
\DeclareOption{secnums}{\AtBeginDocument{\setcounter{secnumdepth}{1}}}
\DeclareOption{secnumss}{\AtBeginDocument{\setcounter{secnumdepth}{2}}}
\DeclareOption{secnumsss}{\AtBeginDocument{\setcounter{secnumdepth}{3}}}
\DeclareOption{secnump}{\AtBeginDocument{\setcounter{secnumdepth}{4}}}
\DeclareOption{secnumsp}{\AtBeginDocument{\setcounter{secnumdepth}{5}}}

% Other package options
\newboolean{ORGART@microtype}
\DeclareOption{microtype}{\setboolean{ORGART@microtype}{true}}
\newboolean{ORGART@paralist}
\DeclareOption{paralist}{\setboolean{ORGART@paralist}{true}}
\newboolean{ORGART@setspace}
\newboolean{ORGART@doublespace}
\DeclareOption{setspace}{\setboolean{ORGART@setspace}{true}}
\DeclareOption{doublespace}{\setboolean{ORGART@doublespace}{true}}
% \newboolean{topcapt}
% \DeclareOption{topcapt}{\setboolean{topcapt}{true}}
\newboolean{listings}
\newboolean{color}
\DeclareOption{listings}{\setboolean{listings}{true}}
\DeclareOption{listings-bw}{%
  \setboolean{listings}{true}%
  \AtBeginDocument{%
    \lstset{
      basicstyle=\ttfamily\footnotesize,%
      frame=lines,%
      breaklines=true,%
      showstringspaces=false}%
  }%
}
\DeclareOption{listings-color}{%
  \setboolean{listings}{true}%
  \setboolean{color}{true}%
  \AtBeginDocument{%
    \definecolor{keywords}{RGB}{255,0,90}%
    \definecolor{comments}{RGB}{60,179,113}%
    \definecolor{back}{RGB}{231,231,231}%
    \lstset{%
      keywordstyle=\color{keywords},%
      commentstyle=\color{comments},%
      backgroundcolor=\color{back},%
      basicstyle=\ttfamily\scriptsize,%
      showstringspaces=false,%
      frame=lines,%
      breaklines=true,%
      resetmargins=true%
    }%
  }%
}
\DeclareOption{listings-sv}{%
  \setboolean{listings}{true}%
  \setboolean{color}{true}%
  \AtBeginDocument{%
    \definecolor{...@lstbackground}{RGB}{255,255,204} % light yellow
    \definecolor{...@lstkeyword}{RGB}{0,0,255} % blue
    \definecolor{...@lstidentifier}{RGB}{0,0,0} % black
    \definecolor{...@lstcomment}{RGB}{255,0,0} % red
    \definecolor{...@lststring}{RGB}{0,128,0} % dark green
    \lstset{%
      basicstyle=\ttfamily\scriptsize, % the font that is used for the code
      tabsize=4, % sets default tabsize to 4 spaces
      numbers=left, % where to put the line numbers
      numberstyle=\tiny, % line number font size
      stepnumber=0, % step between two line numbers
      breaklines=true, %!! do break long lines of code
      showtabs=false, % show tabs within strings adding particular underscores
      showspaces=false, % show spaces adding particular underscores
      showstringspaces=false, % underline spaces within strings
      keywordstyle=\color{...@lstkeyword},
      identifierstyle=\color{...@lstidentifier},
      stringstyle=\color{...@lststring},
      commentstyle=\color{...@lstcomment},
      backgroundcolor=\color{...@lstbackground}, % sets the background color
      resetmargins=true,%
      captionpos=b, % sets the caption position to `bottom'
      extendedchars=false %!?? workaround for when the listed file is in UTF-8
    }%
  }%
}
\DeclareOption{listings-es}{%
  \setboolean{listings}{true}%
  \setboolean{color}{true}%
  \AtBeginDocument{%
    \definecolor{dkgreen}{rgb}{0,0.5,0}%
    \definecolor{dkred}{rgb}{0.5,0,0}%
    \definecolor{gray}{rgb}{0.5,0.5,0.5}%
    \lstset{%
      basicstyle=\ttfamily\bfseries\scriptsize,
      keywordstyle=\color{blue},
      ndkeywordstyle=\color{red},
      commentstyle=\color{dkred},
      stringstyle=\color{dkgreen},
      numbers=left,
      breaklines=true,
      numberstyle=\ttfamily\footnotesize\color{gray},
      stepnumber=1,
      numbersep=10pt,
      backgroundcolor=\color{white},
      tabsize=4,
      showspaces=false,
      showstringspaces=false,
      xleftmargin=.23in
    }%
  }%
}
\newboolean{minted}
\DeclareOption{minted}{\setboolean{minted}{true}}
%  \newboolean{color}
%  \DeclareOption{color}{\setboolean{color}{true}}
\newboolean{gantt}
\DeclareOption{gantt}{\setboolean{gantt}{true}}

% Base class
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{scrartcl}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}

% Pass options to packages
\DeclareOption{anchorcolor}{%
   \PassOptionsToPackage{anchorcolor}{hyperref}}
\DeclareOption{backref}{%
   \PassOptionsToPackage{backref}{hyperref}}
\DeclareOption{baseurl}{%
   \PassOptionsToPackage{baseurl}{hyperref}}
\DeclareOption{bookmarks}{%
   \PassOptionsToPackage{bookmarks}{hyperref}}
\DeclareOption{bookmarksnumbered}{%
   \PassOptionsToPackage{bookmarksnumbered}{hyperref}}
\DeclareOption{bookmarksopen}{%
   \PassOptionsToPackage{bookmarksopen}{hyperref}}
\DeclareOption{bookmarksopenlevel}{%
   \PassOptionsToPackage{bookmarksopenlevel}{hyperref}}
\DeclareOption{bookmarkstype}{%
   \PassOptionsToPackage{bookmarkstype}{hyperref}}
\DeclareOption{breaklinks}{%
   \PassOptionsToPackage{breaklinks}{hyperref}}
\DeclareOption{CJKbookmarks}{%
   \PassOptionsToPackage{CJKbookmarks}{hyperref}}
\DeclareOption{citebordercolor}{%
   \PassOptionsToPackage{citebordercolor}{hyperref}}
\DeclareOption{citecolor}{%
   \PassOptionsToPackage{citecolor}{hyperref}}
\DeclareOption{colorlinks}{%
   \PassOptionsToPackage{colorlinks}{hyperref}}
\DeclareOption{draft}{%
   \PassOptionsToPackage{draft}{hyperref}}
\DeclareOption{dvipdfm}{%
   \PassOptionsToPackage{dvipdfm}{hyperref}}
\DeclareOption{dvipdfmx}{%
   \PassOptionsToPackage{dvipdfmx}{hyperref}}
\DeclareOption{dvips}{%
   \PassOptionsToPackage{dvips}{hyperref}}
\DeclareOption{dvipsone}{%
   \PassOptionsToPackage{dvipsone}{hyperref}}
\DeclareOption{dviwindo}{%
   \PassOptionsToPackage{dviwindo}{hyperref}}
\DeclareOption{encap}{%
   \PassOptionsToPackage{encap}{hyperref}}
\DeclareOption{extension}{%
   \PassOptionsToPackage{extension}{hyperref}}
\DeclareOption{filebordercolor}{%
   \PassOptionsToPackage{filebordercolor}{hyperref}}
\DeclareOption{filecolor}{%
   \PassOptionsToPackage{filecolor}{hyperref}}
\DeclareOption{final}{%
   \PassOptionsToPackage{final}{hyperref}}
\DeclareOption{frenchlinks}{%
   \PassOptionsToPackage{frenchlinks}{hyperref}}
\DeclareOption{hyperfigures}{%
   \PassOptionsToPackage{hyperfigures}{hyperref}}
\DeclareOption{hyperfootnotes}{%
   \PassOptionsToPackage{hyperfootnotes}{hyperref}}
\DeclareOption{hyperindex}{%
   \PassOptionsToPackage{hyperindex}{hyperref}}
\DeclareOption{hypertex}{%
   \PassOptionsToPackage{hypertex}{hyperref}}
\DeclareOption{hypertexnames}{%
   \PassOptionsToPackage{hypertexnames}{hyperref}}
\DeclareOption{implicit}{%
   \PassOptionsToPackage{implicit}{hyperref}}
\DeclareOption{latex2html}{%
   \PassOptionsToPackage{latex2html}{hyperref}}
\DeclareOption{legalpaper}{%
   \PassOptionsToPackage{legalpaper}{hyperref}}
\DeclareOption{letterpaper}{%
   \PassOptionsToPackage{letterpaper}{hyperref}}
\DeclareOption{linkbordercolor}{%
   \PassOptionsToPackage{linkbordercolor}{hyperref}}
\DeclareOption{linkcolor}{%
   \PassOptionsToPackage{linkcolor}{hyperref}}
\DeclareOption{linktocpage}{%
   \PassOptionsToPackage{linktocpage}{hyperref}}
\DeclareOption{menubordercolor}{%
   \PassOptionsToPackage{menubordercolor}{hyperref}}
\DeclareOption{menucolor}{%
   \PassOptionsToPackage{menucolor}{hyperref}}
\DeclareOption{nativepdf}{%
   \PassOptionsToPackage{nativepdf}{hyperref}}
\DeclareOption{naturalnames}{%
   \PassOptionsToPackage{naturalnames}{hyperref}}
\DeclareOption{nesting}{%
   \PassOptionsToPackage{nesting}{hyperref}}
\DeclareOption{pageanchor}{%
   \PassOptionsToPackage{pageanchor}{hyperref}}
\DeclareOption{pagebackref}{%
   \PassOptionsToPackage{pagebackref}{hyperref}}
\DeclareOption{pdfauthor}{%
   \PassOptionsToPackage{pdfauthor}{hyperref}}
\DeclareOption{pdfborder}{%
   \PassOptionsToPackage{pdfborder}{hyperref}}
\DeclareOption{pdfcenterwindow}{%
   \PassOptionsToPackage{pdfcenterwindow}{hyperref}}
\DeclareOption{pdfcreator}{%
   \PassOptionsToPackage{pdfcreator}{hyperref}}
\DeclareOption{pdfdirection}{%
   \PassOptionsToPackage{pdfdirection}{hyperref}}
\DeclareOption{pdfdisplaydoctitle}{%
   \PassOptionsToPackage{pdfdisplaydoctitle}{hyperref}}
\DeclareOption{pdfduplex}{%
   \PassOptionsToPackage{pdfduplex}{hyperref}}
\DeclareOption{pdffitwindow}{%
   \PassOptionsToPackage{pdffitwindow}{hyperref}}
\DeclareOption{pdfhighlight}{%
   \PassOptionsToPackage{pdfhighlight}{hyperref}}
\DeclareOption{pdfinfo}{%
   \PassOptionsToPackage{pdfinfo}{hyperref}}
\DeclareOption{pdfkeywords}{%
   \PassOptionsToPackage{pdfkeywords}{hyperref}}
\DeclareOption{pdflang}{%
   \PassOptionsToPackage{pdflang}{hyperref}}
\DeclareOption{pdfmark}{%
   \PassOptionsToPackage{pdfmark}{hyperref}}
\DeclareOption{pdfmenubar}{%
   \PassOptionsToPackage{pdfmenubar}{hyperref}}
\DeclareOption{pdfnewwindow}{%
   \PassOptionsToPackage{pdfnewwindow}{hyperref}}
\DeclareOption{pdfnonfullscreenpagemode}{%
   \PassOptionsToPackage{pdfnonfullscreenpagemode}{hyperref}}
\DeclareOption{pdfnumcopies}{%
   \PassOptionsToPackage{pdfnumcopies}{hyperref}}
\DeclareOption{pdfpagelayout}{%
   \PassOptionsToPackage{pdfpagelayout}{hyperref}}
\DeclareOption{pdfpagemode}{%
   \PassOptionsToPackage{pdfpagemode}{hyperref}}
\DeclareOption{pdfpagelabels}{%
   \PassOptionsToPackage{pdfpagelabels}{hyperref}}
\DeclareOption{pdfpagescrop}{%
   \PassOptionsToPackage{pdfpagescrop}{hyperref}}
\DeclareOption{pdfpagetransition}{%
   \PassOptionsToPackage{pdfpagetransition}{hyperref}}
\DeclareOption{pdfpicktraybypdfsize}{%
   \PassOptionsToPackage{pdfpicktraybypdfsize}{hyperref}}
\DeclareOption{pdfprintarea}{%
   \PassOptionsToPackage{pdfprintarea}{hyperref}}
\DeclareOption{pdfprintclip}{%
   \PassOptionsToPackage{pdfprintclip}{hyperref}}
\DeclareOption{pdfprintpagerange}{%
   \PassOptionsToPackage{pdfprintpagerange}{hyperref}}
\DeclareOption{pdfprintscaling}{%
   \PassOptionsToPackage{pdfprintscaling}{hyperref}}
\DeclareOption{pdfproducer}{%
   \PassOptionsToPackage{pdfproducer}{hyperref}}
\DeclareOption{pdfstartpage}{%
   \PassOptionsToPackage{pdfstartview}{hyperref}}
\DeclareOption{pdfsubject}{%
   \PassOptionsToPackage{pdfsubject}{hyperref}}
\DeclareOption{pdftex}{%
   \PassOptionsToPackage{pdftex}{hyperref}}
\DeclareOption{pdftitle}{%
   \PassOptionsToPackage{pdftitle}{hyperref}}
\DeclareOption{pdftoolbar}{%
   \PassOptionsToPackage{pdftoolbar}{hyperref}}
\DeclareOption{pdftrapped}{%
   \PassOptionsToPackage{pdftrapped}{hyperref}}
\DeclareOption{pdfview}{%
   \PassOptionsToPackage{pdfview}{hyperref}}
\DeclareOption{pdfviewarea}{%
   \PassOptionsToPackage{pdfviewarea}{hyperref}}
\DeclareOption{pdfviewclip}{%
   \PassOptionsToPackage{pdfviewclip}{hyperref}}
\DeclareOption{pdfwindowui}{%
   \PassOptionsToPackage{pdfwindowui}{hyperref}}
\DeclareOption{plainpages}{%
   \PassOptionsToPackage{plainpages}{hyperref}}
\DeclareOption{ps2pdf}{%
   \PassOptionsToPackage{ps2pdf}{hyperref}}
\DeclareOption{raiselinks}{%
   \PassOptionsToPackage{raiselinks}{hyperref}}
\DeclareOption{runbordercolor}{%
   \PassOptionsToPackage{runbordercolor}{hyperref}}
\DeclareOption{runcolor}{%
   \PassOptionsToPackage{runcolor}{hyperref}}
\DeclareOption{setpagesize}{%
   \PassOptionsToPackage{setpagesize}{hyperref}}
\DeclareOption{tex4ht}{%
   \PassOptionsToPackage{tex4ht}{hyperref}}
\DeclareOption{textures}{%
   \PassOptionsToPackage{textures}{hyperref}}
\DeclareOption{unicode}{%
   \PassOptionsToPackage{unicode}{hyperref}}
\DeclareOption{urlbordercolor}{%
   \PassOptionsToPackage{urlbordercolor}{hyperref}}
\DeclareOption{urlcolor}{%
   \PassOptionsToPackage{urlcolor}{hyperref}}
\DeclareOption{verbose}{%
   \PassOptionsToPackage{verbose}{hyperref}}
\DeclareOption{vtex}{%
   \PassOptionsToPackage{vtex}{hyperref}}
\DeclareOption{xetex}{%
   \PassOptionsToPackage{xetex}{hyperref}}

% End of declaration of options part
% Execution of options part

\ProcessPgfOptions{/ORGART}
\ProcessOptions\relax

% End of execution of options part
% Package loading part

% Base class
\ifthenelse{\boolean{koma}}
{%
  \LoadClass{scrartcl}%
}%
{%
\LoadClass{article}%
}

% Org-mode default
\ifthenelse{\boolean{ORGART@nofixltx2e}}
{}
{\RequirePackage{fixltx2e}}
\ifthenelse{\boolean{ORGART@nographicx}}
{}
{\RequirePackage{graphicx}}
\ifthenelse{\boolean{ORGART@nolongtable}}
{}
{\RequirePackage{longtable}}
\ifthenelse{\boolean{ORGART@nofloat}}
{}
{\RequirePackage{float}}
\ifthenelse{\boolean{ORGART@nowrapfig}}
{}
{\RequirePackage{wrapfig}}
\ifthenelse{\boolean{ORGART@nosoul}}
{}
{\RequirePackage{soul}}
\ifthenelse{\boolean{ORGART@nofontenc}}
{}
{\RequirePackage[T1]{fontenc}}    % with T1 option for symbol packages
\ifthenelse{\boolean{ORGART@notextcomp}}
{}
{\RequirePackage{textcomp}}
\ifthenelse{\boolean{ORGART@nomarvosym}}
{}
{\RequirePackage{marvosym}}
\ifthenelse{\boolean{ORGART@nowasysym}}
{}
{%
  \ifthenelse{\boolean{ORGART@integrals}}%
  {\RequirePackage[integrals]{wasysym}}%
  {\RequirePackage[nointegrals]{wasysym}}%
}
\ifthenelse{\boolean{ORGART@nolatexsym}}
{}
{\RequirePackage{latexsym}}
\ifthenelse{\boolean{ORGART@noamssymb}\or\boolean{ORGART@utopia}\or\boolean{ORGART@charter}\or\boolean{ORGART@garamond}\or\boolean{ORGART@times}}
{}
{\RequirePackage{amssymb}}

% Other packages
% Set the standard LaTeX list environments to their compact counterparts
\ifthenelse{\boolean{ORGART@paralist}}
  {%
    \RequirePackage{paralist}
    \let\itemize\compactitem%
    \let\description\compactdesc%
    \let\enumerate\compactenum%
  }
  {}
  \ifthenelse{\boolean{ORGART@microtype}}
{%
  \ifpdf
   \RequirePackage{microtype}
  \fi}%
{}
\ifthenelse{\boolean{ORGART@setspace}}
{\RequirePackage{setspace}}
{}
% \ifthenelse{\boolean{topcapt}}
%   {\RequirePackage{topcapt}}
%   {}
\ifthenelse{\boolean{listings}}
  {\RequirePackage{listings}}
  {}
\ifthenelse{\boolean{color}}
  {\RequirePackage{color}}
  {}
\ifthenelse{\boolean{minted}}
  {\RequirePackage{minted}}
  {}
\ifthenelse{\boolean{gantt}}
{\RequirePackage{pgf, pgfarrows, pgfnodes, tikz}}
{}

% Font packages
\ifthenelse{\boolean{ORGART@times}}
{%
  \ifpdf
  \RequirePackage[T1]{fontenc}
  \RequirePackage{mathptmx}
  \RequirePackage[scaled=.90]{helvet}
  \RequirePackage{courier}
  \fi}%
{}
\ifthenelse{\boolean{ORGART@garamond}}
{%
  \ifpdf
   \RequirePackage[T1]{fontenc}
   \RequirePackage[urw-garamond]{mathdesign}
   \RequirePackage[scaled]{berasans}
   \RequirePackage{inconsolata} % tt
   \linespread{1.0609}
  \fi}%
{}
\ifthenelse{\boolean{ORGART@palatino}}
{%
  \ifpdf
  \RequirePackage[T1]{fontenc}
  \RequirePackage{mathpazo}%
  \linespread{1.05}%
  \RequirePackage[scaled]{helvet}%
  \RequirePackage{courier} % tt
  \fi}%
{}
\ifthenelse{\boolean{ORGART@charter}}
{%
  \ifpdf
   \RequirePackage[T1]{fontenc}
   \RequirePackage[bitstream-charter]{mathdesign}
   \RequirePackage[scaled=.90]{helvet}
   \RequirePackage{courier} % tt
  \fi}%
{}
\ifthenelse{\boolean{ORGART@utopia}}
{%
  \ifpdf
   \RequirePackage[T1]{fontenc}
   \RequirePackage[adobe-utopia]{mathdesign}
   \RequirePackage[scaled]{berasans}
   \RequirePackage{inconsolata} % tt
  \fi}%
{}

% Hyperref asks to be loaded last
\ifthenelse{\boolean{ORGART@nohyperref}}
{\RequirePackage{url}}
{\RequirePackage{hyperref}}

% End of package loading part
%
  % Class code part
  \ifthenelse{\boolean{ORGART@setspace}}%
  {\ifthenelse{\boolean{ORGART@doublespace}}%
  {\doublespacing}%
  {\singlespacing}}%
  {}%
  \ifthenelse{\boolean{listings}}%
  {\lstdefinelanguage{org}%
    {%
      morekeywords={:results, :session, :var, :noweb, :exports},%
      sensitive=false,%
      morestring=[b]",%
      morecomment=[l]{\#},%
    }%
    \lstdefinelanguage{dot}
    {%
      morekeywords={graph},
      sensitive=false,
    }%
    \lstdefinelanguage{ditaa}
    {%
      breaklines=false
    }%
  }%
  {}%
  \let\proglang=\textsf
  \let\package=\textsf
  \let\classfile=\textsf
  \let\progstruct=\texttt
\ifthenelse{\boolean{ORGART@ctex}}
{%
   \RequirePackage[UTF8,fontset=none,scheme=chinese,heading = true]{ctex}
   % 设置CTeX
   \ctexset{
     fontset = macnew,
     today = big,
     section={
       name = {第,节},
       number = \arabic{section}
     },
   }
   % 不要加载mathdesign也可以的
   % \RequirePackage[bitstream-charter]{mathdesign}
   \RequirePackage[scaled=.90]{helvet}
   \RequirePackage{courier} % tt
   %设置CJK中文字体
   \setCJKmainfont[BoldFont=STZhongsong,ItalicFont=STKaiti]{FZShuSong-Z01}
   \setCJKsansfont[BoldFont=STHeiti]{STXihei}
   % \setCJKmonofont{Monaco}
   %
   \setmainfont{Times New Roman}
   % \setsansfont{Helvetical}
   \setmonofont{Monaco}
   \renewcommand\lstlistingname{代码段}
   \renewcommand\lstlistlistingname{代码段}
   \def\lstlistingautorefname{代码段}
}%
{}
% 自定义文章标题，解决问题有很多种方法
\renewcommand{\maketitle}{%
  \begin{center}
    \vspace*{2cm} % Add vertical space
    {\Huge\bfseries\color{black}\@title\par} % Title in large, bold, blue font
    \vspace{1cm}
    {\Large\textit{\color{black}\@author}\par} % Author in large, black font
    \vspace{0.5cm}
    {\normalsize\textit{\@date}\par} % Date in normal size, italic font
    \vspace*{1cm}
    % Add any other custom elements here, e.g., a logo or abstract
  \end{center}
}

\newcommand{\progexample}[1]{{\ttfamily\small #1}}
\RequirePackage{fancyhdr}
\RequirePackage{xcolor}
% 下面这一行可以实现长单词断句。避免长单词进入margin区域
\setlength{\emergencystretch}{10em}
% \RequirePackage{lastpage}
\pagestyle{fancy}
%\lhead{\includegraphics[scale=0.1]{../../img/sinc.PNG}}
% \lhead{lh}
% \chead{ch}
\rhead{\small\leftmark}
% \lfoot{lf}
% \cfoot{cf}%
% \rfoot{rf}
\renewcommand{\headrulewidth}{1pt}  %页眉线宽，设为0可以去页眉线
\setlength{\skip\footins}{0.5cm}    %脚注与正文的距离
\setlength{\headheight}{13.59999pt}
\addtolength{\topmargin}{-1.59999pt}
\renewcommand{\footnotesize}{}      %设置脚注字体大小
\renewcommand{\footrulewidth}{1pt}  %脚注线的宽度
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\RequirePackage[nottoc]{tocbibind}%在目录中加入目录本身，参考文献，索引等项目·
\RequirePackage{amsmath,amssymb}
\RequirePackage{ctex}
%%%%%%%%%%%%%%%%%%%定理格式
\RequirePackage[amsmath, thref, thmmarks]{ntheorem}
\theoremstyle{plain}%定理环境风格，plain是LaTeX的原始风格
\theoremheaderfont{\heiti}%定理头部字体
\theorembodyfont{\sl}%定理内容字体
\theoremseparator{\hspace{1em}}%定理头部与内容间相隔的距离
\theoremnumbering{arabic}%定理的计数采用阿拉伯数字
\theoremsymbol{}%定理结束符
\newtheorem{axiom}{\hspace{2em}公设}[section]%定义公设环境名为axiom，显示如“公设1”
\newtheorem{gongli}{\hspace{2em}公理}[section]%定义公理环境名为公理，显示如“公理1”
\newtheorem{theorem}{\hspace{2em}定理}[section]
\newtheorem{definition}{\hspace{2em}定义}[section]
\newtheorem{instance}{\hspace{2em}例}[section]
\newtheorem{mingti}{\hspace{2em}命题}[section]
\newtheorem{corollary}{\hspace{2em}推论}[section]
\newtheorem{lemma}{\hspace{2em}引理}[section]
\newtheorem{example}{\hspace{2em}例}[section]
\newtheorem{exercise}{\hspace{2em}习题}[section]
\newtheorem*{problem}{\hspace{2em}问题}
\newtheorem*{answer}{\hspace{2em}解答：}
%设置证明环境，仍然用的ntheorem宏包的定理环境
\theoremstyle{nonumberplain}%nonumberplain是不编号的定理环境
\theoremsymbol{\ensuremath{\Box}}%设置定理结束符
\newtheorem{proof}{\hspace{2em}证}
\newtheorem{solution}{\hspace{2em}解：}
\theoremsymbol{}
\theorembodyfont{}
\newtheorem{notation}{\hspace{2em}注}
\setlength{\theorempreskipamount}{0em}%调整定理环境与上文的距离
\setlength{\theorempostskipamount}{0em}%调整定理环境与下文的距离
%由于前面把“定理”字样改成了“　　定理”，所以直接引用\thref会在“定理”前加两个空格
%所以这里重定义\thref命令
\let\oldthref\thref
\renewcommand{\thref}[1]{\hspace{-2em}\oldthref{#1}}
\renewcommand\labelitemi{\ensuremath{\bullet}} % 如果没有这句话列举环境前显示的可能不是点，不合中文习惯
