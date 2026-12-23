Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999725;
	b=BI3I9u+ph80HkVcCdOFilh9DHNonokRYa594uihYzLdBxFrraKDdluDlw1CIhmb5nN55
	 Tdqfmt9Kr3KdHny4F/uJ8TkOD6QDt5V9n97RJ/anuhvjsL+7vH1K97iLx/tkABKr6KHwq
	 1Em4RxLfi0gAoXfCftA9SdYlBbAPcD+cQikaF9HbSeQONGb2ZgM+KEgwtFXZq1PO8UV9P
	 uxqRfTQePM3OWxnJhpJWNrhbb0zn4QC/wL+XclHmwJ77Bc0GZLDGDWN3ScUy1O0+2HEEV
	 SwXSlHH9U/jzKcsyLVg+e/+CZ+hxoQjCZRb0mHBPF6zZbLfk+GoWLBBK/KjvOH995Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PCMPvyOJhCJVN2apKVECIukrwC3Vgx/+0So3ymNwBs4=;
	b=jhkMUwpLeJ7/TD1WSwIGWPSt/bIPe52Ohu8QYfo/Y8jjXzmPQAqjT1gd35tORdtln1v8
	 51wJ/ZEwnxwxuhwYWobIwKGywEhjRnQwwE7b/mud+vYFwp8j9xmzL8JG09apENAFhthDH
	 d3uJa/cw9hoZFTuM75SXPJ0a62+BX7IwiPtoxs89NwyoEZYob6G9z0H53eggbFIhU5/eP
	 JHLU5jmeUsvFMQOicGLs4vilHjaIdz/Oo8uZO4OQOySIEfmsO5EUe3k2Le8S62B118cUR
	 I2H+HrXE88XMhz7cxQIswhHdsfI02g4a1BITU/ie8J0cayjQ8tGMbp2rE5z/BplwgeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AX97lon9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4046606A31A;
	Wed, 23 Dec 2026 04:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AX97lon9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5779F1F000D9;
	Wed, 23 Dec 2026 04:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999725;
	bh=PCMPvyOJhCJVN2apKVECIukrwC3Vgx/+0So3ymNwBs4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AX97lon9r1B1Hh3akokng1K0GYc2PGxTT4w0bunxSMnml4Duu+kSeUOZQ0eNvba5c
	 i8TuMv971fyVQWq0LSFbTZ+pZIErQOvCh6Kadz9P1ZaJQAH10cKFuAeBluhSvCulOl
	 pV87XZt+/cNIbz1x9PUScQ+RXwnjHQIB9McBB/8H2FHgudFf+5N4JRPAvP+3JgJJYi
	 fDuESfVIxDO3IFDdgGPYKLi9ZYg1FyL2+vSX56lh/TnQnfmFD/7a5sZbNAfw/VsP/o
	 0Fwnkn5WIWrbxsknnEB1OsSJwStVYLPzfeI31q31Y4xTZ+2dJIuEd6KgrUl+gEannL
	 VlER9FQ3CqYcw==
Message-ID: <sashiko-outbox-285479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 46/86] KVM: arm64: pvm: Use EL1 TLB maintenance for
 shadow tables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-47-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-47-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:22:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: arm64: kvm_tlb_flush_vmid_range() loops full TLB flushes
  in PVM
- [Low] KVM: arm64: pvm_tlb_flush_all() duplicates flush_tlb_all()
--

commit 0b553ccd795fb4a2414fac422563c3cef2ebd6fb
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Use EL1 TLB maintenance for shadow tables

This commit adds PVM early returns to the VHE TLB invalidation callbacks so
they issue EL1 TLB invalidations instead of switching EL2 state.

> diff --git a/arch/arm64/kvm/hyp/vhe/tlb.c b/arch/arm64/kvm/hyp/vhe/tlb.c
> index 33ac9a8c954e9..d6ecc65fb54a2 100644
> --- a/arch/arm64/kvm/hyp/vhe/tlb.c
> +++ b/arch/arm64/kvm/hyp/vhe/tlb.c

[ ... ]

> @@ -89,11 +90,24 @@ static void exit_vmid_context(struct tlb_inv_context =
*cxt)
>  	local_irq_restore(cxt->flags);
>  }
> =20
> +static void pvm_tlb_flush_all(void)
> +{
> +	dsb(ishst);
> +	__tlbi(vmalle1is);
> +	__tlbi_sync_s1ish_kernel();
> +	isb();
> +}

[Severity: Low]
Can pvm_tlb_flush_all() call flush_tlb_all() from asm/tlbflush.h directly
instead of open-coding the same sequence?  The is_pvm_mode() branch in
__kvm_tlb_flush_vmid_ipa_nsh() similarly duplicates local_flush_tlb_all().

Reusing the helpers from asm/tlbflush.h avoids silently missing future
arm64 EL1 TLBI erratum workarounds or barrier updates.

[ ... ]

> @@ -157,6 +179,11 @@ void __kvm_tlb_flush_vmid_range(struct kvm_s2_mmu *m=
mu,
>  	struct tlb_inv_context cxt;
>  	unsigned long stride;
> =20
> +	if (is_pvm_mode()) {
> +		pvm_tlb_flush_all();
> +		return;
> +	}

[Severity: Medium]
Can kvm_tlb_flush_vmid_range() invoke pvm_tlb_flush_all() in a tight loop
for large ranges on CPUs with FEAT_TLBIRANGE?

arch/arm64/kvm/hyp/pgtable.c:kvm_tlb_flush_vmid_range() {
	if (!system_supports_tlb_range()) {
		kvm_call_hyp(__kvm_tlb_flush_vmid, mmu);
		return;
	}

	pages =3D size >> PAGE_SHIFT;
	while (pages > 0) {
		inval_pages =3D min(pages, MAX_TLBI_RANGE_PAGES);
		kvm_call_hyp(__kvm_tlb_flush_vmid_range, mmu, addr, inval_pages);
...
}

Because __kvm_tlb_flush_vmid_range() ignores start and pages in PVM mode,
flushing a memslot larger than MAX_TLBI_RANGE_PAGES (8 GiB with 4 KiB pages)
during dirty logging issues ceil(size / 8 GiB) broadcast TLBI VMALLE1IS
flushes even though the first one already invalidated all translations.

Short-circuiting kvm_tlb_flush_vmid_range() on is_pvm_mode() alongside
!system_supports_tlb_range() would collapse this to a single flush.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D46
