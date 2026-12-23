Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998144;
	b=FW8XyAoghPtQhf4XfzK/enQhrrFm/gv4Uf/eml3z4N9RBj7Kis3jMPRwmj52lp9+MKOE
	 O9Y/MgwJvzhyY+PmvMYaDQmCY8NocCDuNraMyNMEVCVSeDZOFp911/v1cQRknab1cdGPX
	 1J+VJmaLCeMLLZjrB5AYao/J0aog+Nm+rpRpgxze0x7uXAD9vnuD5KTS6xfMc7A0FCGo/
	 c6vZoHzCenZdbsZdQDBEzkRpZ284lAy+aXbD1ItsYd3dA6JJv/3GqHckQ1jth/UcQw/Ry
	 nJDLPhe/ZUKmlagAgYpGGwkQ4JfsH13A+pShtnSzQYbF3QDAFE28/YrzrZ9h4BR5E4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998144;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D0pktUJj8V3r3OPIYLdxcNStCLlU+q83sUjdLBRKEhU=;
	b=s6DDj+TRFWxC2Z/D5ILe1kXAb3LEZ3zzkVFHaA3WFI7MyFqRiJbTckdnoQ+hdxndQGCp
	 5+Brve8URuMNedg5UJWKmBC4EogckV7CbSbyhRXkbpzdgwBDBXUDuBUCVlhHnMIZvKUdG
	 Cn8HJOcMU+wCuLCL1ero6OIWT/3/+5sAlY0VoGQQSBPiv9L27MF0QNVlF21NJ2gEg700T
	 TWQppj7Jtg2CnHxWNJWnJgHSrmYi6yyFHXL+UaY3k7KSYAleez0/p18Jgx4OmT9p2Jluk
	 abWx6VLGlRu9lUQ14+9gZyv+jRHF2RMA/GuEqlQe/QdmeE87Pwi8WJG55mVSUoC3+ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=liWUGF5x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C54606A31A;
	Wed, 23 Dec 2026 03:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=liWUGF5x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7AC51F000D9;
	Wed, 23 Dec 2026 03:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998144;
	bh=D0pktUJj8V3r3OPIYLdxcNStCLlU+q83sUjdLBRKEhU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=liWUGF5xQYFcmTmx/o+bQ2QqmZa6WR8I8z3FMuU30TAfe5COkMn7CE4YrwYnPSwLP
	 GHitP7cyT612rNPxgBK3n7bQdoTn/k+TAEc/3k4Of0ZGKHravs48DgzpNExwwMGPeL
	 1ebpLr8xI/T++9Z2bApEqSaB92pt+cPFqDvPpbDz/OcmfkvvZU1ZTDpn9eJOYHtwYT
	 qusePQnE88Pj028MIO9rJSRQYPhMD0u46vhoNbk4UbIG5Jnh5IQZY8ECr33ZKTGGA5
	 KMkpEn5g39L7Kg4IAUaAJOBUfVmQyku+ntN0TOnHtbM4549kZtSR1U9u4THvbkBuKU
	 z+EDzgk22Kg9g==
Message-ID: <sashiko-outbox-285422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 05/86] KVM: arm64: pvm: Use EL1 state for exception
 recovery and panic
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-6-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-6-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 03:55:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: unsanitized SPSR_EL1 on PVM panic ERET risks
  BTI/PSTATE loop
--

commit e46fb222af62146785a79b9f8d37a8fa1a70cfed
Author: Qinxiong Yang <yangqinxiong@huawei.com>

KVM: arm64: pvm: Use EL1 state for exception recovery and panic

This commit updates __kvm_unexpected_el2_exception() to use EL1 hyp
register accessors on PVM hosts, saves and restores EL1 exception state
across the panic eret via __pvm_guest_exit_restore_elr_and_panic, and
reports EL1 syndrome and fault registers in __hyp_call_panic().

> diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp=
/include/hyp/switch.h
> index 22c15e7fef0f0..4b40c0461b379 100644
> --- a/arch/arm64/kvm/hyp/include/hyp/switch.h
> +++ b/arch/arm64/kvm/hyp/include/hyp/switch.h

[ ... ]

> @@ -978,18 +979,31 @@ static __always_inline void __kvm_unexpected_el2_ex=
ception(void)
>  		addr =3D (unsigned long)&entry->insn + entry->insn;
>  		fixup =3D (unsigned long)&entry->fixup + entry->fixup;
> =20
> -		if (addr !=3D elr_el2) {
> +		if (addr !=3D elr) {
>  			entry++;
>  			continue;
>  		}
> =20
> -		write_sysreg(fixup, elr_el2);
> +		write_sysreg_el2(fixup, SYS_ELR);
>  		return;
>  	}
> =20
>  	/* Trigger a panic after restoring the hyp context. */
> -	this_cpu_ptr(&kvm_hyp_ctxt)->sys_regs[ELR_EL2] =3D elr_el2;
> -	write_sysreg(__guest_exit_restore_elr_and_panic, elr_el2);
> +	ctxt =3D this_cpu_ptr(&kvm_hyp_ctxt);
> +	ctxt->sys_regs[ELR_EL2] =3D elr;
> +
> +	if (is_pvm_mode()) {
> +		extern char __pvm_guest_exit_restore_elr_and_panic[];
> +
> +		/* ERET to the panic path makes the EL1 exception state UNKNOWN. */
> +		ctxt->sys_regs[SPSR_EL2] =3D read_sysreg_el2(SYS_SPSR);
> +		ctxt->sys_regs[ESR_EL2] =3D read_sysreg_el2(SYS_ESR);
> +		ctxt->sys_regs[FAR_EL2] =3D read_sysreg_el2(SYS_FAR);
> +		write_sysreg_el2(__pvm_guest_exit_restore_elr_and_panic, SYS_ELR);
> +		return;
> +	}
> +
> +	write_sysreg_el2(__guest_exit_restore_elr_and_panic, SYS_ELR);
>  }

[Severity: Medium]
Should __kvm_unexpected_el2_exception() sanitize hardware SPSR_EL1 before
returning to eret in pvm_host_sync and pvm_host_error?

__pvm_guest_exit_restore_elr_and_panic uses SYM_INNER_LABEL and has no BTI
landing pad.  Under CONFIG_ARM64_BTI_KERNEL, if SPSR_EL1.BTYPE is non-zero,
eret immediately takes another BTI fault into pvm_host_sync, clobbering
kvm_hyp_ctxt and looping until the stack overflows.

pvm_host_error also does not check SPSR_EL1.IL, so an SError with PSTATE.IL
set traps into pvm_host_sync after eret and branches to __pvm_guest_exit
with an unwound stack.  Any clear DAIF bit or set SS bit in SPSR_EL1 also
unmasks exceptions while VBAR_EL1 still points to __pvm_hyp_vector.

Since the original SPSR_EL1 is already saved in ctxt->sys_regs[SPSR_EL2],
writing a sanitized EL1h value (DAIF masked, BTYPE, IL, and SS clear) to
SYS_SPSR before returning would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D5
