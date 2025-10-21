with Ada.Text_IO; use Ada.Text_IO;
with Float_Exp_Util; use Float_Exp_Util;

procedure Calculate_Exp_Single is
   X : Float := 0.23;
   Result : Float;
begin
   Result := Exp(X);
   Put_Line("e^0.23 ≈ " & Float'Image(Result));
end Calculate_Exp_Single;
