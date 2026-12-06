Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600900;
	b=tHKuXew7qTtaK+TqdJxkaKZjxPeOElZM6xEE+Wq+Z+BhNr2xfocc05nslv0HTuOXK1Te
	 K0ASzF/MM29XTjXnE6+AaamPr/FBLbskNJR3+hyoMd8JikJ0GLTGB/BFo/qtG/V5W60S+
	 GwEMSOycPuLT5COGipQo0bfbk9fo6JrOYki1rIO9z4FX491yaWRfsUdSGfKPm7sDnXWOM
	 AUlDXVcvx0xn6B/SWXsCWrEYTD68o0baOxxsgVJSsWNAWdufPD+gh4/Wr4UBoX84v6ZeI
	 0ePiN7tuevmy/lx1hVd2YF8rA4iEDMy7PsOSQgiyZnwIZCikfozWOSXlQI8Ky1ew3vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600900;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aV7mnithrJm0Ioj2XA3TAkR+momIzs6Xn4klUT7IJQs=;
	b=eu4a9umBGhcCToo+7WNYyLii6DZFQtrW9XwApfMNsJa7x9Tj4aXpuE0ybay23+Pdez4V
	 gcmwwIoeDel3rZ8JIGuBvKOc8ZED/rviHbklUyuzTg8rDQjVOGHL3lhLWxWewmKSMmoOI
	 5eVUab0P4YsyzE2MH44dEGU/aILHA276CvAX6XLUmMv9SXI6Xem1yMzY6HnSw4K6rDiNs
	 5/h1bLBQBF+VEPcqLKYmn7LLAfgOykroxXBb3JFFpvgU1fN++ixyFmia0sJMEhQZxMdwN
	 Fl5COdbhy94WAP+3UIlGjcmkyXgR98QfIW6sbhHwOZt0y2Wope7P6wQUMiS/IzDtvGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GnMzDVDL;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28050606A31F;
	Sun,  6 Dec 2026 23:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28050606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GnMzDVDL
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2D51B497;
	Sun,  6 Dec 2026 15:48:15 -0800 (PST)
Received: from [10.57.33.69] (unknown [10.57.33.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0DBA93F86F;
	Sun,  6 Dec 2026 15:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796600897; bh=dW4vPj3s+SsER7w2I9zXfycARktBVRukYEe+oWD9/PU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GnMzDVDLBWSTIsuAW2XIMx9NEvSQtIFXbOqNM77GTJWWJoiUEecWGAnXpx8vt/1wP
	 2p7u+9A2OADRKYuNgdTNrZkF1qo7XfbjcZsXxFfxcCslB017my02A/ripkkElsKH2/
	 LCGc0LbuVOQoXkLgxp542I+EMsrRBNSpv7kh5g7g=
Message-ID: <6c6904b9-6f33-4ada-a1bb-82c29f84c41d@arm.com>
Date: Sun, 6 Dec 2026 23:48:15 +0000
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
Subject: Re: [PATCH v6 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
Content-Language: en-GB
To: sashiko-reviews@lists.linux.dev, Steven Price <steven.price@arm.com>,
 kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-12-steven.price@arm.com>
 <sashiko-outbox-249829@kernel.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <sashiko-outbox-249829@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 04/12/2026 12:44, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Critical] KVM: arm64: kvm_realm_unmap_stage2_all() omits shared
>    mappings on mm release
> - [High] KVM: arm64: realm stage-2 unmap aborts early on RMI_BLOCKED or
>    undelegate
> - [Low] KVM: arm64: handle_access_fault() unguarded for VM_REALM stage-2
>    walk
> - [Low] KVM: arm64: realm_map_unprotected() retries block map without
>    RTT destroy
> - [Low] KVM: arm64: realm unmap allocates RTT levels on RMI_ERROR_RTT
>    err_level
> --
> 
> commit 0969bc581a2fdc2d828121e71b83004a225097a1
> Author: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> KVM: arm64: CCA: Add Realm stage-2 MMU operations
> 
> This commit defines realm_vm_s2_ops and registers it for VM_REALM, wiring
> Realm stage-2 unmapping, fault handling, TLB flushing, and root PGD teardown
> into the arm64 VM stage-2 operations table.
> 
>> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
>> index ee81d147336c2..8a4b4cfe1b4a6 100644
>> --- a/arch/arm64/kvm/mmu.c
>> +++ b/arch/arm64/kvm/mmu.c
> 
> [ ... ]
> 
>> @@ -353,6 +366,15 @@ static void no_stage2_unmap_range(struct kvm_s2_mmu *mmu,
>>   {
>>   }
>>   
>> +static void realm_stage2_unmap_range(struct kvm_s2_mmu *mmu,
>> +				     phys_addr_t start, u64 size, bool may_block,
>> +				     enum kvm_gfn_range_filter filter)
>> +{
>> +	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
>> +
>> +	kvm_realm_unmap_range_filter(kvm, start, size, may_block, filter);
>> +}
>> +
> 
> [Severity: High]
> Can realm_stage2_unmap_range() leave part of the requested range mapped when
> an RMI call returns RMI_BLOCKED?

We use the write_lock for the unmap, and serialize the unmaps. This 
prevents the RMI_BLOCKED result for unmap case.


> 
> rmi_smccc_invoke() only retries RMI_BLOCKED RMM_BLOCKED_RETRY_COUNT (2) times
> and expects callers to reissue if needed.  Unlike realm_map_protected() and
> realm_map_unprotected(), neither realm_unmap_shared_range() nor
> realm_unmap_private_range() handles RMI_BLOCKED; both hit the default case
> with WARN_ON(1) and return early, abandoning the rest of the range.
> 
> In realm_unmap_private_range(), a non-zero return from undelegate_range_desc()
> (including RMI_BLOCKED from rmi_undelegate_range()) also logs WARN_ON(ret) and
> returns immediately without undelegating the rest of out_range or unmapping
> the remaining IPAs.
> 
> Because vm_stage2_unmap_range() returns void, callers such as MMU notifier
> invalidations assume the whole range is gone.  Leaving shared mappings live
> after Linux frees the backing pages allows guest-to-host physical memory
> use-after-free, while leaving private granules mapped or delegated in Realm
> PAS causes host Granule Protection Faults once Linux reuses them.
> 
> [Severity: Low]
> This question rests on an RMM architectural detail that could not be confirmed
> from the kernel source: do SMC_RMI_RTT_UNPROT_UNMAP and SMC_RMI_RTT_DATA_UNMAP
> return RMI_ERROR_RTT with err_level < level when walking an unassigned RTT
> entry above the target page level (no child RTT exists), or do they return
> RMI_SUCCESS for unassigned entries and only return RMI_ERROR_RTT for mapped
> blocks that need splitting?

They return RMI_SUCCESS on entries that are not mapped.

> 
> If they return RMI_ERROR_RTT for unassigned entries, unmapping a 4KB page in
> an unpopulated 1GB or 2MB region (for example via madvise(MADV_DONTNEED) or
> FALLOC_FL_PUNCH_HOLE) fails the err_level >= level check in both
> realm_unmap_shared_range() and realm_unmap_private_range().  Both then call
> realm_create_rtt_levels() to allocate and delegate new child RTT pages for
> untouched memory, and realm_unmap_private_range() triggers KVM_BUG_ON(1, kvm)
> if that allocation fails.
> 
> [ ... ]
> 
>> @@ -2478,7 +2511,7 @@ static int kvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
>>   		return user_mem_abort(s2fd, NULL, kvm_s2_fault_map);
>>   }
>>   
>> -static int __maybe_unused realm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
>> +static int realm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
>>   {
>>   	struct kvm *kvm = s2fd->vcpu->kvm;
>>   
> 
> [Severity: Low]
> This question rests on an RMM architectural detail that could not be confirmed
> from the kernel source: does SMC_RMI_RTT_UNPROT_MAP reject a 2MB block
> descriptor (block_size == 1, req_level == 2) with RMI_ERROR_RTT at level >= 2
> when the L2 RTT entry is a table pointing to an existing empty L3 RTT, rather
> than replacing or folding the L3 RTT?

RMM must map the entries at L3.

> 
> If it does, upgrading a previously 4KB-faulted shared userspace region to a
> 2MB transparent huge page via realm_s2_fault_map() -> realm_map_ipa() ->
> realm_map_unprotected() will fail.  Since realm_unmap_shared_range() never
> folds or destroys child L3 RTTs, realm_map_unprotected() will unmap the range
> on level >= req_level and retry the same 2MB block mapping until retries are
> exhausted and KVM_RUN returns -ENXIO.
> 
> [ ... ]
> 
>> @@ -3357,6 +3390,16 @@ static const struct kvm_vm_s2_ops kvm_default_vm_s2_ops = {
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
>> +
>>   #define KVM_VM_S2_OPS(flavor, ops)		\
>>   		[(flavor)] = &(ops)
>>   
>> @@ -3365,7 +3408,7 @@ static const struct kvm_vm_s2_ops *arm64_vm_s2_ops[] = {
>>   	KVM_VM_S2_OPS(VM_NVHE, kvm_default_vm_s2_ops),
>>   	KVM_VM_S2_OPS(VM_PKVM, pkvm_vm_s2_ops),
>>   	KVM_VM_S2_OPS(VM_PROTECTED_PKVM, protected_pkvm_vm_s2_ops),
>> -	[VM_REALM] = NULL,
>> +	KVM_VM_S2_OPS(VM_REALM, realm_vm_s2_ops),
>>   };
> 
> [Severity: Critical]
> Does registering realm_mem_abort() leave unprotected shared stage-2 mappings
> live across kvm_mmu_notifier_release()?
> 
> realm_mem_abort() allows a Realm guest to install unpinned userspace-backed
> shared mappings via user_mem_abort() -> realm_s2_fault_map(), which releases
> its page reference immediately and relies on MMU notifiers to tear down all
> stage-2 mappings before host pages are freed.  During exit_mmap(),
> mn_hlist_release() invokes kvm_mmu_notifier_release() ->
> kvm_uninit_stage2_mmu() -> kvm_realm_uninit_stage2() ->
> kvm_realm_unmap_stage2_all() and unlinks the notifier before unmap_vmas()
> frees the mm pages without calling invalidate_range_start().
> 
> arch/arm64/kvm/rmi.c:kvm_realm_unmap_stage2_all() {
>      ...
> 	write_lock(&kvm->mmu_lock);
> 	kvm_realm_unmap_range_filter(kvm, 0,
> 				     BIT(realm->ia_bits - 1), true,
> 				     KVM_FILTER_PRIVATE);
> 	write_unlock(&kvm->mmu_lock);
>      ...
> }
> 
> Because kvm_realm_unmap_stage2_all() omits KVM_FILTER_SHARED, shared RTT
> entries remain live after exit_mmap() returns those physical pages to the
> kernel allocator.  If another process holds the VM or vCPU fd, a Realm vCPU
> can read and write reallocated host RAM (guest-to-host physical memory
> use-after-free).  Passing KVM_FILTER_PRIVATE | KVM_FILTER_SHARED in
> kvm_realm_unmap_stage2_all() would tear down shared mappings before the pages
> are freed.

In both cases, before we call kvm_realm_unmap_stage2_all(), we mark the
Realm as DYING. As long as we prevent REC enter when the REALM state
is not ACTIVE, this is fine. No VCPU can access these pages. We can
directly destroy the Unprotected RTTs with live mapping.


> 
> [Severity: Low]
> This question rests on an architecture detail that could not be confirmed from
> the kernel source: can a Realm REC exit ever report a stage-2 access flag
> fault FSC in ESR that reaches kvm_handle_guest_abort() (for example on a
> shared IPA)?

No. Access faults are handled by the RMM. AF/Dirty bits are all managed
by RMM.


> 
> If it can, kvm_handle_guest_abort() handles esr_fsc_is_access_flag_fault(esr)
> via handle_access_fault() before dispatching to vm_mem_abort().  Unlike
> protected pKVM, which guards pkvm_pgtable_stage2_mkyoung() with
> WARN_ON(kvm_vm_is_protected(...)), is_protected_kvm_enabled() is false for
> VM_REALM, so handle_access_fault() calls kvm_pgtable_stage2_mkyoung() directly
> on mmu->pgt, walking the RMM-delegated root RTT pages from the host and
> triggering a Granule Protection Fault.

That said, it would be good to add some early exit with WARN_ON.

Suzuki

> 

