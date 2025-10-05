`timescale 1ns / 1ps

module tb_boot_rom;

    // Test Parameters
    localparam ROM_ADDR_WIDTH = 4;
    localparam ROM_DATA_WIDTH = 8;
    localparam HEX_FILE_PATH  = "rom_content.hex";

    // Test Signals
    reg [ROM_ADDR_WIDTH-1:0] tb_addr;
    wire [ROM_DATA_WIDTH-1:0] tb_data;

    // Test edilecek modülü (DUT) oluştur
    ROM #(
        .ADDR_WIDTH(ROM_ADDR_WIDTH),
        .DATA_WIDTH(ROM_DATA_WIDTH),
        .HEX_FILE(HEX_FILE_PATH)
    ) dut (
        .ADDR(tb_addr),
        .DATA(tb_data)
    );

    // Test 
    initial begin
        $display("---- ROM Testi Başlatılıyor ----");
        $display("İçerik Dosyası: %s", HEX_FILE_PATH);
        
        // For loop Adress
        for (integer i = 0; i < (1 << ROM_ADDR_WIDTH); i = i + 1) begin
            tb_addr = i;
            #10; // 10 ns delay
            $display("Adres: %h -> Veri: %s (%h)", tb_addr, tb_data, tb_data);
        end
        
        $display("---- Test Tamamlandı ----");
        $finish;
    end

endmodule