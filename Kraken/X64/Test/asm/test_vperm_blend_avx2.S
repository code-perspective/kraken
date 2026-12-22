# Test: AVX2 shuffles, blends, permutes, and vmovshdup

subq $0x60, %rsp
movq $0x1111111100000000, %rax
movq %rax, 0(%rsp)
movq $0x3333333322222222, %rax
movq %rax, 8(%rsp)
movq $0x5555555544444444, %rax
movq %rax, 16(%rsp)
movq $0x7777777766666666, %rax
movq %rax, 24(%rsp)
movq $0x9999999988888888, %rax
movq %rax, 32(%rsp)
movq $0xbbbbbbbbaaaaaaaa, %rax
movq %rax, 40(%rsp)
movq $0xddddddddcccccccc, %rax
movq %rax, 48(%rsp)
movq $0xffffffffeeeeeeee, %rax
movq %rax, 56(%rsp)
# Indices for vpermd
movq $0x0000000500000007, %rax
movq %rax, 64(%rsp)
movq $0x0000000100000003, %rax
movq %rax, 72(%rsp)
movq $0x0000000400000006, %rax
movq %rax, 80(%rsp)
movq $0x0000000000000002, %rax
movq %rax, 88(%rsp)

vmovdqu 0(%rsp), %ymm0
vmovdqu 32(%rsp), %ymm1
vmovdqu 64(%rsp), %ymm2
vpshufd $0x1b, %ymm0, %ymm3
vpblendw $0xaa, %ymm1, %ymm0, %ymm4
vpblendd $0x5a, %ymm1, %ymm0, %ymm5
vpermd %ymm0, %ymm2, %ymm6
vpermq $0x4e, %ymm0, %ymm7
vmovshdup %ymm0, %ymm8
vmovshdup %xmm1, %xmm9

addq $0x60, %rsp
