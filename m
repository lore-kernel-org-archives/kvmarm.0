Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919014;
	b=A7NovxO/BwFt6e04FgQLJgTPd2FVSL+5faafVMqwYrYjcoZufEEnnbTn6adjSJ1hwWCC
	 xPOjzk891/dUxiHlcW6f76JNM16/lD5u5v28KAW/c2h0dwg1g+tTpv6x5h3j2fi+IkhKP
	 X9hDAUobXc1QqXuvhebeg+dNUlUDFJUbz8MJA9+I/r/h37nuJ/0RDXSrv391cXxG31m1e
	 0bTKUK59oy6qsq05k5tJZLkd51CuNN1JJWxsgA5E/s2VDd2SzvFqk+nJXqrGD71J+/EZB
	 rvtmHW2m0Ux5SqASfL3b8E4AR2V3Ccod350zWsEcC/2LDXzO9BkqCqCRFGrnHLfhxIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919014;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=e6LhQZNZhNWDf722fZCC8UPcrYeGr9NW8VlWDkYXMkE=;
	b=b/Nqxd46UDyfuPGbvqeSTsD2ijBtC3+VzUWnTNwNABryz1u2cGflzeWEPzaLrstYEG6S
	 sEUMeG4eGvQ0YN5+hywUSawVywXWtagu/y2M4A/x5EtwMmgv49BOUyCBV+DRMu+plxKIZ
	 C81dOuSjoM1+9nh+CqD8yfS9BZSXO8c6sEXAr0x9j4+U7XvDxqVpfRS1Jy0CMIu9YL9QX
	 mg5z3FpQ4qLhC/SefsfqQX39nEMPiPAUAq4SSA7taGrd0m2S6iERhWPoDibN94Z6nPgcz
	 vpZbw0wqwW7/6ryq7Pj7vWN8xbTnbFikFA9nRpPiGvAvMAXkNtxF9l5LqMNpYOCa5Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AjPuFhmq;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4AD0606A31D;
	Thu, 10 Dec 2026 16:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4AD0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AjPuFhmq
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 16F5B1476;
	Thu, 10 Dec 2026 08:10:09 -0800 (PST)
Received: from [10.0.130.28] (Suzukis-MBP.cambridge.arm.com [10.0.130.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 831AC3F632;
	Thu, 10 Dec 2026 08:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796919011; bh=cxeSjybCneCAh+nm/4ko74xn66BbEa5RUNp87ivKo9I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=AjPuFhmqeM2RISvPquETRWAYVka14jZhfAsdcj5Qhhm/TS/A/+pn40TgxvjFzx4GU
	 bT6F/RlgAd6TbCHYj0TZw40Xz8/5jd0E88x12ntu4pgqDIedc6Wc7rMlJgnE8CkIJS
	 kzQFi/BN/OKQWOnStL+dwzcBBfUSBtcMGZxw5IcQ=
Message-ID: <37432847-bd49-4271-a8aa-b72b25c00a4e@arm.com>
Date: Thu, 10 Dec 2026 16:10:09 +0000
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
Subject: Re: [PATCH v7 05/11] KVM: arm64: CCA: Add Realm RTT mapping and
 invalidation helpers
Content-Language: en-GB
To: sashiko-reviews@lists.linux.dev, Steven Price <steven.price@arm.com>,
 kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-6-steven.price@arm.com>
 <sashiko-outbox-260910@kernel.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <sashiko-outbox-260910@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/12/2026 11:30, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] KVM: arm64: undelegate_range_desc() does not pin pages or
>    retry on failure
> - [Low] KVM: arm64: question on RMI_ERROR_RTT handling in
>    realm_create_rtt_levels()
> --
> 
> commit f92fcb86c7bc271e2ccca23700313a3b3e8e992f
> Author: Steven Price <steven.price@arm.com>
> 
> KVM: arm64: CCA: Add Realm RTT mapping and invalidation helpers
> 
> This commit adds RMI RTT creation and stage-2 unmap helpers for CCA Realms,
> and moves rmi_addr_block_size_to_bytes() to include/linux/arm-rmi-cmds.h so
> KVM can share it with the RMM driver.
> 
>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
>> index e20d71f5553f3..1f83b8390b280 100644
>> --- a/arch/arm64/kvm/rmi.c
>> +++ b/arch/arm64/kvm/rmi.c
>> @@ -16,6 +16,332 @@ u32 kvm_rmm_ipa_limit(void)
> 
> [ ... ]
> 
>> +static int realm_create_rtt_levels(struct realm *realm, unsigned long ipa,
>> +				   int level, int max_level,
>> +				   struct kvm_mmu_memory_cache *mc)
>> +{
>> +	long result;
>> +	phys_addr_t rtt = PHYS_ADDR_MAX;
>> +	int ret = 0;
>> +
>> +	while (level++ < max_level) {
>> +		if (rtt == PHYS_ADDR_MAX)
>> +			rtt = alloc_rtt(mc);
>> +		if (rtt == PHYS_ADDR_MAX)
>> +			return -ENOMEM;
>> +
>> +		result = realm_rtt_create(realm, ipa, level, rtt);
>> +		if (result < 0) {
>> +			ret = result;
>> +			break;
>> +		}
>> +
>> +		if (RMI_RESULT_STATUS(result) == RMI_ERROR_RTT &&
>> +		    RMI_RESULT_DATA_LEVEL(result) == level - 1) {
>> +			/* The RTT already exists, reuse the granule at the next level. */
>> +			continue;
>> +		}
> 
> [Severity: Low]
> This question rests on an RMM architectural detail that could not be confirmed
> from the kernel source: can SMC_RMI_RTT_CREATE at level return RMI_ERROR_RTT
> with RMI_RESULT_DATA_LEVEL(result) == level - 1 for any RTTE state at
> level - 1 other than a table entry?

No. For RTT_CREATE, the only reason why it would fail at the parent
level is because there is an RTT already. If there was any other
entry, (invalid or valid), the table would be unfolded to the next
level with the new RTT installed.


> 
> If so, realm_create_rtt_levels() skips creation, frees the unused granule, and
> returns 0.  Both realm_unmap_shared_range() and realm_unmap_private_range()
> then set next_addr = addr and retry the unmap without a retry bound, which
> would spin indefinitely while holding write_lock(&kvm->mmu_lock).
> 
> [ ... ]
> 
>> +static void realm_unmap_private_range(struct kvm *kvm, unsigned long start,
>> +				      unsigned long end, bool may_block,
>> +				      struct kvm_mmu_memory_cache *mc)
>> +{
>> +	struct realm *realm = &kvm->arch.realm;
>> +	unsigned long next_addr, addr;
>> +	bool try_topup = may_block;
>> +	long ret;
>> +
>> +	for (addr = start; addr < end; addr = next_addr) {
>> +		unsigned long out_range;
>> +		unsigned long flags = RMI_ADDR_TYPE_SINGLE;
>> +		/* TODO: Optimise using RMI_ADDR_TYPE_LIST */
>> +
>> +		ret = rmi_rtt_data_unmap(realm->rd_phys, addr, end, flags, 0,
>> +					 &next_addr, &out_range, NULL);
>> +		if (WARN_ON(ret < 0))
>> +			return;
>> +
>> +		switch (RMI_RESULT_STATUS(ret)) {
>> +		case RMI_SUCCESS:
>> +			ret = undelegate_range_desc(out_range);
>> +			WARN_ON(ret);
>> +			break;
> 
> [Severity: Medium]
> Does this leave still-delegated pages unpinned when undelegate_range_desc()
> fails?
> 
> rmi_smccc_invoke() only retries RMI_BLOCKED twice before returning it, and
> rmi_undelegate_range() stops on any non-RMI_SUCCESS result expecting the
> caller to leak pages that cannot be undelegated.
> 

This is not possible as the "unmap" is done under the write_lock mmu and
serialises all unmap and "map" requests. So, we must not see
RMI_BLOCKED.

> Because this path only logs WARN_ON(ret) and kvm_realm_unmap_range_filter()
> returns void, callers such as kvm_gmem_punch_hole() immediately free those
> still-delegated folios back to the Normal-world page allocator.  Any later
> host access to them will trigger a fatal Granule Protection Fault.
> 
> Should undelegate_range_desc() retry RMI_BLOCKED or pin the affected pages
> with get_page() on failure, matching rmi_free_delegated_page()?

When the "unmap" succeeds we should be able to UNDELEGATE the pages
back. But as a safe measure, we should pin the pages on failure
to undelegate.

Suzuki
