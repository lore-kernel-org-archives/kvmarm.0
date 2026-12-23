Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000821;
	b=UaqfgS4TruuJREgrHB/gilkQ70yr2lwYyWW0HKOZDPysiq19zpkyWQCcw+HnrOVt9e2S
	 oYSH73kRCrhd563aBMIUZrOFdBoY+iYwCVliwkQPbw8yTo3dgXHpgtdGuBU07weQxy3sJ
	 NTiSRghZVjv1P/Fl5gedYj7F8if08COz1GlUnr5rH/WxRAI+73fUV8hjdbqbzaefJDEaN
	 MMxviIZUXP+g4PcCHNE4i8NchEFg46QUTgWvHK/Q8KNwE6m1un5wQHjJyoq4eDvVGIdX6
	 YVxJH5+qGE2rexlrye9fXINWPGXtmycMQUpOL96Vb1dDiMSBQ0x8YGxJ1Yg4I6GTKVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pl0Xd/3mMYYMVrXVEE8ILLQd7FNLZ8Mgtb2Mmh7itWM=;
	b=EsHXh7i1Ai09037B4PiA3Iagw8zeWFpINSfJ3X5vxNM23xW6Rl4PxCI21z2EJL0HxbtM
	 yYNpQGqvR7zJk+VF/exoFZSKUbXtvfhwtDfWp7iW2LLoPqYLeli+iAq8ZCo1CnNCkVvcM
	 yVyz/8ytWvrbfpS3YLZegqutXJXDWsvyEX7sax9X70tq3/2ET9CUoRFeJL1q5FnSoPSw4
	 y1oLDLc1dzfzoR75Calr5Jtz+jlondcmOR+pxEw3KgcIUPs0l25nM1FmJ1IJXVmOKrCrN
	 BIvmfHBUYu6JyLAJrz1Lt0wP0s3Uk7gcUaVLIB0jACZLEM3oe9UWB1QOgZmIIWCVPLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glXMeIzY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A05606A31A;
	Wed, 23 Dec 2026 04:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glXMeIzY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C0171F000D9;
	Wed, 23 Dec 2026 04:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000821;
	bh=Pl0Xd/3mMYYMVrXVEE8ILLQd7FNLZ8Mgtb2Mmh7itWM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=glXMeIzYEpFXUngOBZEu9vPUvfATtbtAoxIcYMKLTbEYym1uYMlomnja+2s/bERs+
	 MiYoVLzxOxwXTdPizYn9P7i429ffkmjD900xf7P3S7tyzTuIN4W3WcO5ft0A+Ti4e1
	 KAtIgGOSjx8esHPN7KuduLfS4Dzptz0KkrXCKzYr6WvYDK8RLjzRNrL72TCNzNADJu
	 ZBk67xmWdlo2pChwKPINBwCGpMgqyBPcPbeW0P65qNAJydq0iZUgpL5gmKDCJXLsTd
	 bioaTIUBHf4HvXlN3OUK+M07S03opvvg2DPH2uCZpnpt7hfngsv827aZMRNwTcd5iH
	 97ZcdnWNTmAvA==
Message-ID: <sashiko-outbox-285515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 62/86] KVM: arm64: pvm: Recover missing MMIO abort
 syndrome information
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-63-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-63-jiangkunkun@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 04:40:20 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] KVM: arm64: pvm: missing page-crossing checks in
  kvm_pvm_handle_mmio()
- [Medium] KVM: arm64: pvm: incomplete MMIO instruction decoding in
  kvm_pvm_handle_mmio()
- [Medium] KVM: arm64: pvm: TOCTOU in kvm_pvm_handle_mmio() overwrites
  ESR_ELx_WNR
- [Medium] KVM: arm64: pvm: PC walk fault during BBM/AF clear breaks
  MMIO recovery
- [Low] KVM: arm64: pvm: question on preserving ISV for PVM_FSC_ALIGN
  injection
--

commit a6dab4c2afaa775c625e870e2b4fa53a8b36553b
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Recover missing MMIO abort syndrome information

This commit adds kvm_pvm_handle_mmio() to decode single integer loads and
stores when a PVM Data Abort lacks a valid syndrome, inject alignment
faults for unaligned Device accesses, and synthesize ISS fields before
calling io_mem_abort().

> diff --git a/arch/arm64/kvm/pvm/exception.c b/arch/arm64/kvm/pvm/exceptio=
n.c
> index 384838be76b55..d2e1a5d336cd2 100644
> --- a/arch/arm64/kvm/pvm/exception.c
> +++ b/arch/arm64/kvm/pvm/exception.c
> @@ -77,6 +77,70 @@ int kvm_pvm_emulate_sysreg(struct kvm_vcpu *vcpu, u32 =
insn)
>  	return kvm_handle_sys_reg(vcpu);
>  }
> =20
> +static void pvm_set_mmio_iss(struct kvm_vcpu *vcpu, u32 insn, bool write)
> +{
> +	u32 size =3D insn >> 30;
> +	u64 iss;
> +
> +	iss =3D ESR_ELx_ISV | (size << ESR_ELx_SAS_SHIFT) |
> +	      ((insn & 0x1f) << ESR_ELx_SRT_SHIFT);
> +	if (write)
> +		iss |=3D ESR_ELx_WNR;
> +	if (size =3D=3D AARCH64_INSN_SIZE_64)
> +		iss |=3D ESR_ELx_SF;
> +	vcpu->arch.fault.esr_el2 &=3D ~(ESR_ELx_ISV | ESR_ELx_WNR |
> +				       ESR_ELx_SAS | ESR_ELx_SSE |
> +				       ESR_ELx_SRT_MASK | ESR_ELx_SF | ESR_ELx_AR);
> +	vcpu->arch.fault.esr_el2 |=3D iss;
> +}

[Severity: Medium]
Can overwriting ESR_ELx_WNR from the re-fetched guest opcode let an SMP
guest bypass Stage-1 read-only permissions on MMIO?

pvm_handle_guest_abort() checks Stage-1 read/write permissions in
kvm_pvm_s1_access_denied() and routes KVM_MEM_READONLY write faults using
the hardware ESR_ELx_WNR bit.  Another vCPU can modify the instruction at
PC before kvm_pvm_read_guest_insn() reads it:

CPU0                              CPU1
LDR from RO MMIO page (WNR=3D0)
pvm_handle_guest_abort()
  kvm_pvm_s1_access_denied() -> ok
                                  overwrites insn at PC with STR
  kvm_pvm_handle_mmio()
    kvm_pvm_read_guest_insn()
    pvm_set_mmio_iss()            <-- sets ESR_ELx_WNR
    io_mem_abort()                <-- MMIO write bypasses S1 RO

The inverse race can turn a write fault on a KVM_MEM_READONLY memslot into
an MMIO read.  Should kvm_pvm_handle_mmio() verify that write matches
kvm_vcpu_dabt_iswrite(vcpu) (and retry at the same PC on mismatch) rather
than overwriting ESR_ELx_WNR?

> +
> +int kvm_pvm_handle_mmio(struct kvm_vcpu *vcpu, phys_addr_t ipa,
> +			const struct kvm_s1_trans *s1)
> +{
> +	unsigned int len;
> +	bool recover =3D false, write =3D false;
> +	u32 insn =3D 0;
> +	int ret;
> +
> +	if (kvm_vcpu_dabt_isvalid(vcpu)) {
> +		len =3D kvm_vcpu_dabt_get_as(vcpu);
> +	} else {

[Severity: Low]
This rests on an ARM architecture detail that could not be confirmed from
the kernel source: can hardware set ESR_EL1.ISV on a stage-1 Data Abort
taken from EL0, and if so, does the architecture require ESR_EL1.ISV and
ISS[23:14] to be zero when reporting an Alignment fault (DFSC =3D 0x21)?

If the answer is yes, taking the kvm_vcpu_dabt_isvalid(vcpu) branch and
then injecting PVM_FSC_ALIGN via kvm_pvm_inject_s1_fault() ->
pvm_s1_fault_esr() only masks ESR_ELx_EC_MASK | ESR_ELx_FSC, leaving
ESR_ELx_ISV and ISS[23:14] set in guest ESR_EL1.

> +		ret =3D kvm_pvm_read_guest_insn(vcpu, &insn);
> +		if (ret =3D=3D -EAGAIN)
> +			return 1;
> +		if (ret)
> +			goto out;

[Severity: Medium]
Can a concurrent PTE_AF clear or break-before-make on the PC page cause
this to fail KVM_RUN with -ENOSYS?

kvm_pvm_read_guest_insn() walks the guest Stage-1 tables via
kvm_pvm_walk_shadow_s1() and collapses any walk fault (ret =3D=3D 1) into
-EFAULT.  In arm64 Linux, ptep_test_and_clear_young() clears PTE_AF
without a TLBI, and break-before-make transiently clears PTE_VALID before
TLBI completes:

CPU0                              CPU1
LDR from MMIO page (ISV=3D0)
                                  ptep_test_and_clear_young(pc_pte)
                                    clears PTE_AF (no TLBI)
kvm_pvm_handle_mmio()
  kvm_pvm_read_guest_insn()
    pvm_s1_walk(pc) -> 1
  returns -EFAULT -> goto out
  io_mem_abort() (ISV=3D0)          <-- returns -ENOSYS

Because kvm_pvm_handle_mmio() only retries on -EAGAIN, it falls through to
io_mem_abort() with ISV clear, returning -ENOSYS (terminating the guest)
or a spurious KVM_EXIT_ARM_NISV.

> +
> +		write =3D aarch64_insn_is_str_imm(insn) ||
> +			aarch64_insn_is_str_reg(insn);
> +		if (write || aarch64_insn_is_ldr_imm(insn) ||
> +		    aarch64_insn_is_ldr_reg(insn)) {
> +			len =3D 1U << (insn >> 30);
> +			recover =3D true;
> +		} else if (aarch64_insn_is_load_pair(insn) ||
> +			   aarch64_insn_is_store_pair(insn)) {
> +			/* Check each element, but leave the pair to NISV. */
> +			len =3D (insn & BIT(31)) ? 8 : 4;
> +		} else {
> +			goto out;
> +		}
> +	}

[Severity: Medium]
Will standard arm64 Linux guest MMIO accessors hit the else branch here
and fail with -ENOSYS or bypass Device alignment checks?

__raw_writeb/w/l/q in arch/arm64/include/asm/io.h use the "Qo" constraint,
allowing the compiler to emit unscaled signed-immediate STUR for negative
or unaligned small constant offsets, and __raw_readb/w/l/q patch loads to
LDAR when ARM64_WORKAROUND_DEVICE_LOAD_ACQUIRE is active.

Other valid encodings such as LDUR, STLR, signed loads (LDRSB/LDRSH/LDRSW),
W-register offsets, pre/post-indexed single accesses, LDPSW, and LDNP/STNP
also jump to out:, skipping both syndrome recovery and PVM_FSC_ALIGN
injection on unaligned Device accesses.

> +
> +	/*
> +	 * A missing shadow mapping can hide a Device alignment fault.
> +	 * With stage 1 disabled, data accesses default to Device memory.
> +	 */
> +	if (!IS_ALIGNED(ipa, len) &&
> +	    (!s1 || pvm_s1_attr_type(ctxt_sys_reg(&vcpu->arch.ctxt, MAIR_EL1),
> +				     s1->desc) =3D=3D PVM_S1_ATTR_DEVICE))
> +		return kvm_pvm_inject_s1_fault(vcpu, PVM_FSC_ALIGN);
> +
> +	if (recover)
> +		pvm_set_mmio_iss(vcpu, insn, write);
> +out:
> +	return io_mem_abort(vcpu, ipa);
> +}

[Severity: High]
Can a page-crossing unaligned access bypass Stage-1 translation, IPA bounds
checks, or Device alignment fault injection here?

pvm_handle_guest_abort() only translates and bounds-checks the single
faulting VA/IPA from FAR_EL1.  For a Normal-mapped MMIO page (or read-only
memslot), an unaligned LDR/STR near the end of a page (for example offset
0xffc with len 8) skips the Device alignment check and synthesizes a full
len-byte io_mem_abort() spanning into ipa + PAGE_SIZE without checking
guest Stage-1 translation or permissions for va + PAGE_SIZE, and can spill
past kvm_phys_size() or PVM_SHADOW_S1_KERNEL_BASE on the last valid page.

Similarly, if an unaligned LDR/STR or LDP/STP straddles a mapped Normal
RAM page into an unmapped MMIO page (even Device-mapped or with MMU off),
the fault lands on the second page with page-aligned FAR_EL1 and ipa.
IS_ALIGNED(ipa, len) is then true, bypassing PVM_FSC_ALIGN injection, and
for single LDR/STR pvm_set_mmio_iss() issues a full len-byte MMIO access
at the second page's base address instead of the instruction's effective
VA.

Should this check offset_in_page(ipa) + len <=3D PAGE_SIZE and verify that
the instruction's effective starting VA matches FAR_EL1 before injecting
or recovering MMIO?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D62
