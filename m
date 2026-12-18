Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612918;
	b=haLbF2yYV456duwriKyXkn9PaoXZVuBsFGyyasyMVcma1lyJc5twuWpXsY7TTpyF7tCv
	 0k8YGO+5lk6038xx0Dl/wt1hY+nqCxI88LeprBA7BY5D8M7gnUTFKTaZAOPUKTd2Vo4SE
	 xCLm1lMF4RhME7m0kRfkq0gp6ToTNy719aPaEvRtksm01DEb+/sRUzcgWFY7l1MrT1wdC
	 8tirWpryu5SCEUy+ltIqmUfbxReXSxLMma7ZyZrtD5pDKZk6nzYj+z/6hF/kiXfN3FQ5J
	 bYkcp2uidGZdkuxTvTiEDdbzqzlop8EBc3m6gZ3mUH0Ezij+ICMWnqZXLBPuC6vAIBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612918;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MSRthOg+12ZFzotIDW4q7Adt9x8PMHtfpKGyisiSwas=;
	b=VY/9RRchZ7S1QwO+eRCi+vbgWh1efcawpS8JOT14ixepjcd5+D8FfdRJRnOak0hzFY9A
	 lHn9cgAM4+GN1TknFdpEyuLnOxaHHi3g8YzjX+jQwFGasgZYlHvOz9sMZHjxorvHF5iFU
	 XvG/KdPeLfqL2P6u6khbuFnpYm+rDnFfHROlgjKxPeVaJKWOvwAtdiN44gZLCwbV7bIjM
	 l57+dSOhNwABr2TVPbnIQXxd8loY4Ks5W9w8pnaNpJxZeO7d871U7zo7TGKqDFO/k88OZ
	 Hfn+J+9hAlYApDeFM9z3Dz2yF0GD/LLJGvi69eo97jVPEI/uyFrfs81vFil6s7xmbkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JdJwl1On;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14879606A686;
	Fri, 18 Dec 2026 16:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14879606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JdJwl1On
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AA83F1476;
	Fri, 18 Dec 2026 08:55:14 -0800 (PST)
Received: from [10.57.32.195] (unknown [10.57.32.195])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8592E3F86F;
	Fri, 18 Dec 2026 08:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797612917; bh=WIFUHPAwci6bYW51rXQYgmnWlFYzr3r0ijM14ARxHU4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=JdJwl1OnrANS1JB3NWiVeUY7UoHR8fC8WXg/TCluQ/83x+5KA997Mzco7y67beb9v
	 +JuLbPig+qB6CJFVaqDZCD++CEkV/jqyKEV/kOOfsrPIvIZPbNr/co0oufW/gG9CEU
	 54Mh0kn5SF7rKz+2vCKSq4gw4+mjhqHUDBlkpIBQ=
Message-ID: <30b3324f-dfa8-40bf-b179-e33e5129f284@arm.com>
Date: Fri, 18 Dec 2026 16:55:14 +0000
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
Subject: Re: [PATCH v8 11/12] KVM: arm64: CCA: Support runtime faulting of
 memory
Content-Language: en-GB
To: sashiko-reviews@lists.linux.dev, Steven Price <steven.price@arm.com>,
 kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-12-steven.price@arm.com>
 <sashiko-outbox-273515@kernel.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <sashiko-outbox-273515@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/12/2026 16:45, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [Medium] KVM: arm64: realm_map_protected() discards
>    rmi_delegate_range() error code
> - [Medium] KVM: arm64: realm_map_unprotected() ignores
>    realm_unmap_shared_range() failures
> - [Medium] KVM: arm64: realm_create_rtt_levels() turns RMI_BLOCKED into
>    WARN + fatal error
> - [Low] KVM: arm64: does realm_gmem_abort() miss exclusive/atomic fault
>    handling?
> - [Low] KVM: arm64: can private perm faults hit VM_WARN_ON_ONCE in
>    realm_gmem_abort()?
> - [Low] KVM: arm64: realm_map_unprotected() may unmap live shared
>    mappings on races
> --
> 
> commit 48a2373de69488995d7b81011d0018c024accaf2
> Author: Steven Price <steven.price@arm.com>
> 
> KVM: arm64: CCA: Support runtime faulting of memory
> 
> This commit adds runtime stage-2 fault handling for Realm VMs, delegating
> and mapping private guest_memfd pages via the RMM and mapping shared pages
> as unprotected memory.
> 
>> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
>> index 655e021ed8516..997d4001ca841 100644
>> --- a/arch/arm64/kvm/mmu.c
> 
> [ ... ]
> 
>> @@ -1889,6 +1897,64 @@ static int gmem_abort(const struct kvm_s2_fault_desc *s2fd,
>>   	return ret;
>>   }
>>   
>> +static int realm_gmem_abort(const struct kvm_s2_fault_desc *s2fd)
>> +{
> 
> [ ... ]
> 
>> +	gfn = kvm_gfn_from_fault(kvm, s2fd->fault_ipa);
>> +	is_private = kvm_realm_is_private_address(&kvm->arch.realm,
>> +						  s2fd->fault_ipa);
>> +	VM_WARN_ON_ONCE(write_fault && exec_fault);
>> +	VM_WARN_ON_ONCE(is_private && kvm_s2_fault_is_perm(s2fd));
> 
> [Severity: Low]
> Can the RMM ever deliver a stage-2 permission fault (ESR_ELx_FSC_PERM) to
> the host for a protected IPA, for example with RMI S2AP permission controls?
> This rests on an RMM architectural detail that this review could not confirm.

NO. All protected IPA permissions are controlled by RMM and is contained
within RMM. Only the Unprotected IPA permission faults cause REC Exit.

See: CYRMT and MTZMC in RMM-v2.0-beta4


> 
> If the RMM can report such a fault, a Realm guest can trigger this
> VM_WARN_ON_ONCE() (panicking a host with CONFIG_DEBUG_VM and
> panic_on_warn=1), and execution then falls through to realm_map_protected()
> on the already-mapped page.
> 
> [ ... ]
> 
>> +	kvm_fault_lock(kvm);
>> +	if (mmu_invalidate_retry(kvm, mmu_seq)) {
>> +		ret = -EAGAIN;
>> +	} else {
>> +		ret = realm_map_ipa(kvm, s2fd->fault_ipa, pfn, PAGE_SIZE,
>> +				    prot, memcache, &mapped_top);
>> +		if (mapped_top > s2fd->fault_ipa)
>> +			ret = 0;
>> +	}
>> +	kvm_fault_unlock(kvm);
> 
> [Severity: Low]
> Does the RMM forward a stage-2 unsupported exclusive or atomic access fault
> (ESR_ELx_FSC_EXCL_ATOMIC) to the host in rec_exit.esr rather than handling
> it internally?  This rests on an RMM architectural detail that this review
> could not confirm.

RMM should inject this back to the Realm, as the Host cannot do anything
further and is not allowed to inject anything other than SEA, that too
only for the Unprotected IPA.


> kvm_handle_guest_abort() lets esr_fsc_is_excl_atomic_fault() reach
> vm_mem_abort().  Unlike user_mem_abort() -> kvm_s2_fault_compute_prot(),
> which calls kvm_inject_dabt_excl_atomic(), realm_gmem_abort() falls through
> to realm_map_ipa() on an already-mapped page.
> 
> If reachable, a shared guest_memfd fault would unmap and remap the page in
> an infinite loop under write_lock(&kvm->mmu_lock), while a private fault
> would fail with -ENXIO or loop.
> 
>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
>> index dd518aed5cd06..42fef721d3a9f 100644
>> --- a/arch/arm64/kvm/rmi.c
>> +++ b/arch/arm64/kvm/rmi.c
>> @@ -480,6 +480,291 @@ void kvm_realm_unmap_range_filter(struct kvm *kvm, unsigned long start,
>>   	}
>>   }
>>   
> 
> [ ... ]
> 
>> +	if (rmi_delegate_range(phys, map_size, &delegated_phys)) {
>> +		if (delegated_phys == phys) {
>> +			/*
>> +			 * Another vCPU likely raced to delegate and map the page, but
>> +			 * it may also be delegated without a mapping after an error.
>> +			 * Try to map the page rather than assume it is already mapped.
>> +			 */
>> +			map_size = PAGE_SIZE;
>> +		} else {
>> +			/* Partial delegation - map as much as we can */
>> +			map_size = delegated_phys - phys;
>> +		}
>> +	}
> 
> [Severity: Medium]
> Should realm_map_protected() inspect the return value of
> rmi_delegate_range() when delegated_phys == phys?
> 
> rmi_delegate_range() can fail on the first granule with transient
> RMI_BLOCKED (after rmi_smccc_invoke() exhausts its retries) or a negative
> error such as -ECANCELED, leaving the granule undelegated.
> 
> Discarding the error proceeds to rmi_rtt_data_map() on an undelegated
> granule and fails KVM_RUN with -ENXIO, instead of returning -EAGAIN so
> realm_gmem_abort() can drop mmu_lock and retry (or propagating the negative
> error).

That sounds plausible to me. We could return -EAGAIN on RMI_BLOCKED
if none was delegated. I guess I asked this behavior to be reverted.
Sorry Steven


> 
> [ ... ]
> 
>> +			ret = realm_create_rtt_levels(realm, ipa, level,
>> +						      req_level,
>> +						      memcache);
>> +			if (ret)
>> +				goto err_undelegate;
> 
> [Severity: Medium]
> Can transient RMI_BLOCKED during RTT creation here (and in
> realm_map_unprotected()) fail KVM_RUN instead of retrying?

RMI_RTT_CREATE cannot return RMI_BLOCKED, especially when
we serialise map/unmap operations using write_lock().

> 
> In realm_create_rtt_levels(), RMI_BLOCKED from rmi_rtt_create() triggers
> WARN(1) and returns -ENXIO, and RMI_BLOCKED from rmi_delegate_page() in
> alloc_delegated_granule() returns PHYS_ADDR_MAX, which becomes -ENOMEM.
> 
> Because realm_gmem_abort() and realm_s2_fault_map() only retry on -EAGAIN,
> propagating -ENXIO or -ENOMEM aborts KVM_RUN instead of dropping mmu_lock
> and retrying.
> 
> [ ... ]
> 
>> +			/* Replace an existing mapping to update its permissions. */
>> +			if (level >= req_level) {
>> +				realm_unmap_shared_range(kvm, ipa, ipa_top, false,
>> +							 memcache);
>> +				continue;
>> +			}
> 
> [Severity: Medium]
> What happens here if realm_unmap_shared_range() fails on RMI_BLOCKED or a
> negative SRO error?

As above, we use write_lock() to serialise the MAP/UNMAP operations.
Also, these operations are not memory transferring. So, they must
complete without failure. So RMI_BLOCKED cannot be hit here.

> 
> realm_unmap_shared_range() returns void, fires WARN_ON, and exits without
> unmapping the conflicting entry.  realm_map_unprotected() then retries
> rmi_rtt_unprot_map() until retries exceed REALM_MAP_MAX_RETRIES, firing
> WARN_ON each time and failing KVM_RUN with -ENXIO instead of -EAGAIN.
> 
> [Severity: Low]
> Does SMC_RMI_RTT_UNPROT_MAP return RMI_ERROR_RTT with level >= req_level
> when an identical unprotected mapping already exists at ipa, rather than
> succeeding idempotently?  This rests on an RMM architectural detail that
> this review could not confirm.

As indicated in the previous review, RMI_RTT_UNPROT/DATA_MAP operations
succeed as long as the PA (and Attributes for UNPROT) matches.

Suzuki

> 
> Neither realm_gmem_abort() nor realm_s2_fault_map() tells
> realm_map_unprotected() whether the fault is a permission fault or a
> translation fault, and installing a mapping does not bump
> kvm->mmu_invalidate_seq.
> 
> If the RMM returns RMI_ERROR_RTT on an existing identical mapping, two
> vCPUs racing on a translation fault for the same shared IPA will cause the
> second vCPU to unmap the live shared mapping under write_lock(&kvm->mmu_lock)
> and invalidate stage-2 TLBs only to reinstall the identical entry.
> 

