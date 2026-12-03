Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290566;
	b=rzekcimK+FRhktyJpTv8o0rGqcMshhBG9VfKXVic9hUT4nvmDaqooXEecuhU4kztp1gr
	 hDRxBGux23wVlqhKiH99UN5rnK5ghtp5N6I61BcZXTQFk63pzvD7MUqFLUhyeEr9hzyNS
	 +/eggS0OvzlF9oeX3COnJoQ6EhCtQr3shDMbvSpLL9BSKnEmlhnKEbzWPgznei14UCwx5
	 Hc6u90zUsla2iQQxuMPHbY0EQuF5BomvF/bAyS/8mi+Jq4qa3cRHdzobDRMT3CXjD05FL
	 bjEfGJyayujgmg1X2BRdPW577MrYcY6niUCHU2iCho6TwWuAsYVNHyU0TWadJ4TsphQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290566;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=L66Fe0WHiHa7QR5gMz3B1ZQMDN4OTGgU+stWV53c1D4=;
	b=ax+MQ/ITt/2AsDATQDKDHeGooQId2DVH1XnnmbhRNsx8YglT7BNtPpbm5avHf9NJEHgG
	 81L/aKkaSHWOU1sBBZyahctAP6oOnKFSAuxWs/ZJE9XR/KFb+LRuRVla8AaR31GI8BWwX
	 k47zr0AedwRISQ5F9w0PXwnl1nZGDeuFSLK42v00OOYkImE9SA76r+iHSv65plXPcV57G
	 tIDvGzDDzc4ynXDZnaNnyFpVcgyYdDUr6sY3BditKUzBqwCuPuE1DgHoUkflp1MvnXZAw
	 29W2tEEIo0Cov6697J0cE3KIhhbDO2Kr6u4yTfIlszWmbfL3lrv/3c+MXm8NPhHxELw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Rv4cUHQG;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B75C8606A322;
	Thu,  3 Dec 2026 09:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B75C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Rv4cUHQG
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C5B5B1516;
	Thu,  3 Dec 2026 01:36:01 -0800 (PST)
Received: from [10.0.128.193] (e122027.cambridge.arm.com [10.0.128.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 60AD83F7D8;
	Thu,  3 Dec 2026 01:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796290564; bh=TJxqXTl7QvEDJ+zr+OtqVx1Pnnrr4zCfgOUElnPC6Kc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Rv4cUHQGFK7wIDqVVWuxUVg+4qrRJXqpDyAhf/uMF0acmUeYiTvLbmhWfSYuS7asU
	 e5JTYT4HNsx+JQR2sVp90bet4/YPq8dPeApS9QRUrfSCnVLzeynGxHReayB+MuS12I
	 DhDaPtzOALLFMxz6dVmDvciaBcpkbRIREZ8SoqsE=
Message-ID: <eccd164c-ebd8-4667-b56c-ab3f40485557@arm.com>
Date: Thu, 3 Dec 2026 09:35:57 +0000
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
To: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org,
 kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261130142534.219108-1-steven.price@arm.com>
 <20261130142534.219108-11-steven.price@arm.com>
 <sashiko-outbox-241452@kernel.org>
Content-Language: en-GB
From: Steven Price <steven.price@arm.com>
In-Reply-To: <sashiko-outbox-241452@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30/11/2026 14:58, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] KVM: arm64: block mapping over child RTT fails in
>   realm_map_unprotected()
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
>>  	}
>>  }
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
> 

This has been raised internally to get some clarification on. The
intention is that rmi_rtt_unprot_map() would not fail in this case (it
would instead map the entries at level 3). There's an RMM patch to align
with this behaviour here:

https://review.trustedfirmware.org/c/TF-RMM/tf-rmm/+/57412

Thanks,
Steve


