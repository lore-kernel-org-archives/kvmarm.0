Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997964;
	b=gXJHubmqv0LHFgJvYcKlxeepJFefU6ATs+y93plhyHulrYsio/ej8bd6lOXcqjvUulwH
	 mn9EQ0rck2M68pfUvE0wjLBQ+Su0tzxS057I/NHjY7aXcm62saXD+PSQOUFikgLlbfMJ+
	 RQyLJhNtjD8uubDZjpVfjO2IVHWljvH38G6f/5Z0IpZRMdi8oyLLrIHdUe9Dnq3J5NTbw
	 YZCXi6BDKHXuwH096Kdmsbe7O4ai8tDYrKpbITFPDStMF/+xuq/6QNalvhYeHGJvE3p9e
	 QZPcJh/gqAUJNscThj1YcPr0r+rBYFZfEy+kVzAONnlpC1xOht0kA122Bz+qXzuy2lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997964;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pZ61e//5DkubFw4ibHkanLz9fcUvYhpLGUR3Q8iNB84=;
	b=R6kkWIkZQ+trqBUlrSM5wnQB8H4DUCC9pbiPOmY09SToI4ZmgGDtvU8dNmJRIF3DyB/Z
	 BQLixNw9k+8Jgjxak2TDYHNqZT5mDsrOSwtCcLkZ1TNr7TH9MoXEDeYz+E26i/Pu7lh9U
	 Ui1Tt6j76OEKovYDytUzP//8BCdxg7QD3tR+yF2HrwQNmB+SlVUefbAHOgYEqZCbDvi+A
	 I5saG+k0Mf4tM12xaddzfdn/IWdNYtpWPEoho3GMftVmIDXmK4m4EJu1NasWfVtS9Urjk
	 V3YPR8cKYQHupE3SNvhjXFaALILzPTJhR9PX4aUZ7IJpwJbYeFkWcQzKjpKnWtfPaUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fj4WFueg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9016B606A31A;
	Wed, 23 Dec 2026 03:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fj4WFueg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F358E1F000D9;
	Wed, 23 Dec 2026 03:52:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797997964;
	bh=pZ61e//5DkubFw4ibHkanLz9fcUvYhpLGUR3Q8iNB84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fj4WFueg2DadnpLESAOYGZFWq7Qu9D47Z7x5DhRk9L6lmoUJSS+uzV+Gb5oZtfC3w
	 fouNYTxjY21nqOyAKDsqK7zOtfmZPvKhxQRNkcsnBkfoJNa1PgHSygxa1r55o9QFPW
	 uzJV5D08zQcaEkWb0JlyCZcDBsT2EFwoW5w51RgVPoQmmEwGOZ/FGw3DztXDQhpxkm
	 S15ioxVT7XYkzVQ/0sH5BtRhusy0UfIPsdfI3S4JkbGsmmwaZov8/rSEYdsPdWR7R1
	 JeP3vD2XvBhehdFTlAxhN1E/+U+iwG7CWFgEhVbGemltalOBvxl8MObkAw5caloZg/
	 i7v27RQu7kgSg==
Message-ID: <sashiko-outbox-285409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 09/86] KVM: arm64: pvm: Keep guest DAIF masks in the
 vCPU context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-10-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-10-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 03:52:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: pvm_to_phys_pstate() leaves ALLINT and other SPSR
  bits unmasked
--

commit 3b6f2d812553a01731bbd53708d731f86d0860c0
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Keep guest DAIF masks in the vCPU context

This commit adds DAIF_MASK to PVM_PSTATE_VIRT_MASK so that guest DAIF
bits remain in the vCPU context and are cleared in hardware SPSR_EL1
before returning to EL0t.

> diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/as=
m/kvm_emulate.h
> index 4d9b4924b516c..55cde989e3c0d 100644
> --- a/arch/arm64/include/asm/kvm_emulate.h
> +++ b/arch/arm64/include/asm/kvm_emulate.h
> @@ -169,8 +169,12 @@ static __always_inline __u32 *vcpu_fpcr(struct kvm_v=
cpu *vcpu)
>  	return &vcpu->arch.ctxt.fp_regs.fpcr;
>  }
> =20
> -/* Keep the virtual mode in memory, never in the EL0 target. */
> -#define PVM_PSTATE_VIRT_MASK	(PSR_MODE_MASK | PSR_MODE32_BIT)
> +/*
> + * Both guest modes run at EL0, where DAIF can mask exceptions targeted
> + * at the host's EL1. Keep the virtual mode and DAIF in the vCPU context
> + * and return to EL0t with DAIF cleared.
> + */
> +#define PVM_PSTATE_VIRT_MASK	(PSR_MODE_MASK | PSR_MODE32_BIT | DAIF_MASK)
> =20
>  /* A branch can set BTYPE on the host even though PVM hides FEAT_BTI. */
>  static __always_inline u64 pvm_sanitize_pstate(u64 pstate)

[Severity: Low]
On CPUs with FEAT_NMI, FEAT_EBEP/FEAT_SEBEP, FEAT_GCS, FEAT_PAuth_LR, or
FEAT_UINJ, can loading hardware SPSR_EL1 with ALLINT or PM set on ERET to
EL0t mask host EL1 interrupts or PMU exceptions, or can EXLOCK, PACM,
UINJ, PAN, UAO, or RES0 bits cause unexpected exception behavior?

This rests on an architectural detail not confirmed in the kernel source.
If so, KVM_SET_ONE_REG on regs.pstate lets userspace pass these bits into
SPSR_EL1, since set_core_reg() only checks the mode bits and
pvm_to_phys_pstate() only clears PVM_PSTATE_VIRT_MASK and PSR_BTYPE_MASK.

For comparison, valid_native_regs() in arch/arm64/kernel/ptrace.c strips
SPSR_EL1_AARCH64_RES0_BITS (ALLINT, PAN, UAO, bits 63:32, and RES0
ranges) before returning to EL0.  If any of these bits can affect host
exception handling, consider clearing them in pvm_to_phys_pstate().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D9
