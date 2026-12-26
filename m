Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273092;
	b=Qf9so5f+qwGajupyXqDHSJLvrVAiGLA3Cyky0itDfQhAhCXTfwCnbrf4T2vYXMdbAjRn
	 pEv6H7y09ClQbYu0sJHIgBHV2dvZ2olOFXhpukwPadzjGoW1gyfM/rcGdkHP4xz56fWtn
	 q/BC7kz4P9Wh9nqadbkT1NyEYje/A9bOe65TGbP0zkAzwzPa7V6/BwOm06znpb40DL7uX
	 0Bcy6U7pB1YluVy54She0Zy2YKvVCdFSYWQ9am+vVaVES6Aue/P9wJI9nGQNvkTOdWOsN
	 VDS9/och5qTPntuLOopqAknj37R67xQsAvoeiPbkDESsiAlxdO6soDxQUlQ7skGX2Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273092;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oRRuN4QeGzPeXpcxBaiYzWblmhxnT5Iu/2WPVPFm5RM=;
	b=i4H9tBWO0rVG02gCFYfltnWrfCGdUqWIulUFgEku3eNklWeERsdtBkNkTVLBv0rkGQQ1
	 DH60Dtm28jULBIFa6WzCLdS5mh+C64qd3YIwrpMzcXx3cqZehO+OK6jbGvCd1lL1mU1V4
	 hdK3Cgr630RxqWDZLVfe0bBz/gM983LEJIpEVi/imaMwZZy/h29WYxnR0+AckumsNoAZ4
	 hfM+o3mELZfp/EjsJjSuiwIaE/5P4LUoPPI68S7MPMpAgpofe3RYbjXrBS5VAPHUUuPVg
	 807qUYx68a8RkkrcsoJudTl22oyhUaEqpdAizJx/BfNYSWhR87K86s2dqwDIsIWZIHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JolAO8Tk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6192B606A31A;
	Sat, 26 Dec 2026 08:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JolAO8Tk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08C2F1F000D9;
	Sat, 26 Dec 2026 08:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273092;
	bh=oRRuN4QeGzPeXpcxBaiYzWblmhxnT5Iu/2WPVPFm5RM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JolAO8TkFNjXlZBe7cPztBjwyOow9UaNBnAlHCBmiuPpH096eK5JcWFEuG13ntg2E
	 5RhjyuMx++bdbYk4qDonqkbzfd8ZCISyaSow1+aLlb8CNTKs9vKWuWXWduZrl6k8ot
	 4YzC5eUlrIJznJU9Yx0e53UOCEhR1BE1nxx1obRcVIAJiGLEbf5awwmlR3ki8yMmjK
	 5RXdmbHDT0ncj6Aw2RT82PFpW/o4ilVUezmY+jQ95o1i+cW81URtms8bEd+LL+W/iT
	 UjKKKrLLFaR5Ghsj2ZPbeNN/j7wJxzEPJXTqGkJMcDVERmsgQD+WJKYdZYuHgyEC+b
	 yo8wp/AACgCBw==
Message-ID: <sashiko-outbox-288727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 08/13] KVM: arm64: Handle HDBSS faults
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Zheng" <zhengtian10@huawei.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261226080223.1666764-9-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
 <20261226080223.1666764-9-zhengtian10@huawei.com>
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
Date: Sat, 26 Dec 2026 08:18:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] KVM: arm64: esr_iss2_is_hdbssf() checked without EC or FSC
  gating
- [Low] KVM: arm64: HDBSS fault interaction with EL2 AT translation and
  SEA check
--

commit 74bc1d4a7457b745320139fb935b96084838834e
Author: Eillon <yezhenyu2@huawei.com>

KVM: arm64: Handle HDBSS faults

This commit adds the esr_iss2_is_hdbssf() helper and
kvm_handle_hdbss_fault() to dispatch HDBSS faults from
kvm_handle_guest_abort().

> diff --git a/arch/arm64/include/asm/esr.h b/arch/arm64/include/asm/esr.h
> index a584f88dbaf90..1c6c323afad9d 100644
> --- a/arch/arm64/include/asm/esr.h
> +++ b/arch/arm64/include/asm/esr.h
> @@ -438,6 +438,11 @@
>  #ifndef __ASSEMBLER__
>  #include <linux/types.h>
> =20
> +static inline bool esr_iss2_is_hdbssf(unsigned long esr)
> +{
> +	return !!(ESR_ELx_ISS2(esr) & ESR_ELx_HDBSSF);
> +}

[Severity: Low]
This question rests on an arm64 architectural detail that could not be
confirmed from the kernel source: can ESR_EL2.ISS2[11] (ESR_ELx_HDBSSF)
ever be set for a non-HDBSS reason on an instruction abort
(ESR_ELx_EC_IABT_LOW) or a non-permission data abort (ESR_ELx_EC_DABT_LOW)?

kvm_handle_guest_abort() handles both instruction and data aborts and
calls esr_iss2_is_hdbssf() before checking is_iabt or
esr_fsc_is_permission_fault().  If ISS2[11] can be set on another abort,
it is routed to kvm_handle_hdbss_fault().

On hosts without HDBSS support, that hits WARN_ON_ONCE() and fails KVM_RUN
with -EFAULT.  On HDBSS hosts when vcpu->arch.hdbss.hdbss_pg is NULL, it
reads stale SYS_HDBSSPROD_EL2 from another vCPU and either loops forever
returning 1 (if FSC is OK) or clears FSC on stale state and returns -EFAULT.

[ ... ]

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index a399b24451731..c1f733d7d2a41 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c

[ ... ]

> @@ -2431,6 +2432,9 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>  	if (KVM_BUG_ON(ipa =3D=3D INVALID_GPA, kvm))
>  		return -EFAULT;
> =20
> +	if (esr_iss2_is_hdbssf(esr))
> +		return kvm_handle_hdbss_fault(vcpu);

[Severity: Low]
These two questions rest on arm64 architectural details that could not be
confirmed from the kernel source.

First, for a non-S1PTW stage-2 permission fault with ESR_EL2.ISS2.HDBSSF
set, can FAR_EL2 be invalid (ESR_ELx_FnV set) or can EL2 AT S1E1A/S1E1R
fail persistently (PAR_EL1.F set) because of the full or faulted HDBSS
state?

Before reaching kvm_flush_hdbss_buffer() or kvm_handle_guest_abort(), EL2
runs kvm_hyp_handle_memory_fault() -> __populate_fault_info() ->
__get_fault_info(), which calls __translate_far_to_hpfar() on non-S1PTW
permission faults even though kvm_handle_hdbss_fault() ignores fault_ipa.

If AT fails, __get_fault_info() returns false and
kvm_hyp_handle_memory_fault() flushes TLBs and immediately re-enters the
guest in EL2, livelocking the vCPU without draining the HDBSS buffer or
handling the fault.

Second, can a failed HDBSS access (such as an external abort on the HDBSS
buffer) ever carry an SEA FSC matching esr_abt_is_sea(esr)?  If so,
kvm_handle_guest_abort() dispatches it to kvm_handle_guest_sea() before
this check, leaving HDBSSPROD_EL2.FSC set and reporting it as a guest SEA.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226080223.1666=
764-1-zhengtian10@huawei.com?part=3D8
