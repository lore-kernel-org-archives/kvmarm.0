Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598284;
	b=lZdc9BhD85HOZDx7lAZvhUMoK75HXRXhDad/39JVjGrNy0hhr2Vr8/g2/hj/BHawGnn+
	 nINSZnLzVyFq5ZQi1iJcvhPhhkDzFm3YTuW3LWZClAg6Vz8I5Wr2mWZs3AyxZHhmz5owV
	 JP4YLHPF0dyDLVpFEUSBeR6s62wJsY3kQ0J4o0faI8etBSnugfi/5dscWv8e1BRr32b9m
	 Ksn07stoqcy6OeZgDWlhoikHLgCKb6JVkdAPMJaGnZ3nMluemt1r6deJKLYTd3GycxfdY
	 Gm98L9OzAxy8pi7gJ3p9ezHDVj3WSJV7L1zGi943h8Aznnm+Tt8MC8Dqi9OnY6Qg2/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598284;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8HIXGMiRbJk+7Vd+921bOF5mtCtSfVBUupvYT8V5+x8=;
	b=pm5QDfD7Hwa+W5wHA2E4eZlO7Nk/z4p/O92yJhX13iuoMiKkJmaKxMGp+5KuonpGWdNm
	 z0I12/ztdJHpGu5RXGpW9uzm0A8B4QBPLMAdpC2xjapLjzY0fymqs48yR4Afyt0p7TzYK
	 1NZ4FmL1qZ36tqqFhuCwJfzDYu8faRHF4hwWpyiy7JRiO6RD51OxSPTK9x9AE/Ie2Oy8a
	 fCvOxgbqJxizPcnm+gIoyFVKkmTjiO6JmmpPSm1T2Pc23GWQ9CaNok7nT53iSOKQv7rjC
	 oPQe/8bLE8RQZLO02OviSFSL1ESxYNZpaWrKMSIMfM5eVEMk73HMisiXh9sf6JjgDrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lgA4XbDj;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 946CD606A699;
	Sun,  6 Dec 2026 23:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 946CD606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lgA4XbDj
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D983C1477;
	Sun,  6 Dec 2026 15:04:38 -0800 (PST)
Received: from [10.57.33.69] (unknown [10.57.33.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 634763F86F;
	Sun,  6 Dec 2026 15:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796598281; bh=a7HShK6ECCwu1f4/yeNq50lgLE4UmHomNEtFIh1A7zY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=lgA4XbDjuRGjBBkiyOZjP1XabOMlZ9f5W4MmD5IE4q7StEJsNJMWPCCfetBv5Vuc1
	 TbDqU7QTxxriH9FaOQGDd8HzvkCYKir8NsU3Aui0N8Jw1CQOfgOm12L1xfZIpXocN4
	 xjgFb+aq1V8eDtzQf5MZ/ojjGvUrh0hw7yMnXjHg=
Message-ID: <4e43aa6d-13b5-4fa0-a591-227b9b6f569f@arm.com>
Date: Sun, 6 Dec 2026 23:04:38 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 06/11] KVM: arm64: CCA: Destroy RTTs
Content-Language: en-GB
To: sashiko-reviews@lists.linux.dev, Steven Price <steven.price@arm.com>,
 kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>,
 Fuad Tabba <tabba@google.com>, Kohei Enju <enju.kohei@fujitsu.com>,
 Gavin Shan <gshan@redhat.com>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-7-steven.price@arm.com>
 <sashiko-outbox-249789@kernel.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <sashiko-outbox-249789@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 04/12/2026 12:28, sashiko-bot@kernel.org wrote:
 > Thank you for your contribution! Sashiko AI review found 3 potential
 > issues to consider:
 > - [Medium] KVM: arm64: kvm_destroy_realm() leaks mmu->pgt and
 >    last_vcpu_ran on error
 > - [Low] KVM: arm64: mix of guard(mutex) and goto cleanup in
 >    kvm_destroy_realm()
 > - [Low] KVM: arm64: mismatched RMI_SUCCESS check in realm_rtt_destroy()
 > --
 >
 > commit 4cf622c6d71a9932890c5983b5d74291beb02ebe
 > Author: Steven Price <steven.price@arm.com>
 >
 > KVM: arm64: CCA: Destroy RTTs
 >
 > This commit adds helpers to unmap a Realm's protected stage-2 range and
 > recursively destroy non-root Realm Translation Tables (RTTs) during Realm
 > teardown, deferring kvm_free_stage2_pgd() until after the RD is destroyed
 > and the root RTTs are undelegated.
 >
 >> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
 >> index ee16f5364b9aa..f176ea9184d7c 100644
 >> --- a/arch/arm64/kvm/rmi.c
 >> +++ b/arch/arm64/kvm/rmi.c
 >> @@ -102,6 +102,30 @@ static long realm_rtt_create(struct realm *realm,
 >>   	return rmi_rtt_create(realm->rd_phys, phys, addr, level);
 >>   }
 >>
 >> +/*
 >> + * realm_rtt_destroy - Destroy an RTT at @level for @addr.
 >> + *
 >> + * Returns - Result of the RMI_RTT_DESTROY call, and:
 >> + * @rtt_granule:	RTT granule, if the RTT was destroyed.
 >> + * @next_addr:		IPA corresponding to the next possible valid entry we
 >> + *			can target
 >> + */
 >> +static long realm_rtt_destroy(struct realm *realm, unsigned long addr,
 >> +			      int level, phys_addr_t *rtt_granule,
 >> +			      unsigned long *next_addr)
 >> +{
 >> +	unsigned long out_rtt;
 >> +	long ret;
 >> +
 >> +	ret = rmi_rtt_destroy(realm->rd_phys, addr, level,
 >> +			      &out_rtt, next_addr);
 >> +
 >> +	if (ret == RMI_SUCCESS)
 >> +		*rtt_granule = out_rtt;
 >> +
 >> +	return ret;
 >> +}
 >
 > [ ... ]
 >
 >> +	for (addr = start; addr < end; addr = next_addr) {
 >> +		phys_addr_t rtt_granule;
 >
 > [ ... ]
 >
 >> +		ret = realm_rtt_destroy(realm, addr, level,
 >> +					&rtt_granule, &next_addr);
 >> +		if (ret < 0)
 >> +			return ret;
 >> +
 >> +		switch (RMI_RESULT_STATUS(ret)) {
 >> +		case RMI_SUCCESS:
 >> +			free_rtt(rtt_granule);
 >> +			break;
 >
 > [Severity: Low]
 > This question rests on an RMM ABI detail that could not be confirmed from
 > the kernel source: can SMC_RMI_RTT_DESTROY return a non-negative 
RmiResult
 > with RMI_RESULT_STATUS(ret) == RMI_SUCCESS while any upper bits are
 > non-zero?
 >

This is not true. RMI_SUCCESS doesn't have associated code. See 
RmiResult type encodings, Section B4.6.79, RMM-v2.0-beta4



 > If so, rmi_rtt_destroy() sets *out_rtt (switching on 
RMI_RESULT_STATUS(ret))
 > and returns the raw result, but realm_rtt_destroy() skips assigning
 > *rtt_granule because it tests ret == RMI_SUCCESS. 
realm_destroy_rtt_level()
 > then enters case RMI_SUCCESS and passes the uninitialized stack variable
 > rtt_granule to free_rtt(), which can corrupt memory or crash during Realm
 > teardown.  Checking RMI_RESULT_STATUS(ret) == RMI_SUCCESS in
 > realm_rtt_destroy() would avoid depending on the upper bits being zero.
 >
 > [ ... ]
 >
 >> @@ -352,14 +495,32 @@ void kvm_destroy_realm(struct kvm *kvm)
 >>   	struct realm *realm = &kvm->arch.realm;
 >>   	size_t pgd_size = kvm_pgtable_stage2_pgd_size(kvm->arch.mmu.vtcr);
 >>
 >> +	/*
 >> +	 * Serialize final Realm destruction with Realm creation and 
stage-2 unmapping,
 >> +	 * which also access Realm state under config_lock.
 >> +	 */
 >> +	guard(mutex)(&kvm->arch.config_lock);
 >> +
 >>   	if (!kvm_realm_is_created(kvm))
 >>   		goto out_free_sro;
 >
 > [Severity: Low]
 > This isn't a bug, but kvm_destroy_realm() mixes guard(mutex) with
 > goto out_free_sro cleanup.  Should it use explicit mutex_lock() and
 > mutex_unlock() (or scope-based cleanup for realm->sro as well) instead of
 > mixing the two styles?
Ack, this is a valid coding style issue.

 >
 >>   	kvm_set_realm_state(kvm, REALM_STATE_DYING);
 >>
 >> +	/*
 >> +	 * REALM_DESTROY requires the realm to be non-live: all RECs must have
 >> +	 * been destroyed and the root RTTs must be empty. Unmap protected 
IPAs
 >> +	 * and destroy any non-root RTTs before tearing down the RD. The root
 >> +	 * RTT pages are still owned by the RMM at this point, so keep the KVM
 >> +	 * pgtable alive until after REALM_DESTROY and undelegation.
 >> +	 */
 >> +	kvm_realm_unmap_stage2_all(kvm);
 >> +
 >>   	if (WARN_ON(rmi_realm_terminate(realm->rd_phys, realm->sro)))
 >>   		goto out_free_sro;
 >>
 >> +	if (WARN_ON(realm_destroy_rtts(kvm)))
 >> +		goto out_free_sro;
 >> +
 >>   	if (WARN_ON(rmi_realm_destroy(realm->rd_phys, realm->sro)))
 >>   		goto out_free_sro;
 >>   	rmi_free_delegated_page(realm->rd_phys);
 >> @@ -370,6 +531,9 @@ void kvm_destroy_realm(struct kvm *kvm)
 >>
 >>   	kvm_set_realm_state(kvm, REALM_STATE_DEAD);
 >>
 >> +	/* Now that the realm is destroyed, free the entry-level RTTs. */
 >> +	kvm_free_stage2_pgd(&kvm->arch.mmu);
 >> +
 >>   out_free_sro:
 >>   	kfree(realm->sro);
 >>   	realm->sro = NULL;
 >
 > [Severity: Medium]
 > Does jumping to out_free_sro on teardown errors leak mmu->pgt and
 > mmu->last_vcpu_ran?
 >
 > Because kvm_uninit_stage2_mmu() skips kvm_free_stage2_pgd() for created
 > Realms, kvm_destroy_realm() is the only path that frees the host-only
 > allocations created in kvm_init_stage2_mmu().  When 
rmi_realm_terminate(),
 > realm_destroy_rtts(), rmi_realm_destroy(), or rmi_undelegate_range() 
fails,
 > skipping kvm_free_stage2_pgd() intentionally retains the still-delegated
 > pgt->pgd pages, but it also permanently leaks the non-delegated mmu->pgt
 > slab object and mmu->last_vcpu_ran per-CPU allocation.
 >
 > Separating freeing of the host-only mmu->pgt and mmu->last_vcpu_ran
 > allocations from freeing the delegated pgt->pgd pages would avoid leaking
 > them on error.
Maybe, we could hold extra refcount on the pgd pages and the rest should
work fine, freeing the non-delegated resources.

Suzuki
