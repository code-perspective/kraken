module

public import Kraken.X64.Syntax

@[expose] public section

namespace Kraken.X64

def ConstExpr.usedLabels : ConstExpr → List Label
  | .label l => [l]
  | .int64 _ | .after_current_instruction => []
  | .add a b | .sub a b => a.usedLabels ++ b.usedLabels

def AddrExpr.usedLabels (a : AddrExpr) : List Label := a.disp.usedLabels

def RegOrMem.usedLabels {w} : RegOrMem w → List Label
  | .reg _ => []
  | .mem a => a.usedLabels

def AvxRegOrMem.usedLabels {w} : AvxRegOrMem w → List Label
  | .avx _ => []
  | .mem a => a.usedLabels

def Operand.usedLabels {w} : Operand w → List Label
  | .regOrMem o => o.usedLabels
  | .imm c => c.usedLabels

def ShiftCountExpr.usedLabels : ShiftCountExpr → List Label
  | .cl => []
  | .imm8 c => c.usedLabels

def AvxShiftCount.usedLabels : AvxShiftCount → List Label
  | .regOrMem o => o.usedLabels
  | .imm8 c => c.usedLabels

def RelRegOrMem.usedLabels : RelRegOrMem → List Label
  | .rel c => c.usedLabels
  | .reg _ => []
  | .mem a => a.usedLabels

def Operation.usedLabels {w} : Operation w → List Label
  | .mov d o | .add d o | .adc d o | .sub d o | .sbb d o | .and d o | .or d o | .xor d o
  | .cmp d o | .test d o | .bt d o | .bts d o | .btr d o | .btc d o => d.usedLabels ++ o.usedLabels
  | .movsx d m | .movzx d m => d.usedLabels ++ m.usedLabels
  | .push o => o.usedLabels
  | .pop d | .setcc _ d | .inc d | .dec d | .neg d | .not d | .mul d | .imul1 d
  | .div d | .idiv d | .xchg d _ => d.usedLabels
  | .cmovcc _ _ m | .adcx _ m | .adox _ m | .mulx _ _ m
  | .tzcnt _ m | .lzcnt _ m | .bsf _ m | .bsr _ m | .popcnt _ m
  | .shlx _ m _ | .shrx _ m _ | .sarx _ m _ => m.usedLabels
  | .rorx _ m i => m.usedLabels ++ i.usedLabels
  | .imul d m o => (d.elim [] RegOrMem.usedLabels) ++ m.usedLabels ++ o.usedLabels
  | .lea _ a | .prefetch _ a => a.usedLabels
  | .shl d c | .shr d c | .sar d c | .rol d c | .ror d c | .rcl d c | .rcr d c
  | .shld d _ c | .shrd d _ c => d.usedLabels ++ c.usedLabels
  | .jcc _ l | .jrcxz l | .loop _ l => [l]
  | .jmp t | .call t => t.usedLabels
  | .movs _ | .stos _ | .bswap _ | .cld | .std | .ret | .nop => []

def AvxBroadcastSrc.usedLabels {n} : AvxBroadcastSrc n → List Label
  | .avx _ | .reg _ => []
  | .mem a => a.usedLabels

def KOperand.usedLabels {n} : KOperand n → List Label
  | .kreg _ | .reg _ => []
  | .mem a => a.usedLabels

def AvxOperation.usedLabels {w} : AvxOperation w → List Label
  | .movups d m | .vmovups d m | .movaps d m | .vmovaps d m | .vmovdqa d m | .subps d m | .addps d m | .movdqu d m
  | .movdqa d m | .padd _ d m | .pshufb d m | .pand d m | .pandn d m | .por d m | .pxor d m
  | .punpckl _ d m | .punpckh _ d m
  | .vmovdqu d m | .sha256rnds2 d m | .sha256msg1 d m
  | .sha256msg2 d m | .vmovdqu32 d m | .vmovdqa32 d m
  | .vmovdqu64 d m | .vmovdqa64 d m | .vmovshdup d m
  | .vbroadcasti128 d m | .vbroadcasti32x4 d m => d.usedLabels ++ m.usedLabels
  | .pshufd d m i | .palignr d m i | .pblendw d m i | .vpror _ d m i
  | .vpshufd d m i | .vpermqImm d m i | .vextracti128 d m i | .vextracti64x4 d m i
  | .vpslldq d m i | .vpsrldq d m i =>
    d.usedLabels ++ m.usedLabels ++ i.usedLabels
  | .vpadd _ d m₁ m₂ | .vpsub _ d m₁ m₂ | .vpmuldq d m₁ m₂ | .vpmuludq d m₁ m₂
  | .vpmulhw d m₁ m₂ | .vpmullw d m₁ m₂ | .vpmaddwd d m₁ m₂ | .vpminu _ d m₁ m₂
  | .vpackssdw d m₁ m₂ | .vpacksswb d m₁ m₂ | .vpcmpgt _ d m₁ m₂
  | .vprolv _ d m₁ m₂ | .vpshufb d m₁ m₂ | .vperm _ d m₁ m₂
  | .vpermi2 _ d m₁ m₂ | .vpermt2 _ d m₁ m₂
  | .vpsllv _ d m₁ m₂ | .vpsrlv _ d m₁ m₂
  | .vpand d m₁ m₂ | .vpandn d m₁ m₂ | .vpor d m₁ m₂ | .vpxor d m₁ m₂
  | .vpandElem _ d m₁ m₂ | .vpandnElem _ d m₁ m₂ | .vporElem _ d m₁ m₂ | .vpxorElem _ d m₁ m₂
  | .vpunpckl _ d m₁ m₂ | .vpunpckh _ d m₁ m₂ =>
    d.usedLabels ++ m₁.usedLabels ++ m₂.usedLabels
  | .vpternlogd d m₁ m₂ i | .vpternlogq d m₁ m₂ i | .vpblendw d m₁ m₂ i | .vpblendd d m₁ m₂ i
  | .vshufps d m₁ m₂ i | .vshufi32x4 d m₁ m₂ i | .vinserti128 d m₁ m₂ i
  | .vinserti64x4 d m₁ m₂ i | .vperm2i128 d m₁ m₂ i =>
    d.usedLabels ++ m₁.usedLabels ++ m₂.usedLabels ++ i.usedLabels
  | .psll _ d c | .psrl _ d c => d.usedLabels ++ c.usedLabels
  | .vpsll _ d m c | .vpsrl _ d m c | .vpsra _ d m c => d.usedLabels ++ m.usedLabels ++ c.usedLabels
  | .vpbroadcast _ d s => d.usedLabels ++ s.usedLabels
  | .kmov _ d s => d.usedLabels ++ s.usedLabels
  | .vpcmp _ _ _ m₁ m₂ i => m₁.usedLabels ++ m₂.usedLabels ++ i.usedLabels
  | .vmovIn _ _ m => m.usedLabels
  | .vmovOut _ d _ => d.usedLabels
  | .vmovq _ _ | .vzeroupper | .vpmovmskb _ _ _ | .kxor _ _ _ _ => []

def Instr.usedLabels : Instr → List Label
  | .regular _ _ op => op.usedLabels
  | .avx _ _ op => op.usedLabels

def Directive.usedLabels : Directive → List Label
  | .instr i => i.usedLabels
  | .word _ e => e.usedLabels
  | .label _ | .byteArray _ | .align _ _ | .nop _ | .nops _ => []

def Program.usedLabels (p : Program) : List Label := p.flatMap Directive.usedLabels

abbrev Program.LabelClosed (p : Program) : Prop := p.usedLabels ⊆ Kraken.Program.labels p

end Kraken.X64
