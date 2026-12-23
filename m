Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999726;
	b=xy9MHiRwwt4y7ewxFNfXwlLd6jUTqAMyu5imTlHnKisrPFO+8bjNnbWMwyQKnS1NwcgT
	 Gndw4O4huN+/wFY7P1ztWVuJezLVheHbtblhepzNqCd+cq1gNnC4q1cfkoS+vHkZAIO13
	 Umj5T3F4bkpYjDVQ7+DYJrbZLAF8/E001NFd0JF+W+oD+YjDpHw6rgGBuFV2YwH40rSCz
	 K7UtHYavGM7aOJsxt8REF0Cpoiw2laT2ZFnLThA0CoSNeDGZeCDZdAV42wQJH9J9q6ZmP
	 zIDHBBZZ2ew/DRdyCK0m5CHO2D0KCLYvLBINgq9bf3fxcW4Zn2NMGuc8EwtViK55PYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999726;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I5asOhpX/QNA4Tj7ntjalrYyM3+TBYF4Ar+rN52RiQk=;
	b=BKKMdP8tfcPtW7PbMBNkj2nkZhuUYuR5yLePgECy+lb16svDee5hr7zDsjMYlci07HJc
	 GlESAplagIsZS+juy7E8PaRJxy2fe5h27Jnub/Ypqrw3Gwtk6KUNuGBDeTMicyMeHQGy6
	 paokup7J9e/ZiJAQWA5aZ8GYbRzIrxwE4vl4oP9tzCD4tlHnHwwk/RreCPrIFM3gxf6FF
	 Hd4fti6+9bqNFgDrQz15fCnhEsi+TclshtvXSYaagp7NJFdchvfVwLysiWPpPbhxFtECC
	 TQcumFFsAPFJCxaKA22pW/TesccnrdzvO622/nYRuCT4dQgGL0a5q1EeJWbtxD91ATg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvLDhXig;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CFD606A339;
	Wed, 23 Dec 2026 04:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvLDhXig
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0748C1F000D9;
	Wed, 23 Dec 2026 04:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999726;
	bh=I5asOhpX/QNA4Tj7ntjalrYyM3+TBYF4Ar+rN52RiQk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QvLDhXig04FsqWQA48JEPSwA70H6fDW1ElT19swgRFUy/C8hZizjWxP/my54IoJZe
	 6QCc8xBs5KeKi12JJ5AZhddNVPLcJF+1Lh2qidNOlF+bKVvdCfLfsiruJGsqHo8Dq8
	 vgWZFaqOvsKPvtJq6R9ErW4OniDeMOfRVzGVXac54wb6QYN7DTUb+DSHsWWrflwcKu
	 yyyumJ2XBb8xK5J0G4s6y4XDgRiGuLM39laV/tS4g3EB9jkTnUHT0KS6tczOAMsO0I
	 MLbs+G1bvXxRamxCrWcGzTw6HJZebjBxraVnmUO/gYTKpBX35XtVCDxl1Yt34d8BrC
	 UrMFz3vcr1vnw==
Message-ID: <sashiko-outbox-285480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 44/86] KVM: arm64: pvm: Decouple shadow page table
 geometry from IPA size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-45-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-45-jiangkunkun@huawei.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: 48-bit PVM teardown amplifies empty-PGD walks
--

commit a876088d6931fca97694acf41fbaf4fc746b2629
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Decouple shadow page table geometry from IPA size

This commit sets PVM shadow page tables to a 48-bit input size starting
at level 0 with 4 KiB leaves only, and updates stage-2 teardown to cover
pgt->ia_bits instead of VTCR_EL2.  It also skips stage-2 register loads
and stage-2 ptdump debugfs creation in PVM mode.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 0cebb55aed3c6..bd9f1a8968cc4 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c

[ ... ]

> @@ -1021,7 +1022,7 @@ static void stage2_destroy_range(struct kvm_pgtable=
 *pgt, phys_addr_t addr,
> =20
>  static void kvm_stage2_destroy(struct kvm_pgtable *pgt)
>  {
> -	unsigned int ia_bits =3D VTCR_EL2_IPA(pgt->mmu->vtcr);
> +	unsigned int ia_bits =3D is_pvm_mode() ? pgt->ia_bits : VTCR_EL2_IPA(pg=
t->mmu->vtcr);
> =20
>  	stage2_destroy_range(pgt, 0, BIT(ia_bits));
>  	KVM_PGT_FN(kvm_pgtable_stage2_destroy_pgd)(pgt);

[Severity: Medium]
Does passing BIT(48) here cause stage2_destroy_range() to re-walk every
empty level-0 PGD entry 512 times per shadow MMU?

In PVM mode, __kvm_pgtable_stage2_init() sets pgt->ia_bits to 48 and
pgt->start_level to 0.  On 4 KiB pages, stage2_range_addr_end() steps
through [0, 256 TiB) in fixed 1 GiB chunks, calling
kvm_pgtable_stage2_destroy_range() and cond_resched() 262,144 times.

When a 512 GiB level-0 entry is empty, the inner walk skips past it, but
stage2_destroy_range() discards that skip and only advances by 1 GiB,
re-entering the same empty slot.  On every PVM VM teardown this adds
significant latency across all shadow MMUs destroyed for the VM.

Using a stride that matches the top-level granule (or skipping empty
level-0 entries) would avoid the redundant walks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D44
