module bcd (A,B,D);
input [7:0] A,B;
output [8:0] D;
wire [4:0] DT0, DT1;
reg [8:0] D; 
reg S; 
always@ (DT0)
begin if (DT0[4:0] >= 5'b01010)
//If the sum of the low bit BCD codes is greater than or equal to 10, then //6 is added to the sum and there is also carry, so that the carry flags / /equals to -.
begin D [3:0] = (DT0 [3:0]+4'b0110); S=1'b1; end
else begin D[3:0] = DT0 [3:0] ; S=1'b0; end
end // Otherwise, the low bit value is assigned to the low bit BCD code D13:01 and outputs without carry, so that the carry flag S is equal to 0.
always@ (DT1)
begin
if (DT1 [4:0]>=5'b01010)
begin D[7:4] = (DT1 [3:0]+4'b0110); D[8]=1'b1; end
else begin D[7:4] = DT1 [3:0] ; D[8]=1'b0;end
end
assign DT0 = A[3:0] + B[3:0]; //Assume there is no carry from the low bit
assign DT1 = A[7:4] + B[7:4] + S; //S is the carry from the sum of the BCD
//codes of the low bits.
endmodule