# Test: AVX-512 integer SIMD ops (vmovdqa64/dqu64, vpandq/vporq/vpxor{d,q}, vpternlogq, vprolvq, vpermw/q/t2d, vshufi32x4, vextracti64x4, vbroadcasti32x4)
# Requires: avx512f

subq $0xc0, %rsp
movq $0x0123456789abcdef, %rax
movq %rax, 0(%rsp)
movq $0xfedcba9876543210, %rbx
movq %rbx, 8(%rsp)
movq $0x1122334455667788, %rcx
movq %rcx, 16(%rsp)
movq $0x99aabbccddeeff00, %rdx
movq %rdx, 24(%rsp)
movq $0x0000000300000001, %rax
movq %rax, 32(%rsp)
movq $0x0000000700000005, %rax
movq %rax, 40(%rsp)
movq $0x0000001100000009, %rax
movq %rax, 48(%rsp)
movq $0x0000001500000013, %rax
movq %rax, 56(%rsp)

vmovdqa64 0(%rsp), %zmm0
vmovdqu64 8(%rsp), %zmm1
vpandq %zmm1, %zmm0, %zmm2
vporq %zmm1, %zmm0, %zmm3
vpxord %zmm1, %zmm0, %zmm4
vpxorq %zmm1, %zmm0, %zmm5
vmovdqu64 %zmm0, %zmm6
vpternlogq $0x96, %zmm1, %zmm2, %zmm6
vprolvq %zmm1, %zmm0, %zmm7
vpermw %zmm1, %zmm0, %zmm8
vpermq %zmm1, %zmm0, %zmm9
vmovdqu64 %zmm0, %zmm10
vpermt2d %zmm1, %zmm2, %zmm10
vshufi32x4 $0x4e, %zmm1, %zmm0, %zmm11
vshufi32x4 $0x02, %ymm1, %ymm0, %ymm15
vextracti64x4 $1, %zmm0, %ymm12
vbroadcasti32x4 0(%rsp), %zmm13
movl $0xdeadbeef, %eax
vpbroadcastd %eax, %zmm14

addq $0xc0, %rsp
