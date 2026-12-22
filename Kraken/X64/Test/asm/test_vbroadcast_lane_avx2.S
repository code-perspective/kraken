# Test: AVX2 broadcasts, lane insert/extract, and vpmovmskb

subq $0x60, %rsp
movq $0x8102830485068708, %rax
movq %rax, 0(%rsp)
movq $0x098a0b8c0d8e0f80, %rax
movq %rax, 8(%rsp)
movq $0xf1e2d3c4b5a69788, %rax
movq %rax, 16(%rsp)
movq $0x796a5b4c3d2e1f00, %rax
movq %rax, 24(%rsp)

vmovdqu 0(%rsp), %ymm0
vmovdqu 16(%rsp), %xmm1
vbroadcasti128 0(%rsp), %ymm2
vpbroadcastb %xmm1, %ymm3
vpbroadcastw 0(%rsp), %ymm4
vpbroadcastd %xmm1, %ymm5
vpbroadcastq 8(%rsp), %ymm6
vinserti128 $1, %xmm1, %ymm0, %ymm7
vinserti128 $0, 0(%rsp), %ymm0, %ymm8
vextracti128 $1, %ymm0, %xmm9
vextracti128 $0, %ymm0, 32(%rsp)
vmovdqu 32(%rsp), %xmm10
vpmovmskb %ymm0, %eax
vpmovmskb %xmm1, %rbx

addq $0x60, %rsp
