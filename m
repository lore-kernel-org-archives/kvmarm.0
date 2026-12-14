Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259158;
	b=ekXaBeApHhAybuyMYXLrML3ImV32vfQi+NOS5AUwYDfjTtVQDqVYaNsa2mycoV8kQSP7
	 IFMIy4rwzCUyTzkaQnp4YKRNeYFYhDC/z7Rul9V2uFInf4+Xyy+hC+bsxfdgS3RXz85JO
	 4h70WVJdV92xAbvtbvqb+sb4aWgDBA31I8LwEKPxFQmdxbgTGr/bZ+AQeRGdG8KDS8aAk
	 fPtFCQegOyrVfHP36enoz6VffRvLQAyV852UpAIW73FJA/pQE/8uE0mQ95BIpIDiBr8VH
	 pcGQVwg209y1+WSlTKcFobApRCwEVEJbk5WyYqcLW5esfgBY/eXZsMijZ6U5pDAKvgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259158;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DN4vgLzOT8dPVovb4ksE1GFOoWykPGTP1AkQm6eT8jc=;
	b=Uc+XleTkZL7c3S+pxdtDxfYW1fe3QsO19RXeJsyLSaV35Gl7IRJnO0V0XTsI+21gv+2i
	 iYIWZogeZZ7dIM3fIkcGGU7PbhNlVetBCRhuaxS/IWkh+K6Sw9mdyvoD8KtvN1Txjwb0z
	 DPv3ry3TdJCXdVfa0VilbOTmhJU0SWapqkNChGLeAD3pJwkwjjdIA8ho5MSdBngJkBZ06
	 xsOTcTLvHjsHVjMReeHAptnTDN3bF67+xK0MvPP5vzV8Sg8nkMFcHDt69KvWglITRXEIk
	 CBXt8BGRWDD9o2XjqMcw5kbjdBRyg4LY9X+TpnPbAE9sEOXYSyIcnFQiAtLBQUToEVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUgve+im;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B763606A696;
	Mon, 14 Dec 2026 14:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUgve+im
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B6511F01563;
	Mon, 14 Dec 2026 14:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259157;
	bh=DN4vgLzOT8dPVovb4ksE1GFOoWykPGTP1AkQm6eT8jc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dUgve+im8nxxMXHGD3x/sgDaJ0TxQ6UFUGs2sSspMGJZsFMZRoCcQpv2J0R+0ppdD
	 x+yKpO6Lhnh7TQHXCjJFdxHFBy5GmXgNTOYqwqbgjPJg2y/N0klWAefa3nPLEx4mMl
	 4Hu70ztcSfbxLbDlJKOhFNzRaUzy+YIFXK0uwxDuDUzWrrKVVS8M8cFmi9J0uE+upL
	 u+RM1vLZ10GRPhjX6+rbU4vXJyOSjs+mVI/o6Oz6kUJhaFbm7JDjODzyvba51nILMS
	 fWWJmWYCr6Pksamc+4ezn3W529sF/rRkJ1YFvTE4qH4yq4jrcpid+hSNeqdwyt4Haq
	 B2j3em2dtx9uw==
Date: Mon, 14 Dec 2026 14:39:11 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Christoffer Dall <christoffer.dall@linaro.org>, Jintack Lim <jintack.lim@linaro.org>, 
	Leonardo Bras <leo.bras@arm.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
	Yanan Wang <wangyanan55@huawei.com>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Usama Arif <usama.arif@linux.dev>, stable@vger.kernel.org
Subject: Re: [PATCH v2] KVM: arm64: Unconditionally top up the mmu memcache
 on user fault
Message-ID: <ax_5V6wh9zQuTesm@gremlin>
References: <20261203-fix-nv-cache-topup-v2-1-afc8fc1f87a2@kernel.org>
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
In-Reply-To: <20261203-fix-nv-cache-topup-v2-1-afc8fc1f87a2@kernel.org>

A gentle ping on this one! :)

There's an existing bug fixed here (and no measurable cost), and Usama's
patch [0] relies on this (it happens to make the bug that this fixes far
easier to hit).

[0]: https://lore.kernel.org/all/20261207144504.1408220-1-usama.arif@linux.dev/

Thanks!

On Thu, Dec 03, 2026 at 06:45:24PM +0000, Lorenzo Stoakes (ARM) wrote:
> The S2 user fault path tops up the MMU memcache (used for page table
> pre-allocation as the point at which page tables are installed may not
> allocate) except when:
>
> * It's a permission fault AND
> * dirty page logging is disabled AND
> * pKVM is disabled
>
> At which point it is assumed no page table will be allocated.
>
> However this is not safe - if the mapping size differs from that at which
> the permission fault was taken, we must install a new mapping, which may
> require a page table. This can happen when:
>
> * A guest hypervisor replaces a block in its own S2 with a table without
>   issuing a TLBI (likely due to a bug) - the shadow S2 mapping size is
>   clamped to that of the guest's S2, so the shadow block has to be
>   collapsed.
>
> * A guest hypervisor does issue the TLBI, but races with another vCPU
>   which has already taken a permission fault on the shadow block.
>
> * Nested virtualisation isn't in use at all, but the VMM replaces a THP
>   with 64K hugetlb pages while a permission fault on it is in flight.
>
> With the memcache empty, kvm_mmu_memory_cache_alloc() hits its
> guest-triggerable WARN_ON(!nobjs) and falls back to a GFP_ATOMIC allocation
> under mmu_lock, with a BUG_ON() if that fails.
>
> Therefore, top up the memcache unconditionally. This is cheap, as the top
> up does nothing if the cache already holds enough objects.
>
> Note that dirty logging had a similar issue, addressed in
> commit 56fd1fc526e6 ("KVM: arm64: Top up stage-2 memcache for dirty
> logging faults").
>
> Local testing with dirty logging disabled indicated no performance
> impact.
>
> kvm_page_table_test was modified to take 65,536 permission faults with
> dirty logging disabled, and run on an Apple M2 with the kernel under test
> running as an NV guest. The median time across ~70 runs was 1.059s without
> this patch and 1.062s with it.
>
> A control stage in the same runs, whose code this patch does not touch,
> showed a similar level of variation so this is clearly within noise levels.
>
> Fixes: 7d894834a305 ("KVM: arm64: Add usage of stage 2 fault lookup level in user_mem_abort()")
> Fixes: fd276e71d1e7 ("KVM: arm64: nv: Handle shadow stage 2 page faults")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Reviewed-by: Leonardo Bras <leo.bras@arm.com>
> ---
> v2:
> * Switched to always topping up as per Usama.
> * Got performance numbers as per Leo.
> * Tweaked commit message to be more succinct.
> * Retitled the patch as it is no longer NV-specific.
> * Added a Fixes tag for the non-NV case, which predates NV support.
>
> v1:
> https://lore.kernel.org/r/20261126-fix-nv-cache-topup-v1-1-a22c936872fe@kernel.org
> ---
>  arch/arm64/kvm/mmu.c | 19 +++----------------
>  1 file changed, 3 insertions(+), 16 deletions(-)
>
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index a0d4981ebb99..4ef32bedb327 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -2248,28 +2248,15 @@ static int kvm_s2_fault_map(const struct kvm_s2_fault_desc *s2fd,
>  static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
>  			  struct kvm_s2_fault_result *result)
>  {
> -	bool perm_fault = kvm_s2_fault_is_perm(s2fd);
>  	struct kvm_s2_fault_vma_info s2vi = {};
>  	enum kvm_pgtable_prot prot;
>  	void *memcache;
>  	int ret;
>
> -	/*
> -	 * Permission faults just need to update the existing leaf entry,
> -	 * and so normally don't require allocations from the memcache. The
> -	 * only exception to this is when dirty logging is enabled at runtime
> -	 * and a fault needs to collapse a block entry into a table.
> -	 * Under pKVM a permission fault can also collapse pages into a block,
> -	 * which needs a fresh mapping object, and the hypervisor requires the
> -	 * min-pages memcache even when the install allocates nothing.
> -	 */
>  	memcache = get_mmu_memcache(s2fd->vcpu);
> -	if (!perm_fault || memslot_is_logging(s2fd->memslot) ||
> -	    is_protected_kvm_enabled()) {
> -		ret = topup_mmu_memcache(s2fd->mmu, memcache);
> -		if (ret)
> -			return ret;
> -	}
> +	ret = topup_mmu_memcache(s2fd->mmu, memcache);
> +	if (ret)
> +		return ret;
>
>  	ret = kvm_s2_fault_pin_pfn(s2fd, &s2vi);
>  	if (ret == -EHWPOISON) {
>
> ---
> base-commit: 012e4bc01e339a65dc7c59181b5efb33b171d12c
> change-id: 20261126-fix-nv-cache-topup-9ab1fd829014
>
> Cheers,
> --
> Lorenzo Stoakes (ARM) <ljs@kernel.org>
>

--
Cheers, Lorenzo
