with Interfaces; use Interfaces;
with Ada.Unchecked_Conversion;

package body Float_Logarithm_Util is

   subtype UInt32 is Unsigned_32;

   Bias : constant Integer := 127;
   Exponent_Mask : constant UInt32 := 16#7F800000#; -- bits 23..30
   Mantissa_Mask : constant UInt32 := 16#007FFFFF#; -- bits 0..22

   Ln_2 : constant Float := 0.69314718;

   -- Unchecked conversion Float -> UInt32
   function Float_To_UInt32 is new Ada.Unchecked_Conversion (Float, UInt32);

   -- Convert mantissa fraction bits to Float fraction
   function Fraction_To_Float (F : UInt32) return Float is
      Base : constant Float := 2.0 ** 23;
   begin
      return Float(F) / Base;
   end Fraction_To_Float;

   procedure Extract_Mantissa_Exponent (
      Num      : in  Float;
      Mantissa : out Float;
      Exponent : out Integer) is

      Bits : UInt32 := Float_To_UInt32(Num);
      Exp_Bits : UInt32 := (Bits and Exponent_Mask) / 2**23;
      Mant_Bits : UInt32 := Bits and Mantissa_Mask;

   begin
      Exponent := Integer(Exp_Bits) - Bias;
      Mantissa := 1.0 + Fraction_To_Float(Mant_Bits);
   end Extract_Mantissa_Exponent;

   -- Log1p: natural log approximation of ln(1 + y)
   function Log1p (Y : Float) return Float is
      Y2 : Float := Y * Y;
      Y3 : Float := Y2 * Y;
      Y4 : Float := Y3 * Y;
      Y5 : Float := Y4 * Y;
   begin
      return Y - (Y2 / 2.0) + (Y3 / 3.0) - (Y4 / 4.0) + (Y5 / 5.0);
   end Log1p;

   -- Calculate ln(x) for positive x
   function Log (X : Float) return Float is
      M : Float;
      E : Integer;
      Y : Float;
      Ln_M : Float;
   begin
      if X <= 0.0 then
         raise Constraint_Error with "Log undefined for non-positive values";
      end if;

      Extract_Mantissa_Exponent(X, M, E);
      Y := M - 1.0;
      Ln_M := Log1p(Y);

      return Ln_M + Float(E) * Ln_2;
   end Log;

end Float_Logarithm_Util;
