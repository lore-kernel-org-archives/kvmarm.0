Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272797;
	b=ghF1PolIeoedPl3S6xIJhlpDIsTX9mXyinFaIjNHWJV9yYIsVd2KpLtBbVrhowSBJBZd
	 lB3Bvbiu8AfpVWj1RCELzZzGtzlXnfcnrMM4KbF0jIVeVJblzrlk44fNQ6GVyOxWDD5Iz
	 WnF9JVheuXQonYBhOYL9QIMWmxxBFm6a91RoR375NLiHjUD8r7P7gsB2g9o8A+isa9yhr
	 KaCkqcelLL7XwDeYC2iMsBaifCxO7Y1iHgmvsJbKnhlP2pw8PrhS7nbWzM1ValnCsBUHG
	 hH4ouf3qyd30lGlw7UPuuqgO3TJkntKuQsFjOXgczKxXNnESniFSyue5kE6tghPBVbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XhIQOtzQUyHuR1vcy6uUKd2V3UMu0fqljihFl7XdGuE=;
	b=bBNSEsy/qyltYDovSqIbniC2zayB896m/ZpL9cJV+9IpbPNeAptxU/LgO6w3uLdQRbW4
	 ab15PHAzTm0S4yV6jqArK8LfkINLM1/0W9LaqlMkGb6mq4LiKJ4iO4xlw3Ryp02b2sMo9
	 gMWiMY4kYE0G3Tjidm9vvNZde9tr4u5VXp2UwBPHk8isn/RsJLPnCHaLoc2XuHCB1f9vT
	 M9itZHFRQLgbYs2ymTuuVd2Nj8NMz0kVQFheTWCqczoJZvy+F2lbEj5Y9opMBeMj/i8hc
	 8yiVbqlMdSRikUEXQVa7Jg6HGqRXw2fAkiUyesdPPd+bSiMExoj/jh22OefniMwhqPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M/OuHODZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4290C606A31A;
	Sat, 26 Dec 2026 08:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/OuHODZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0B8B1F000D9;
	Sat, 26 Dec 2026 08:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798272797;
	bh=XhIQOtzQUyHuR1vcy6uUKd2V3UMu0fqljihFl7XdGuE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M/OuHODZFV295CaXri5oQRy9G9x3HERdJHfXQqR9yi/86TmhLCqia+bforsTen47X
	 LzLNV3G265RLVGZr5SgQzgkgPB1CUNkBmPU9q/soP8+rBPKITI2ckBSuptmWeKKFfA
	 MwrXo/fbVZ/24Z41MQoWxlDJ5eonRiAwTLJOEdkddQTh89LuGz+PDieU+SlK0+uBxH
	 fxHzElhyg8S1xxJ/SV7HhZ7K4FyEunYXyU2HWCXd1Wo03SKePYXfCAEvCcm/7vDZSg
	 l4QQRZZx84mTYv6FdCNrm2TVQG/YG6zHzZNj0/cVGOAOdqP12aWvihts2SvbFs6G2s
	 LAls8rWHBcSbg==
Message-ID: <sashiko-outbox-288721@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 03/13] KVM: arm64: Introduce a dedicated walker for
 stage2 write-protect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Zheng" <zhengtian10@huawei.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261226080223.1666764-4-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
 <20261226080223.1666764-4-zhengtian10@huawei.com>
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
Date: Sat, 26 Dec 2026 08:13:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: stage2_wrprotect_walker() strips DBM before eager
  hugepage split
--

commit 4604c188f571752e37af85ab3edc7b21660fc4b1
Author: Leonardo Bras <leo.bras@arm.com>

KVM: arm64: Introduce a dedicated walker for stage2 write-protect

This patch replaces stage2_update_leaf_attrs() in
kvm_pgtable_stage2_wrprotect() with a dedicated stage2_wrprotect_walker()
that clears S2AP[1] on leaf entries and also clears DBM on block entries
so blocks still fault for lazy hugepage splitting.

Link: https://lore.kernel.org/all/20260901171558.2674031-4-leo.bras@arm.com/

> diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
> index d568eba9e69c7..c8b242f5e32d9 100644
> --- a/arch/arm64/kvm/hyp/pgtable.c
> +++ b/arch/arm64/kvm/hyp/pgtable.c
> @@ -1325,12 +1325,34 @@ static int stage2_update_leaf_attrs(struct kvm_pg=
table *pgt, u64 addr,
>  	return 0;
>  }
> =20
> +static int stage2_wrprotect_walker(const struct kvm_pgtable_visit_ctx *c=
tx,
> +				   enum kvm_pgtable_walk_flags visit)
> +{
> +	kvm_pte_t new =3D ctx->old & ~KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W;
> +
> +	/* We remove DBM on blocks so they can fault and get split */
> +	if (ctx->level < KVM_PGTABLE_LAST_LEVEL)
> +		new &=3D ~KVM_PTE_LEAF_ATTR_HI_S2_DBM;

[Severity: Medium]
Does clearing KVM_PTE_LEAF_ATTR_HI_S2_DBM here strip write permission from
blocks before eager hugepage splitting runs?

When eager splitting is enabled, kvm_arch_commit_memory_region() calls
kvm_mmu_wp_memory_region() before kvm_mmu_split_memory_region().  When
stage2_split_walker() then splits each block, kvm_pgtable_stage2_pte_prot()
checks KVM_PTE_LEAF_ATTR_HI_S2_DBM to determine KVM_PGTABLE_PROT_W.

Because DBM was already cleared on the block, the new level-3 PTEs are
installed read-only (DBM=3D0) instead of writable-clean (DBM=3D1).  Every
written 4K page on the first dirty-logging pass then takes a stage-2 write
permission fault rather than letting hardware DBM mark it dirty.

Splitting before write-protecting would let stage2_wrprotect_walker() keep
DBM set on the split level-3 PTEs while still clearing it on any blocks
that failed to split.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226080223.1666=
764-1-zhengtian10@huawei.com?part=3D3
