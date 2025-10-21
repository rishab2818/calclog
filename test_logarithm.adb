with Ada.Text_IO;          use Ada.Text_IO;
with Float_Logarithm_Util; use Float_Logarithm_Util;

procedure Test_Logarithm is
   X : Float := 10.5;
   Result : Float;
begin
   Result := Log(X);
   Put_Line("ln(" & Float'Image(X) & ") ≈ " & Float'Image(Result));
end Test_Logarithm;
