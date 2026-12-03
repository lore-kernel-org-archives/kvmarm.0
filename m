Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293975;
	b=ZpJwrcLOr6/+HfmZhTwRoq7s7hQHbx0HShg1DPc3OAen0qW3ZwgH/F45BcwRDghQ1QdY
	 tbsL3j8NBzl11wd0xH33c4ArzXQ7yqAXYLkb36ZdHQxFlVEg0KNON8hC4gW2JtMN8YJJP
	 MojtE5UlneCrJh9XyHYKlLY11M5h3OdDARgNeB67NMGENn+Relcjf7tTiQEn2+R3RvY0j
	 MywLHpiA45xO/wla7n1Cl7XjxOqUgurSN7j8W9VwxbyepLEmqjTY2y/TJUi5M4lJNtMrp
	 ZKt24x88/S1lEgUklibCunf5L0E4ERpFexqwKerQcm962dK+AmDJ+96WyTWWe9lbdLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293975;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NCQTIS6eO+ZYvJj0vCCZfSBUEqRCnBOZ0gDheGICzVk=;
	b=D9Gx72YYoDR6HzqIJhrCYxkDXuJPoIm7NOoPOZJFoI4//n/V47KnvOAC+Zzr/D7ilJrS
	 zzcd6Qg+pFmJO8CWTtPrWqvfiXQh5CHnRBeSV3VsBJMjdL1UQ29yzOPeMndBkwopUqrDm
	 lqp+CWqd4gLqbs+/pOCVJ6YHuiei0CF2mcskFB+8mdg67IirOdz7Rhvp0K7gxqtLKVvKE
	 uOWqjw3yN3EtwB1qW9lgQHv3R3NnvMkl5ZklQUDR0uP2NLOKZ6XzPCG1syGw9fn8A5E6b
	 B3BJp/aQyTKi15UYDVje7zHys+6GzCt3CI9LdWYiW7eMkTL1zFWMweFDT01vxW8qa8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=do1QYOnK;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC40A606A339
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 10:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC40A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=do1QYOnK
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 94D4E1477
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 02:32:50 -0800 (PST)
Received: from [10.57.33.131] (unknown [10.57.33.131])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 901723F86F
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 02:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796293973; bh=1Dmg+vLND0Eu5sCUWqzEnH1zY38Bj2Uke9wnmS77HW0=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=do1QYOnKnqifXTarQHr1MPiTSYgYGrBAw9a0+ws3vu0WEJ9Bjywb8AoQN0Bto+AwG
	 rEOx8DAUBFFbbDH9mOeULdDV83QhjPuRvOZx3psGP0S4bEJCaoVG5ZPVzNhNItAblM
	 I2+FjJFfdVzgvKFQ+dX2Pt6mAWZQauuIfb3tnV8o=
Message-ID: <fb030bef-0c7e-4372-80dc-efdb752d5756@arm.com>
Date: Thu, 3 Dec 2026 10:32:49 +0000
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
Subject: Re: [PATCH v5 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Content-Language: en-GB
To: kvmarm@lists.linux.dev
References: <20261130142534.219108-1-steven.price@arm.com>
 <20261130142534.219108-11-steven.price@arm.com>
 <sashiko-outbox-241452@kernel.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <sashiko-outbox-241452@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30/11/2026 14:58, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] KVM: arm64: block mapping over child RTT fails in
>    realm_map_unprotected()
> --
> 
> commit 23c673437d9940025385704ad240e79450d0dcaa
> Author: Steven Price <steven.price@arm.com>
> 
> KVM: arm64: CCA: Support runtime faulting of memory
> 
> This commit adds runtime stage-2 fault handling for Realm VMs, mapping
> private guest_memfd pages into the protected IPA range via the RMM and
> shared guest_memfd or userspace-backed memslot pages into the unprotected
> IPA range.
> 
>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
>> index 4690df0a5d29a..ce1e7f9a8011c 100644
>> --- a/arch/arm64/kvm/rmi.c
>> +++ b/arch/arm64/kvm/rmi.c
>> @@ -478,6 +478,273 @@ void kvm_realm_unmap_range_filter(struct kvm *kvm, unsigned long start,
>>   	}
>>   }
>>   
>> +static unsigned long addr_range_desc(struct realm *realm,
>> +				     unsigned long ipa, unsigned long phys,
>> +				     unsigned long size, unsigned long state)
>> +{
>> +	unsigned long count = 1;
>> +	unsigned long out;
>> +	int rmi_size;
>> +
>> +	for (rmi_size = KVM_PGTABLE_LAST_LEVEL - realm->start_level;
>> +	     rmi_size >= 0; rmi_size--) {
>> +		unsigned long entry_size = rmi_addr_block_size_to_bytes(rmi_size);
>> +
>> +		if (size >= entry_size && IS_ALIGNED(ipa, entry_size) &&
>> +		    IS_ALIGNED(phys, entry_size))
>> +			break;
>> +	}
> 
> [ ... ]
> 
>> +static int realm_map_unprotected(struct kvm *kvm,
>> +				 unsigned long ipa,
>> +				 kvm_pfn_t pfn,
>> +				 unsigned long size,
>> +				 enum kvm_pgtable_prot prot,
>> +				 struct kvm_mmu_memory_cache *memcache,
>> +				 phys_addr_t *mapped_top)
>> +{
> 
> [ ... ]
> 
>> +	while (ipa < ipa_top) {
>> +		unsigned long range_desc = addr_range_desc(realm, ipa, phys,
>> +							   ipa_top - ipa,
>> +							   RMI_OP_MEM_UNDELEGATED);
>> +		unsigned long call_top = ipa + RMI_ADDR_RANGE_COUNT(range_desc) *
>> +			rmi_addr_block_size_to_bytes(RMI_ADDR_RANGE_BLOCK_SIZE(range_desc));
>> +		unsigned long out_top;
>> +
>> +		ret = rmi_rtt_unprot_map(rd, ipa, call_top, flags, range_desc,
>> +					 &out_top);
>> +		if (ret < 0)
>> +			return ret;
>> +
>> +		if (ret) {
>> +			/* Create missing RTTs and retry */
>> +			int level = RMI_RESULT_DATA_LEVEL(ret);
>> +			int req_level = KVM_PGTABLE_LAST_LEVEL -
>> +				RMI_ADDR_RANGE_BLOCK_SIZE(range_desc);
>> +
>> +			if (RMI_RESULT_STATUS(ret) == RMI_BLOCKED)
>> +				return -EAGAIN;
>> +			if (RMI_RESULT_STATUS(ret) != RMI_ERROR_RTT ||
>> +			    ++retries > KVM_PGTABLE_LAST_LEVEL + 2 ||
>> +			    level < realm->start_level)
>> +				return -ENXIO;
>> +
>> +			/* Replace an existing mapping to update its permissions. */
>> +			if (level >= req_level) {
>> +				realm_unmap_shared_range(kvm, ipa, ipa_top, false,
>> +							 memcache);
>> +				continue;
>> +			}
> 
> [Severity: High]
> Can realm_map_unprotected() fail with -ENXIO when installing a block
> mapping over an IPA range that already has a deeper child RTT table?
> 
> When realm_s2_fault_map() promotes mapping_size to PMD_SIZE for a THP
> (for example, on a write fault or after khugepaged collapse in a 2MB
> range where a 4KB page was previously faulted in), addr_range_desc()
> selects a block mapping at req_level = 2.  Because a level 3 RTT table
> already exists, rmi_rtt_unprot_map() fails with RMI_ERROR_RTT and returns
> level >= req_level.
> 
> realm_unmap_shared_range() only calls rmi_rtt_unprot_unmap() to clear
> leaf entries and does not destroy or fold the empty child RTT table.
> Each retry therefore attempts the same level 2 block mapping over the
> still-present table entry until retries exceeds KVM_PGTABLE_LAST_LEVEL + 2
> and KVM_RUN fails with -ENXIO.


No, this is not true. RMM will make progress by mapping as much as it
can by mapping pages in the L3 table.

Cheers
Suzuki


> 

