`timescale 1ns / 1ps

module ROM #(
    parameter ADDR_WIDTH = 4,
    parameter DATA_WIDTH = 8,
    parameter HEX_FILE = "rom_content.hex"
)(
    input  wire [ADDR_WIDTH-1:0] ADDR,
    output wire [DATA_WIDTH-1:0] DATA // Hata 1: 'reg' yerine 'wire' olmalı
);
    
    localparam ROM_DEPTH = (1 << ADDR_WIDTH);
    
    // Belleği tanımla
    reg [DATA_WIDTH-1:0] MEMORY [0:ROM_DEPTH-1];
    
    // Belleği dosyadan oku
    initial begin
        $readmemh(HEX_FILE, MEMORY);
    end
    
    // Bellekten okunan veriyi DOĞRUDAN çıkış portuna ata
    assign DATA = MEMORY[ADDR]; // Hata 2: 'data' yerine 'DATA' olmalı

endmodule