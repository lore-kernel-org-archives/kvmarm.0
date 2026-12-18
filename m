Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614032;
	b=1enLgzXlYm2uOZraUesodMU6JMWoJUoqrcgkAtX+5zfyHp8aEdRUl2n+hCkF4D20OVeb
	 15W4+jvSMOGVmVhPwRaWB7ijJjETy5WbR17gqVHAE1D+8hGTVsOPdkBgLo7iuGIcoOCsx
	 F1CzRWWDc8iDjXH3YHOEsDscIgCH6O2XqvbGadhSf6Qqlk8vfKQN16o2whhb7AW6CVtFu
	 Npf66rRK1PN8GXJjuYSTTlzDdTfadxl1d58Huq0pTCPRrE0bQUtaf17ix/URhL8zHooxz
	 IRYmFpQwiL125j2Y+3vZa4cwvxtZzPzQ8wHFsWKCkX5gEUwK3RpyAQOQ1mGlwYfvo7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614032;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=gWU89ppgR/0ECpnS2XYtL76YGIFZwm5qG0N2iRRH4Fo=;
	b=jb2DjbEoYWYtMxOOorZS0VxtXlIExl9vNrSKaozZGnyR4FYCIP1oT5CLq/KPBoWcceMf
	 iPRSGCkWmHXdXgThRMrlHMP7S2P8qlLK9FTHswU/MbL1nypzNxhsXt3gv7JpekAi/dB8D
	 AF/AQgyRnqmHQN4vRyXYFyuNJDnPFaHQSFHHFW5oA+qEAvDER7zzcs1d3ZQ6JHejD4M8Q
	 5WK24L/ZP8PzqT7Kq0iQiur7qeaOD0SwA3qIMDhLQ2Ey/9/DTICN/gSaJ/VP0T232K1z1
	 +aIzO9fHDXDIzVGvrD2CNk+zDR578CD/8X1C3xGPgwnmvcX/JAzuS/vIq8gt1FK3kDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mjYuMPyy;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C1A1606A681;
	Fri, 18 Dec 2026 17:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C1A1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mjYuMPyy
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 57B971476;
	Fri, 18 Dec 2026 09:13:47 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 47F3B3F628;
	Fri, 18 Dec 2026 09:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797614030; bh=/g4xs1k4H2x6k9/Ad7Kdcl0w5C+N8fgQ9jUK8aPdjoY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=mjYuMPyy3RmnqDLY1gYJ+J0cUI7BHFmNp50UmfjydsWRIS+wt0yjOfk7Ry6b36w4t
	 Bw4BSAYYNCJjtmjybSAZTrwc8WttFN+DXIS63C5pEpo27bs7G5a8j2TB4Nb+azAFLW
	 wku00hGln9FaOwiZfVHhPXUrU65ogZoQOkxk5w1Q=
Date: Fri, 18 Dec 2026 17:13:42 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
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
Subject: Re: [PATCH v12 20/37] irqchip/gic-v3-its: Allocate shared tables
 using CoCo shared memory allocator
Message-ID: <ayVpxvxMt-yKoMfZ@arm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-21-aneesh.kumar@kernel.org>
 <sashiko-outbox-274546@kernel.org>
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
In-Reply-To: <sashiko-outbox-274546@kernel.org>

On Thu, Dec 17, 2026 at 05:47:56AM +0000, sashiko-bot@kernel.org wrote:
> > +static void *its_alloc_node(int node, gfp_t gfp, unsigned int order)
> >  {
> > -	struct page *page;
> > -	int ret = 0;
> > -
> >  	if (node == NUMA_NO_NODE)
> >  		node = numa_mem_id();
> >  
> > -	page = alloc_pages_node(node, gfp | gfp_flags_quirk, order);
> > -
> > -	if (!page)
> > -		return NULL;
> > -
> > -	ret = set_memory_decrypted((unsigned long)page_address(page),
> > -				   1 << order);
> > -	/*
> > -	 * If set_memory_decrypted() fails then we don't know what state the
> > -	 * page is in, so we can't free it. Instead we leak it.
> > -	 * set_memory_decrypted() will already have WARNed.
> > -	 */
> > -	if (ret)
> > -		return NULL;
> > -
> > -	return page;
> > -}
> > -
> > -static struct page *its_alloc_pages(gfp_t gfp, unsigned int order)
> > -{
> > -	return its_alloc_pages_node(NUMA_NO_NODE, gfp, order);
> > +	return alloc_cc_shared_node(node, gfp | gfp_flags_quirk,
> > +				    PAGE_SIZE << order);
> >  }
> 
> [Severity: High]
> Can its_alloc_node() be called from atomic context here?
> 
> alloc_cc_shared_node() unconditionally calls might_sleep(), but
> allocate_vpe_l1_table() invokes its_alloc(GFP_ATOMIC | __GFP_ZERO, ...)
> from the CPUHP_AP_IRQ_GIC_STARTING callback with interrupts disabled:
> 
>   gic_starting_cpu() -> its_cpu_init() -> its_cpu_init_lpis() ->
>     allocate_vpe_l1_table()

Sashiko has a valid point here. In patch 2, adding might_sleep(), was
the intention to make the API sleepable even without memory encryption?
That means allocate_vpe_l1_table() can't use it. If not, you can move
the might_sleep() to cc_make_shared/private(). I don't think we can get
to set_memory_*() on the VPE L1 allocation path.

-- 
Catalin
