Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260741;
	b=5RcEh2iV3jBWB7iCw/5QbH8tLuMbBtPy6lzytk4+hoB93EZrCPKB/bprr1FyzqB3yY37
	 lvKKkAOwZIWomAq+2IfFpco2fH0ji8Efq0usH+hpeNeYz5JRuTvBx19wJGnGhAjWYeoax
	 998daPDdk2KYt0rI/OeRyG1376FiiL3ajxuGcqmzIajpC/8+JduT7kBT6qGQ3BTFBCuiy
	 xD0wnzr9X0DXE0piIwdpulyUVmeIAD2FP7iu27bNY9pcpdhFTsxnAFFaQx4HlR/KhYUZK
	 W/gVwcomG0LGM6tssmb6FCi6+BPTcAUIbY6TYqGwhohVe6w9ne19YHTa4dzjmtiKIYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260741;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tulVUPipop0v2KIRa780Oeo3+Wp+szfIAKrdWhOn74w=;
	b=IEimkHuUr1GqmnLzvy2BzXGs7FyXDs//PCcroXU6W3/vsArH/kMTrNsttdaUpxhB4nPC
	 aCZDHMXhv9cUFkiZn+RcOiluNsYGX41VKzvjw+rwZ+EzqX9tT41K8e6pX/u/z/YhY5jOS
	 Yv+2XdIRGTfFOh5Jz8Rl3qCAqh/eUvSEoKP/Rqeyc4CVy1LKEMIyQGEVqZ63V4WeGOOxW
	 l6IUEXmMEQ4xZYUcskpLTbFRdSxCsLkuCo4bneFaOL2wJQH5TkeAzNbUPrUorrzlh8py9
	 iQ0wfSWjG1Dxbkmb6GJEUEa3iD6sOqRCvrNh9cmToA/airhDTxpQgi3+PRpgwFyAKqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ymk73kf7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F1D606A32D;
	Mon, 14 Dec 2026 15:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ymk73kf7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB09A1F00936;
	Mon, 14 Dec 2026 15:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260741;
	bh=tulVUPipop0v2KIRa780Oeo3+Wp+szfIAKrdWhOn74w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ymk73kf7eoOFDBj5orIuK2K7eFgVoOsPNXLynwwPer6gdaK2fCKjudFqSN26Qqz02
	 5ls6KaeDkRr9sFRPK1MnDMa79LrZoCZaaivYJmB5HpTag86HGGksdx9Y7clIMdg116
	 lY4h9qPgKjZa9h+oQlfzG8JvlybigG/b5jcp2stRVwOyhDq7CGCzL2ddxe6bhPcIkc
	 jvhwZ01GAjJvNOVo9RL1MmRIP+8WXdWNpN9+zNCDr6g5istX8HLV5o+ObR+GO6LE/R
	 bX/XhBugHEudw5tJty8QcE5rRVouHmpWtX/vaZPIY+59T8FtpBlkob5fSufOUURPUZ
	 /GzVlJGDrFsyQ==
Date: Mon, 14 Dec 2026 15:05:34 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Usama Arif <usama.arif@linux.dev>
Cc: leo.bras@arm.com, maz@kernel.org, oupton@kernel.org, 
	fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, riel@surriel.com, shakeel.butt@linux.dev, kernel-team@meta.com, 
	rkeilty@meta.com, atish.patra@linux.dev, dgreid@meta.com
Subject: Re: [PATCH v3] KVM: arm64: Size the stage-2 memcache from
 kvm_mmu_cache_min_pages()
Message-ID: <ax_8QQhXKr8fLYzQ@gremlin>
References: <20261207144504.1408220-1-usama.arif@linux.dev>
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
In-Reply-To: <20261207144504.1408220-1-usama.arif@linux.dev>

The subject is kinda not correct as you don't actually call
kvm_mmu_cache_min_pages() :P

On Mon, Dec 07, 2026 at 06:45:04AM -0800, Usama Arif wrote:
> When fewer than kvm_mmu_cache_min_pages() pages are left, a stage-2
> fault that may need new tables refills the vCPU's memcache to
> KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE, 40 on arm64, although one map
> allocates at most kvm_mmu_cache_min_pages(), 3 or fewer. Only vCPU
> destruction frees the memcache, so the rest stays allocated: up to
> 2.5 MiB per vCPU with 64 KiB pages. On a 64 KiB host running 101 VMs
> with 4 vCPUs and 1 GiB each, the memcaches held 986 MiB, against 25 MiB
> of stage-2 tables in use.
>
> Size the memcaches at kvm_mmu_cache_min_pages() of the deepest stage-2
> the host supports, the one for kvm_ipa_limit, so that a refill covers
> one map on any of a VM's stage-2s. A memcache's capacity can't change
> once it has been used, and with NV the vCPU's memcache also feeds the
> shadow stage-2s, which are sized from kvm_ipa_limit.
> kvm_phys_addr_ioremap()'s temporary memcache uses the same capacity.
> The pKVM hypervisor memcache and the eager split cache are unchanged.
>
> With a 48-bit IPA limit, that is 3 pages with 4 KiB pages and 2 with
> 16 KiB and 64 KiB pages, so the memcaches on the host above hold at
> most 51 MiB instead of 986 MiB, saving at least 935 MiB. Stage-2 faults
> took as long as with 40 on 4 KiB, 16 KiB and 64 KiB kernels, and so did
> block splits under dirty logging with 4 KiB pages. With 16 KiB and
> 64 KiB pages, splits were up to about 0.1 ms per VM faster with 40,
> which allocates their tables in advance and in bigger batches.
>
> Suggested-by: Marc Zyngier <maz@kernel.org>
> Suggested-by: Leonardo Bras <leo.bras@arm.com>
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

I commented over on the patch itself, but this is reliant on [0] as
otherwise reducing the amount topped up can trigger the bug fixed there a
lot more easily.

I think the dependency should probably be stated here also.

[0]:https://lore.kernel.org/kvmarm/20261203-fix-nv-cache-topup-v2-1-afc8fc1f87a2@kernel.org/

> ---
> v2 -> v3: ttps://lore.kernel.org/all/20261130143039.867874-1-usama.arif@linux.dev/
> - One capacity per host from kvm_ipa_limit, computed at top-up, instead
>   of one per VM in struct kvm_arch (Leo).
> - Cover one map instead of two. 2x and 4x were no faster than 1x [2].
>
> [2] https://lore.kernel.org/all/25bc8bdf-53b4-40ad-ad56-db71aedd0d23@linux.dev/
> ---
>  arch/arm64/kvm/mmu.c | 19 ++++++++++++++++---
>  1 file changed, 16 insertions(+), 3 deletions(-)
>
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 042dc53267cb36..4491a4ce67b1ba 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -994,6 +994,18 @@ static int kvm_init_ipa_range(struct kvm_s2_mmu *mmu, unsigned long type)
>  	return 0;
>  }
>
> +/*
> + * Cover the deepest stage-2 the host supports, which is the size of the shadow
> + * stage-2s that share a vCPU's memcache with the VM's stage-2. Like
> + * kvm_get_vtcr(), use at least 2 levels.

You're not really saying why you're using 2 levels? I guess maybe clearer
as 'see comment in kvm_get_vtcr()'?

But actually that kind of points to a duplication here really I think.

> + */
> +static int kvm_mmu_cache_capacity(void)
> +{
> +	int levels = max_t(int, stage2_pgtable_levels(get_kvm_ipa_limit()), 2);

I don't think this has to be a max_t(), could just be:

	const int levels = max(stage2_pgtable_levels...);

> +
> +	return levels - 1;
> +}

Actually I think you can just fold this into stage2_pgtable_levels() in
stage2_pgtable.h like:

#define stage2_pgtable_levels(ipa)      max(ARM64_HW_PGTABLE_LEVELS((ipa) - 4), 2)

Since the only actual user of this function is kvm_get_vtcr(), which
already immediately applies the max(..., 2) anyway.

Then kvm_mmu_cache_capacity() becomes:

static int kvm_mmu_cache_capacity(void)
{
        return kvm_stage2_levels_for_ipa(get_kvm_ipa_limit()) - 1;
}

Which is lovely and neat :)

And obviously you can then de-duplicate the max(..., 2) bit from
kvm_get_vtcr() too.

> +
>  /*
>   * Assume that @pgt is valid and unlinked from the KVM MMU to free the
>   * page-table without taking the kvm_mmu_lock and without performing any
> @@ -1317,8 +1329,8 @@ int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
>  	guest_ipa &= PAGE_MASK;
>
>  	for (addr = guest_ipa; addr < guest_ipa + size; addr += PAGE_SIZE) {
> -		ret = kvm_mmu_topup_memory_cache(&cache,
> -						 kvm_mmu_cache_min_pages(mmu));
> +		ret = __kvm_mmu_topup_memory_cache(&cache, kvm_mmu_cache_capacity(),
> +						   kvm_mmu_cache_min_pages(mmu));
>  		if (ret)
>  			break;
>
> @@ -1672,7 +1684,8 @@ static int topup_mmu_memcache(struct kvm_s2_mmu *mmu, void *memcache)
>  	int min_pages = kvm_mmu_cache_min_pages(mmu);
>
>  	if (!is_protected_kvm_enabled())
> -		return kvm_mmu_topup_memory_cache(memcache, min_pages);
> +		return __kvm_mmu_topup_memory_cache(memcache, kvm_mmu_cache_capacity(),
> +						    min_pages);
>
>  	return topup_hyp_memcache(memcache, min_pages);
>  }
> --
> 2.53.1-Meta
>

--
Cheers, Lorenzo
