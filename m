Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486496;
	b=e0lyv0Op8ES5IeJF/MpiKKQSlnMgoKk6Wf3cUZyjSPbr/Rr9MkeSZB+ZwuMxZt1dc1XU
	 3EJ/kNRI/XFZJCpe4tQx0g2GSHHTdzdVrCZtQ3JGlL/r2VgLyfFxRVPptbGpmaSzdHL8A
	 3ZCeK5tG25MHrbo9b3LyKxt8LMg7HJ/DdXp4n3/dD+UaDnhFTVX0wTiQgWHzNZg6mfu9m
	 yauvhcXBbkI4Ychre7ZopE5Kloxjv2Lm5NPMFa00W/dJS/TIlUEoCd539i8ZYzIFxNGle
	 P47YxjihvOugIOFQev0A56uASbIi8wqJQ2anctbNmedIDpKxSja3edJs0QWoAnCtp/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yGYa0VMCP2JaZgDqIIKHEpYxIe0T+rpzwt5IVcwNYFE=;
	b=3ynWl6Is7yXY3KzewmcBABGyWOIXxiq1qbD3ZJtj3c090FHsPDhuAZiSEpaRxgNEhGFG
	 xzoWcq9w2LShU9w3tHxlGaDMTEvHY/FzKO+W5pk+rp1kj9Uau1oW0eywXR5iGoFIjfoy8
	 w2i9cEiK3gBYKBta0OkuBHzK+lPtcR0GEHEHVM+BzR9Vkh5CHZp94aXIWjyikNWfEcVzx
	 F50IeEo7C+8251FUs+W8A4W50dcqFQXa77BPF86ov6lUSy4xiz4szs2+bdjv64aKJxC6d
	 FZyjNTJojOQGnXWP0/mmxUCjswSy1n5fIIevMIeWkp3LnHnN3olBjTi9kUoiMMo+p3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIh2Kjye;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164BA606A31D
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 05:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIh2Kjye
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02FCD1F00936;
	Thu, 17 Dec 2026 05:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486495;
	bh=yGYa0VMCP2JaZgDqIIKHEpYxIe0T+rpzwt5IVcwNYFE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LIh2Kjye7nqBFJsBlh7hcxRnxxxfhIPTe/Ia/OS2RaRzi7K7e/SZd2GSpZzIUz4O8
	 EOpVs9o11WBfDhRICuhxalsF3vAce/n1otkuCYjOQk1EBTuMOWguxVsyZbdW9MTI/m
	 GH6lfA4Dc7cLDtKym6dOIrK2i3MTfLYrRJ62NQMFgysJNPHe6w80imUZCWUOVMgvUb
	 56M6UQhkQdHfbl9Btti+v0WIbfpJ71hf59aiUanBGPuQv7hOrKtepRCL43XsyZISQp
	 1iQZyeNuQu78o1Yn9FxZiFBUGor496qobjv4wcvb4WV8dJM/KBEY21dpq0yUrPEhzQ
	 AKYXGqUakOPEQ==
Message-ID: <sashiko-outbox-274562@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 36/37] dma-buf: system_heap: Allocate shared buffers
 using CoCo shared memory allocator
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
In-Reply-To: <20261216053807.127524-37-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-37-aneesh.kumar@kernel.org>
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
Date: Thu, 17 Dec 2026 05:48:13 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dma-buf: system_heap: order fallback multiplies
  alloc_cc_shared() leaks
- [Medium] dma-buf: system_heap: eager shared conversion amplifies
  failure-path IPIs
- [Low] dma-buf: system_heap: granule rounding defeats max_order
  fallback latch
--

commit 69f8c727a41db37cb952c46d28b8982723b9b7ef
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

dma-buf: system_heap: Allocate shared buffers using CoCo shared memory allo=
cator

This commit switches the system_cc_shared dma-buf heap from allocating
private pages and calling set_memory_decrypted() afterwards to using
alloc_cc_shared() and free_cc_shared().  It also caps scatterlist entry
lengths to the requested buffer size so granule-rounded allocations do not
expose extra memory to importers.

> diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/=
system_heap.c
> index b5b8cdf65f23a..bcc07876e0d1c 100644
> --- a/drivers/dma-buf/heaps/system_heap.c
> +++ b/drivers/dma-buf/heaps/system_heap.c

[ ... ]

> @@ -390,7 +373,14 @@ static struct page *alloc_largest_available(unsigned=
 long size,
>  		flags =3D order_flags[i];
>  		if (mem_accounting)
>  			flags |=3D __GFP_ACCOUNT;
> -		page =3D alloc_pages(flags, orders[i]);
> +
> +		/*
> +		 * Sharing-granule rounding in system_heap_alloc_order() may
> +		 * produce the same allocation order as an earlier attempt.
> +		 * Still try again: the final fallback allows reclaim and
> +		 * does not set __GFP_NORETRY.
> +		 */
> +		page =3D system_heap_alloc_order(orders[i], flags, cc_shared);
>  		if (!page)
>  			continue;
>  		return page;

[Severity: Medium]
Can this retry loop multiply permanent page leaks when cc_make_shared()
fails?

alloc_cc_shared_node() returns NULL both on an alloc_pages() OOM failure
and when cc_make_shared() fails (for example -EBUSY from
set_memory_decrypted() or a hypervisor conversion error), after
intentionally leaking the allocated compound page and any __GFP_ACCOUNT
charge.  Because alloc_largest_available() treats every NULL return as
allocation pressure, a persistent conversion failure now allocates and
permanently leaks up to three separate compound blocks per call, and a
size-specific failure on order 8 followed by success on a smaller order
silently leaks the 1 MiB block while returning a valid dma_buf.

Previously, alloc_largest_available() only called alloc_pages() and
system_heap_allocate() stopped on the first decryption error.  Propagating
an error pointer (or distinguishing conversion failure from OOM) would let
the loop stop instead of retrying.

[ ... ]

> @@ -439,12 +429,14 @@ static struct dma_buf *system_heap_allocate(struct =
dma_heap *heap,
>  			goto free_buffer;
>  		}
> =20
> -		page =3D alloc_largest_available(size_remaining, max_order);
> +		page =3D alloc_largest_available(size_remaining, max_order,
> +					       cc_shared);
>  		if (!page)
>  			goto free_buffer;
> =20
>  		list_add_tail(&page->lru, &pages);
> -		size_remaining -=3D page_size(page);
> +		/* Sharing-granule rounding can exceed the remaining buffer length. */
> +		size_remaining -=3D min(size_remaining, page_size(page));
>  		max_order =3D compound_order(page);
>  		i++;
>  	}

[Severity: Low]
Does setting max_order from compound_order(page) defeat the order-fallback
latch when the sharing granule is larger than PAGE_SIZE?

On a 64 KiB sharing-granule system with 4 KiB pages, when orders 8 and 4
fail under fragmentation with HIGH_ORDER_GFP and order 0 succeeds with
LOW_ORDER_GFP, alloc_cc_shared() returns an order-4 compound page.  That
leaves max_order at 4 instead of 0, so every remaining chunk retries the
failing HIGH_ORDER_GFP order-4 attempt before falling back to
LOW_ORDER_GFP.  On a platform with a sharing granule of 1 MiB or larger,
orders[0] and orders[1] also round to the same order with identical
HIGH_ORDER_GFP flags and repeat on every chunk, contradicting the comment
in alloc_largest_available().

Latching max_order to the orders[] entry that succeeded rather than
compound_order(page) would preserve the fallback behavior.

[ ... ]

>  free_buffer:
>  	list_for_each_entry_safe(page, tmp_page, &pages, lru)
> -		__free_pages(page, compound_order(page));
> +		system_heap_free_page(page, cc_shared);

[Severity: Medium]
Does converting each chunk to shared memory inside the allocation loop
cause an IPI and latency regression on partial allocation failures?

Previously, system_heap_allocate() deferred set_memory_decrypted() until
all pages and the sg_table were allocated, so an OOM, memcg limit, or
SIGKILL partway through only ran __free_pages() with zero CoCo transitions.
Now, if a large fragmented allocation fails or is killed after K chunks,
each chunk undergoes both set_memory_decrypted() during allocation and
set_memory_encrypted() during rollback.  On x86 SEV/TDX, each transition
runs vm_unmap_aliases(), direct-map splitting, hypervisor calls, and 1 to 2
cpa_flush() broadcast TLB shootdown IPIs, stalling all guest vCPUs with 2*K
to 4*K shootdowns and delaying SIGKILL exit across K synchronous
re-encryptions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D36
