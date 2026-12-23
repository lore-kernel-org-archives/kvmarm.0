Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023945;
	b=qA8/fwmohEg0uuIyf3Hr674ahwrkZi2yW7py7DafvTlJpA2emfOb+2RUuGiLgYvI+0FD
	 tHvru8cJs8J/TDXZbXCKDojY49cQBdWwsV5rDUhpBt9UDMoc56yiztspUiUDuLutlm0jS
	 101Nf0m92EiRfhXnp3vYZtjxsxjokeng9HwZQkbhfkWB6WrVpyqNt/63KVA8pqYAr5slD
	 TdYnEXkIH2yZ2d3ZRl4U3DMybajwEimZaniuq98iw1aFYGIyIoKkbYBRi92W2IJdiRU+z
	 QLpRB8fj34YHTTTJQlQcr/UZD1QIq7x6Ecvnf386Y/pnFwl4aEFXOUV7T+tSFF4LGVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023945;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bQAWoqnhqCUbR5TbhjQJsRdsyA6OJt6jjGMeVkA428w=;
	b=DqNp9u2bNT+q9FxsdcSroFNO5HBejT54iY+pDFncS8ILT6O1MnprI24UwdXK1MHls7gq
	 olZc4GOGNjm3WonHt75JAMB4ls3h2yw24KlerupxMUrRP2x91/Z+n29faQlAFIGJnN5wm
	 3EfnvPERfdVuRWKHGJcABN46ZAdHg01lqmzB6lczrpFqoacHYMZOq5yBhnaTP2xyxqSkA
	 ii7tPLQWztQz4x98FaeVxgRHURvXrI796hog0TAoa+6G/RJiopJ0IBcII9KBCR51yvPri
	 PEPxPuV4V+SQrfgofuOlxfof/OKLZjOjt0bYX0mN6kDtjq21XGoK4CnaFrHmC4JIokA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OcOFXme3;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA1EA606A31A;
	Wed, 23 Dec 2026 11:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA1EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OcOFXme3
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3BFAA152B;
	Wed, 23 Dec 2026 03:05:41 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 76CA63F85F;
	Wed, 23 Dec 2026 03:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798023943; bh=8kSJaAgdoYEVBOzZ1bhGrczOCz48ZsSNcXDHLbEFqg0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=OcOFXme3bf4UJK5I9dEsDoZERD2FjfZ7jvsKUHmJY23hzXzeYrfIpM9v4zprwZ8mu
	 KCvMwrOf7MOxj4Lx7pHLDscIOO6OcTaBlro5nwTrlMpHiybAdh+5TBPKRGw0yNW8RZ
	 L9pwhKKfBLMSMRoeaC4s1ThQ+TUWhIF0uVlsgqfc=
Date: Wed, 23 Dec 2026 11:05:37 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: sashiko-reviews@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
	media-ci@linuxtv.org
Subject: Re: [PATCH v12 02/37] mm: Add an allocator for CoCo shared memory
Message-ID: <ayurAeiHP6nowCcH@arm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-3-aneesh.kumar@kernel.org>
 <sashiko-outbox-274528@kernel.org>
 <yq5a5wwkl6z0.fsf@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5a5wwkl6z0.fsf@kernel.org>

On Wed, Dec 23, 2026 at 02:16:43PM +0530, Aneesh Kumar K.V wrote:
> sashiko-bot@kernel.org writes:
> 
>  [ ... 41 lines skipped ... ] 
> 
> >> +int cc_make_shared(void *addr, size_t size)
> >> +{
> >> +	int ret = cc_validate_transition(addr, size);
> >> +
> >> +	if (ret)
> >> +		return ret;
> >> +
> >> +	return set_memory_decrypted((unsigned long)addr, size >> PAGE_SHIFT);
> >> +}
> >
> > [Severity: Medium]
> > Does passing a KASAN-tagged addr to set_memory_decrypted() and
> > set_memory_encrypted() fail and leak memory on arm64 CCA Realm guests?
> >
> > Under CONFIG_KASAN_SW_TAGS or CONFIG_KASAN_HW_TAGS, page_address(page)
> > returns a linear-map pointer with a non-0xff top-byte tag.  On arm64,
> > cc_validate_transition() succeeds because virt_addr_valid() and
> > virt_to_page() strip the tag, but __set_memory_enc_dec() checks
> > __is_lm_address(addr) without stripping it and returns -EINVAL.
> > alloc_cc_shared_node() and free_cc_shared() then permanently leak the
> > compound allocation.
> >
> > Under CONFIG_KASAN_HW_TAGS, hardware MTE tags written during alloc_pages()
> > are also not preserved across a destructive private-to-shared transition,
> > risking tag check faults on subsequent accesses.  Passing
> > (unsigned long)kasan_reset_tag(addr) in cc_make_shared() and
> > cc_make_private(), and accounting for MTE tags under CONFIG_KASAN_HW_TAGS,
> > would avoid both issues.
> >
> 
> TF-RMM currently hides MTE from Realm guests, so hardware-tag KASAN is
> not enabled in that configuration. However, I have not found a statement
> in the RMM specification that rules out MTE support for Realm guests.
> 
> For an implementation that supports MTE, would we need to restore
> allocation tags after a private/shared transition?
> 
> @@ -284,6 +285,9 @@ int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
>  	if (!is_realm_world())
>  		return 0;
>  
> +	/* Callers may supply a KASAN-tagged linear-map address. */
> +	addr = (unsigned long)kasan_reset_tag((void *)addr);
> +
>  	if (!__is_lm_address(addr))
>  		return -EINVAL;

Just use __tag_reset(), we do this in other places where we invoke
__is_lm_address(). Note that this is needed even without MTE if the
guest enabled KASAN_SW_TAGS.

> @@ -314,9 +318,22 @@ int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
>  	if (ret)
>  		return ret;
>  
> -	return __change_memory_common(addr, PAGE_SIZE * numpages,
> -				      __pgprot(PTE_PRESENT_VALID_KERNEL),
> -				      __pgprot(PTE_PRESENT_INVALID));
> +	ret = __change_memory_common(addr, PAGE_SIZE * numpages,
> +				     __pgprot(PTE_PRESENT_VALID_KERNEL),
> +				     __pgprot(PTE_PRESENT_INVALID));
> +	if (ret)
> +		return ret;
> +
> +	/* The transition may have destroyed the allocation tags. */
> +	if (kasan_hw_tags_enabled()) {
> +		struct page *page = virt_to_page((void *)addr);
> +		int i;
> +
> +		for (i = 0; i < numpages; i++)
> +			kasan_unpoison_range(page_address(page + i), PAGE_SIZE);
> +	}

The RMM spec doesn't explicitly exclude MTE from guests. That's just our
TF-RMM implementation. So, yeah, we need to handle it one way or
another.

The problem with shared pages is that the host can still change tags and
inject unexpected faults into the realm. So for shared pages we need to
change the memory type as well:

	if (encrypt) {
		clear_prot = PROT_NS_SHARED | PTE_ATTRINDX_MASK;
		set_prot = PTE_ATTRINDX(MT_NORMAL_TAGGED);
	} else {
		clear_prot = PTE_ATTRINDX_MASK;
		set_prot = PROT_NS_SHARED | PTE_ATTRINDX(MT_NORMAL);
	}

With this, the unpoison loop you proposed is only needed if
encrypt==true, otherwise the mapping is untagged already. I think
pgprot_decrypted() uses are fine for now but worth checking.

Alternatively, make MTE incompatible with is_realm_world() as a safety
mechanism. If we deem them incompatible, we might as well update the RMM
spec to make it explicit (I think pKVM doesn't expose MTE in guests
either; not sure what the plan is longer term).

I think I prefer the latter - effectively force arm64.nomte if running
in a realm. You still need the __tag_reset() above though.

-- 
Catalin
