with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Elementary_Functions;
with Float_Exp_Util; use Float_Exp_Util;

procedure Test_Exp_Compare is

   File_Custom    : File_Type;
   File_BuiltIn   : File_Type;

   X             : Float;
   Result_Custom  : Float;
   Result_BuiltIn : Float;

   Num_Points    : constant Integer := 100000;
   Start_Range   : constant Float := -10.0;
   End_Range     : constant Float := 10.0;
   Step          : Float := (End_Range - Start_Range) / Float(Num_Points - 1);

   procedure Put_Float(F : in Float; File : in out File_Type) is
      S : String := Float'Image(F);
      L : Positive := S'Length;
      Stripped : String (1 .. L - 1) := S(2 .. L); -- Remove leading space
   begin
      Put(File, Stripped);
   end Put_Float;

begin
   Create(File_Custom, Out_File, "custom_exp_output.txt");
   Create(File_BuiltIn, Out_File, "builtin_exp_output.txt");

   for I in 0 .. Num_Points - 1 loop
      X := Start_Range + Step * Float(I);
      Result_Custom := Float_Exp_Util.Exp(X);
      Result_BuiltIn := Ada.Numerics.Elementary_Functions.Exp(X);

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
end Test_Exp_Compare;
