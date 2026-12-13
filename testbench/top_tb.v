module top_module_tb;

reg PCLK,PRESETn;

initial
begin
    PCLK=0;
    forever #5 PCLK=~PCLK;
end

reg [2:0] PADDR;
reg PWRITE,PSEL,PENABLE;
reg [7:0] PWDATA;
wire [7:0] PRDATA;
wire PREADY,PSLVERR;

reg miso;
wire ss,sclk,mosi,spi_interrupt_request;

integer i;

top_module DUT(
    .pclk(PCLK),
    .presetn(PRESETn),
    .paddr_i(PADDR),
    .pwrite_i(PWRITE),
    .psel_i(PSEL),
    .penable_i(PENABLE),
    .pwdata_i(PWDATA),
    .prdata_o(PRDATA),
    .pready_o(PREADY),
    .pslverr_o(PSLVERR),
    .miso_i(miso),
    .ss_o(ss),
    .sclk_o(sclk),
    .mosi_o(mosi),
    .spi_interrupt_request_o(spi_interrupt_request)
);

task reset;
begin
    PRESETn=0;
    #20;
    PRESETn=1;
end
endtask

task apb_write(input [2:0] addr,input [7:0] data);
begin
    @(posedge PCLK);
    PADDR=addr;
    PWRITE=1;
    PWDATA=data;
    PSEL=1;
    PENABLE=0;

    @(posedge PCLK);
    PENABLE=1;

    wait(PREADY);

    @(posedge PCLK);
    PSEL=0;
    PENABLE=0;
    PWRITE=0;
end
endtask

task apb_read(input [2:0] addr);
begin
    @(posedge PCLK);
    PADDR=addr;
    PWRITE=0;
    PSEL=1;
    PENABLE=0;

    @(posedge PCLK);
    PENABLE=1;

    wait(PREADY);

    @(posedge PCLK);
    $display("READ @ %0t ns -> ADDR = %0d, DATA = 0x%0h",$time,addr,PRDATA);

    PSEL=0;
    PENABLE=0;
end
endtask

task write_registers(input [7:0] cr1,input [7:0] cr2,input [7:0] br);
begin
    apb_write(3'b000,cr1);
    apb_write(3'b001,cr2);
    apb_write(3'b010,br);
end
endtask

task miso_bits_msb(input [7:0] data);
begin
    wait(~ss);

    for(i=7;i>=0;i=i-1)
    begin
        @(posedge sclk);
        miso=data[i];
    end
end
endtask

initial
begin
    PWRITE=0;
    PSEL=0;
    PENABLE=0;
    PWDATA=0;
    PADDR=0;
    miso=0;

    reset;

    write_registers(8'h50,8'h01,8'h01);

    apb_write(3'b101,8'hA9);

    #20;
    miso_bits_msb(8'h90);

    #20;
    apb_read(3'b000);

    #20;
    apb_read(3'b001);

    #20;
    apb_read(3'b010);

    #20;
    apb_read(3'b101);

    #1000 $finish;
end

initial
begin
    $monitor("T=%0t | ss=%b sclk=%b mosi=%b miso=%b PRDATA=0x%0h",$time,ss,sclk,mosi,miso,PRDATA);
end

endmodule
