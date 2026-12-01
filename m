Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115453;
	b=QRWHx9bdesmkbvVbhkvyqMti4JPTL096BbKnH5Iec6DTPIifej2/f3YEt8/3QG/w442w
	 vDrchnuWfDS+WAWHD0RYGSc4OyPcQqkPhqD5pyURVk4I6nFBY5KpA0eWX2oI8TdIAmTSV
	 7GO86WxKGia9HVOH53L8bbm+HwNQ2573MLKuBSyvM2LQzxTTtQyRkNwju0kafd8qabYPT
	 mrw5XzMZXVE+KdOs8/sOicQ4FgWUzKV07TOFx3//sDPZCrG0yjQVOC1AVbsGRUv4/Pdni
	 ssEdA6fhxWb4t0CNt0R0GwsNo4Av8H2Clf5oy7zKo5budsf90e92Oi8nfrIAuKAph7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115453;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QFs758BNDbkXW8Y2BGcc9fOM9tMxuQMIFTMbTl/MQFQ=;
	b=4smGT/P6YHauZnJk4vraeRzLrjjarDloBPkEkJRrtwfVuQmCsgzE6C45OPlAmc+qiA0f
	 zpYmrpkQi40VMS6cqHLA0T13g4kU6iLJoJNuQdgwNXBsPL1DM/R0D1A/zeXWLPsmj/Yr3
	 9TuEcVYwbIuxXpVbpoNn8guUA74G90xWrCoWPDvtIXtm78LoAn2oIb03fJOS5pxZ+wK9I
	 ZO6Rei/Fky2x45VbjAeNZDisYsHv5dRIcYcWlVWBKy5+X1ECvcrBudZRP5UX/a+VlVmE5
	 YLR8nyzM/OsttMzvehgdaDJY/eUqBINgGOZVrZD+484jJ6V/mNY9EQtMxEjF00LoKIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kMHY9UbH;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E4C4606A325
	for <kvmarm@lists.linux.dev>; Tue,  1 Dec 2026 08:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E4C4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kMHY9UbH
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2D86814BF;
	Tue,  1 Dec 2026 00:57:29 -0800 (PST)
Received: from thinkpad-e142931.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B555C3F86F;
	Tue,  1 Dec 2026 00:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796115452; bh=pdeJjGsPJU4PpyPhhVrQdE/NVkTdbfiyMigrjicyak0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=kMHY9UbHVLFmaWzP3fEBdEtJi5QETTyKezg9rpVlQOmDrrXBVeVaUL8EuO+HEfDdq
	 2Yq2R048jaUbTBcdkSOjT82pESMQAgeBwWV85Oxy7nzqx6Al15IZChgWQnRMKrYnXh
	 l0fo6grbaEi29sm9k3EAJAF/HwhCOOW0QUgEtSu4=
Date: Tue, 1 Dec 2026 08:57:16 +0000
From: Wei-Lin Chang <weilin.chang@arm.com>
To: Aashish Sharma <aashish@aashishsharma.net>, 
	Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Ricardo Koller <ricarkol@google.com>, Shaoqin Huang <shahuang@redhat.com>, 
	Gavin Shan <gshan@redhat.com>, kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] KVM: arm64: Do not free split_page_cache in
 kvm_arch_flush_shadow_all()
Message-ID: <c2tvglbejn3qtwzipopfqiysy3io3mszzfzhb3xnlgmelfp4bi@hxjig5x6jm7s>
References: <20261130221638.3810805-1-aashish@aashishsharma.net>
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
In-Reply-To: <20261130221638.3810805-1-aashish@aashishsharma.net>

On Mon, Nov 30, 2026 at 02:16:38PM -0800, Aashish Sharma wrote:
> kvm_arch_flush_shadow_all() is called from the MMU notifier ->release()
> callback, which can run concurrently from __mmu_notifier_release() and
> mmu_notifier_unregister() when the last mm and KVM fd references are
> dropped at the same time. Calling kvm_uninit_stage2_mmu() there invokes
> kvm_mmu_free_memory_cache() without locking, which is not thread-safe
> and can double-free split_page_cache.
> 
> Remove kvm_uninit_stage2_mmu() and call kvm_free_stage2_pgd() directly
> in kvm_arch_flush_shadow_all() and on the kvm_arch_init_vm() error path
> (where split_page_cache is still empty). Keep freeing both the stage-2
> PGD and split_page_cache in kvm_arch_destroy_vm(), which runs once after
> mmu_notifier_unregister() completes and all VM references are gone (see
> commit a3ca3bfd01b7 ("KVM: arm64: Destroy stage-2 page-table in
> kvm_arch_destroy_vm()")).
> 
> Fixes: e7bf7a490c68 ("KVM: arm64: Split huge pages when dirty logging is enabled")
> Cc: <stable@vger.kernel.org> # 6.6.x: a3ca3bfd01b7: KVM: arm64: Destroy stage-2 page-table in kvm_arch_destroy_vm()
> Cc: <stable@vger.kernel.org> # 6.6.x
> Suggested-by: Wei-Lin Chang <weilin.chang@arm.com>
> Signed-off-by: Aashish Sharma <aashish@aashishsharma.net>

*Facepalm*
Sorry, I forgot to think about the backport and made this complex.
However v1 won't apply to 6.6.x either because of nested.

With this maybe we can take the v2 first, then provide the fix for
earlier versions later.

For the patch:
Reviewed-by: Wei-Lin Chang <weilin.chang@arm.com>

Thanks,
Wei-Lin Chang

> ---
> Changes in v2:
> - Remove kvm_uninit_stage2_mmu() completely (including its prototype in
>   kvm_mmu.h) and inline its remaining callers, as suggested by Wei-Lin
>   Chang.
> - Drop the inaccurate claim in the commit message that VM ioctls can
>   race with ->release() (pointed out by Wei-Lin Chang).
> - Link to v1: https://lore.kernel.org/all/20261124224959.685002-1-aashish@aashishsharma.net/
> 
>  arch/arm64/include/asm/kvm_mmu.h | 1 -
>  arch/arm64/kvm/arm.c             | 5 +++--
>  arch/arm64/kvm/mmu.c             | 6 ------
>  arch/arm64/kvm/nested.c          | 2 +-
>  4 files changed, 4 insertions(+), 10 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
> index 32392abf2e21..69de28228c7f 100644
> --- a/arch/arm64/include/asm/kvm_mmu.h
> +++ b/arch/arm64/include/asm/kvm_mmu.h
> @@ -189,7 +189,6 @@ void kvm_stage2_wp_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t e
>  
>  void stage2_unmap_vm(struct kvm *kvm);
>  int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type);
> -void kvm_uninit_stage2_mmu(struct kvm *kvm);
>  void kvm_free_stage2_pgd(struct kvm_s2_mmu *mmu);
>  int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
>  			  phys_addr_t pa, unsigned long size, bool writable);
> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 157bf4b81202..9dfa1a81e5c2 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -303,7 +303,7 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
>  	return 0;
>  
>  err_uninit_mmu:
> -	kvm_uninit_stage2_mmu(kvm);
> +	kvm_free_stage2_pgd(&kvm->arch.mmu);
>  	kvm_destroy_nested(kvm);
>  err_free_cpumask:
>  	free_cpumask_var(kvm->arch.supported_cpus);
> @@ -354,7 +354,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
>  	if (is_protected_kvm_enabled())
>  		pkvm_destroy_hyp_vm(kvm);
>  
> -	kvm_uninit_stage2_mmu(kvm);
> +	kvm_free_stage2_pgd(&kvm->arch.mmu);
> +	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
>  	kvm_destroy_mpidr_data(kvm);
>  
>  	kfree(kvm->arch.sysreg_masks);
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db7..8610c9d091c1 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -1117,12 +1117,6 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
>  	return err;
>  }
>  
> -void kvm_uninit_stage2_mmu(struct kvm *kvm)
> -{
> -	kvm_free_stage2_pgd(&kvm->arch.mmu);
> -	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
> -}
> -
>  static void stage2_unmap_memslot(struct kvm *kvm,
>  				 struct kvm_memory_slot *memslot)
>  {
> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 4d83281a7a28..2440ad9fed87 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -1472,7 +1472,7 @@ void kvm_arch_flush_shadow_all(struct kvm *kvm)
>  		if (!WARN_ON(atomic_read(&mmu->refcnt)))
>  			kvm_free_stage2_pgd(mmu);
>  	}
> -	kvm_uninit_stage2_mmu(kvm);
> +	kvm_free_stage2_pgd(&kvm->arch.mmu);
>  }
>  
>  /*
> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> -- 
> 2.56.1.911.g883d8bcb20-goog
> 
