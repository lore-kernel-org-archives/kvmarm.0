Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486466;
	b=u7vL6XQoLf9O999HTJL1qcqOJGIPjWWUDZwfqLB5FogJuTJqbnxrQRyWQxSDLbrdWaOK
	 I64InOL1cigKRWWy/+WTE3XKa0VxTucfbfb9ayzIY+UCGtgaX+rnygBd0pQ8nu7nae+Pv
	 suNcLmqE5re6mj5+V/V7p4GlK5evqSgOz8S8yVPifSiTgQhKG4u7UxiKl5PVugt+J18Ga
	 5rHjZIcs/pk4vHRlBMOyiABlufy5e+uhWh1bgsWC7kXPMKEdn83lvHMCsEMIeGv1HQowv
	 zm7NjRrT+r2Rs3Y1uVZastOgk1eSOKcv3qscV1KM0RqhP3b6hLu54dzCGmiLoahLlaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486466;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U/+7LSOUlZ8u9i72wfMwbdUhzUmlnrscf0UcLhrQEyA=;
	b=e0+MvQllr1jP2BHFvgMZBn+jTmcuzUwaNn5kJpiXp7d7V0kV1Oy7lhyuLaaiTYvBkI/9
	 vfMO2QDqmC8hm/zwjSDfPShmCZeVVQuL9omZSVeM4zTLDeVVB+m/IzSmVFjGWo40yAhGW
	 X9exYa+4sacGUMUcAz6Shx9mMWOqRflYgtskMbhUkRA97h1pOvjO3il69HYYNDPZJnzn0
	 9XhZvFKjuZhBzYW8a/fEWuw0GQvd8GYy0ojGF+HJqXeHi6i7rqdHMgeKZQKGbjvFjKQyZ
	 8w19ww80TutLDew7k5c9H2T2BXCoAjuF6soAVQ4RnkDl7gQtRraXbhxrZSvybLOkCtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7ZIjDOR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29F0606A32F
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 05:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7ZIjDOR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CB021F01568;
	Thu, 17 Dec 2026 05:47:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486466;
	bh=U/+7LSOUlZ8u9i72wfMwbdUhzUmlnrscf0UcLhrQEyA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L7ZIjDORocl2V6P0G+DGMUAx9Qei/cdahhJ6XPSkWykcjxi66bSMcnr6Fn4p6M9Q5
	 NH6zAHP2G2zEuzwCZ+i6TzZqRfaA+1Kop0DV+spUylYlJDZ3kOo6qxONjvahBRdmlM
	 FIPRJItBFBWSuWIBCv7TBTTFp+mK7Jn6InQbTLXO3xHOouAj4jryJk8cpqGWyS8DKz
	 6yXAtu4mzragHMFl+SJf58J2lgTJWSri/HMnjlJe5Xt+5qGHQqk4UBORqMCW0Rgt6c
	 Gty34AgU94G+Vyn0IhbDpsummZ0Bsncvz7yvPb3VwbUDwSLdnf4sdBuQPdGnEO3R2T
	 4CnDMIvR5G+dw==
Message-ID: <sashiko-outbox-274528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 02/37] mm: Add an allocator for CoCo shared memory
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5lZXNoIEt1bWFyIEsuViAoQXJtKQ==?= <aneesh.kumar@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Catalin Marinas" <catalin.marinas@arm.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Joerg Roedel" <joro@8bytes.org>, "Marc Zyngier" <maz@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Robin Murphy" <robin.murphy@arm.com>, "Steven
 Price" <steven.price@arm.com>, "Sumit Semwal" <sumit.semwal@linaro.org>, "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Will Deacon" <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Rick Edgecombe" <rick.p.edgecombe@intel.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, "Wei Liu" <wei.liu@kernel.org>, "Dexuan
 Cui" <decui@microsoft.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, x86@kernel.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org, kvmarm@lists.linux.dev, "Oliver
 Upton" <oupton@kernel.org>, media-ci@linuxtv.org
In-Reply-To: <20261216053807.127524-3-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-3-aneesh.kumar@kernel.org>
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
Date: Thu, 17 Dec 2026 05:47:44 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mm: KASAN-tagged addr in cc_make_shared() leaks memory on
  arm64 CCA
- [Medium] mm: alloc_cc_shared_node() ignores caller GFP_NOFS/NOIO in
  cc_make_shared()
- [Low] mm: commit message contradicts unconditional zeroing in
  alloc_cc_shared_node()
- [Low] mm: alloc_cc_shared() lacks _noprof and alloc_hooks() profiling
  wrappers
- [Low] mm: cc_make_shared() and cc_make_private() lack might_sleep()
  and docs
--

commit fa162e3ec344b9f2fec27da0a7b7cd1ef50df107
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

mm: Add an allocator for CoCo shared memory

This commit adds alloc_cc_shared(), alloc_cc_shared_node(),
free_cc_shared(), and supporting granule and transition helpers in
mm/cc_shared.c for allocating physically contiguous CoCo shared memory.

> support. Preserve task NUMA policy for NUMA_NO_NODE. Defer requested
> zeroing until after the transition, which may modify memory contents.

[Severity: Low]
Does this description match the implementation?  alloc_cc_shared_node()
strips __GFP_ZERO and unconditionally zeroes the allocation with memset(),
matching its kernel-doc ("The entire allocation is shared and zeroed.")
even when __GFP_ZERO was not passed.

> diff --git a/mm/cc_shared.c b/mm/cc_shared.c
> new file mode 100644
> index 0000000000000..e60e2269adb61
> --- /dev/null
> +++ b/mm/cc_shared.c

[ ... ]

> +int cc_make_shared(void *addr, size_t size)
> +{
> +	int ret =3D cc_validate_transition(addr, size);
> +
> +	if (ret)
> +		return ret;
> +
> +	return set_memory_decrypted((unsigned long)addr, size >> PAGE_SHIFT);
> +}

[Severity: Medium]
Does passing a KASAN-tagged addr to set_memory_decrypted() and
set_memory_encrypted() fail and leak memory on arm64 CCA Realm guests?

Under CONFIG_KASAN_SW_TAGS or CONFIG_KASAN_HW_TAGS, page_address(page)
returns a linear-map pointer with a non-0xff top-byte tag.  On arm64,
cc_validate_transition() succeeds because virt_addr_valid() and
virt_to_page() strip the tag, but __set_memory_enc_dec() checks
__is_lm_address(addr) without stripping it and returns -EINVAL.
alloc_cc_shared_node() and free_cc_shared() then permanently leak the
compound allocation.

Under CONFIG_KASAN_HW_TAGS, hardware MTE tags written during alloc_pages()
are also not preserved across a destructive private-to-shared transition,
risking tag check faults on subsequent accesses.  Passing
(unsigned long)kasan_reset_tag(addr) in cc_make_shared() and
cc_make_private(), and accounting for MTE tags under CONFIG_KASAN_HW_TAGS,
would avoid both issues.

> +
> +int cc_make_private(void *addr, size_t size)
> +{
> +	int ret =3D cc_validate_transition(addr, size);
> +
> +	if (ret)
> +		return ret;
> +
> +	return set_memory_encrypted((unsigned long)addr, size >> PAGE_SHIFT);
> +}

[Severity: Low]
As reported by Catalin Marinas on RFC v7 [1], should cc_make_shared() and
cc_make_private() call might_sleep() and document their sleepable context
requirement?

Both call set_memory_decrypted() or set_memory_encrypted(), which take
mutexes and allocate page tables on CoCo platforms (such as
vmap_purge_lock on x86 and pgtable_split_lock on arm64).  Unlike
alloc_cc_shared_node() and free_cc_shared(), neither helper has a
might_sleep() check, so atomic-context misuse would go undetected under
CONFIG_DEBUG_ATOMIC_SLEEP on non-CoCo hosts.

[ ... ]

> +	if (nid =3D=3D NUMA_NO_NODE)
> +		page =3D alloc_pages(gfp, order);
> +	else
> +		page =3D alloc_pages_node(nid, gfp, order);

[Severity: Low]
Should alloc_cc_shared_node() and alloc_cc_shared() use _noprof variants
wrapped with alloc_hooks() in include/linux/cc_shared.h?

Calling alloc_pages() and alloc_pages_node() directly attributes all CoCo
shared allocations in /proc/allocinfo to mm/cc_shared.c rather than the
calling driver or subsystem when CONFIG_MEM_ALLOC_PROFILING is enabled.

[ ... ]

> +	if (encrypted && cc_make_shared(addr, size)) {

[Severity: Medium]
Can cc_make_shared() perform GFP_KERNEL reclaim even when the caller
passed GFP_NOIO, GFP_NOFS, or a non-reclaiming gfp mask?

set_memory_decrypted() can split large direct-map mappings with hardcoded
GFP_PGTABLE_KERNEL (for example in x86 split_large_page() and arm64
split_kernel_leaf_mapping_locked()).  Callers such as DMA pool allocations
with GFP_NOIO or DRM TTM with GFP_NOFS can then recurse into block-I/O or
filesystem reclaim while holding locks.  Wrapping cc_make_shared() with
memalloc_apply_gfp_scope(gfp) and memalloc_restore_scope(), as in
__pcpu_map_pages(), would preserve the caller's reclaim constraints.

[1] https://lore.kernel.org/r/arOlmBBWdZTi8Xre@arm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D2
