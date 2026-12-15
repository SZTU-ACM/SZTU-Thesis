# 自动配置模板搜索路径并使用 XeLaTeX 编译当前目录的 main.tex（兼容命令行、VS Code 与 Overleaf）
$ENV{'MKTEXTFM'}  = '0';
$ENV{'MKTEXMF'}   = '0';
my $sep = ($^O eq 'MSWin32') ? ';' : ':';
$ENV{'TEXINPUTS'} = '../../template//' . $sep . ($ENV{'TEXINPUTS'} // '');
$ENV{'BSTINPUTS'} = '../../template//' . $sep . ($ENV{'BSTINPUTS'} // '');
$pdf_mode   = 5;
$xelatex    = 'xelatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error -no-pdf %O %S';
$xdvipdfmx  = 'xdvipdfmx -E -o %D %O %S';
$bibtex_use = 1.5;
@default_files = ('main.tex');
