Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901028;
	b=fwADtQ6tPAYPhDtov2jMuFxBCdAoLn982niCOU228WSWbTbsNYq3vCt5XFwvDdPtINYv
	 AJh3nGRV7nPDYJAvcr0Qoko+vdRdXD8uE0PemsscTB4DcyCGOYcSZQIkE1ygEYWnFe9/V
	 BpKGj8nrgqWZHyUa6zx/VQcBLPNKEA2wDP2WjHGHj9EQp5uRaFV2a2IN1pNNRjUOaTBkU
	 BlZStsEzJZRkPhI0JwFBYlOZWiN8e7ETH+EBIQrl0P4EfV4yAyO2AWrzgUXM1Sc7Uj0H7
	 twinVLC5YZS82DMkeILz6pKOR4/imyIhJuWyMYIzZWY5sEZ38i/G4Xo2UZBp6XF0OBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901028;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Vdt0QIeREVu7ZCTMmnFp0I1lM/e47aw9a+D4I3q3nR4=;
	b=jRm0GLt+ON0t5p3wgCcveerWApC4gwvZ+T1P+iEBPRGcQW0psxZwgmmCMmS0IEQPqHsu
	 z7ePfuH20CiZd+fnJhOplM1eK/HhkxFOHjW+gHDD4Eyz/lx5Cz2KNSD5S0Xxj2UzR1JHQ
	 Y2sLWs9hdmJdgi/LV5wwaeK7ft/YIS2+ohhtU5SCWGPu6ye4j86WQGySLQXjsRyNzUYlW
	 nalqOOgzYXbFZw0SwLYRXxsjy+lLaD33ovnfgCVhhu+8pK/u6xYJvGGhdz/3d8qwkQzPr
	 i8rQr0kHSTO2tcWKzEHG0MA6CIjKGwbkZjjSQg9tjNk44pmYMVI9aCIypvs4EoVkU8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LKKUzeuc;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 637BA606A31D
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 11:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 637BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LKKUzeuc
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E5BA01476;
	Thu, 10 Dec 2026 03:10:24 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6C96A3F7B4;
	Thu, 10 Dec 2026 03:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796901027; bh=9H/sDvieOUJfOHbQWiL7vft4n81YvUCQSXs7jdhgenk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=LKKUzeucHnaICG8gm4p8Bgsme3Gl55AQ+dmOA7ojUhUkgFhiTXAiKlG2ubf+SmE5q
	 aIInry6sZQuTCwXy75w+xmNnK2B513LYrC5hTboRVkR9ntEHYH1DpbZtQUgA6EoXFu
	 DVohsP5J01PnbKSxJFJqa37PqZ1RbpUwf98XrC+o=
Date: Thu, 10 Dec 2026 11:10:21 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Atish Patra <atish.patra@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Raghavendra Rao Ananta <rananta@google.com>,
	Shaoqin Huang <shahuang@redhat.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	Atish Patra <atishp@meta.com>
Subject: Re: [PATCH] KVM: arm64: Skip deferred TLB invalidation for empty
 unmaps
Message-ID: <axqInVyv9uf2RYjh@arm.com>
References: <20261210-kvm-arm64-s2-empty-unmap-tlbi-v1-1-5bc8ec92fd4e@meta.com>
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
In-Reply-To: <20261210-kvm-arm64-s2-empty-unmap-tlbi-v1-1-5bc8ec92fd4e@meta.com>

Hi Atish,

On Thu, Dec 10, 2026 at 12:42:59AM -0800, Atish Patra wrote:
> From: Atish Patra <atishp@meta.com>
> 
> Since commit 7657ea920c54 ("KVM: arm64: Use TLBI range-based instructions
> for unmap"), kvm_pgtable_stage2_unmap() on CPUs with FEAT_TLBIRANGE and
> stage-2 FWB defers the invalidation to one range TLBI after the walk.
> But it gets issued even if the walk did not find a valid PTE.
> Before that commit and CPUs without the above features doesn't issue
> a TLBI if PTE is not cleared.
> 
> This is costly in the usecase where guest memory was never touched and
> has no stage-2 mapping. As unmapping still pays a broadcast TLBI and DSB.
> For example, a VMM that discards ballooned pages hits this for every page
> the guest has not used.
> 
> Only issue the range TLBI if the walk found a valid PTE.
> 
> Here are some test results On NVIDIA Grace with this patch on
> top of 7.4-rc5+(kvmarm/next). The VMs are configured with a 6GB initial
> inflated virtio-balloon and init_on_alloc was set to zero.
> 
>                  kvmarm/next   patched
>   wall time       494/517 ms    345 ms
>   VMM CPU time   1.26/1.28 s    0.76 s
>   range TLBIs          98304        68

I have a similar patch measuring a VM snapshot restore performance. This
reduced the restore-to-vsock-response time by about 19% (Graviton 5).
With heavier workloads the improvement was closer to 3%, depending on
how much CoW the VM triggered. In our case, fault-around installed host
PTEs in the VMM before the guest had corresponding stage-2 mappings.
Later CoW triggered KVM unmaps that often found no stage-2 leaf to
remove.

In our scenario (short-lived VMs), we expect most of the savings to come
early, around restore, when CoW triggers many of these empty stage-2
unmaps. As the VM runs longer, those savings account for a smaller
fraction of the total elapsed time.

> Fixes: 7657ea920c54 ("KVM: arm64: Use TLBI range-based instructions for unmap")

Fixes I guess it's fine, maybe even cc stable if we can show some
numbers for the regression introduced by the commit above.

> Signed-off-by: Atish Patra <atishp@meta.com>
> ---
>  arch/arm64/kvm/hyp/pgtable.c | 22 +++++++++++++++++-----
>  1 file changed, 17 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
> index 3ae165789ba85..45bb3247312c4 100644
> --- a/arch/arm64/kvm/hyp/pgtable.c
> +++ b/arch/arm64/kvm/hyp/pgtable.c
> @@ -914,11 +914,17 @@ static bool stage2_unmap_defer_tlb_flush(struct kvm_pgtable *pgt)
>  	return system_supports_tlb_range() && cpus_have_final_cap(ARM64_HAS_STAGE2_FWB);
>  }
>  
> +struct stage2_unmap_data {
> +	struct kvm_pgtable	*pgt;
> +	bool			flush_required;
> +};
> +
>  static void stage2_unmap_put_pte(const struct kvm_pgtable_visit_ctx *ctx,
>  				struct kvm_s2_mmu *mmu,
>  				struct kvm_pgtable_mm_ops *mm_ops)
>  {
> -	struct kvm_pgtable *pgt = ctx->arg;
> +	struct stage2_unmap_data *data = ctx->arg;
> +	struct kvm_pgtable *pgt = data->pgt;
>  
>  	/*
>  	 * Clear the existing PTE, and perform break-before-make if it was
> @@ -931,7 +937,9 @@ static void stage2_unmap_put_pte(const struct kvm_pgtable_visit_ctx *ctx,
>  		if (kvm_pte_table(ctx->old, ctx->level)) {
>  			kvm_call_hyp(__kvm_tlb_flush_vmid_ipa, mmu, ctx->addr,
>  				     TLBI_TTL_UNKNOWN);
> -		} else if (!stage2_unmap_defer_tlb_flush(pgt)) {
> +		} else if (stage2_unmap_defer_tlb_flush(pgt)) {
> +			data->flush_required = true;
> +		} else {
>  			kvm_call_hyp(__kvm_tlb_flush_vmid_ipa, mmu, ctx->addr,
>  				     ctx->level);
>  		}
> @@ -1178,7 +1186,8 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
>  static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
>  			       enum kvm_pgtable_walk_flags visit)
>  {
> -	struct kvm_pgtable *pgt = ctx->arg;
> +	struct stage2_unmap_data *data = ctx->arg;
> +	struct kvm_pgtable *pgt = data->pgt;
>  	struct kvm_s2_mmu *mmu = pgt->mmu;
>  	struct kvm_pgtable_mm_ops *mm_ops = ctx->mm_ops;
>  	kvm_pte_t *childp = NULL;
> @@ -1221,14 +1230,17 @@ static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
>  int kvm_pgtable_stage2_unmap(struct kvm_pgtable *pgt, u64 addr, u64 size)
>  {
>  	int ret;
> +	struct stage2_unmap_data data = {
> +		.pgt = pgt,
> +	};
>  	struct kvm_pgtable_walker walker = {
>  		.cb	= stage2_unmap_walker,
> -		.arg	= pgt,
> +		.arg	= &data,
>  		.flags	= KVM_PGTABLE_WALK_LEAF | KVM_PGTABLE_WALK_TABLE_POST,
>  	};
>  
>  	ret = kvm_pgtable_walk(pgt, addr, size, &walker);
> -	if (stage2_unmap_defer_tlb_flush(pgt))
> +	if (data.flush_required)
>  		/* Perform the deferred TLB invalidations */
>  		kvm_tlb_flush_vmid_range(pgt->mmu, addr, size);

The patch looks good to me. It skips the deferred range TLBI when the
walk removed no valid leaf mappings.

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
