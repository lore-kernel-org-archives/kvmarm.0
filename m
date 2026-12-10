Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921016;
	b=SHP6eM2njkBHOY/xGlGvlJGScyB1BSeRQEMlXjIqf/xfiKDjTsVX7m3C9Zjdq/BBM9e2
	 ii9U0oaKn2DzFFrzS2v8sDmYqRPSY7yRcY3bNV3E98jP92HiSwgqc5hy0YRGMk/wZbdxN
	 oByVAXidvL/bcvsfGtLsggDkqrJC3QQURV6J9PYv9ZPgV+MUQRdckJPFJkNRrQxTAd/iF
	 +M29Sbqdl2hrJJMK0jtMvuDK7SU57zNm7asJUQq7Mz3tXxvZkEO7UCkkZgCt78jWbCQFJ
	 mYD5gDIsu/a4z2WfJGhZyC+2sQt/J8F6SeVgIi83K+JnosA5sbuqVyrKCRxXf0HlMfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921016;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ItopwLFEZG+jXl84RRUQ352OaZA7a8spJVBdE75gzds=;
	b=b5DM4ugUQIgc9tcGMPJnDXFhgLg2fX3hGKLC+okBSJop2AZMNd04IRc3BHugwX93rA4n
	 OLuo8iYJst4G1ZSDAvLNLiDFmomKke0Kcqr+xZTQjPH6BQ/awsBfb7CXdOvSyb+5FagNY
	 FBiLHdwG+POchuqmGBE1BmTmyVZNd0C5GLIAzirth73euMwGrH/CFZrzcDGPuun2rxa6X
	 zBmQq07jVTYnit/urw9Awx93BZWAE9cWAdLyerSH223KH4ckwEMRMC3LBrWtzZ3GdyTdc
	 EE6j7wycWJJVl5YN+li8uMHbTQDiL3vHptY30o3V9nLHi/NwlkepnBGto/QnfD9e4Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VmvO9DS8;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A40B9606A335;
	Thu, 10 Dec 2026 16:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A40B9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VmvO9DS8
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 211CA143D;
	Thu, 10 Dec 2026 08:43:31 -0800 (PST)
Received: from [10.0.129.60] (e122027.cambridge.arm.com [10.0.129.60])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9DA113F632;
	Thu, 10 Dec 2026 08:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796921013; bh=cMQDv17v1uMJslAaiqwhYmuA7OwFHbYp0yg1KCzBAxc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VmvO9DS8JTUPn+cGdad5LY6H3RNAZEhqm6FP0xDSIUGPlI6ToBN1ZS3W0NICDdZrf
	 lG1tBGa0SlRLPmxhgUAOAeQMJnqYPhp8S84U30R32x5Dhw+vLcUtYfgFKG3GwGF+7h
	 6hVQ31gN8pfRTTn25t7Hg88aWoDjP8dbMAJ3nsOw=
Message-ID: <c3552d04-e2db-4a9a-b56e-82523a10140f@arm.com>
Date: Thu, 10 Dec 2026 16:43:26 +0000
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
To: Lokanadha M R <lokanadha.r@oss.qualcomm.com>, kvm@vger.kernel.org,
 kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
 <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>,
 Alexandru Elisei <alexandru.elisei@arm.com>,
 Christoffer Dall <christoffer.dall@arm.com>, Fuad Tabba <tabba@google.com>,
 linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-7-steven.price@arm.com>
 <dcf9220e-5893-4e15-bee2-74a5bfac63eb@oss.qualcomm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <dcf9220e-5893-4e15-bee2-74a5bfac63eb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 10/12/2026 11:05, Lokanadha M R wrote:
> 
> 
> On 04-12-2026 17:27, Steven Price wrote:
>> The RMM owns the stage 2 page tables for a realm, and KVM must request
>> that the RMM creates/destroys entries as necessary. The physical pages
>> to store the page tables are delegated to the realm as required, and can
>> be undelegated when no longer used.
>>
>> Creating new RTTs is the easy part, destroying them is a little more
>> tricky. The result of realm_rtt_destroy() can be used to effectively
>> walk the tree and destroy the entries (undelegating pages that were
>> given to the realm).
>>
>> REALM_DESTROY requires no RECs, live mappings, or non-root RTTs. Unmap
>> the protected IPA half, then use REALM_TERMINATE to move the Realm to
>> ZOMBIE. Destroy non-root RTTs before destroying the RD. Unprotected
>> entries are not live and need no explicit unmap. Undelegate the root
>> RTTs only after the RD has gone away.
>>
>> Signed-off-by: Steven Price <steven.price@arm.com>
>>
>> ---
>> Changes since v5:
>> - Place RTT teardown after the mapping helpers it calls. Use the
>>    Realm unmap helper directly during destruction.
>>
>> Changes since v4:
>> - Clarify Realm liveness and drop the stale start-level explanation.
>> - Fold the RTT destroy wrapper, use a scoped mutex guard, and unmap
>>    only private mappings during teardown.
>>
>> Changes since v3:
>> - Match VTCR's minimum of two stage-2 levels for Realm RTTs.
>> - Use explicit config_lock cleanup in Realm destruction.
>>
>> Changes since v2:
>> - Use the actual stage-2 start level and correct the RTT skip
>>    granularity. Free SRO state on final teardown errors.
>>
>> Changes since v1:
>> - Tear down created Realms in both NEW and ACTIVE states. Fix the
>>    RTT start level, page accounting on failed undelegation, and
>>    handling of RTT granules returned by RMI.
>> ---
>>   arch/arm64/include/asm/kvm_rmi.h |   3 +
>>   arch/arm64/kvm/mmu.c             |  17 +++-
>>   arch/arm64/kvm/rmi.c             | 164 +++++++++++++++++++++++++++++++
>>   3 files changed, 183 insertions(+), 1 deletion(-)
>>
>> diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/
>> asm/kvm_rmi.h
>> index 8d23d542bdd0..d23ec620195b 100644
>> --- a/arch/arm64/include/asm/kvm_rmi.h
>> +++ b/arch/arm64/include/asm/kvm_rmi.h
>> @@ -58,6 +58,7 @@ enum realm_state {
>>    * @state: The lifetime state machine for the realm
>>    * @ia_bits: Number of valid Input Address bits in the IPA
>>    * @start_level: Starting level of the Realm Translation Table
>> + * @stage2_unmapped: The Realm's protected stage-2 mappings have been
>> removed
>>    */
>>   struct realm {
>>       phys_addr_t rd_phys;
>> @@ -72,12 +73,14 @@ struct realm {
>>       enum realm_state state;
>>       unsigned int ia_bits;
>>       int start_level;
>> +    bool stage2_unmapped;
>>   };
>>     u32 kvm_rmm_ipa_limit(void);
>>     int kvm_init_realm(struct kvm *kvm);
>>   void kvm_destroy_realm(struct kvm *kvm);
>> +void kvm_realm_unmap_stage2_all(struct kvm *kvm);
>>     enum kvm_gfn_range_filter;
>>   diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
>> index 5e34555d4fa6..37adc20f0042 100644
>> --- a/arch/arm64/kvm/mmu.c
>> +++ b/arch/arm64/kvm/mmu.c
>> @@ -1149,9 +1149,24 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct
>> kvm_s2_mmu *mmu, unsigned long t
>>       return err;
>>   }
>>   +static void kvm_realm_uninit_stage2(struct kvm_s2_mmu *mmu)
>> +{
>> +    struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
>> +
>> +    guard(mutex)(&kvm->arch.config_lock);
>> +    if (kvm_realm_state(kvm) == REALM_STATE_NEW ||
>> +        kvm_realm_state(kvm) == REALM_STATE_ACTIVE) {
>> +        kvm_set_realm_state(kvm, REALM_STATE_DYING);
>> +        kvm_realm_unmap_stage2_all(kvm);
>> +    }
>> +}
>> +
> 
> A question about the teardown flow here.
> 
> Could REALM_STATE_DEAD be handled in kvm_realm_uninit_stage2()?
> If so, could the kvm_realm_unmap_stage2_all() call then be removed
> from kvm_destroy_realm()?
> 
> Since kvm_destroy_realm() currently runs after kvm_uninit_stage2_mmu(),
> I was wondering whether the additional unmap is needed for a specific
> state.

I think you're right we could drop the kvm_realm_unmap_stage2_all() call
from kvm_destroy_realm() by doing it in kvm_realm_uninit_stage2()
instead (for the DEAD state too).

As I mentioned to Kohei[1] the DYING/DEAD states are not really
functionally different but setting the state to DYING in
kvm_realm_uninit_stage2() is a bit weird if we're already in state DEAD
- hence the conditional. But moving the kvm_realm_unmap_stage2_all()
call out of the 'if' should work and removes the requirement to do it in
kvm_destroy_realm().

Thanks,
Steve

[1] https://lore.kernel.org/r/18b7e6a5-00c3-4ebc-a336-4005ca8a227f@arm.com

>>   void kvm_uninit_stage2_mmu(struct kvm *kvm)
>>   {
>> -    kvm_free_stage2_pgd(&kvm->arch.mmu);
>> +    if (kvm_realm_is_created(kvm))
>> +        kvm_realm_uninit_stage2(&kvm->arch.mmu);
>> +    else
>> +        kvm_free_stage2_pgd(&kvm->arch.mmu);
>>       kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
>>   }
>>   diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
>> index ee16f5364b9a..f176ea9184d7 100644
>> --- a/arch/arm64/kvm/rmi.c
>> +++ b/arch/arm64/kvm/rmi.c
>> @@ -102,6 +102,30 @@ static long realm_rtt_create(struct realm *realm,
>>       return rmi_rtt_create(realm->rd_phys, phys, addr, level);
>>   }
>>   +/*
>> + * realm_rtt_destroy - Destroy an RTT at @level for @addr.
>> + *
>> + * Returns - Result of the RMI_RTT_DESTROY call, and:
>> + * @rtt_granule:    RTT granule, if the RTT was destroyed.
>> + * @next_addr:        IPA corresponding to the next possible valid
>> entry we
>> + *            can target
>> + */
>> +static long realm_rtt_destroy(struct realm *realm, unsigned long addr,
>> +                  int level, phys_addr_t *rtt_granule,
>> +                  unsigned long *next_addr)
>> +{
>> +    unsigned long out_rtt;
>> +    long ret;
>> +
>> +    ret = rmi_rtt_destroy(realm->rd_phys, addr, level,
>> +                  &out_rtt, next_addr);
>> +
>> +    if (ret == RMI_SUCCESS)
>> +        *rtt_granule = out_rtt;
>> +
>> +    return ret;
>> +}
>> +
>>   static int realm_create_rtt_levels(struct realm *realm,
>>                      unsigned long ipa,
>>                      int level,
>> @@ -143,6 +167,125 @@ static int realm_create_rtt_levels(struct realm
>> *realm,
>>       return ret;
>>   }
>>   +static int realm_destroy_rtt_level(struct realm *realm, int level,
>> +                   unsigned long start, unsigned long end)
>> +{
>> +    ssize_t map_size;
>> +    unsigned long addr, next_addr;
>> +
>> +    if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
>> +        return -EINVAL;
>> +
>> +    map_size = kvm_granule_size(level - 1);
>> +    if (WARN_ON(!IS_ALIGNED(start, map_size)))
>> +        return -EINVAL;
>> +
>> +    for (addr = start; addr < end; addr = next_addr) {
>> +        phys_addr_t rtt_granule;
>> +        long ret;
>> +        unsigned long align_addr = ALIGN(addr, map_size);
>> +
>> +        next_addr = ALIGN(addr + 1, map_size);
>> +
>> +        if (next_addr > end || align_addr != addr) {
>> +            /*
>> +             * The target range is smaller than what this level
>> +             * covers, recurse deeper.
>> +             */
>> +            ret = realm_destroy_rtt_level(realm,
>> +                              level + 1,
>> +                              addr,
>> +                              min(next_addr, end));
>> +            if (ret)
>> +                return ret;
>> +            continue;
>> +        }
>> +
>> +        ret = realm_rtt_destroy(realm, addr, level,
>> +                    &rtt_granule, &next_addr);
>> +        if (ret < 0)
>> +            return ret;
>> +
>> +        switch (RMI_RESULT_STATUS(ret)) {
>> +        case RMI_SUCCESS:
>> +            free_rtt(rtt_granule);
>> +            break;
>> +        case RMI_ERROR_RTT:
>> +            if (next_addr > addr) {
>> +                /* Missing RTT, skip */
>> +                break;
>> +            }
>> +            /*
>> +             * We destroy the RTT range for the full IPA
>> +             * space, after everything is unmapped. Also we
>> +             * descend down only if we cannot destroy a
>> +             * top level RTT. Thus RMM must be able to walk
>> +             * to the requested level. e.g., a block mapping
>> +             * exists at L1 or L2.
>> +             */
>> +            if (WARN_ON(RMI_RESULT_DATA_LEVEL(ret) != level))
>> +                return -EBUSY;
>> +            if (WARN_ON(level == KVM_PGTABLE_LAST_LEVEL))
>> +                return -EBUSY;
>> +
>> +            /*
>> +             * The table has active entries in it, recurse deeper
>> +             * and destroy the RTTs.
>> +             */
>> +            next_addr = ALIGN(addr + 1, map_size);
>> +            ret = realm_destroy_rtt_level(realm,
>> +                              level + 1,
>> +                              addr,
>> +                              next_addr);
>> +            if (ret)
>> +                return ret;
>> +            /*
>> +             * Now that the child RTTs are destroyed,
>> +             * retry at this level.
>> +             */
>> +            next_addr = addr;
>> +            break;
>> +        default:
>> +            WARN_ON(1);
>> +            return -ENXIO;
>> +        }
>> +    }
>> +
>> +    return 0;
>> +}
>> +
>> +static int realm_destroy_rtts(struct kvm *kvm)
>> +{
>> +    struct realm *realm = &kvm->arch.realm;
>> +    unsigned int ia_bits = realm->ia_bits;
>> +
>> +    lockdep_assert_held(&kvm->arch.config_lock);
>> +    if (WARN_ON_ONCE(!realm->stage2_unmapped))
>> +        return -EINVAL;
>> +
>> +    /* Root RTTs remain until after the RD has been destroyed. */
>> +    return realm_destroy_rtt_level(realm, realm->start_level + 1,
>> +                       0, 1UL << ia_bits);
>> +}
>> +
>> +void kvm_realm_unmap_stage2_all(struct kvm *kvm)
>> +{
>> +    struct realm *realm = &kvm->arch.realm;
>> +
>> +    lockdep_assert_held(&kvm->arch.config_lock);
>> +
>> +    if (realm->stage2_unmapped)
>> +        return;
>> +
>> +    write_lock(&kvm->mmu_lock);
>> +    kvm_realm_unmap_range_filter(kvm, 0,
>> +                     BIT(realm->ia_bits - 1), true,
>> +                     KVM_FILTER_PRIVATE);
>> +    write_unlock(&kvm->mmu_lock);
>> +
>> +    realm->stage2_unmapped = true;
>> +}
>> +
>>   static int realm_unmap_cache_topup(struct kvm *kvm,
>>                      struct kvm_mmu_memory_cache *mc,
>>                      unsigned int needed, bool *lock_dropped)
>> @@ -352,14 +495,32 @@ void kvm_destroy_realm(struct kvm *kvm)
>>       struct realm *realm = &kvm->arch.realm;
>>       size_t pgd_size = kvm_pgtable_stage2_pgd_size(kvm->arch.mmu.vtcr);
>>   +    /*
>> +     * Serialize final Realm destruction with Realm creation and
>> stage-2 unmapping,
>> +     * which also access Realm state under config_lock.
>> +     */
>> +    guard(mutex)(&kvm->arch.config_lock);
>> +
>>       if (!kvm_realm_is_created(kvm))
>>           goto out_free_sro;
>>         kvm_set_realm_state(kvm, REALM_STATE_DYING);
>>   +    /*
>> +     * REALM_DESTROY requires the realm to be non-live: all RECs must
>> have
>> +     * been destroyed and the root RTTs must be empty. Unmap
>> protected IPAs
>> +     * and destroy any non-root RTTs before tearing down the RD. The
>> root
>> +     * RTT pages are still owned by the RMM at this point, so keep
>> the KVM
>> +     * pgtable alive until after REALM_DESTROY and undelegation.
>> +     */
>> +    kvm_realm_unmap_stage2_all(kvm);
>> +
>>       if (WARN_ON(rmi_realm_terminate(realm->rd_phys, realm->sro)))
>>           goto out_free_sro;
>>   +    if (WARN_ON(realm_destroy_rtts(kvm)))
>> +        goto out_free_sro;
>> +
>>       if (WARN_ON(rmi_realm_destroy(realm->rd_phys, realm->sro)))
>>           goto out_free_sro;
>>       rmi_free_delegated_page(realm->rd_phys);
>> @@ -370,6 +531,9 @@ void kvm_destroy_realm(struct kvm *kvm)
>>         kvm_set_realm_state(kvm, REALM_STATE_DEAD);
>>   +    /* Now that the realm is destroyed, free the entry-level RTTs. */
>> +    kvm_free_stage2_pgd(&kvm->arch.mmu);
>> +
>>   out_free_sro:
>>       kfree(realm->sro);
>>       realm->sro = NULL;
> 
> 
> Best Regards,
> Lokanadha M R

