Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797718438;
	b=1pxQSMyoCFnR67zzX+ymdftupzl/a5J/F7s9Fw5uEjCU5AAHFFoIygZ7XykWZNvxEV19
	 Gs5Ai1d6tF9PNvMjhnhKif42fDXVXbEMF1zbxtRvZtB+mxUKADUTFf5gT95WKiz7y9HvN
	 2A4BXasUPKrdZgy6v0iA209MX02lrRI4xK0uYldASCMnMQ9XAfo5ms62KNhuHoVfIyzMP
	 s/LNMilNHmp58ZW7ApZU5ZNNZxzLkgOuUja3f9EZM0jZ6Z3ReNswVYUV/Cueak5kaC3mF
	 uzgRuo9iPg9nv8SBomIS6iSqYmeEQ+WICm4ZzGsnOVbtqKKyNR+DPwJfz3DuFQ6HGUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718438;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=YWjUjEAUx+Ncxed0xSZb0ff6FAHnbwXmU49yG/ccSh8=;
	b=m/WibAh5QviQ/3O6/IKP6Go3p7nN3Kbi4MmxUTuQF4DpFetEQQDIgQrngNwP/22XAiy/
	 T2ImDn12H8v3Vq7Fp9TaXjnQiMD+0Wke7TUkihuoyXtQHmRHgIzveLIbCFcfEOtMbgkWx
	 Nkvue7oTER9jQzwIZM7jB8HX4hXoTQ7ujXcFnBckmgVyAJTcOxr8+h5JX2sssKjI3Bm/c
	 dGAJ0tnkrEVJUaTnifAm+OXVVKfS5mDKV7jBKY+GrAJxdDAqQWNPu4wLE9iHV1B5dGor9
	 LMxu6ZhhNYmn219sLd/OnwMzUZpROtumLRFpbsDjTqzdOKNobX3iYaPRMN8V+wWU+Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qsgq4uqF;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9B48606A33B;
	Sat, 19 Dec 2026 22:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B48606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qsgq4uqF
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8EB061576;
	Sat, 19 Dec 2026 14:13:47 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D43933F628;
	Sat, 19 Dec 2026 14:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797718430; bh=WU62X4UvawajGEZGwnadQKTJ0xv1vzlqZXP7yEOyM18=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=qsgq4uqFjuTNPL8M/dTzqKotGHclq9IcOT9RDP2vI+f3e5oiWcwvnDaFMb2lvU3z8
	 0Ezjoy82bV3nvB+jv1/CsaLYgvS9k/6UmW1Pb9P1Zj+BLllu514kGjvvybpVn/nG47
	 G2TsIR6QVXpeRAPRyEZc5zCZs49SyjBVp8u8tjF0=
Date: Sat, 19 Dec 2026 22:13:42 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: sashiko-reviews@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian K?nig <christian.koenig@amd.com>,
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
Subject: Re: [PATCH v12 20/37] irqchip/gic-v3-its: Allocate shared tables
 using CoCo shared memory allocator
Message-ID: <aycBlne1Bdze42UM@arm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-21-aneesh.kumar@kernel.org>
 <sashiko-outbox-274546@kernel.org>
 <ayVpxvxMt-yKoMfZ@arm.com>
 <yq5apkuxiw3s.fsf@kernel.org>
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
In-Reply-To: <yq5apkuxiw3s.fsf@kernel.org>

On Sat, Dec 19, 2026 at 12:40:47PM +0530, Aneesh Kumar K.V wrote:
> Catalin Marinas <catalin.marinas@arm.com> writes:
> 
> > On Thu, Dec 17, 2026 at 05:47:56AM +0000, sashiko-bot@kernel.org wrote:
> >> > +static void *its_alloc_node(int node, gfp_t gfp, unsigned int order)
> >> >  {
> >> > -	struct page *page;
> >> > -	int ret = 0;
> >> > -
> >> >  	if (node == NUMA_NO_NODE)
> >> >  		node = numa_mem_id();
> >> >  
> >> > -	page = alloc_pages_node(node, gfp | gfp_flags_quirk, order);
> >> > -
> >> > -	if (!page)
> >> > -		return NULL;
> >> > -
> >> > -	ret = set_memory_decrypted((unsigned long)page_address(page),
> >> > -				   1 << order);
> >> > -	/*
> >> > -	 * If set_memory_decrypted() fails then we don't know what state the
> >> > -	 * page is in, so we can't free it. Instead we leak it.
> >> > -	 * set_memory_decrypted() will already have WARNed.
> >> > -	 */
> >> > -	if (ret)
> >> > -		return NULL;
> >> > -
> >> > -	return page;
> >> > -}
> >> > -
> >> > -static struct page *its_alloc_pages(gfp_t gfp, unsigned int order)
> >> > -{
> >> > -	return its_alloc_pages_node(NUMA_NO_NODE, gfp, order);
> >> > +	return alloc_cc_shared_node(node, gfp | gfp_flags_quirk,
> >> > +				    PAGE_SIZE << order);
> >> >  }
> >> 
> >> [Severity: High]
> >> Can its_alloc_node() be called from atomic context here?
> >> 
> >> alloc_cc_shared_node() unconditionally calls might_sleep(), but
> >> allocate_vpe_l1_table() invokes its_alloc(GFP_ATOMIC | __GFP_ZERO, ...)
> >> from the CPUHP_AP_IRQ_GIC_STARTING callback with interrupts disabled:
> >> 
> >>   gic_starting_cpu() -> its_cpu_init() -> its_cpu_init_lpis() ->
> >>     allocate_vpe_l1_table()
> >
> > Sashiko has a valid point here. In patch 2, adding might_sleep(), was
> > the intention to make the API sleepable even without memory encryption?
> > That means allocate_vpe_l1_table() can't use it. If not, you can move
> > the might_sleep() to cc_make_shared/private(). I don't think we can get
> > to set_memory_*() on the VPE L1 allocation path.
> 
> Yes, the intention was to require sleepable context for
> alloc_cc_shared() even without memory encryption. I would prefer to keep
> that rule so callers don't need to determine whether a particular
> configuration or conversion path might sleep.
> 
> The unconditional might_sleep() can warn in atomic context even when
> that invocation doesn't actually sleep, including on bare metal.

I'm fine with this.

> For this specific VPE L1 allocation, there was an earlier discussion
> where Marc suggested moving ITS probing out of the non-sleepable CPU
> hotplug path and probing the ITSs as devices, allowing the tables to use
> normal DMA allocations [1].
> 
> Steven's reply[2] also indicates that we can revert this specific
> allocation to alloc_pages(GFP_ATOMIC | __GFP_ZERO, ...). Current Realm
> guests don't expose RVPEID, so they exit before reaching this
> allocation.
> 
> I can include that simpler revert in this series and keep the shared
> allocator restricted to sleepable context?

Yes, we can go for alloc_pages() directly for VPE L1. It's not an actual
revert since I think only one line needs changing. You could add a
Fixes: tag if you want but no cc stable since it only matters with this
new series.

-- 
Catalin
