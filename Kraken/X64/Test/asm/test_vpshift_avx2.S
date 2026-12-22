# Test: AVX2 packed shifts (vpsra{w,d}, vpslldq, vpsrldq, vpsllv{d,q}, vpsrlv{d,q})

subq $0x60, %rsp
movq $0x80017fff0004fffe, %rax
movq %rax, 0(%rsp)
movq $0x800000017ffffff0, %rax
movq %rax, 8(%rsp)
movq $0xfedcba9876543210, %rax
movq %rax, 16(%rsp)
movq $0x0123456789abcdef, %rax
movq %rax, 24(%rsp)
# Variable shift counts (including >= lane width)
movq $0x0000002000000003, %rax
movq %rax, 32(%rsp)
movq $0x0000001f00000000, %rax
movq %rax, 40(%rsp)
movq $0x0000000000000007, %rax
movq %rax, 48(%rsp)
movq $0x0000000000000040, %rax
movq %rax, 56(%rsp)
# Count in xmm for vpsra
movq $0x0000000000000005, %rax
movq %rax, 64(%rsp)
movq $0, 72(%rsp)

vmovdqu 0(%rsp), %ymm0
vmovdqu 32(%rsp), %ymm1
vmovdqu 64(%rsp), %xmm11
vpsraw $3, %ymm0, %ymm2
vpsraw $20, %ymm0, %ymm3
vpsrad $5, %ymm0, %ymm4
vpsrad %xmm11, %ymm0, %ymm5
vpslldq $3, %ymm0, %ymm6
vpsrldq $5, %ymm0, %ymm7
vpsllvd %ymm1, %ymm0, %ymm8
vpsrlvd %ymm1, %ymm0, %ymm9
vpsllvq %ymm1, %ymm0, %ymm10
vpsrlvq %ymm1, %ymm0, %ymm12

addq $0x60, %rsp
