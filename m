Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614287;
	b=eEWeiwWZN9mI6DHU4qNs5j9TeT8oLuTHVq97v/Ujd0VQzNiJbj7NjHA92nsMkToJMi1/
	 bAHxRSAfE+ZfQCAGy6uaSxa/cZQUFsh2UuLD51dVL2qRFBB9ZsQIdZs68ibdyPgrtTJgR
	 htct3Q+cIlk7WF1sfIM4T2OUuQMqpFqm4DSWMHOkadGxg3i8Y48Sv18WXoarkwC7xMcQ0
	 qMab3a64gZ5oXJeAj2YcuNIfT9kfaWAJFKH6Eb4HR4wCJDOsdlTGfuRpVdPaIMZ7k7Szz
	 R4444QbP98EYRCAWIomUUj0M3UAdC/2Wr/lREuwyCX861NJ9Mb2/XyUx5jE+LpY1Ljw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614287;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gHfFCKxKBqYIY9nLJfGhThiIh+UESHbWr0xsmQ/wfAo=;
	b=4RLY5ODurOtDfBj3FKlnGVl/d4gMRAuOMTNWhorceozMPX7W9/Hxtbaok9SpYxaGuUX/
	 ZFWejha7uFkWw8n5HKYy3368p5HXeudKPKikEAT5v5ehA99qZu2H91XjpKsPGcd1nqMEa
	 6BXBK98RklLmHMaKUa5E79HYrUxd9Cw8jkm0+KRDge3m0u7J36K01guHB0jpvcDo1Dk2n
	 EZXSSKaOTcm3zoA3eCjvXQ8xA2MAxyLwEApeEwobgKz9whTuwT6HydiJZdhDIS9I8OQ5K
	 lhMJ2efwUoZzb0NtRwabc/uyDr4NtWzJBenHEZyYjw9OPqQuTwmzG9xYJsOh8nqBQQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mULjuNwH;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5ACF8606A32E;
	Fri, 18 Dec 2026 17:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ACF8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mULjuNwH
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E652F16F3;
	Fri, 18 Dec 2026 09:18:03 -0800 (PST)
Received: from [10.57.32.195] (unknown [10.57.32.195])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B9F6B3F628;
	Fri, 18 Dec 2026 09:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797614286; bh=uK/bismSt7qGrrIXjMJYh3aJB5jXmRaVk3+kSIQifAA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=mULjuNwHqlsb0JO5lyoIIHmWjE4EnXsxVL452PU5KXb1W4RjXM1xef6R3erSySsgi
	 XCl/PuRQuP8xBVW6PxvZiEIdF37naLff6rqgLGSxv5YO6DzxWVuU805q/FuBijYNyE
	 ncUJZODzx6IY45YvVNqih2c0v08cnmce4KkaVqG4=
Message-ID: <565ae7a8-a938-4e3b-902d-b6162ff02a84@arm.com>
Date: Fri, 18 Dec 2026 17:18:04 +0000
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
Subject: Re: [PATCH v8 12/12] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
Content-Language: en-GB
To: sashiko-reviews@lists.linux.dev, Steven Price <steven.price@arm.com>,
 kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-13-steven.price@arm.com>
 <sashiko-outbox-273530@kernel.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <sashiko-outbox-273530@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/12/2026 16:48, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] KVM: arm64: realm_map_protected() discards
>    rmi_delegate_range() status
> - [Low] KVM: arm64: Does realm_s2_fault_map() need sanitise_mte_tags()?
> --
> 
> commit 4ba4f1ea4ebeb8dbe21fc01f32eaf442928d0872
> Author: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> KVM: arm64: CCA: Add Realm stage-2 MMU operations
> 
> This commit defines and registers realm_vm_s2_ops for VM_REALM, wiring up
> Realm stage-2 teardown, no-op TLB flushes, RMM-backed range unmapping, and
> realm_mem_abort() as the stage-2 fault handler.
> 
>> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
>> index 997d4001ca841..35fc3e54f842b 100644
>> --- a/arch/arm64/kvm/mmu.c
>> +++ b/arch/arm64/kvm/mmu.c
> 
> [ ... ]
> 
>> @@ -3363,6 +3396,16 @@ static const struct kvm_vm_s2_ops kvm_default_vm_s2_ops = {
>>   	.vm_mem_abort			= kvm_vm_mem_abort,
>>   };
>>   
>> +static const struct kvm_vm_s2_ops realm_vm_s2_ops = {
>> +	.vm_stage2_destroy		= realm_stage2_destroy,
>> +	.vm_flush_remote_tlbs		= realm_flush_remote_tlbs,
>> +	.vm_flush_remote_tlbs_range	= realm_flush_remote_tlbs_range,
>> +	.vm_age_gfn			= no_age_gfn,
>> +	.vm_test_age_gfn		= no_age_gfn,
>> +	.vm_stage2_unmap_range		= realm_stage2_unmap_range,
>> +	.vm_mem_abort			= realm_mem_abort,
>> +};
> 
> [Severity: Medium]
> Can registering realm_mem_abort() turn a transient RMI_BLOCKED during
> granule delegation into a fatal -ENXIO exit from KVM_RUN?
> 
> On a private fault, realm_gmem_abort() -> realm_map_ipa() ->
> realm_map_protected() discards the return value of rmi_delegate_range():
> 
> arch/arm64/kvm/rmi.c:realm_map_protected() {
>      ...
> 	if (rmi_delegate_range(phys, map_size, &delegated_phys)) {
> 		if (delegated_phys == phys) {
> 			...
> 			map_size = PAGE_SIZE;
> 		} else {
> 			/* Partial delegation - map as much as we can */
> 			map_size = delegated_phys - phys;
> 		}
> 	}
>      ...
> }
> 
> If rmi_delegate_range() fails on the first granule with RMI_BLOCKED (after
> rmi_smccc_invoke() exhausts its retries) or a negative errno,
> delegated_phys remains equal to phys.  realm_map_protected() then assumes
> the granule is already delegated and calls rmi_rtt_data_map() with
> RMI_OP_MEM_DELEGATED on an undelegated granule.
> 
> rmi_rtt_data_map() fails with a non-RMI_BLOCKED error, which
> realm_map_protected() converts to -ENXIO instead of -EAGAIN, aborting
> KVM_RUN rather than retrying the fault in realm_gmem_abort().  Checking
> for RMI_BLOCKED (returning -EAGAIN) or a negative errno when
> delegated_phys == phys would avoid this.

Agreed as per the previous patch.

> 
> [Severity: Low]
> This question rests on an RMM architectural detail that could not be
> confirmed from the kernel source: can a Realm guest access MTE allocation
> tags on unprotected Normal Cacheable (MT_S2_FWB_NORMAL) stage-2 mappings,
> and is KVM_CAP_ARM_MTE intended to be permitted for VM_REALM?

No, MTE is not permitted for Realms

> 
> If yes, realm_mem_abort() dispatches shared non-guest_memfd faults to
> user_mem_abort() with realm_s2_fault_map(), which unlike
> kvm_s2_fault_map() never calls sanitise_mte_tags() before installing
> Normal Cacheable mappings.  That would expose stale host allocation tags
> to the Realm.
> 
> Conversely, if Realms do not support MTE, kvm_vm_ioctl_enable_cap() in
> arch/arm64/kvm/arm.c does not currently reject KVM_CAP_ARM_MTE for
> VM_REALM when no guest_memfd memslot is present.
> 

This is present in the later part of the CCA patches available on the
integration branch


Suzuki

