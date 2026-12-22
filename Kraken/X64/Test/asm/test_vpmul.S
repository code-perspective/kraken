# Test: AVX2 packed integer multiplies (vpmuldq, vpmuludq, vpmulhw, vpmullw, vpmaddwd)

subq $0x40, %rsp
movq $0x80007fff0003fffd, %rax
movq %rax, 0(%rsp)
movq $0x80008000ffff0002, %rax
movq %rax, 8(%rsp)
movq $0x00000007fffffffb, %rax
movq %rax, 16(%rsp)
movq $0x1234567880000000, %rax
movq %rax, 24(%rsp)
movq $0x80000002fffc0005, %rax
movq %rax, 32(%rsp)
movq $0x800080000003fffe, %rax
movq %rax, 40(%rsp)
movq $0x00000009fffffff9, %rax
movq %rax, 48(%rsp)
movq $0x0000000300000004, %rax
movq %rax, 56(%rsp)

vmovdqu 0(%rsp), %ymm0
vmovdqu 32(%rsp), %ymm1
vpmuldq %ymm1, %ymm0, %ymm2
vpmuludq %ymm1, %ymm0, %ymm3
vpmulhw %ymm1, %ymm0, %ymm4
vpmullw %ymm1, %ymm0, %ymm5
vpmaddwd %ymm1, %ymm0, %ymm6
vpmuldq 32(%rsp), %ymm0, %ymm7
vpmaddwd %xmm1, %xmm0, %xmm8

addq $0x40, %rsp
