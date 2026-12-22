# Test: vpminu{b,w,d}, vpackss{dw,wb}, and vpcmpgt{b,w,d,q}

subq $0x40, %rsp
movq $0x80007fff0000ffff, %rax
movq %rax, 0(%rsp)
movq $0x00010000ffff8000, %rax
movq %rax, 8(%rsp)
movq $0x7fffffff80000000, %rax
movq %rax, 16(%rsp)
movq $0x00000080ffffff7f, %rax
movq %rax, 24(%rsp)
movq $0x7fff80000001fffe, %rax
movq %rax, 32(%rsp)
movq $0xffff7fff80000000, %rax
movq %rax, 40(%rsp)
movq $0x00000005fffffff0, %rax
movq %rax, 48(%rsp)
movq $0x0000007fffffff80, %rax
movq %rax, 56(%rsp)

vmovdqu 0(%rsp), %ymm0
vmovdqu 32(%rsp), %ymm1
vpminub %ymm1, %ymm0, %ymm2
vpminuw %ymm1, %ymm0, %ymm3
vpminud %ymm1, %ymm0, %ymm4
vpackssdw %ymm1, %ymm0, %ymm5
vpacksswb %ymm1, %ymm0, %ymm6
vpcmpgtb %ymm1, %ymm0, %ymm7
vpcmpgtw %ymm1, %ymm0, %ymm8
vpcmpgtd %ymm1, %ymm0, %ymm9
vpcmpgtq %ymm1, %ymm0, %ymm10

addq $0x40, %rsp
