`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.09.2025 22:18:22
// Design Name: 
// Module Name: AES_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module AES_tb;
    // Testbench signals
    reg enable;
    wire e128, d128, e192, d192, e256, d256;
    
    // Instantiate the AES module
    AES uut (
        .enable(enable),
        .e128(e128), .d128(d128),
        .e192(e192), .d192(d192),
        .e256(e256), .d256(d256)
    );
    
    initial begin
        // Initialize
        enable = 0;
        
        // Display header
        $display("=== AES Encryption/Decryption Test ===");
        $display("Time: %0t", $time);
        $display("");
        
        // Display input data and keys
        $display("INPUT DATA:");
        $display("Plaintext:  %h", uut.in);
        $display("Key 128:    %h", uut.key128);
        $display("Key 192:    %h", uut.key192);
        $display("Key 256:    %h", uut.key256);
        $display("");
        
        // Enable the AES operations
        enable = 1;
        
        // Wait for operations to stabilize
        #100;
        
        // Display results for AES-128
        $display("=== AES-128 Results ===");
        $display("Original:   %h", uut.in);
        $display("Encrypted:  %h", uut.encrypted128);
        $display("Expected:   %h", uut.expected128);
        $display("Decrypted:  %h", uut.decrypted128);
        $display("Encryption Match: %s", (uut.encrypted128 == uut.expected128) ? "PASS" : "FAIL");
        $display("Decryption Match: %s", (uut.decrypted128 == uut.in) ? "PASS" : "FAIL");
        $display("Test Status - E128: %b, D128: %b", e128, d128);
        $display("");
        
        // Display results for AES-192
        $display("=== AES-192 Results ===");
        $display("Original:   %h", uut.in);
        $display("Encrypted:  %h", uut.encrypted192);
        $display("Expected:   %h", uut.expected192);
        $display("Decrypted:  %h", uut.decrypted192);
        $display("Encryption Match: %s", (uut.encrypted192 == uut.expected192) ? "PASS" : "FAIL");
        $display("Decryption Match: %s", (uut.decrypted192 == uut.in) ? "PASS" : "FAIL");
        $display("Test Status - E192: %b, D192: %b", e192, d192);
        $display("");
        
        // Display results for AES-256
        $display("=== AES-256 Results ===");
        $display("Original:   %h", uut.in);
        $display("Encrypted:  %h", uut.encrypted256);
        $display("Expected:   %h", uut.expected256);
        $display("Decrypted:  %h", uut.decrypted256);
        $display("Encryption Match: %s", (uut.encrypted256 == uut.expected256) ? "PASS" : "FAIL");
        $display("Decryption Match: %s", (uut.decrypted256 == uut.in) ? "PASS" : "FAIL");
        $display("Test Status - E256: %b, D256: %b", e256, d256);
        $display("");
        
        // Overall test summary
        $display("=== OVERALL TEST SUMMARY ===");
        $display("AES-128: Encryption %s, Decryption %s", e128 ? "PASS" : "FAIL", d128 ? "PASS" : "FAIL");
        $display("AES-192: Encryption %s, Decryption %s", e192 ? "PASS" : "FAIL", d192 ? "PASS" : "FAIL");
        $display("AES-256: Encryption %s, Decryption %s", e256 ? "PASS" : "FAIL", d256 ? "PASS" : "FAIL");
        
        // Test disable functionality
        #50;
        enable = 0;
        #50;
        $display("=== Test with Enable = 0 ===");
        $display("E128: %b, D128: %b, E192: %b, D192: %b, E256: %b, D256: %b", 
                 e128, d128, e192, d192, e256, d256);
        
        $display("");
        $display("=== Test Complete ===");
        $finish;
    end
    
    // Monitor changes in key signals
    initial begin
        $monitor("Time: %0t, Enable: %b, Status: E128=%b D128=%b E192=%b D192=%b E256=%b D256=%b", 
                 $time, enable, e128, d128, e192, d192, e256, d256);
    end
    
endmodule
