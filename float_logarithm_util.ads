with Interfaces;

package Float_Logarithm_Util is

   procedure Extract_Mantissa_Exponent (
      Num      : in  Float;
      Mantissa : out Float;
      Exponent : out Integer);

   function Log (X : Float) return Float;

end Float_Logarithm_Util;
