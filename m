Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001531;
	b=x5k3ASkyEMf2/zhXPfCHjCiFGvvK/HYyk+gIM3MJd9zng+yX+NLN0G8KZnYKmHFuUQfm
	 22TPJI1KawXc9RcO0vlIrtZ4GhzuchqRfgwQJXojZl7FcYkgyzN2M273VoMBqxGSlD+Do
	 Kltb6UgC8iNc6M5+mo2lnu1KEh9ZwpQbAocRUKcLV3FExBQ8jBCjZ2kEWUstlijiMiw5w
	 VTumEV2Y2Tcu8vNWjs8jba51Sgw6nYC7g7shneS3q9PBnwn7anfJXT+VVJjtDYCTl+qzu
	 joutgkCmujKPJWW9nwz3uqX6Yqed/fRB0MjaRrPCmVQkwiGBrqvwE6LHvL4W/VdH0dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001531;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/pw08bT0nh3zWvWcxpxrTySNB1G+c7HDgadK476KejE=;
	b=1jMdgc01bdrg3tLu3gXXndar2C0X9ELR6P1z+Po4HZwf+27/XqhZqgXX+TzSdXkXdlin
	 86GLhJuwYmqu8txUvWY6yNM3+XTAVSrUHeoRH8PkqJJCY6wYOAA/8lsNKUnEMIylSgW3F
	 6EbqsxYuLxdFamn7Ib0DsvoNPlSNrs10LXPOhiujnCwWNc35lBmaHWTtemA/BxYcmat8c
	 Kryq4cRDsUMzjZ/M4QGUJ0qqMyLuxqGGUiEdD1f/aUQIHlWhKEbqCJWlbapbMTl/iufir
	 i6+Y4yn79APpV7Dnk7mEIOQmSIVpTbZtzDBeKr+UHBoCObbDVC7v9YKsG9rJrrA80Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nApSvp9V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5D1606A31A;
	Wed, 23 Dec 2026 04:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nApSvp9V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEA601F000D9;
	Wed, 23 Dec 2026 04:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001531;
	bh=/pw08bT0nh3zWvWcxpxrTySNB1G+c7HDgadK476KejE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nApSvp9V/FZECmIInDwkGsiUJAygmAh2nAXlO6fI5o2bfo7Lilt+/dwLeAojj371t
	 XhATrMhrk2f3lgmNvu3rtplSt4DctBeTRFwOIv+JlONSdBctCiCeuKL1YawCegu3a6
	 mgXx22MIgPI8kYmYBpHjZ+0vPBkKa4fo0wTpVjsX4v5MKTjDvrtoP2dviKlh36X15I
	 eUB2yvSxJ0OHwf7lzbOOlCQgCAPCSBs3YyLNT4ZzjlnhuHQB+ZXTO6HpDOIsXd4ny9
	 veH3Frazdo+22t5wZ6RqfuTM8SqIR+F931pN5NdfDEgGJRIr/dTRuGWSTNL+nYUq+E
	 ouRLzPH9Xp4Fw==
Message-ID: <sashiko-outbox-285533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 76/86] KVM: arm64: pvm: Reduce full TLB flushes
 around TTBR switches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-77-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-77-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:52:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] KVM: arm64: __pvm_restore_stage1() restores TCR/TTBR1 without
  TLB flush
- [Low] KVM: arm64: __pvm_load_stage1() switches TTBR1/TCR before TLB
  flush
--

commit d58c23ff8d9466dbeae458c1dfecf7d731e8f7f3
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Reduce full TLB flushes around TTBR switches

This commit removes three of the four local_flush_tlb_all() calls around
guest entry and exit in __pvm_load_stage1() and __pvm_restore_stage1(),
keeping only a single flush before loading the guest TTBR0.

> diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/swi=
tch.c
> index 3129c8ee4bd8b..8183b20368af8 100644
> --- a/arch/arm64/kvm/hyp/vhe/switch.c
> +++ b/arch/arm64/kvm/hyp/vhe/switch.c
> @@ -775,8 +775,7 @@ static __always_inline void __pvm_load_stage1(struct =
kvm_vcpu *vcpu,
>  		ttbr0 =3D empty_ttbr0;
> =20
>  	/* Keep TTBR0 empty until the table layout is synchronized. */
> -	cpu_set_reserved_ttbr0();
> -	local_flush_tlb_all();
> +	cpu_set_reserved_ttbr0_nosync();
>  	write_sysreg_el2(ttbr1 | FIELD_PREP(TTBRx_EL1_ASID, asid), SYS_TTBR1);
>  	isb();
>  	write_sysreg_el2(tcr, SYS_TCR);

[Severity: Low]
Can activating a reused shadow ASID with a new kern_pgd before
local_flush_tlb_all() cause a TLB conflict abort?

This rests on an ARM64 architecture detail that could not be confirmed from
the kernel source.  With the exit and pre-TTBR1 flushes removed, local TLB
entries for a shadow ASID survive across runs, while
kvm_pvm_select_private_kernel() can swap skern_mmu under the same ASID.

Writing SYS_TTBR1 followed by isb() activates that ASID against the new
kern_pgd while host TCR_EL1 is still live, before local_flush_tlb_all()
runs.  If speculative walks or TLB lookups in this window can collide with
surviving entries for that ASID, a TLB conflict abort could occur.

> @@ -841,13 +840,10 @@ static __always_inline void __pvm_load_el0_controls=
(struct kvm_vcpu *vcpu,
>  static __always_inline void __pvm_restore_stage1(struct kvm_cpu_context =
*ctxt)
>  {
>  	cpu_set_reserved_ttbr0();
> -	local_flush_tlb_all();
> -	write_sysreg_el2(ctxt_sys_reg(ctxt, TTBR1_EL1), SYS_TTBR1);
> -	isb();
>  	write_sysreg_el2(ctxt_sys_reg(ctxt, TCR_EL1), SYS_TCR);
>  	isb();
> -	/* Remove guest restrictions before restoring the host TTBR0. */
> -	local_flush_tlb_all();
> +	/* TCR.A1 selects the host ASID before its user mappings are installed.=
 */
> +	write_sysreg_el2(ctxt_sys_reg(ctxt, TTBR1_EL1), SYS_TTBR1);
>  	write_sysreg_el2(ctxt_sys_reg(ctxt, TTBR0_EL1), SYS_TTBR0);
>  	isb();
>  }

[Severity: Low]
Is it safe to restore host TCR_EL1 and TTBR1_EL1 here without a
local_flush_tlb_all()?

This rests on two ARM64 architecture details that could not be confirmed
from the kernel source.

First, __pvm_load_stage1() changes TCR_EL1 fields (T0SZ, TBI0, TBI1, TBID0,
TBID1), and host MM code like cpu_uninstall_idmap() always flushes the local
TLB with reserved TTBR0 before changing T0SZ.  Here host TCR_EL1 is restored
while shadow_asid is still active in TTBR1_EL1 with no flush.

If the architecture allows those TCR_EL1 fields to be cached in TLB entries
or forbids changing T0SZ while entries exist for the active ASID, omitting
the flush leaves stale guest-TCR global entries or mismatched T0SZ entries
live across the switch.

Second, on non-KPTI hosts, EL1 execution under shadow kern_pgd can populate
global TLB and walk-cache entries with CnP clear, L0 APTable[0]/UXNTable
set, and a populated top PGD slot.  Unlike __cpu_replace_ttbr1(), this
switches back to swapper_pg_dir without a local tlbi vmalle1.

If switching TTBR1_EL1 back to swapper_pg_dir (with CnP set on CnP hosts,
cleared L0 restrictions, and an empty top slot) without a local flush is not
permitted, subsequent host execution could hit TLB conflict aborts or use
stale walk-cache or global entries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D76
