# Test: AVX-512 opmask instructions (kmov{w,d,q}, kxorw, vpcmpuw, vpcmpltuw)
# Requires: avx512f

subq $0x80, %rsp
movq $0x0004000300020001, %rax
movq %rax, 0(%rsp)
movq $0x0008000700060005, %rax
movq %rax, 8(%rsp)
movq $0x0002000500020003, %rax
movq %rax, 64(%rsp)
movq $0x0009000600070004, %rax
movq %rax, 72(%rsp)

movl $0x12345678, %eax
kmovw %eax, %k1
kmovd %eax, %k2
kxorw %k2, %k1, %k3
kmovw %k1, %ebx
kmovd %k2, %ecx
kmovw %k3, %edx
kmovw %k1, 16(%rsp)
kmovw 16(%rsp), %k4
kmovw %k4, %esi

vmovdqu32 0(%rsp), %zmm0
vmovdqu32 64(%rsp), %zmm1
vpcmpltuw %zmm1, %zmm0, %k5
kmovd %k5, %edi
vpcmpuw $0, %zmm1, %zmm0, %k6
kmovd %k6, %r8d

addq $0x80, %rsp
