Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998627;
	b=fGfI5VKFImW46QKOMNeG7oALxR3c0WWq2kUg3pQDDH6umiYUNmRv8xwrm2ckP3FeBXrN
	 HhnFBVXvMp0icYxZh7vQ6cAJKxUi8xGq5UY46YHX9UG/7oFeCCTP+LqCECp73LxID6nC8
	 qQpKtbxuVCCD/TfbXROD/1K06nriJNsGZELna7MQEAjT8RvtSrpjVtFj0WeeDy67XA1qB
	 k2EcK5bk9/PsdW296FMHlATJwfUFx35aAVEsCDgr08WO1M6IBc4k3AHbcyLWCtZwJ1joh
	 /mnusGUW83T47n9AF4S5ThkTlh7Y+OkMloBSjDt57Kqz8N8Ariu605Q+oT42kWisrlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=55o/jvDOfseJVXHkJu9GGOs8kfZU7K6cjvOdKXG0icE=;
	b=Z/UgUMsv2VIeeOFXkiBXK39bm12hraBewcA1nHySrC9ipfjXNIYm+sXV8UhDtR/UFQwb
	 tHV0P1Vef7eMGc/CSlxc6WDwEeY+Qc0K1+6zZlPwUILKNjwJvKFSSswiv6cHzYiwc7Mbx
	 wXl0NNLOsUxKGr+BxdB5J9QUNijSHk18ufzF+WCUH8wa8HuCReB3yXUXAItMheMKVrT/r
	 5r/tU7+lHJiUAh2CCRUYuACsbHbpkpilNgm7CH31Ldtbf9aIwvtGeuiFODQuajMsC4zJB
	 Yw4vFLejsxEtoRdBZcwvVC7+ul2E5LadsSpKF4HE2RtRBzltoQZNiT0TuHi78wgz3Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oq0cFslC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5808D606A31A;
	Wed, 23 Dec 2026 04:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oq0cFslC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC2501F000D9;
	Wed, 23 Dec 2026 04:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998627;
	bh=55o/jvDOfseJVXHkJu9GGOs8kfZU7K6cjvOdKXG0icE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oq0cFslCxkFOvXgr0MIhbotFxCmBPGvw9K/rE+fNCDo6hAiJEUz60oAP86Vq73alg
	 xSvsHaOmDF6pnDi7gPYFi25MhXOorjKQdC07QjSUronOPqIIx1An96vCTB0Rj+rhCc
	 uWw9hijxePlVHmt2z+lyR08ADu3qMX5urddRDBVHcpDhFJ2y5Djz4X9wpoQ7k+llk/
	 /9SaVjDKYwpjpOd03xGUbak0wQG6cIdcFC1n1ZGAmDIGCUSp+sGLU8DUbjyKQSfBET
	 d9HHCiNbafwv5/XTw7sB3lPvKlruEe9DxztAPR2WEUW8PwTsr8OK77+iGdDqAkSJBx
	 +Rj5Tg3y0UYDw==
Message-ID: <sashiko-outbox-285432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 07/86] KVM: arm64: pvm: Preserve the virtual PSTATE
 mode across guest runs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-8-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-8-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:03:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] KVM: arm64: pvm_to_phys_pstate() leaves non-DAIF SPSR_EL1 bits
  unsanitized
- [Low] KVM: arm64: pvm: kvm_write_guest_pstate() defeats EL2h
  illegal-mode guard
--

commit 871326fab50a116c8fa1d797278dcde5870863b0
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Preserve the virtual PSTATE mode across guest runs

This commit adds helpers to keep the virtual PSTATE mode in the vCPU context
while substituting EL0t when writing SPSR_EL1 in PVM mode, clearing BTYPE in
both directions, and updates the hyp SPSR accessors to use them.

> diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/as=
m/kvm_emulate.h
> index 334211b8b2ee4..4d9b4924b516c 100644
> --- a/arch/arm64/include/asm/kvm_emulate.h
> +++ b/arch/arm64/include/asm/kvm_emulate.h
> @@ -169,6 +169,45 @@ static __always_inline __u32 *vcpu_fpcr(struct kvm_v=
cpu *vcpu)
>  	return &vcpu->arch.ctxt.fp_regs.fpcr;
>  }
> =20
> +/* Keep the virtual mode in memory, never in the EL0 target. */
> +#define PVM_PSTATE_VIRT_MASK	(PSR_MODE_MASK | PSR_MODE32_BIT)
> +
> +/* A branch can set BTYPE on the host even though PVM hides FEAT_BTI. */
> +static __always_inline u64 pvm_sanitize_pstate(u64 pstate)
> +{
> +	return pstate & ~PSR_BTYPE_MASK;
> +}

[ ... ]

> +static __always_inline unsigned long pvm_to_phys_pstate(unsigned long vi=
rt)
> +{
> +	return (pvm_sanitize_pstate(virt) & ~PVM_PSTATE_VIRT_MASK) | PSR_MODE_E=
L0t;
> +}

[Severity: Low]
Can any of the remaining unsanitized SPSR_EL1 fields (such as ALLINT, PM,
EXLOCK, PACM, UINJ, PAN, UAO, TCO, or RES0 bits) take effect at physical
EL0 or alter host exception, NMI, profiling, or EL1-to-EL0 ERET behavior on
CPUs implementing those extensions?

This rests on an architecture detail this review could not confirm from the
kernel source.  Even with DAIF_MASK added in commit "KVM: arm64: pvm: Keep
guest DAIF masks in the vCPU context", pvm_to_phys_pstate() leaves all
other SPSR_EL1 bits untouched, unlike valid_native_regs().

If any of those bits have an effect across the EL1-to-EL0 ERET,
unprivileged /dev/kvm userspace via set_core_reg() or a PVM guest could
program them directly into physical SPSR_EL1.  Sanitizing them in
pvm_to_phys_pstate() similarly to valid_native_regs() would prevent that.

[ ... ]

> diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/=
hyp/include/hyp/sysreg-sr.h
> index c382848d31947..a0fa1f475561b 100644
> --- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
> +++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
> @@ -336,7 +336,7 @@ static inline void __sysreg_restore_el2_return_state(=
struct kvm_cpu_context *ctx
>  		pstate =3D PSR_MODE_EL2h | PSR_IL_BIT;
> =20
>  	write_sysreg_el2(ctxt->regs.pc,			SYS_ELR);
> -	write_sysreg_el2(pstate,			SYS_SPSR);
> +	kvm_write_guest_pstate(pstate);
> =20
>  	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
>  		return;

[Severity: Low]
Does calling kvm_write_guest_pstate() here defeat the PSR_MODE_EL2h |
PSR_IL_BIT illegal-mode guard in PVM mode?

In PVM mode, pvm_to_phys_pstate() strips the mode bits and substitutes
PSR_MODE_EL0t, turning PSR_MODE_EL2h | PSR_IL_BIT into PSR_MODE_EL0t |
PSR_IL_BIT in SPSR_EL1.

ERET then enters EL0t and takes ESR_ELx_EC_ILL to pvm_guest_trap instead of
hitting pvm_host_sync (ARM_EXCEPTION_IL) to abort entry with
KVM_EXIT_FAIL_ENTRY.  Normal PVM paths already restrict the mode, so this
only affects corrupted in-kernel vCPU state.

Bypassing pvm_to_phys_pstate() when the illegal-mode guard triggers would
keep the check intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D7
