with Interfaces;

package Float_Logarithm_Util is

   -- Extract mantissa and exponent from IEEE 754 float
   procedure Extract_Mantissa_Exponent (
      Num      : in  Float;
      Mantissa : out Float;
      Exponent : out Integer);

   -- Natural logarithm approximation of a positive float
   function Log (X : Float) return Float;

end Float_Logarithm_Util;
