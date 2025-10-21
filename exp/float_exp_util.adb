with Interfaces; use Interfaces;
with Ada.Unchecked_Conversion;

package body Float_Exp_Util is

   Ln_2 : constant Float := 0.69314718;
   Inv_Ln_2 : constant Float := 1.442695;  -- 1 / ln(2)

   subtype UInt32 is Unsigned_32;

   Bias : constant Integer := 127;

   Factorials : constant array (0 .. 5) of Float := (1.0, 1.0, 2.0, 6.0, 24.0, 120.0);

   function Exp_Poly (Y : Float) return Float is
      Y_Pow : array(0 .. 5) of Float;
      Sum : Float := 0.0;
   begin
      Y_Pow(0) := 1.0;
      for I in 1 .. 5 loop
         Y_Pow(I) := Y_Pow(I - 1) * Y;
      end loop;
      for I in 0 .. 5 loop
         Sum := Sum + Y_Pow(I) / Factorials(I);
      end loop;
      return Sum;
   end Exp_Poly;

   function Float_To_UInt32 is new Ada.Unchecked_Conversion(Float, UInt32);
   function UInt32_To_Float is new Ada.Unchecked_Conversion(UInt32, Float);

   function Exp (X : Float) return Float is
      K_Int : Integer;
      Y : Float;
      Exp_Val : Float;
      K_New : Integer;
      Bits : UInt32;
      Mantissa_Bits : UInt32;
      Result_Bits : UInt32;
   begin
      K_Int := Integer(Float'Floor(X * Inv_Ln_2));
      Y := X - Float(K_Int) * Ln_2;
      Exp_Val := Exp_Poly(Y);
      K_New := K_Int + Bias;

      if K_New <= 0 then
         return 0.0;
      elsif K_New >= 255 then
         return Float'Last;
      end if;

      Bits := Float_To_UInt32(Exp_Val);
      Mantissa_Bits := Bits and 16#007FFFFF#;
      Result_Bits := UInt32(K_New) * 2**23 + Mantissa_Bits;

      return UInt32_To_Float(Result_Bits);
   end Exp;

end Float_Exp_Util;
