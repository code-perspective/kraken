# Test: vpsub{b,w,d,q} subtract packed integer lanes

subq $0x40, %rsp
movq $0x807f000102030405, %rax
movq %rax, 0(%rsp)
movq $0x000080007fff0001, %rax
movq %rax, 8(%rsp)
movq $0x800000007fffffff, %rax
movq %rax, 16(%rsp)
movq $0xffffffff00000000, %rax
movq %rax, 24(%rsp)
movq $0x0102030405060708, %rax
movq %rax, 32(%rsp)
movq $0x00018000ffff0002, %rax
movq %rax, 40(%rsp)
movq $0x0000000100000001, %rax
movq %rax, 48(%rsp)
movq $0x123456789abcdef0, %rax
movq %rax, 56(%rsp)

vmovdqu 0(%rsp), %ymm0
vmovdqu 32(%rsp), %ymm1
vpsubb %ymm1, %ymm0, %ymm2
vpsubw %ymm1, %ymm0, %ymm3
vpsubd %ymm1, %ymm0, %ymm4
vpsubq %ymm1, %ymm0, %ymm5
vpsubd 32(%rsp), %ymm0, %ymm6
vpsubw %xmm1, %xmm0, %xmm7

addq $0x40, %rsp
