Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001543;
	b=OdBZU090lkNEltt5cnpHAHDoglfYAhew3mZ3eHpnSH+gQb3+K3R0Xd0900YIY1eLC9rW
	 GFAkC3WbBSpYpju1qwyJY++zg8PjjB6B/16XsKAzwsZieZs4AUejyFn/QCz9xLZ9YCk6N
	 ubWylh6HvdIrMlk5MFVz2JCgFrKA6d07tKjh8z/Q3rt5N3tw9Clyap3iS6THL00dIZ7fQ
	 Ce3+jwqrtfBU4pOD1uhLtervFdI0NWZ+OQgKRCF5iYC7XyCZ3xlQHOI1a/sAE5Yd0Q0QT
	 tS6tgXb1xLDr1UcyfVL/f7gCu92y4Dyqnz/dGpdxCN6mnZgMmidbB58D9Ilox/lMWrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001543;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mWAe0gPZ53utFkibhTdwoep66pmFeXY0WMRIeWtPlf8=;
	b=zVe1l+GX28yr5DmPKgX1/iefJQFr4/PDdhrRfXdiq39LocX6UD5Q2WSXaRgGLmR/2OtQ
	 sP+PVVvSdXjeAzaxxDfu6RDjsB0lJW8iQUXWagP0KOh925hnJzvprqcKU9E2VT79aKAb7
	 Pax4pLacSNZAN+I3RN6kJE6RdWX13MQYNDaMD7cFh7TAwN8/C7HtlWVeWRlmv2qj8fmwt
	 5X2gQRzDegToG90TZCWK8yqQ75TP4fJ3Xa66gYAMFTcAS3/MQXBgtS0ku/KvdZszdbrbL
	 +7mNuZeedgEh2xa0UsY5YZQeopNpwtb6QBjC93sx7JRtzdMS1Qlmd2bdCreBrVJuqFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NkUR3x6r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026E5606A31A;
	Wed, 23 Dec 2026 04:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NkUR3x6r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 523601F000DA;
	Wed, 23 Dec 2026 04:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001542;
	bh=mWAe0gPZ53utFkibhTdwoep66pmFeXY0WMRIeWtPlf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NkUR3x6reebPHl6YZcTODecpRHcl1BG21PN/EBUoxkaYP+IUVbDlabXTO+GRBeh0y
	 c6T8wbwpG+6FfS02eHWXsNsyBhkF34dyKGkaBZ90CkfSQHgIpTF4aSaKp+y317TZhx
	 tpoSeePuS58I4ONRKaLzKdXRHQRXk3kPsflvyYjiQvrERymgX1p5OzukldyFm3p/iE
	 qBrJjmh8x1th1igBKiT7utsoq1tg4J3/45b1F0RlrFIT9KYENBl6DowTHy9mzr4Npw
	 bJtlOvHbKXMX1nljSYBlUJ2inhoWxyBmgeK03+eGCprVf8O20LpIvY+QFsBhphWiqY
	 z0rHTADLHYg6Q==
Message-ID: <sashiko-outbox-285535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 82/86] KVM: arm64: pvm: Skip ASID walks of proven
 global-only kernel shadows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-83-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-83-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:52:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: pvm: false sharing from unconditional
  may_have_non_global stores
--

commit 26fffa5ce6623c73d1603470cf3fac2262f29145
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Skip ASID walks of proven global-only kernel shadows

This commit adds a sticky may_have_non_global flag to struct kvm_pvm_mmu
and sets it before publishing non-global kernel shadow leaves so
kvm_pvm_unmap_shadow_asid() can skip kernel roots whose mappings are all
proven global.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index fbfc3e10cddd6..e0d4b257184fa 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -2479,6 +2479,9 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fau=
lt_desc *s2fd)
>  		if (s2fd->s1->level !=3D 3 || (s2fd->s1->desc & PTE_CONT))
>  			WRITE_ONCE(container_of(s2fd->mmu, struct kvm_pvm_mmu, mmu)->tlbi_bro=
ad,
>  				   true);
> +		if (kvm_pvm_is_kernel_va(addr) && !(prot & KVM_PGTABLE_PROT_PVM_GLOBAL=
))
> +			WRITE_ONCE(container_of(s2fd->mmu, struct kvm_pvm_mmu,
> +						mmu)->may_have_non_global, true);
>  	}
> =20
>  	ret =3D kvm_pvm_rmap_begin(s2fd->mmu, &ctx, s2fd->s1);

[Severity: Medium]
Can these unconditional WRITE_ONCE() stores to may_have_non_global cause
false sharing between vCPUs sharing a private kernel shadow?

may_have_non_global is sticky and shares a cacheline in struct kvm_pvm_mmu
with the read-mostly context key fields (used, global_only, ttbr1, tcr,
sctlr, mair, asid).  Peer vCPUs sharing that skern_mmu read those fields
on every VM entry in kvm_pvm_vcpu_select_mmu() -> pvm_context_matches().

Writing true unconditionally under read_lock(&kvm->mmu_lock) here, and
again in kvm_pvm_note_shadow_leaf() during permission-relaxation faults,
dirties that cacheline on every non-global kernel fault even after the
flag is already set.

Guarding both writes with if (!READ_ONCE(shadow->may_have_non_global))
avoids the repeated cacheline invalidations while remaining safe because
kvm_pvm_unmap_shadow_asid() reads the flag under
write_lock(&kvm->mmu_lock).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D82
