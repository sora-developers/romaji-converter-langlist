with Ada.Strings.Unbounded;
with RomajiMap;

package body RomajiConverter is

   use Ada.Strings.Unbounded;

   Max_Chunk_Len : constant := 8;

   function To_Hiragana (Input : String) return String is
   begin
      if Input'Length = 0 then
         return Input;
      end if;

      declare
         Result : Unbounded_String := Null_Unbounded_String;
         I      : Positive := Input'First;
         Last   : constant Positive := Input'Last;
      begin
         while I <= Last loop
            declare
               Remaining   : constant Natural := Last - I + 1;
               Max_Len     : Natural := Max_Chunk_Len;
               Matched_Len : Natural := 0;
            begin
               if Remaining < Max_Len then
                  Max_Len := Remaining;
               end if;

               for Len in reverse 1 .. Max_Len loop
                  declare
                     Chunk : constant String := Input (I .. I + Len - 1);
                     Kana  : constant String := RomajiMap.Find (Chunk);
                  begin
                     if Kana'Length > 0 then
                        Append (Result, Kana);
                        Matched_Len := Len;
                        exit;
                     end if;
                  end;
               end loop;

               if Matched_Len > 0 then
                  I := I + Matched_Len;
               else
                  Append (Result, Input (I .. I));
                  I := I + 1;
               end if;
            end;
         end loop;

         return To_String (Result);
      end;
   end To_Hiragana;

end RomajiConverter;
