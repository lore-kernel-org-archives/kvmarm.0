Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657386;
	b=ivpzY3y3/mFtnTZCmADI2L14dT3NOgYEC1QZAc1gXK8KWiTFu07aVH0BPr7DHBNWq/Dn
	 xA+Vs54PFj+8azmy7idLJQRDoe2GtH4lrfA3spX66UEaIOuykP2rqb3A9+TCJfndQRSka
	 9rvglx+lyBfaPcWTqKCge8csGj8lt8loGnNfWQzHQtvE5cYOaCYQpfWzR+MmfvQ7sr9qY
	 kd8DwS8SleqXy2xjabQnLVFNe0DU+fY6r+T2iU6OwbA6WGREU6boTZY+ex2JIdIOnDUqq
	 s48qqaOHS/thIH7zDa/0Q3UPEla32arM4NMextZm6BYlSTJgsFNQ7tDpCIumlVxkKAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657386;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/8EBCASedHSTRHYGSOESV8S3wqVIYfosMZo9fhjIkWA=;
	b=NAT5v073ogbp1/guLxo/CvdCVxhWh5a+OkBWgJVUURO3pdnJ01axV/yguJD7PVsFLJ5o
	 GPSDVIt5DjX1f9vSsL10pp/5gQwmzBv+V7+/nx4MA1gNeO2B9yfHvh4TGzDDNWrtiyrwc
	 Y4wDNS1kSAaxdTMmHLXOOkrmeaJY1XxUvuSn2IJlIgi18PnzBq7x4adpEjVNwQeZzqRRC
	 d5pAzTJIVXamOdQG+DuznFdSYGIK7AOxopb/Msqn9Q+K440xKxZDfLUjPJI53a0vfnulN
	 2WPZ0vw18SyROE/u0MqdolWy4wVg0RoFTyZCazXscCbH7AxlZtYFdGAvGJmQpGSxKpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oIT83Sd5;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42948606A692;
	Mon,  7 Dec 2026 15:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42948606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oIT83Sd5
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 67A981476;
	Mon,  7 Dec 2026 07:29:39 -0800 (PST)
Received: from [10.57.32.129] (unknown [10.57.32.129])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E591D3F632;
	Mon,  7 Dec 2026 07:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796657382; bh=0zapI7SSm4NUfNN7p/Me0OyJ03sl8O9rva5AD9OXsFA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=oIT83Sd5tD/uup3z6OptwL0mKgSZqLEFXKquFRg68a56JMSQMVXfoWHKCk5VqoeLQ
	 Bw194WWHsu4+5pH40AskpembgajvPeuwdTq7aP3dV74OORz8okhcRWKLWm2vbkBPHV
	 NVEZpdS0tj5aMFzNZpSHrAPuJIOxziaK72qHqkBo=
Message-ID: <bbc2bf27-2b5a-4e18-a650-6339d50f51d6@arm.com>
Date: Mon, 7 Dec 2026 15:29:39 +0000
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
Subject: Re: [PATCH v6 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
 sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-11-steven.price@arm.com>
 <sashiko-outbox-249818@kernel.org>
 <a6757903-f03c-42d9-aeca-1b59965dc3a6@arm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <a6757903-f03c-42d9-aeca-1b59965dc3a6@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 06/12/2026 23:29, Suzuki K Poulose wrote:
> On 04/12/2026 12:39, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 5 potential
>> issues to consider:
>> - [Medium] KVM: arm64: realm_mem_abort() returns -EINVAL without
>>    KVM_EXIT_MEMORY_FAULT
>> - [Medium] KVM: arm64: realm_map_protected() ignores
>>    rmi_delegate_range() errors
>> - [Medium] KVM: arm64: realm_map_protected() leaves failed undelegate
>>    page unpinned
>> - [Low] KVM: arm64: commit message describes changes moved to preceding
>>    commit
>> - [Low] KVM: arm64: does realm_s2_fault_map() omit needed
>>    sanitise_mte_tags()?
>> -- 
>>
>> commit b74285b1140496ce40baae3d7c0ccb94905144dd
>> Author: Steven Price <steven.price@arm.com>
>>
>> KVM: arm64: CCA: Support runtime faulting of memory
>>
>> This commit adds runtime stage-2 fault handling for Realm guests,
>> introducing private guest_memfd and shared memory mapping helpers in
>> mmu.c and rmi.c along with IPA-to-GPA conversion helpers.
>>
>>> Realm faults may need to create RTTs, including when updating a
>>> mapping after a permission fault. Take the write side of mmu_lock
>>> and top up the MMU cache for these faults. Do not pre-fault Realm
>>> memory.
>>>
>>> The lock helpers are in a header compiled by nVHE too. Make
>>> kvm_vm_hyp_is_distrusting() available there for the lock choice.
>>
>> [Severity: Low]
>> These two paragraphs appear to be stale after the v5 split into commit
>> "KVM: arm64: Select protected VM behaviour by VM flavour".  That
>> preceding
>> patch already moves kvm_vm_hyp_is_distrusting() for nVHE, updates
>> kvm_fault_lock(), tops up the memcache on permission faults, and disables
>> pre-faulting, while this commit only adds a comment line in
>> user_mem_abort().

Yes - looks like I forgot to update that. Sorry about that.

>>> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
>>> index a1ae89ce37074..ee81d147336c2 100644
>>> --- a/arch/arm64/kvm/mmu.c
>>> +++ b/arch/arm64/kvm/mmu.c
>>
>> [ ... ]
>>
>>> @@ -2297,8 +2364,63 @@ static int kvm_s2_fault_map(const struct
>>> kvm_s2_fault_desc *s2fd,
>>>       return ret;
>>>   }
>>>   +static int realm_s2_fault_map(const struct kvm_s2_fault_desc *s2fd,
>>> +                  const struct kvm_s2_fault_vma_info *s2vi,
>>> +                  enum kvm_pgtable_prot prot,
>>> +                  void *memcache,
>>> +                  struct kvm_s2_fault_result *result)
>>> +{
>>
>> [ ... ]
>>
>>> +    map_start = ALIGN_DOWN(s2fd->fault_ipa, mapping_size);
>>> +    ret = realm_map_ipa(kvm, s2fd->fault_ipa, pfn, mapping_size,
>>> +                prot, memcache, &mapped_top);
>>
>> [Severity: Low]
>> This question rests on an RMM/RME architecture detail that could not be
>> confirmed from the kernel source: can a Realm guest on an MTE-capable
>> host
>> observe MTE allocation tags on unprotected Normal Cacheable
>> (MT_S2_FWB_NORMAL) stage-2 mappings?
> 
> No, RMM disables MTE for Realms by setting ﻿HCR_EL2.ATA = 0, preventing
> allocation tags and tag checks.
> 
>>
>> If so, realm_s2_fault_map() omits sanitise_mte_tags() before mapping
>> cacheable userspace pages into a shared IPA (and
>> kvm_vm_ioctl_enable_cap()
>> does not reject KVM_CAP_ARM_MTE for Realms), which would expose stale
>> host
>> allocation tags to the guest.  If the RMM unconditionally prevents Realm
>> access to MTE tags, a short comment here would clarify the invariant.
>>
>> [ ... ]
>>
>>> +static int __maybe_unused realm_mem_abort(const struct
>>> kvm_s2_fault_desc *s2fd)
>>> +{
>>> +    struct kvm *kvm = s2fd->vcpu->kvm;
>>> +
>>> +    VM_WARN_ON_ONCE(kvm_s2_fault_is_perm(s2fd) &&
>>> +            !esr_abt_is_write_fault(s2fd->esr) &&
>>> +            !kvm_s2_fault_is_exec(s2fd));
>>> +
>>> +    if (kvm_realm_is_private_address(&kvm->arch.realm, s2fd-
>>> >fault_ipa) &&
>>> +        !kvm_slot_has_gmem(s2fd->memslot))
>>> +        return -EINVAL;
>>
>> [Severity: Medium]
>> Should a private-IPA fault on a non-guest_memfd memslot prepare a
>> KVM_EXIT_MEMORY_FAULT exit and return -EFAULT instead of -EINVAL?
> 
> No, we cannot support a private fault IPA without guest memfd. A page
> backing the private ipa is delegated to Realm world and that could
> be disastrous for a host, if the VMM can map the page. We shouldn't
> be hitting this and this is not something the VMM should be able
> to fix.
> 
>>
>> Per Documentation/virt/kvm/api.rst, userspace must treat
>> kvm_run.exit_reason as undefined when KVM_RUN returns anything other than
>> -EFAULT or -EHWPOISON, so returning -EINVAL leaves the VMM without the
>> faulting GPA, size, or KVM_MEMORY_EXIT_FLAG_PRIVATE metadata.  Both
>> realm_gmem_abort() on attribute mismatch and x86
>> kvm_mmu_faultin_pfn_gmem()
>> prepare KVM_EXIT_MEMORY_FAULT and return -EFAULT here.
>>
>>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
>>> index f176ea9184d7c..d48481a33f8f7 100644
>>> --- a/arch/arm64/kvm/rmi.c
>>> +++ b/arch/arm64/kvm/rmi.c
>>
>> [ ... ]
>>
>>> +static int realm_map_protected(struct kvm *kvm,
>>> +                   unsigned long ipa,
>>> +                   kvm_pfn_t pfn,
>>> +                   unsigned long map_size,
>>> +                   struct kvm_mmu_memory_cache *memcache,
>>> +                   phys_addr_t *mapped_top)
>>> +{
>>
>> [ ... ]
>>
>>> +    if (rmi_delegate_range(phys, map_size, &delegated_phys)) {
>>> +        if (delegated_phys == phys) {
>>> +            /*
>>> +             * It's likely we raced with another VCPU on the same
>>> +             * fault. Assume the other VCPU has handled the fault
>>> +             * and return to the guest.
>>> +             */
>>> +            return 0;
>>> +        }
>>> +        /* Partial delegation - map as much as we can */
>>> +        map_size = delegated_phys - phys;
>>> +    }
>>
>> [Severity: Medium]
>> Can discarding the return value of rmi_delegate_range() here trap the
>> vCPU
>> in an infinite stage-2 fault loop?
>>
>> If a previous fault delegated the page, failed in rmi_rtt_data_map() (for
>> example returning -EAGAIN on an IRQ), and then failed to undelegate it in
>> err_undelegate, the guest_memfd page stays delegated while the IPA
>> remains
>> unmapped.  On the next fault, rmi_delegate_range() fails with
>> delegated_phys == phys and realm_map_protected() returns 0 without
>> checking
>> the error or verifying the mapping, so the guest re-enters and faults on
>> the same IPA indefinitely.
> 
> This is a valid point, we should try to do the mapping even if the
> delegate_range failed.

Good point, we now have the requirement that a repeated RMI_RTT_DATA_MAP
should succeed. So in the racing with another VCPU case we can just
repeat the map and it should complete successfully. And that also
handles the (much less likely) case here where the undelegate has failed.

>>
>> [ ... ]
>>
>>> +err_undelegate:
>>> +    /*
>>> +     * Keep completed mappings: unmapping them would destroy their
>>> RIPAS.
>>> +     * A range which cannot be undelegated remains owned by the RMM.
>>> +     */
>>> +    WARN_ON(rmi_undelegate_range(phys, ipa_top - ipa));
>>> +    return ret < 0 ? ret : -ENXIO;
>>> +}
>>
>> [Severity: Medium]
>> If rmi_undelegate_range() fails here, does the still-delegated page risk
>> being freed back to the normal-world allocator?
>>
>> kvm_gmem_get_pfn() drops its temporary folio reference before
>> returning to
>> realm_gmem_abort(), so only the guest_memfd page cache holds a
>> reference to
>> the page.  When userspace later punches a hole or closes the guest_memfd
>> inode, realm_unmap_private_range() finds no RTT entry to undelegate
>> and the
>> still-delegated page is returned to the buddy allocator, where normal-
>> world
>> access triggers a Granule Protection Fault.  Pinning the folio on
>> undelegation failure (matching rmi_free_delegated_page() leaking
>> undelegatable pages) would prevent it from being freed while owned by the
>> RMM.
> 
> Ack, this is a valid suggestion too.

Ack, I'll add pinning on the error path.

Thanks,
Steve

