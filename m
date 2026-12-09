Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828879;
	b=IvwjYNERDHsG74stY1y0N7tXsRot8kwONhagqHMoeafmGcQ2T3AdLMG6rNwPH62t+E+D
	 u+fhCHQTBg/Y0wIMNWYaQmqkJsLtKKSZlVC8FixR5/Zl1ttOy0Il2bB2XInFDyK5YyyD4
	 yx7BGcGZZ9pMygGQT3lhvliySXdClilCM6v8Kah9gX7mOkWWiUvQVIYh1Y2AhGfkRyETL
	 iQu+P2MQWD0Hct4j047E7NnQjAFk24N+kZ4PY9Kq24fY+/qK8Jim7mMZmFSPu3DCz3fw9
	 ylkh/NTMY0eUOzCuLnudUMOPuhn2dAdEKvltjThQfwnk7GMtS6u9Am86T7SuLaKc5rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828879;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9F4+yIIpwFAxSJXxEI5+1tqG4DBhF4MVUunoxRfBQMM=;
	b=LKLDVF6Kk/obPdnXFUaHhbyu8vXpsNqudCzhj0+b/Eisjtyw0/WT2J6jSB8vhj9X2BTH
	 eQLTENAg3ge9s9BC0THe+TgLrHuHdv65dK8dDEWlM2P/YnjxvaAlcGSQuXiw8uR9uf+sv
	 pqishYAuBPvcw/eLFecl3StYZrJorGs7PAponEcmnKA6YzUpjLFJier92CQ8GUeWGkefK
	 n6+lmwt5vp5r45mn0RQJGUv8dZimoDhMQLcdTYABL/Y8CCFs6X0kvOZtPcxXsvaN0PVzi
	 yCAFXzAd6V6jX+M9y/p/gEF/hRKIACallbqIhiHH/bTFSDbKvj5FIsGj1Jdf08m4COg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MDUdlSZD;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DED73606A31D;
	Wed,  9 Dec 2026 15:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MDUdlSZD
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2E80A1476;
	Wed,  9 Dec 2026 07:07:55 -0800 (PST)
Received: from [10.57.33.5] (unknown [10.57.33.5])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 73AEC3F632;
	Wed,  9 Dec 2026 07:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796828877; bh=o0hLW0iO9apsiZ6St156hbRX8IJ8tl4bbtNUY/OjhRw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=MDUdlSZDn6kKjwUz+fYqkFcaTyx0zjyLxJNPEjNp2rUqkMMc9x99QriLkKktnwU0m
	 3jNg8pWUwqIQ+M8BcyS4Pbhe7N2RshwobX4qT3qc6yUJfj1jV7xPPwaWSEeAh738ox
	 60qtifWOfFF5Ef7PVfHy90QYxsfMZFpANe0cIRvE=
Message-ID: <3db5d272-6f63-4dc5-a449-6ec53e2635e0@arm.com>
Date: Wed, 9 Dec 2026 15:07:50 +0000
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
Subject: Re: [PATCH v6 05/11] KVM: arm64: CCA: Add Realm RTT mapping and
 invalidation helpers
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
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
 <20261204115725.45272-6-steven.price@arm.com>
 <20261207103822.000047da@oss.qualcomm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261207103822.000047da@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 07/12/2026 18:38, Jonathan Cameron wrote:
> On Fri,  4 Dec 2026 11:57:12 +0000
> Steven Price <steven.price@arm.com> wrote:
> 
>> Add the RMI RTT creation and unmap helpers needed by CCA Realm stage-2
>> memory operations. REC exit handling and guest requested RIPAS changes
>> follow in the vCPU series.
>>
>> Signed-off-by: Steven Price <steven.price@arm.com>
> 
> A few code style suggestions inline.  It's in a pretty good state, but if
> you are respinning anyway, then some of these would give ever so slightly
> easier to read code.
> 
> With or without it is good enough I think.
> 
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Thanks for the suggestions, I think I agree with most of them.

Thanks,
Steve

> 
>>
>> ---
>> Changes since v5:
>> - Move RTT destruction into the following patch so creation and
>>   invalidation helpers precede teardown. Allow private unmap to top up
>>   its cache after dropping mmu_lock, then retry the RTT walk.
>>
>> Changes since v4:
>> - Drop RTT folding during unmap.
>> - Avoid cache topups during shared unmap; use atomic RTT splits and
>>   fall back to unmapping the whole block if a split fails.
>>
>> Changes since v3:
>> - Use the VTCR-derived Realm start level for RTT operations.
>>
>> Changes since v2:
>> - Use a local MMU cache during notifier invalidation, handle
>>   failed RTT splits, and validate RMI levels and cache state.
>>
>> Changes since v1:
>> - Rework RTT creation and folding around missing or existing RTTs.
>>   Use a shared RMI block-size helper and handle alignment, partial
>>   progress and errors in range operations.
>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
>> index 6a8bff1d8d46..ee16f5364b9a 100644
>> --- a/arch/arm64/kvm/rmi.c
>> +++ b/arch/arm64/kvm/rmi.c
> 
> 
>> +
>> +static int realm_create_rtt_levels(struct realm *realm,
>> +				   unsigned long ipa,
>> +				   int level,
>> +				   int max_level,
>> +				   struct kvm_mmu_memory_cache *mc)
> 
> This code is a little random on argument wrapping. Might be worth deciding
> on a style and sticking to it a little more closely.
> Trivial though so up to you whether to bother.
> 
>> +{
>> +	long ret = 0;
>> +	phys_addr_t rtt = PHYS_ADDR_MAX;
>> +
>> +	while (level++ < max_level) {
>> +		if (rtt == PHYS_ADDR_MAX)
>> +			rtt = alloc_rtt(mc);
>> +		if (rtt == PHYS_ADDR_MAX)
>> +			return -ENOMEM;
>> +
>> +		ret = realm_rtt_create(realm, ipa, level, rtt);
>> +		if (ret < 0)
>> +			break;
>> +
>> +		if (RMI_RESULT_STATUS(ret) == RMI_ERROR_RTT &&
>> +		    RMI_RESULT_DATA_LEVEL(ret) == level - 1) {
>> +			/* The RTT already exists, reuse the granule at the next level. */
>> +			ret = 0;
> 
> I'd be tempted to do this slightly differently to avoid the 'I'm fine reset the error code'
> that is going on here. With an extra return code variable for the one that is
> a long rather than an int.
> 
> 		result = realm_rtt_create(realm, ipa, level, rtt);
> 		if (result < 0) {
> 			ret = result;
> 			break;
> 		}
> 
> 		if (RMI_RESULT_STATUS(ret) == RMI_ERROR_RTT &&
> 		    RMI_RESULT_DATA_LEVEL(ret) == level - 1) {
> 			/* The RTT already exists, reuse the granule at the next level. */
> 			continue;
> 		}
> 
> 		
> 
> 		
>> +			continue;
>> +		}
>> +
>> +		if (ret) {
>> +			WARN(1, "Failed to create RTT at level %d: %ld\n",
>> +			     level, ret);
>> +			ret = -ENXIO;
>> +			break;
>> +		}
>> +		rtt = PHYS_ADDR_MAX;
>> +	}
>> +
>> +	if (rtt != PHYS_ADDR_MAX)
>> +		free_rtt(rtt);
>> +
>> +	return ret;
>> +}
>> +
>> +static int realm_unmap_cache_topup(struct kvm *kvm,
>> +				   struct kvm_mmu_memory_cache *mc,
>> +				   unsigned int needed, bool *lock_dropped)
>> +{
>> +	int ret;
>> +
>> +	*lock_dropped = false;
> 
> Why not set that in the if?   Maybe this code gets modified later and
> this makes more sense, but right now it seems like confining it
> to path where we return with it set to this would be cleaner.
> 
>> +	if (kvm_mmu_memory_cache_nr_free_objects(mc) >= needed)
>> +		return 0;
>> +
>> +	lockdep_assert_held_write(&kvm->mmu_lock);
>> +	write_unlock(&kvm->mmu_lock);
>> +	ret = __kvm_mmu_topup_memory_cache(mc, KVM_PGTABLE_LAST_LEVEL, needed);
>> +	write_lock(&kvm->mmu_lock);
>> +
>> +	*lock_dropped = true;
>> +	return ret;
>> +}
>> +
>> +static void realm_unmap_shared_range(struct kvm *kvm,
>> +				     unsigned long start,
>> +				     unsigned long end,
>> +				     bool may_block,
>> +				     struct kvm_mmu_memory_cache *mc)
>> +{
>> +	struct realm *realm = &kvm->arch.realm;
>> +	unsigned long rd = realm->rd_phys;
>> +	unsigned long next_addr, addr;
>> +	unsigned long shared_bit = BIT(realm->ia_bits - 1);
>> +
>> +	if (start >= end)
>> +		return;
>> +
>> +	/*
>> +	 * Callers may pass either an IPA range or its shared alias. Add the
>> +	 * shared bit only for the former. Use addition so an exclusive end at
>> +	 * shared_bit advances to the end of the IPA space.
>> +	 */
>> +	if (start < shared_bit) {
>> +		start += shared_bit;
>> +		end += shared_bit;
>> +	}
>> +
>> +	for (addr = start; addr < end; addr = next_addr) {
>> +		long ret;
>> +
>> +		ret = rmi_rtt_unprot_unmap(rd, addr, end, RMI_ADDR_TYPE_NONE,
> 
> Similar comment on rd not adding much to the one below.
> 
>> +					   0, &next_addr, NULL, NULL);
>> +		if (WARN_ON(ret < 0))
>> +			return;
>> +
>> +		switch (RMI_RESULT_STATUS(ret)) {
>> +		case RMI_SUCCESS:
>> +			break;
>> +		case RMI_ERROR_RTT: {
>> +			int err_level = RMI_RESULT_DATA_LEVEL(ret);
>> +			int level = find_map_level(realm, addr, end);
>> +
>> +			if (WARN_ON(err_level < realm->start_level ||
>> +				    err_level > KVM_PGTABLE_LAST_LEVEL))
>> +				return;
>> +
>> +			if (err_level >= level) {
>> +				/* Nothing present, so skip */
>> +				next_addr = ALIGN(addr + 1,
>> +						  kvm_granule_size(err_level));
>> +				break;
>> +			}
>> +
>> +			ret = realm_create_rtt_levels(realm, addr, err_level,
>> +						      level, mc);
>> +			if (!ret) {
> 
> Possibly similar comment to below, though in this case what is good and what
> is bad is less obvious. I'd still keep to handling the function call failed
> out of line pattern though.
> 
>> +				/* Retry with the RTT levels in place. */
>> +				next_addr = addr;
>> +				break;
>> +			}
>> +			WARN_ON(ret != -ENOMEM);
>> +
>> +			/* Splitting failed; unmap the entire existing block. */
>> +			next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
>> +			end = max(end, next_addr + kvm_granule_size(err_level));
>> +			break;
>> +		}
>> +		default:
>> +			WARN_ON(1);
>> +			return;
>> +		}
>> +
>> +		if (may_block)
>> +			cond_resched_rwlock_write(&kvm->mmu_lock);
>> +	}
>> +}
>> +
>> +static void realm_unmap_private_range(struct kvm *kvm,
>> +				      unsigned long start,
>> +				      unsigned long end,
>> +				      bool may_block,
>> +				      struct kvm_mmu_memory_cache *mc)
>> +{
>> +	struct realm *realm = &kvm->arch.realm;
>> +	unsigned long rd = realm->rd_phys;
>> +	unsigned long next_addr, addr;
>> +	bool try_topup = may_block;
>> +	long ret;
>> +
>> +	for (addr = start; addr < end; addr = next_addr) {
> 
> Given kernel is starting to move with the times you could do
> 
> 	for (unsigned long addr = start; addr < end; addr = next_addr) {
> 
> to make the loop variable scope explicit.
> Doesn't buy you that much in this particular case so up to you.
> 
>> +		unsigned long out_range;
>> +		unsigned long flags = RMI_ADDR_TYPE_SINGLE;
>> +		/* TODO: Optimise using RMI_ADDR_TYPE_LIST */
>> +
>> +		ret = rmi_rtt_data_unmap(rd, addr, end, flags, 0,
>> +					 &next_addr, &out_range, NULL);
> Maybe it changes in later patches, but if not I'd do
> 
> 		ret = rmi_rtt_data_unmap(realm->rd_phys, addr, end, flags, 0,
> 
> as the local variable rd isn't adding much.  Not important though.
> 
>> +		if (WARN_ON(ret < 0))
>> +			return;
>> +
>> +		switch (RMI_RESULT_STATUS(ret)) {
>> +		case RMI_SUCCESS:
>> +			ret = undelegate_range_desc(out_range);
>> +			if (WARN_ON(ret))
>> +				return;
>> +			break;
>> +		case RMI_ERROR_RTT: {
>> +			int err_level = RMI_RESULT_DATA_LEVEL(ret);
>> +			int level = find_map_level(realm, addr, end);
>> +
>> +			if (WARN_ON(err_level < realm->start_level ||
>> +				    err_level > KVM_PGTABLE_LAST_LEVEL))
>> +				return;
>> +
>> +			if (err_level >= level) {
>> +				/* Nothing present, so skip this RTT entry. */
>> +				next_addr = ALIGN(addr + 1,
>> +						  kvm_granule_size(err_level));
> 
> It is new code, if the relevant maintainers aren't fussy I'd go a bit longer to
> have code like this on one line.  Trivial though so up to you.
> 
>> +				break;
>> +			}
>> +
>> +			if (try_topup) {
>> +				bool lock_dropped;
>> +
>> +				if (realm_unmap_cache_topup(kvm, mc,
>> +							    level - err_level,
>> +							    &lock_dropped))
>> +					try_topup = false;
>> +				if (lock_dropped) {
>> +					/* Retry the RTT walk with mmu_lock held. */
>> +					next_addr = addr;
>> +					break;
>> +				}
>> +			}
>> +
>> +			ret = realm_create_rtt_levels(realm, addr, err_level,
>> +						      level, mc);
>> +			if (!ret) {
> 
> Whilst I can see you did this for line length, I'd have just gone long and kept
> the good path inline and bad path out of line. Mixing if (ret) and if (!ret)
> adds some to the review complexity a tiny bit.
> 
> 			if (ret) {
> 				/* A failed split cannot leave the backing pages mapped. */
> 				KVM_BUG_ON(1, kvm);
> 				next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
> 				end = max(end, next_addr + kvm_granule_size(err_level));
> 				break;
> 			}
> 
> 			next_addr = addr;
> 			break;
> 
>> +				next_addr = addr;
>> +				break;
>> +			}
>> +
>> +			/* A failed split cannot leave the backing pages mapped. */
>> +			KVM_BUG_ON(1, kvm);
>> +			next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
>> +			end = max(end, next_addr + kvm_granule_size(err_level));
>> +			break;
>> +		}
>> +		default:
>> +			WARN_ON(1);
>> +			return;
>> +		}
>> +
>> +		if (may_block)
>> +			cond_resched_rwlock_write(&kvm->mmu_lock);
>> +	}
>> +}
> 
>> diff --git a/drivers/firmware/arm_rmm/rmi.c b/drivers/firmware/arm_rmm/rmi.c
>> index 77255a90e0a6..a9f42c9a4f79 100644
>> --- a/drivers/firmware/arm_rmm/rmi.c
>> +++ b/drivers/firmware/arm_rmm/rmi.c
>> @@ -11,7 +11,6 @@
>>  #include <linux/slab.h>
>>  
>>  #include <asm/memory.h>
>> -#include <asm/pgtable-hwdef.h>
>>  
>>  /* RMM v2.0 defines RmiFeatureRegister0 to RmiFeatureRegister4. */
>>  static unsigned long rmi_feat_reg_cache[5] __ro_after_init;
>> @@ -183,15 +182,6 @@ int rmi_free_delegated_page(phys_addr_t phys)
>>  }
>>  EXPORT_SYMBOL_GPL(rmi_free_delegated_page);
>>  
>> -/*
>> - * Convert the RmiAddrBlockSize to actual size. This is used in RmiDonateReq
>> - * and RmiAddrRangeDesc*.
>> - */
>> -static unsigned long rmi_addr_block_size_to_bytes(unsigned long block_size_fld)
>> -{
>> -	return BIT(ARM64_HW_PGTABLE_LEVEL_SHIFT(3 - block_size_fld));
>> -}
> 
> I suppose it doesn't matter that much as it's small but I'd have
> preferred code move in a separate patch from more substantial changes.
> I know not everyone agrees with that approach to splitting patches though
> and its not my bit of the tree to be fussy about this!
> 
>> -
>>  /*
>>   * free_addr_range: Free memory described by the address range entry, which may
>>   *		    be partially consumed by RMM.
>> diff --git a/include/linux/arm-rmi-cmds.h b/include/linux/arm-rmi-cmds.h
>> index a84e50ac851c..1a885f1017df 100644
>> --- a/include/linux/arm-rmi-cmds.h
>> +++ b/include/linux/arm-rmi-cmds.h
>> @@ -13,8 +13,16 @@
>>  #include <linux/string.h>
>>  #include <linux/types.h>
>>  
>> +#include <asm/pgtable-hwdef.h>
>> +
>>  #define RMI_MAX_ADDR_LIST	256
>>  
>> +/* Convert the block size used by RmiDonateReq and RmiAddrRangeDesc. */
>> +static inline unsigned long rmi_addr_block_size_to_bytes(unsigned long block_size)
>> +{
>> +	return BIT(ARM64_HW_PGTABLE_LEVEL_SHIFT(3 - block_size));
>> +}
>> +
>>  struct rmi_sro_state {
>>  	struct arm_smccc_1_2_regs regs;
>>  	int addr_count;
> 

