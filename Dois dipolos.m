(* ::Package:: *)

(* ::Input:: *)
(**)
(*Import[dois_dipolos.m]*)


(* ::Title:: *)
(*Dois Dipolos*)


(* ::Subsubsection:: *)
(**)
(*Fun\[CCedilla]\[OTilde]es de Green entre os pontos r1 e r2  e a posi\[CCedilla]\[ATilde]o do detector rd. Gbm (rd-r1) e Gbn(rd-r2)*)


(* ::Input:: *)
(**)
(*Clear[d,l,\[Delta],k]*)


(* ::Input:: *)
(**)
(*G\[Beta]m = Simplify[( 1/(4*\[Pi]*Sqrt[z^2]))*(((-1*A)/(k^2*(z^2))) + (3/(k^2 (z^2)))*(B/(z^2)))]*)


(* ::Input:: *)
(*G\[Beta]n = Simplify[( 1/(4*\[Pi]*Sqrt[x2^2+ y2^2+z^2]))*(((-1*C)/(k^2*(x2^2+ y2^2+z^2))) + (3/(k^2*(x2^2+ y2^2+z^2)))*(D/(x2^2+ y2^2+z^2)))]*)


(* ::Subsubsection:: *)
(**)
(*C\[AAcute]lculo dos Campos*)


(* ::Input:: *)
(**)
(*Clear[d]*)


(* ::Input:: *)
(**)
(*Exr1 = Simplify[(1/(4\[Pi]*d) (-1/(k^2 d^2)+3/(k^2 d^2)) + 1/(4\[Pi]*d) (-1/(k^2 d^2)+3/(k^2 d^2)) )Cos[\[Theta]]Sin[\[Theta]]]*)


(* ::Input:: *)
(*Eyr1 = Simplify[(1/(4\[Pi]*d) (-1/(k^2 d^2)+3/(k^2 d^2)) + 1/(4\[Pi]*d) (-1/(k^2 d^2)+3/(k^2 d^2)))Cos[\[Theta]]^2]*)


(* ::Text:: *)
(**)


(* ::Input:: *)
(*Exr2 = Simplify[(((3x2(y2-d))/(4\[Pi]*k^2*(x2^2+(y2-d)^2)^(5/2)))+((3x2(y2+d))/(4\[Pi]*k^2 (x2^2+(y2+d)^2)^(5/2))))Cos[\[Theta]]Sin[\[Theta]]+((1/(4\[Pi]*k^2*(x2^2+(y2-d)^2)^(3/2)))*(-1+(3(y2-d)^2)/(x2^2+(y2-d)^2))+(1/(4\[Pi]*k^2*(x2^2+(y2+d)^2)^(3/2)))*(-1+(3(y2+d)^2)/(x2^2+(y2+d)^2)))Cos[\[Theta]]^2]*)


(* ::Input:: *)
(*Eyr2 = Simplify[(((3x2(y2-d))/(4\[Pi]*k^2*(x2^2+(y2-d)^2)^(5/2)))+((3x2(y2+d))/(4\[Pi]*k^2 (x2^2+(y2+d)^2)^(5/2))))Cos[\[Theta]]^2+((1/(4\[Pi]*k^2*(x2^2+(y2-d)^2)^(3/2)))*(-1+(3(y2-d)^2)/(x2^2+(y2-d)^2))+(1/(4\[Pi]*k^2*(x2^2+(y2+d)^2)^(3/2)))*(-1+(3(y2+d)^2)/(x2^2+(y2+d)^2)))Cos[\[Theta]]Sin[\[Theta]]]*)


(* ::Input:: *)
(**)
(*Exr2Subs = Simplify[ReplaceAll[Exr2,{x2-> l*Cos[\[Theta]], y2-> l*Sin[\[Theta]]}]]*)


(* ::Input:: *)
(**)
(*Eyr2Subs = Simplify[ReplaceAll[Eyr2,{x2-> l*Cos[\[Theta]], y2-> l*Sin[\[Theta]]}]]*)


(* ::Input:: *)
(**)
(**)


(* ::Title:: *)
(*Wxx*)


(* ::Input:: *)
(**)
(*G\[Beta]m*)


(* ::Input:: *)
(*G\[Beta]n*)


(* ::Input:: *)
(**)
(*Gxxr1 = ReplaceAll[G\[Beta]m, {A-> 1, B-> 0}] (*Gbm(rd-r1) com b=x e m=x*)*)


(* ::Text:: *)
(*D = (x_2)^2 mas x2 = l*Cos(theta)*)


(* ::Input:: *)
(**)
(*Gxxr2 = Simplify[ReplaceAll[G\[Beta]n,{C-> 1, D-> x2^2}]]  (*Gbn(rd-r2) com b=x e n=x*)*)


(* ::Input:: *)
(**)
(*Gxyr1 = Simplify[ReplaceAll[G\[Beta]m,{A-> 0, B-> 0}]] (*Gbm(rd-r1) com b=x e m=x*)*)


(* ::Input:: *)
(*Gxyr2 = Simplify[ReplaceAll[G\[Beta]n,{C-> 0, D-> x2*y2}]] (*Gbn(rd-r2) com b=x e n=y*)*)


(* ::Input:: *)
(*Wxx = ReplaceAll[(Gxxr1*Gxxr2*(Rxx*Exr1+Rxy*Eyr1)*(Rxx*Exr2+Rxy*Eyr2) +  *)
(*Gxxr1*Gxyr2*(Rxx*Exr1+Rxy*Eyr1)*(Ryx*Exr2+Ryy*Eyr2)+*)
(*         Gxyr1*Gxxr2*(Ryx*Exr1+Ryy*Eyr1)*(Rxx*Exr2+Rxy*Eyr2)+*)
(*	Gxyr1*Gxyr2*(Ryx*Exr1+Ryy*Eyr1)*(Ryx*Exr2+Ryy*Eyr2)),{Rxx-> Cos[\[Theta]], Rxy-> Sin[\[Theta]], Ryx-> -Sin[\[Theta]], Ryy-> Cos[\[Theta]]}]*)
(**)


(* ::Input:: *)
(*WXX = Simplify[ReplaceAll[Wxx, {x2-> l*Cos[\[Theta]], y2-> l*Sin[\[Theta]]}]]*)


(* ::Title:: *)
(*Wyy*)


(* ::Input:: *)
(**)
(*G\[Beta]n*)


(* ::Input:: *)
(**)
(*Gyyr1 = ReplaceAll[G\[Beta]m,{A-> 1, B-> 0}]*)


(* ::Input:: *)
(*Gyyr2 = ReplaceAll[G\[Beta]n, {C-> 1, D-> y2^2}]*)


(* ::Input:: *)
(*Gyxr1 = ReplaceAll[G\[Beta]m,{A-> 0, B-> 0}]*)


(* ::Input:: *)
(**)
(*Gyxr2 = ReplaceAll[G\[Beta]n,{C-> 0, D-> x2*y2}]*)


(* ::Input:: *)
(**)
(*Gyyr2*)


(* ::Input:: *)
(**)
(*Wyy = ReplaceAll[(Gyxr1*Gyxr2*(Rxx*Exr1+Rxy*Eyr1)*(Rxx*Exr2+Rxy*Eyr2) +  *)
(*Gyxr1*Gyyr2*(Rxx*Exr1+Rxy*Eyr1)*(Ryx*Exr2+Ryy*Eyr2)+*)
(*         Gyyr1*Gyxr2*(Ryx*Exr1+Ryy*Eyr1)*(Rxx*Exr2+Rxy*Eyr2)+*)
(*	Gyyr1*Gyyr2*(Ryx*Exr1+Ryy*Eyr1)*(Ryx*Exr2+Ryy*Eyr2)),{Rxx-> Cos[\[Theta]], Rxy-> Sin[\[Theta]], Ryx-> -Sin[\[Theta]], Ryy-> Cos[\[Theta]]}]*)


(* ::Input:: *)
(**)
(*WYY = Simplify[ReplaceAll[Wyy,{x2-> l*Cos[\[Theta]], y2-> l*Sin[\[Theta]]}]]*)


(* ::Title:: *)
(**)
(*Wzz*)


(* ::Input:: *)
(**)
(*G\[Beta]m*)


(* ::Input:: *)
(*G\[Beta]n*)


(* ::Input:: *)
(**)
(*Gzxr1= ReplaceAll[G\[Beta]m, {A-> 0, B-> 0}]*)


(* ::Input:: *)
(*Gzxr2 = ReplaceAll[G\[Beta]n, {C-> 0, D-> z*x2}]*)


(* ::Input:: *)
(**)
(*Gzyr1 = ReplaceAll[G\[Beta]m,{A-> 0, B-> 0}]*)


(* ::Input:: *)
(**)
(*Gzyr2 = ReplaceAll[G\[Beta]n, {C-> 0, D-> z*y2}]*)


(* ::Input:: *)
(**)
(*Wzz = ReplaceAll[(Gzxr1*Gzxr2*(Rxx*Exr1+Rxy*Eyr1)*(Rxx*Exr2+Rxy*Eyr2) +  *)
(*Gzxr1*Gzyr2*(Rxx*Exr1+Rxy*Eyr1)*(Ryx*Exr2+Ryy*Eyr2)+*)
(*         Gzyr1*Gzxr2*(Ryx*Exr1+Ryy*Eyr1)*(Rxx*Exr2+Rxy*Eyr2)+*)
(*	Gzyr1*Gzyr2*(Ryx*Exr1+Ryy*Eyr1)*(Ryx*Exr2+Ryy*Eyr2)),{Rxx-> Cos[\[Theta]], Rxy-> Sin[\[Theta]], Ryx-> -Sin[\[Theta]], Ryy-> Cos[\[Theta]]}]*)


(* ::Input:: *)
(**)
(*Clear[zd,k,l,d]*)


(* ::Input:: *)
(**)
(*Traco =1/(\[Pi]*\[Delta]^2) Exp[-l^2/\[Delta]^2]*Simplify[ReplaceAll[ WXX + WYY + Wzz, {\[Theta]-> \[Pi]/4}]]*)


(* ::Input:: *)
(**)
(*\[Delta]=50;*)
(*d=50;*)
(*k=2\[Pi]/500;*)
(*l=100*)


(* ::Input:: *)
(**)
(**)


(* ::Input:: *)
(**)
(*Traco*)


(* ::Input:: *)
(*Plot[Traco,{z,1,200}]*)


(* ::Input:: *)
(**)
(*Collect[Traco, z]*)


(* ::Input:: *)
(*Plot[%56,{zd,1,200}]*)


(* ::Input:: *)
(**)
(**)


(* ::Input:: *)
(**)
(*fzd = -6103515625/(z^3*(10000+z^2)^(5/2)) + 9765625/(z*(10000+z^2)^(5/2))*)


(* ::Input:: *)
(**)
(*Plot[fzd,{z,1,200}]*)


(* ::Title:: *)
(*Novo c\[AAcute]lculo sem considerar matriz de rota\[CCedilla]\[ATilde]o*)


(* ::Input:: *)
(**)
(*Clear[d,z,l,\[Delta],k]*)


(* ::Input:: *)
(**)
(*NovoWxx = Gxxr1*Gxxr2*Exr1*Exr2 + Gxxr1*Gxyr2*Exr1*Eyr2 + Gyyr1*Gyxr1*Eyr1*Exr2 + Gyyr1*Gyyr2*Eyr1*Eyr2*)


(* ::Input:: *)
(*NovoWyy = Gyxr1*Gyxr2*Exr1*Exr2 + Gyxr1*Gyyr2*Exr1*Exr2 + Gyyr1*Gyxr2*Eyr1*Exr2 + Gyyr1*Gyyr2*Eyr1*Eyr2*)


(* ::Input:: *)
(*NovoWzz = Gzxr1*Gzxr2*Exr1*Eyr2 + Gzxr1*Gzyr2*Exr1*Eyr2 + Gzyr1*Gzxr2*Eyr1*Exr2+Gzyr1*Gzyr2*Eyr1*Eyr2*)


(* ::Input:: *)
(**)
(*NovoTraco = FullSimplify[ReplaceAll[NovoWxx + NovoWyy,{x2-> l*Cos[\[Theta]], y2-> l*Sin[\[Theta]]}]]*)


(* ::Input:: *)
(**)
(*Clear[k,d,l,z]*)


(* ::Input:: *)
(**)
(*k=2*\[Pi]/500;*)


(* ::Input:: *)
(**)
(*NovoTRACO = FullSimplify[ReplaceAll[NovoTraco, {\[Theta]-> \[Pi]/4}]]*)


(* ::Input:: *)
(*Manipulate[Plot[NovoTRACO,{z,1,100}],{d,10,80},{l,2,200}]*)


(* ::Input:: *)
(*Manipulate[Plot[NovoTRACO,{z,1,200}],{d,40,100},{k,0,2\[Pi]/500},{l,10,100}]*)


(* ::Input:: *)
(**)
(*Simplify[d^2-Sqrt[2] d l+l^2]*)


(* ::Input:: *)
(*N[-2500 (-5+2 Sqrt[2])]*)


(* ::Input:: *)
(**)
(*d=100;*)
(*l=50;*)
(*k=2*\[Pi]/500;*)
(*\[Delta]=10;*)


(* ::Input:: *)
(**)
(*N[Exp[-l^2/\[Delta]^2]*NovoTRACO]*)


(* ::Input:: *)
(*Plot[N[Exp[-l^2/\[Delta]^2]*NovoTRACO],{z,1,50}]*)


(* ::Input:: *)
(**)
(**)
