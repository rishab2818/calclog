with Interfaces; use Interfaces;
with Ada.Unchecked_Conversion;

package body Float_Logarithm_Utils is

   subtype UInt32 is Unsigned_32;

   Bias : constant Integer := 127;
   Exponent_Mask : constant UInt32 := 16#7F800000#; -- bits 23 to 30
   Mantissa_Mask : constant UInt32 := 16#007FFFFF#; -- bits 0 to 22

   -- Convert Float to UInt32 by Unchecked_Conversion
   function Float_To_UInt32 is new Ada.Unchecked_Conversion (Float, UInt32);
 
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

end Float_Logarithm_Utils;
