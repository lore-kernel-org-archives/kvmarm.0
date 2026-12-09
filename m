Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797513;
	b=jj2DW+Wr7LVIpMXQjwygkp+JLjwDrl8nFIoXrbjFaHgLgXksZYbXYoRQBI3KXpAXtfkj
	 VF7Lh7r8bqQ16gEis7Zbd30GsvymXziBPncz/Tza3/N5ED3PgTpryFPT8zlTkAh2C7FZu
	 thjIzkZVz0gof5k8BRXCqzyBHRKyIYwR6K6M2ncMDDAlhryBXtHSVzI3urMGbejPctBdq
	 cuLGOd9nALZKsojUDLgsf7TPxmupUbChA71lFOvUTp9P/5qp0qM8oQweG1YjjmNjlCXX7
	 QF34F7ow6PrkSF/0aRVcO0fmsxR11kumrtPHuB6CeLrV2CYy9euXZR8mIeYQtckqtAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797513;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PfCT5OFFSck+b9fnRxRHCdssYqFqIQKZg5mzI01qpJ0=;
	b=1VddNwXSP9EehrbhGemLbbCDRlWUBtPzHno3KI1cwiW7Hr4hnaIW1o9Ri4i+Z8UG/Ahj
	 VueBjz9OxdnzGOq9Y+y5TXlbAAKBMPfEX0kFAgyx4oAZ15CMAWkGsiiWdsdXLWjoJQBSz
	 du+iLRiwrHGlsFFKrLkQhe43I0d0QVQNaI8D9UMmKYinJcHpz0jcWo98zxbq0a1n8AINe
	 57TfEj63CaTuBW9FMeLf+JZojL2rYHKryZsjWXO8chsvyiYFNb8h66GIzJOz5EFTS0iaZ
	 ynGT9MKEn64+GTaMMyzkwVWGW+LDPK72Ng7ixMYABOnI+S9fJ8XFeR0ETK73tw7r/rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJzbLDSg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7065606A31D
	for <kvmarm@lists.linux.dev>; Wed,  9 Dec 2026 06:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJzbLDSg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2774D1F00936;
	Wed,  9 Dec 2026 06:25:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797513;
	bh=PfCT5OFFSck+b9fnRxRHCdssYqFqIQKZg5mzI01qpJ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GJzbLDSgNBG5RKJ9VAgG/wogFy2SrtJBoeNY/+d5BcygithpTiZwafjYXgZxlVE2F
	 rEYcms1xZwJoBd7X9ULr8DHYjvUpHoxSULhD70G8fToW8cHtE8EtEDkqjAXVguGp8z
	 abHpY7RQUgAa00ketBsXN5CaCTkwy9MR0VGmX8/hQEojIAhadzqahKY1IbX21QcOp9
	 57zPgR8xuT/H7vpfrdh4R56bFNuwuBFUrv2UWYrUMJK1bt8nZ1PwCJT2RjM/tw8YMC
	 xU6yWl7xhdJ7j8Ur1t9MGC+nQL8jJGqBurlSkXcAOQCxtV/0WRon1wYOsJdmoXgo4q
	 ELD7kiv51QNDQ==
Message-ID: <sashiko-outbox-258119@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] KVM: arm64: Save/Restore guest DISR_EL1 whenever
 the host has RAS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minhang Zhang" <sesame_h@qq.com>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261209-kvmarm-resend-v2-20261208-v3-2-ff55f7fc1709@qq.com>
References: <20261209-kvmarm-resend-v2-20261208-v3-0-ff55f7fc1709@qq.com>
 <20261209-kvmarm-resend-v2-20261208-v3-2-ff55f7fc1709@qq.com>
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
Date: Wed, 09 Dec 2026 06:25:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: host_has_ras() loads .hyp.bss on every world
  switch
--

commit 142d9bda3b05c0c9119fac71673a3d1068ab742e
Author: Minhang Zhang <zhangminhang@kylinos.cn>

KVM: arm64: Save/Restore guest DISR_EL1 whenever the host has RAS

This commit replaces the ARM64_HAS_RAS_EXTN check in the EL2 return-state
save/restore paths and ctxt_has_ras() with host_has_ras(), reading
id_aa64pfr0_el1_sys_val populated in kvm_arm_init() so VHE can access it.

> diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/=
hyp/include/hyp/sysreg-sr.h
> index 4a008c8a696ba..3f3bc0af09d62 100644
> --- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
> +++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
> @@ -117,11 +117,30 @@ static inline bool ctxt_has_s1poe(struct kvm_cpu_co=
ntext *ctxt)
>  	return kvm_has_s1poe(kern_hyp_va(vcpu->kvm));
>  }
> =20
> +/*
> + * Whether the host implements RAS is a property of the hardware, not of
> + * CONFIG_ARM64_RAS_EXTN: ARM64_HAS_RAS_EXTN is only registered when that
> + * config is enabled, yet HCR_EL2.AMO is set unconditionally, so VDISR_E=
L2
> + * must be saved and restored whenever the host implements RAS.
> + *
> + * Read the sanitised ID_AA64PFR0_EL1.RAS field from the copy populated
> + * at KVM init time. VHE cannot call read_sanitised_ftr_reg() from the
> + * world-switch path: the cpufeature lookup is neither cheap nor safe to
> + * instrument while running with the KVM EL2 vector installed.
> + */
> +static inline bool host_has_ras(void)
> +{
> +	u64 pfr0 =3D kvm_nvhe_sym(id_aa64pfr0_el1_sys_val);
> +
> +	return SYS_FIELD_GET(ID_AA64PFR0_EL1, RAS, pfr0) !=3D
> +		ID_AA64PFR0_EL1_RAS_NI;
> +}

[Severity: Medium]
Can host_has_ras() use a static key instead of loading id_aa64pfr0_el1_sys_=
val
from .hyp.bss on every world switch?

Replacing cpus_have_final_cap(ARM64_HAS_RAS_EXTN) turns a patched branch in=
to
a runtime data load and bitfield check twice per vCPU run in VHE and four
times in nVHE/pKVM, even when CONFIG_ARM64_RAS_EXTN=3Dy.

Under pKVM, mem_protect.o is linked right before sys_regs.o with no cacheli=
ne
alignment between their .bss sections, placing id_aa64pfr0_el1_sys_val next
to host_mmu.lock and host_s2_pool and exposing world switches to false
sharing during concurrent host Stage-2 faults or memory transitions.

Reading kvm_nvhe_sym(id_aa64pfr0_el1_sys_val) from VHE hyp code also crosses
the VHE/nVHE symbol boundary and splits its initialization out of
kvm_hyp_init_symbols().

A DEFINE_STATIC_KEY_FALSE enabled in kvm_arm_init() and exported via
KVM_NVHE_ALIAS (like vgic_v3_has_v2_compat or broken_cntvoff_key) would keep
the world-switch check a patched branch, avoid .hyp.bss false sharing, and
unify the host-RAS checks in pkvm_vcpu_reset_hcr() and vcpu_set_hcr().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-kvmarm-res=
end-v2-20261208-v3-0-ff55f7fc1709@qq.com?part=3D2
