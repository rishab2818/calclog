with Ada.Text_IO;                  use Ada.Text_IO;
with Ada.Numerics.Elementary_Functions;
with Float_Logarithm_Util;        use Float_Logarithm_Util;
with Ada.Command_Line; use Ada.Command_Line;
procedure Test_Log_Range is

   File_Custom  : File_Type;
   File_BuiltIn : File_Type;

   X : Float;
   Result_Custom : Float;
   Result_BuiltIn : Float;

   Num_Points : constant Integer := 100000;  -- 100k points for a strong sample
   Step : Float := (10.0 - 0.1) / Float(Num_Points - 1);

   procedure Put_Float (F : in Float; File : in out File_Type) is
      S : String := Float'Image(F);
      L : Positive := S'Length;
      Stripped : String (1 .. L - 1) := S (2 .. L);  -- Remove leading space
   begin
      Put(File, Stripped);
   end Put_Float;

begin

   Create(File_Custom, Out_File, "custom_log_output.txt");
   Create(File_BuiltIn, Out_File, "builtin_log_output.txt");

   for I in 0 .. Num_Points - 1 loop
      X := 0.1 + Step * Float(I);
      Result_Custom := Log(X);
      Result_BuiltIn := Ada.Numerics.Elementary_Functions.Log(X);

      Put_Float(X, File_Custom);
      Put(File_Custom, ' ');
      Put_Float(Result_Custom, File_Custom);
      New_Line(File_Custom);

      Put_Float(X, File_BuiltIn);
      Put(File_BuiltIn, ' ');
      Put_Float(Result_BuiltIn, File_BuiltIn);
      New_Line(File_BuiltIn);
   end loop;

   Close(File_Custom);
   Close(File_BuiltIn);

end Test_Log_Range;
