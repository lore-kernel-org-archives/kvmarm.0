Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178892;
	b=Srw+h/WDfTf86JgXCnhIeXI3ps834z8q6h1VrC2rZEc4HNEEJicfdXQlq0K9uauqhfE1
	 JO45xzBDEnu53Kq8Ojw10YwgHeiWQcnQVmR9Mi0myH51fa7yzEEAPWs07ptaT3cKS4hJX
	 zOJjjg+F7okuNNx5uvRAGRH2ca4ZwgfATMcNDF2PU7gc/87Ob/fUogBnrqCb7CunXIOrD
	 WIu7XMhZJWYHdH5y/r9feMvRQtvnsVJUeOP7Syuc9JqHsNyQE9yOZi9H2QM3B+QSajqxP
	 ZopZE71zYuC2syehkkkrKSC2coD1uAXx1S/TKnLlxhkM2DkrGQ9rn+x4/CYpw1BzA7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178892;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jMtR4nJDJF9hNoSdkqMVEJyMvpDE3h6zp4rsRKLPXs0=;
	b=v1piMYOuZrfjKHceJ2Q4QJuZ/UtSX/PsjC+1sTBfQcPr9OHIVqSFoA1eEZ0LMG5jPBdZ
	 uB0ahljYGXIg9twr1w1k/a3B5LNNzS5u8VpNmnLA37wpO2KVwXnF/+iI5bS1ZzmD8jBm2
	 OOA6tdQYH8LxmgD+b3BqaX/auNaM+dZK4DYdQyf7MaJarv0AFsMX9uvSsWD7vMS3gOwYD
	 po4yBN5AZiOIam8sMtfHZPyuGwHymAVZSUA8cNMF5p1xqT62j86p/Bko1C0nzIrouYsVO
	 pFACCBnpAhxueMj55QSlHtk3m/NA826uz48qtUyg46WZETQsrIwY4k1/cmnlhTGdTmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRD0bEpo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A99606A327
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 02:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRD0bEpo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2E791F00919;
	Wed,  2 Dec 2026 02:34:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796178891;
	bh=jMtR4nJDJF9hNoSdkqMVEJyMvpDE3h6zp4rsRKLPXs0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aRD0bEpo8GwuTYmxn1ow1mJbLpcq2Uyx8Au02XTkNdd273kZbP/q86u9rPWyhD2JT
	 3dtcMMIIqt+zeMGOJ75bFRJFMHhyaVCOLeh54ga4CzBZBZPuWokzKqnZWK0wguFgVh
	 Q816o74T3YlSbtM2IWlP/dDMdPa68w8f3gqLaMjSXO6y0vOtllkcr+p5Z0GLPi/Dka
	 uAAlaCpN0MNKqPKaIYSkQFYfkl+/1QTLmpbUQyyWdccwYnqk5Ou4M5LKBzd9I+AqI2
	 3DyRoHuwAdHKqK9blnZDHPbhpCWJeNrIzgHwJ3PTXkRsRunc/M4Xg8u+WxkqC4bndT
	 CsrnliEcUTkYQ==
Message-ID: <sashiko-outbox-244690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 30/43] arm64: Support runtime folding of the pmd
 level
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: "Ryan Roberts" <ryan.roberts@arm.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Nick
 Piggin" <npiggin@gmail.com>, "Peter Zijlstra" <peterz@infradead.org>, "Marc
 Zyngier" <maz@kernel.org>, "Oliver Upton" <oupton@kernel.org>, "Fuad Tabba" <fuad.tabba@linux.dev>, "Joey
 Gouly" <joey.gouly@arm.com>, "Steffen Eiden" <seiden@linux.ibm.com>, "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Zenghui Yu" <yuzenghui@huawei.com>, linux-mm@kvack.org, kvmarm@lists.linux.dev
In-Reply-To: <20261201015240.1017259-31-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
 <20261201015240.1017259-31-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 02:34:50 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: mm: pud_bad() always returns false on 64K-page 3-level
  page tables
- [Low] arm64: mm: pmd_free() and __pmd_free_tlb() call virt_to_ptdesc()
  when folded
--

commit 9faa9f281977facf401ec8fc439354baf39f91d3
Author: Ryan Roberts <ryan.roberts@arm.com>

arm64: Support runtime folding of the pmd level

This commit adds pgtable_l3_enabled() and updates the page table manipulati=
on
helpers, KVM stage-2 VMA size resolution, hugetlb, fixmap, KPTI, and ptdump
to support runtime folding of the PMD level.

> diff --git a/arch/arm64/include/asm/pgalloc.h b/arch/arm64/include/asm/pg=
alloc.h
> index 1b4509d3382c6..c79c7f43234b9 100644
> --- a/arch/arm64/include/asm/pgalloc.h
> +++ b/arch/arm64/include/asm/pgalloc.h
[ ... ]
> @@ -33,6 +35,17 @@ static inline void pud_populate(struct mm_struct *mm, =
pud_t *pudp, pmd_t *pmdp)
>  	pudval |=3D (mm =3D=3D &init_mm) ? PUD_TABLE_UXN : PUD_TABLE_PXN;
>  	__pud_populate(pudp, __pa(pmdp), pudval);
>  }
> +
> +static inline void pmd_free(struct mm_struct *mm, pmd_t *pmd)
> +{
> +	struct ptdesc *ptdesc =3D virt_to_ptdesc(pmd);
> +
> +	if (!pgtable_l3_enabled())
> +		return;
> +
> +	BUG_ON((unsigned long)pmd & (PAGE_SIZE-1));
> +	pagetable_dtor_free(ptdesc);
> +}

[Severity: Low]
Should virt_to_ptdesc() be evaluated after checking pgtable_l3_enabled() he=
re
and in __pmd_free_tlb()?

When the PMD level is folded at runtime and CONFIG_DEBUG_VIRTUAL is enabled,
calling virt_to_ptdesc() before the early return runs __virt_to_phys(), whi=
ch
triggers a warning if pmd is a folded pointer into swapper_pg_dir in the
kernel image (such as via kasan_remove_zero_shadow() -> kasan_free_pmd()).

> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pg=
table.h
> index a474c9fb485ad..c625fe7f84526 100644
> --- a/arch/arm64/include/asm/pgtable.h
> +++ b/arch/arm64/include/asm/pgtable.h
> @@ -760,12 +760,14 @@ static inline int pmd_trans_huge(pmd_t pmd)
>  }
>  #endif /* CONFIG_TRANSPARENT_HUGEPAGE */
> =20
> -#if defined(CONFIG_ARM64_64K_PAGES) || CONFIG_PGTABLE_LEVELS < 3
> -static inline bool pud_table(pud_t pud) { return true; }
> -#else
> -#define pud_table(pud)		((pud_val(pud) & PUD_TYPE_MASK) =3D=3D \
> -				 PUD_TYPE_TABLE)
> -#endif
> +static inline bool pgtable_l3_enabled(void);
> +
> +static inline bool pud_table(pud_t pud)
> +{
> +	if (PAGE_SIZE =3D=3D SZ_64K || !pgtable_l3_enabled())
> +		return true;
> +	return (pud_val(pud) & PUD_TYPE_MASK) =3D=3D PUD_TYPE_TABLE;
> +}
[ ... ]
> @@ -824,22 +824,29 @@ static inline unsigned long pmd_page_vaddr(pmd_t pm=
d)
> =20
>  #if CONFIG_PGTABLE_LEVELS > 2
> =20
> -#define pud_none(pud)		(!pud_val(pud))
> -#define pud_bad(pud)		((pud_val(pud) & PUD_TYPE_MASK) !=3D \
> -				 PUD_TYPE_TABLE)
> -#define pud_present(pud)	pte_present(pud_pte(pud))
> -#ifndef __PAGETABLE_PMD_FOLDED
> +static __always_inline bool pgtable_l3_enabled(void)
> +{
> +	return true;
> +}
> +
> +static inline bool mm_pmd_folded(const struct mm_struct *mm)
> +{
> +	return !pgtable_l3_enabled();
> +}
> +#define mm_pmd_folded  mm_pmd_folded
> +
> +#define pud_none(pud)		(pgtable_l3_enabled() && !pud_val(pud))
> +#define pud_bad(pud)		(pgtable_l3_enabled() && !pud_table(pud))

[Severity: Medium]
Does redefining pud_bad() in terms of !pud_table() cause pud_bad() to always
return false on 64K-page 3-level page tables?

Because pud_table() unconditionally returns true when PAGE_SIZE =3D=3D SZ_6=
4K,
this reverts commit bfb1d2b9021c ("arm64/mm: Check PUD_TYPE_TABLE in
pud_bad()"), preventing bad-PUD detection when 3 levels are active with 64K
pages and triggering WARN_ON(!pud_bad(pud_mkhuge(pud))) in pud_basic_tests()
under CONFIG_DEBUG_VM_PGTABLE.  Checking (pud_val(pud) & PUD_TYPE_MASK) !=3D
PUD_TYPE_TABLE directly when pgtable_l3_enabled() is true, matching p4d_bad=
()
and pgd_bad(), would preserve the check on 64K pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201015240.1017=
259-1-ericcurtin17@gmail.com?part=3D30
