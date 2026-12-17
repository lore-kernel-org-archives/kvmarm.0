Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522015;
	b=ryhgNz4tVvXV5JTt6/W11pBCs1C+q1HVCX8urrZwKRxhuxahep6HqnQmNTyS3tOxixLv
	 A77TArm6aodpZy5GxONXDyoTvMjuOLOURBgFX/IlrLmR8eVjRpVhuq7wOGKf4+0OZ93OC
	 HPosIyo5PLNPOhhxorEGp92Ik63qUjMwmaOu7hA62hq8J0NTq6sykAvc4gayglcEEsqgk
	 jAKDh5zS6kV3Or2nJ1ZPimsGrNp9IgCw0BndO3WJ04M6QsHqboo6vqyUgp8jOdYkNhgxW
	 IVgiWzLMOnLMxaseZdbPHsgIkWw1aWAUWmQRapJAW71vT5Kn+y5dt8puu+WQKa2PcEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e9OnzcMtx3b2VA5hg4sUAiD9R59yo0bUgQldzNlmvgY=;
	b=u1nUZu2GE989S3dqmsKEJZqxbVAXyfkbTmEtYZgEeeSZSkA4OAL0HcxMVWuBl73M1ePY
	 jIM2BuDDu+jele1C+dFNbyhN+OAIgdgvke7bjEkWBmMNaJpm14oEcWzCGdMIxkmY+FxjN
	 V982zVwkb4FZwUgEBsbKZFq1ZHuJ/ZY+NrNh6629SG2VGWHsnkKCQ4xfWyXKEo2UNJtj6
	 sUenCypjxGZkLIpv36ZNNsl8GsIpRbrD8H01o47sRblbTgRYg05gx9l/1KEM+dTOTjeVV
	 ckLu4nqo/J+ZWQmysNS/ZoaxkJ6et1xLuWl0XC/FOWxfjgCP8KhgwakW3L3Tlz4zQaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjCzRVhT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4DA606A31D
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 15:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjCzRVhT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F4B1F000D9;
	Thu, 17 Dec 2026 15:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522014;
	bh=e9OnzcMtx3b2VA5hg4sUAiD9R59yo0bUgQldzNlmvgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PjCzRVhTyevVqq2wW8VdzYzhOlhwi7s/SWWMCqGShqr6gmc4qSw6ypd9O8KsEPzux
	 4+Dkdj/Nq+jGJTrSz0zLcnqdr28kidQvkvngZS6NBh5VZgHskxEnpyiHnD7tWEwDJ+
	 BK18ztPVbfK+CpQ8O0J1ZEGtjh20Ojg4Nz1bpEgd3gPJ4dY/4etQvuHvamQRJPpag3
	 C1ewU78UEtZMia/+cmH+fu7RlqZYcIApuyt2rRzsUr7F2yMCdIMbzu9+HLTYSZVhzM
	 ekgG8os4FpxdHZ/G2zmGe/mbbKq7uzppsfLLs7VRgViFuBuv46N5sNuFSUjTD8qC/6
	 CpF/aOd2x+OCg==
Message-ID: <sashiko-outbox-275582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] KVM: arm64: Size the stage-2 memcaches from the IPA
 limit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Usama Arif" <usama.arif@linux.dev>, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261217152521.806062-1-usama.arif@linux.dev>
References: <20261217152521.806062-1-usama.arif@linux.dev>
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
Date: Thu, 17 Dec 2026 15:40:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: arm64: topup_mmu_memcache() capacity shrink exposes empty
  memcache
--

commit ffa51db4ab8c0b85d4a6bf965f0abec4661e636c
Author: Usama Arif <usama.arif@linux.dev>

KVM: arm64: Size the stage-2 memcaches from the IPA limit

This commit reduces the non-pKVM stage-2 memcache capacity from 40 to the
number of pages needed for one mapping at the host IPA limit, and moves
the two-level minimum from kvm_get_vtcr() into stage2_pgtable_levels().

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index b80e60157461b..6c6679fe6caba 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c

[ ... ]

> @@ -1664,7 +1674,8 @@ static int topup_mmu_memcache(struct kvm_s2_mmu *mm=
u, void *memcache)
>  	int min_pages =3D kvm_mmu_cache_min_pages(mmu);
> =20
>  	if (!is_protected_kvm_enabled())
> -		return kvm_mmu_topup_memory_cache(memcache, min_pages);
> +		return __kvm_mmu_topup_memory_cache(memcache, kvm_mmu_cache_capacity(),
> +						    min_pages);
> =20
>  	return topup_hyp_memcache(memcache, min_pages);
>  }

[Severity: High]
Can shrinking the vCPU memcache capacity here leave user_mem_abort()
allocating from an empty memcache on permission faults?

With capacity set to stage2_pgtable_levels(get_kvm_ipa_limit()) - 1, one
full-depth translation fault drains mc->nobjs to 0.  Commit "KVM: arm64:
Unconditionally top up the mmu memcache on user fault" is not in this tree,
so user_mem_abort() still skips topup_mmu_memcache() on permission faults.

In nested virtualization, if L1 replaces a read-only PMD_SIZE block in its
guest stage-2 with a PAGE_SIZE writable mapping without a TLB flush, an L2
write takes a level-2 permission fault.  kvm_s2_fault_map() then calls
kvm_pgtable_stage2_map() -> stage2_map_walk_leaf() with mc->nobjs =3D=3D 0.

kvm_mmu_memory_cache_alloc() then hits WARN_ON(!mc->nobjs), falls back to
a GFP_ATOMIC | __GFP_ACCOUNT allocation under kvm->mmu_lock, and panics
the host with BUG_ON(!p) if that allocation fails.  The prerequisite
unconditional top-up patch needs to precede this change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217152521.8060=
62-1-usama.arif@linux.dev?part=3D1
