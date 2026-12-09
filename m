Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832717;
	b=t5v0rKVgahP+ebZshFiAFMFHpEF0qjn29gwNiEfP9sDxbU7iYVzpb4AAbJJkZdiNAXZg
	 HYWchqwbEsXWpuuqIS5dMe8hCllp6k1Hu3kh7HPGqtNTph3Bhl/PbRKvTuVsLVNpF3S3q
	 4AHtmVUHXxTdHK3WhIL/VrcgOlcISHYa0Pu0LfTndh+d3GKJv6sPUjfR3/JnNE5yVy/qD
	 uNdir7+jyq1rpZL08Fd0ur8H2rFSHPszjfNOrkc6lAWP2aPsNhO6PshK/0gaJ+l//bU3Q
	 XwF6FreEi9xkAypFD9Dn93gW9N+5hQnvW8XXRWOueaV9szExqHxWF7gVkht4VcUeOpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832717;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8T211+ws0/2fsIrtsnqPBrLEzCTSNsMJqZfEy5v0Tt8=;
	b=QKUvs+qOB3qVEwoSOdkdnhGrxLlboU1eXHP2NfgePAlZssDa5WDu2I+BSrrrCvEH4X/S
	 aXWcgr8RBB10qg7oZyI8rsTZyoZLv+zggspdkmiTwHcCfuWCep+lqion8vk4ebdVJd5rx
	 2JScUK1ybokEsIOb1p+S1JU8Rwk1/qq4qlae+FOQVZ7fFSL+dKkUYkAh/FcLsLBRysqLJ
	 Gj4f+QaPvi48oMAhQT6h91snd6dXVzA9uunPCoNf7RHvGN2jYCVLP0vROJ4fuK4RJGzca
	 Gw4G15Swz48S/JiuhyT9kJwmW4h5BrJNz9iYxTmfUHtJb7j0eX7HFoDNgJgqj2sNSPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vWIVPd5l;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17E7D606A32D;
	Wed,  9 Dec 2026 16:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E7D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vWIVPd5l
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 81FED143D;
	Wed,  9 Dec 2026 08:11:52 -0800 (PST)
Received: from [10.57.33.5] (unknown [10.57.33.5])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 856603F7B4;
	Wed,  9 Dec 2026 08:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796832715; bh=KCgSmpiMsMUsUI6k4yR6zSp+SQLeiX+MboweXCTJt2o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=vWIVPd5lD3rYdc5VVcI4iSCGQFurTMn6dIAvuWayPnnO8Ye+/TttUcHqLRc4LDheo
	 +rhsYHbvDwq2hGpkzg196NYhRpOBWC46ZtY3didnN6+udwNEkEu1BjCBejVoxr3xH1
	 eA/HcC2SMh6E1HghvwBovltbqgwW63ksiA3xJjFw=
Message-ID: <035fc182-54bd-46bc-975d-49351fb5eb85@arm.com>
Date: Wed, 9 Dec 2026 16:11:47 +0000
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
 <20261204115725.45272-11-steven.price@arm.com>
 <20261207114242.00001070@oss.qualcomm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261207114242.00001070@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 07/12/2026 19:42, Jonathan Cameron wrote:
> On Fri,  4 Dec 2026 11:57:17 +0000
> Steven Price <steven.price@arm.com> wrote:
> 
>> At runtime, if the realm guest accesses an IPA without a stage-2
>> mapping, then KVM fixes up the stage-2 mapping for the backing memory.
>>
>> For memory in the lower (protected) region of IPA, verify that the
>> corresponding guest_memfd page is private before delegating to the RMM.
>> The RMM then maps the delegated page into the Realm.
>>
>> For memory in the upper (shared) IPA region, map the backing page as
>> non-secure memory. Check that a guest_memfd page is shared when the
>> fault uses guest_memfd; ordinary userspace-backed memslots can only be
>> mapped at unprotected IPAs and follow the normal user memory fault path.
>>
>> If the fault IPA and guest_memfd attributes disagree then exit to
>> userspace with KVM_EXIT_MEMORY_FAULT so the VMM can perform the required
>> conversion. If a shared IPA has no memslot, KVM follows the existing
>> MMIO or abort-injection path. The latter can result in injecting a SEA
>> to the guest.
>>
>> Realm faults may need to create RTTs, including when updating a
>> mapping after a permission fault. Take the write side of mmu_lock
>> and top up the MMU cache for these faults. Do not pre-fault Realm
>> memory.
>>
>> The lock helpers are in a header compiled by nVHE too. Make
>> kvm_vm_hyp_is_distrusting() available there for the lock choice.
>>
>> Co-developed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
>> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
>> Signed-off-by: Steven Price <steven.price@arm.com>
>>
> Given I rarely dip much into KVM, take that into account for my review below.
> For the KVM specific stuff I'm assuming others will cover that better than me!
> 
> All the comments are pretty much code style and organization things. The only
> one I really care that much about is the wording of the comment. + my grumpy
> complaints about unrelated changes. With those resolved.
> 
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 
>> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
>> index a1ae89ce3707..ee81d147336c 100644
>> --- a/arch/arm64/kvm/mmu.c
>> +++ b/arch/arm64/kvm/mmu.c
> 
>> @@ -1890,6 +1898,64 @@ static int gmem_abort(const struct kvm_s2_fault_desc *s2fd,
>>  	return ret;
>>  }
>>  
>> +static int realm_gmem_abort(const struct kvm_s2_fault_desc *s2fd)
>> +{
>> +	struct kvm *kvm = s2fd->vcpu->kvm;
>> +	bool write_fault = kvm_s2_fault_is_write(s2fd);
>> +	bool exec_fault = kvm_s2_fault_is_exec(s2fd);
>> +	bool is_private;
>> +	enum kvm_pgtable_prot prot = KVM_PGTABLE_PROT_R | KVM_PGTABLE_PROT_W;
>> +	phys_addr_t mapped_top;
>> +	kvm_pfn_t pfn;
>> +	gfn_t gfn;
>> +	u64 mmu_seq;
>> +	void *memcache;
>> +	int ret;
>> +
>> +	memcache = get_mmu_memcache(s2fd->vcpu);
>> +	ret = topup_mmu_memcache(s2fd->mmu, memcache);
>> +	if (ret)
>> +		return ret;
>> +
>> +	gfn = kvm_gfn_from_fault(kvm, s2fd->fault_ipa);
>> +	is_private = kvm_realm_is_private_address(&kvm->arch.realm,
>> +						  s2fd->fault_ipa);
>> +	VM_WARN_ON_ONCE(write_fault && exec_fault);
>> +	VM_WARN_ON_ONCE(is_private && kvm_s2_fault_is_perm(s2fd));
>> +
>> +	mmu_seq = kvm->mmu_invalidate_seq;
>> +	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
>> +	smp_rmb();
>> +
>> +	if (is_private != kvm_gmem_is_private_gfn(kvm, gfn)) {
>> +		kvm_prepare_memory_fault_exit(s2fd->vcpu, gfn_to_gpa(gfn),
>> +					      PAGE_SIZE, write_fault, exec_fault,
>> +					      is_private);
>> +		return -EFAULT;
>> +	}
>> +
>> +	ret = kvm_gmem_get_pfn(kvm, s2fd->memslot, gfn, &pfn, NULL);
>> +	if (ret) {
>> +		kvm_prepare_memory_fault_exit(s2fd->vcpu, gfn_to_gpa(gfn),
>> +					      PAGE_SIZE, write_fault, exec_fault,
>> +					      is_private);
>> +		return ret;
>> +	}
>> +
>> +	kvm_fault_lock(kvm);
> 
> Worth a DEFINE_GUARD() to make our lives easier?
> Perhaps a follow up though given those patches sometimes attract more attention
> and argument than you may want to today.

I'd prefer to handle it as a follow up - and get this series progressed.
I can imagine arguments since there's an if() in the lock/unlock functions.

>> +	if (mmu_invalidate_retry(kvm, mmu_seq)) {
>> +		ret = -EAGAIN;
>> +	} else {
>> +		ret = realm_map_ipa(kvm, s2fd->fault_ipa, pfn, PAGE_SIZE,
>> +				    prot, memcache, &mapped_top);
>> +		if (mapped_top > s2fd->fault_ipa)
>> +			ret = 0;
>> +	}
>> +	kvm_fault_unlock(kvm);
>> +
>> +	return ret == -EAGAIN ? 0 : ret;
>> +}
> 
>> @@ -2297,8 +2364,63 @@ static int kvm_s2_fault_map(const struct kvm_s2_fault_desc *s2fd,
>>  	return ret;
>>  }
>>  
>> +static int realm_s2_fault_map(const struct kvm_s2_fault_desc *s2fd,
>> +			      const struct kvm_s2_fault_vma_info *s2vi,
>> +			      enum kvm_pgtable_prot prot,
>> +			      void *memcache,
>> +			      struct kvm_s2_fault_result *result)
>> +{
>> +	struct kvm *kvm = s2fd->vcpu->kvm;
>> +	bool writable = prot & KVM_PGTABLE_PROT_W;
>> +	phys_addr_t mapped_top = 0, map_start = 0;
>> +	long mapping_size = s2vi->vma_pagesize;
>> +	kvm_pfn_t pfn = s2vi->pfn;
>> +	gfn_t gfn = s2vi->gfn;
>> +	int ret = -EAGAIN;
>> +
>> +	kvm_fault_lock(kvm);
>> +	if (mmu_invalidate_retry(kvm, s2vi->mmu_seq))
>> +		goto out_unlock;
>> +
>> +	if (mapping_size == PAGE_SIZE && s2vi->max_map_size != PAGE_SIZE) {
>> +		mapping_size = transparent_hugepage_adjust(s2fd, &pfn, &gfn);
>> +		if (mapping_size < 0) {
>> +			ret = mapping_size;
>> +			goto out_unlock;
>> +		}
>> +	}
>> +
>> +	map_start = ALIGN_DOWN(s2fd->fault_ipa, mapping_size);
>> +	ret = realm_map_ipa(kvm, s2fd->fault_ipa, pfn, mapping_size,
>> +			    prot, memcache, &mapped_top);
>> +	if (mapped_top > s2fd->fault_ipa)
>> +		ret = 0;
>> +
>> +out_unlock:
>> +	/* A partial writable mapping still requires the backing folio to be dirty. */
>> +	kvm_release_faultin_page(kvm, s2vi->page, mapped_top <= map_start,
>> +				 writable);
>> +	kvm_fault_unlock(kvm);
>> +
>> +	if (ret == -EAGAIN)
>> +		return result ? ret : 0;
>> +
>> +	if (result && !ret)
>> +		result->mapping_size = mapped_top == map_start + mapping_size ?
>> +				       mapping_size : PAGE_SIZE;
> 
> That statement isn't particularly easy to read.  Perhaps just use an if / else and
> burn a few more lines for readability.
> 
> 	if (result && !ret) {
> 		if (mapped_top == map_start + mapping_size)
> 			result->mapping_size = mapping_size;
> 		else
> 			result->mapping_size = PAGE_SIZE;
> 	}

Ack

>> +
>> +	return ret;
>> +}
>> +
>> +typedef int (*kvm_s2_fault_map_fn)(const struct kvm_s2_fault_desc *s2fd,
>> +				   const struct kvm_s2_fault_vma_info *s2vi,
>> +				   enum kvm_pgtable_prot prot,
>> +				   void *memcache,
>> +				   struct kvm_s2_fault_result *result);
>> +
>>  static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
>> -			  struct kvm_s2_fault_result *result)
>> +			  struct kvm_s2_fault_result *result,
>> +			  kvm_s2_fault_map_fn fault_map)
>>  {
>>  	bool perm_fault = kvm_s2_fault_is_perm(s2fd);
>>  	struct kvm_s2_fault_vma_info s2vi = {};
>> @@ -2309,8 +2431,9 @@ static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
>>  	/*
>>  	 * Permission faults just need to update the existing leaf entry,
>>  	 * and so normally don't require allocations from the memcache. The
>> -	 * only exception to this is when dirty logging is enabled at runtime
>> +	 * exceptions are when dirty logging is enabled at runtime
> 
> This doesn't work as a change. Plural exceptions, singular thing (the and
> seems to be about the two parts of the condition).   You are adding a second
> one but in a different sentence. Use some formatting to avoid this confusion.
> 
> 	The exceptions to this are:
> 	- Dirty logging is enabled at runtime and a fault needs to collapse a block
> 	  entry into a table.
> 	- Realms can require new RTT levels when replacing a mapping.

Agreed, what I had was ugly wording - the other exception (not in your
wording) is the pKVM one below. I'll reword this to have a bulletted
list as you suggest.

>>  	 * and a fault needs to collapse a block entry into a table.
>> +	 * Realms can also require new RTT levels when replacing a mapping.
>>  	 * Under pKVM a permission fault can also collapse pages into a block,
>>  	 * which needs a fresh mapping object, and the hypervisor requires the
>>  	 * min-pages memcache even when the install allocates nothing.
>> @@ -2340,7 +2463,7 @@ static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
>>  		return ret;
>>  	}
>>  
>> -	return kvm_s2_fault_map(s2fd, &s2vi, prot, memcache, result);
>> +	return fault_map(s2fd, &s2vi, prot, memcache, result);
>>  }
> 
>>  
>>  /* Resolve the access fault by making the page young again. */
>> @@ -2461,10 +2602,10 @@ int kvm_handle_guest_sea(struct kvm_vcpu *vcpu)
>>   */
>>  int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>>  {
>> +	struct kvm *kvm = vcpu->kvm;
>>  	struct kvm_s2_trans nested_trans, *nested = NULL;
>>  	unsigned long esr = kvm_vcpu_get_esr(vcpu);
>>  	struct kvm_s2_mmu *mmu = vcpu->arch.hw_mmu;
>> -	struct kvm *kvm = vcpu->kvm;
> 
> Why this move?  Feels unrelated.

Ack

>>  	phys_addr_t fault_ipa; /* The address we faulted on */
>>  	phys_addr_t ipa; /* Always the IPA in the L1 guest phys space */
>>  	struct kvm_memory_slot *memslot;
>> @@ -2557,8 +2698,9 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>>  		nested = &nested_trans;
>>  	}
>>  
>> -	gfn = ipa >> PAGE_SHIFT;
>> +	gfn = kvm_gfn_from_fault(kvm, ipa);
>>  	memslot = gfn_to_memslot(kvm, gfn);
>> +
> Grumpy hat on.  Unrelated change. Good to avoid this sort
> of change in a patch doing anything else.

Sorry about that.

>>  	hva = gfn_to_hva_memslot_prot(memslot, gfn, &writable);
>>  	write_fault = esr_abt_is_write_fault(esr);
>>  	if (kvm_is_error_hva(hva) || (write_fault && !writable)) {
> 
>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
>> index f176ea9184d7..d48481a33f8f 100644
>> --- a/arch/arm64/kvm/rmi.c
>> +++ b/arch/arm64/kvm/rmi.c
> 
>> +static int realm_map_protected(struct kvm *kvm,
>> +			       unsigned long ipa,
>> +			       kvm_pfn_t pfn,
>> +			       unsigned long map_size,
>> +			       struct kvm_mmu_memory_cache *memcache,
>> +			       phys_addr_t *mapped_top)
>> +{
>> +	struct realm *realm = &kvm->arch.realm;
>> +	phys_addr_t phys = __pfn_to_phys(pfn);
>> +	phys_addr_t rd = realm->rd_phys;
>> +	phys_addr_t delegated_phys;
>> +	unsigned long ipa_top;
>> +	unsigned int retries = 0;
>> +	long ret = 0;
>> +
>> +	if (WARN_ON(!IS_ALIGNED(map_size, PAGE_SIZE) ||
>> +		    !IS_ALIGNED(ipa, map_size)))
>> +		return -EINVAL;
>> +
>> +	if (rmi_delegate_range(phys, map_size, &delegated_phys)) {
>> +		if (delegated_phys == phys) {
>> +			/*
>> +			 * It's likely we raced with another VCPU on the same
>> +			 * fault. Assume the other VCPU has handled the fault
>> +			 * and return to the guest.
>> +			 */
>> +			return 0;
>> +		}
>> +		/* Partial delegation - map as much as we can */
>> +		map_size = delegated_phys - phys;
>> +	}
>> +
>> +	ipa_top = ipa + map_size;
>> +
>> +	while (ipa < ipa_top) {
>> +		unsigned long flags = RMI_ADDR_TYPE_SINGLE;
>> +		unsigned long range_desc = addr_range_desc(realm, ipa, phys,
>> +							   ipa_top - ipa,
>> +							   RMI_OP_MEM_DELEGATED);
>> +		unsigned long call_top = ipa + RMI_ADDR_RANGE_COUNT(range_desc) *
>> +			rmi_addr_block_size_to_bytes(RMI_ADDR_RANGE_BLOCK_SIZE(range_desc));
> 
> This isn't great to read an occurs a couple of times.  Maybe a helper to get
> the length that the last cnt * block_size is doing.

Agreed.

>> +		unsigned long out_top;
>> +
>> +		ret = rmi_rtt_data_map(rd, ipa, call_top, flags, range_desc,
>> +				       &out_top);
>> +		if (ret < 0)
>> +			goto err_undelegate;
>> +
>> +		if (RMI_RESULT_STATUS(ret) == RMI_ERROR_RTT) {
>> +			/* Create missing RTTs and retry */
>> +			int level = RMI_RESULT_DATA_LEVEL(ret);
>> +			int req_level = KVM_PGTABLE_LAST_LEVEL -
>> +				RMI_ADDR_RANGE_BLOCK_SIZE(range_desc);
>> +
>> +			if (++retries > KVM_PGTABLE_LAST_LEVEL + 2 ||
>> +			    level < realm->start_level || level >= req_level) {
>> +				ret = -ENXIO;
>> +				goto err_undelegate;
>> +			}
>> +			ret = realm_create_rtt_levels(realm, ipa, level,
>> +						      req_level,
>> +						      memcache);
>> +			if (ret)
>> +				goto err_undelegate;
>> +
>> +			continue;
>> +		}
>> +
>> +		if (ret) {
>> +			ret = RMI_RESULT_STATUS(ret) == RMI_BLOCKED ? -EAGAIN : -ENXIO;
>> +			goto err_undelegate;
>> +		}
>> +
>> +		/* An IRQ can stop the RMM before it maps the first entry. */
>> +		if (out_top == ipa) {
>> +			ret = -EAGAIN;
>> +			goto err_undelegate;
>> +		}
>> +		if (WARN_ON_ONCE(out_top < ipa || out_top > call_top)) {
>> +			ret = -ENXIO;
>> +			goto err_undelegate;
>> +		}
>> +
>> +		phys += out_top - ipa;
>> +		ipa = out_top;
>> +		*mapped_top = ipa;
>> +		retries = 0;
>> +	}
>> +
>> +	return 0;
>> +
>> +err_undelegate:
>> +	/*
>> +	 * Keep completed mappings: unmapping them would destroy their RIPAS.
>> +	 * A range which cannot be undelegated remains owned by the RMM.
>> +	 */
>> +	WARN_ON(rmi_undelegate_range(phys, ipa_top - ipa));
>> +	return ret < 0 ? ret : -ENXIO;
>> +}
>> +
>> +static int realm_map_unprotected(struct kvm *kvm,
>> +				 unsigned long ipa,
>> +				 kvm_pfn_t pfn,
>> +				 unsigned long size,
>> +				 enum kvm_pgtable_prot prot,
>> +				 struct kvm_mmu_memory_cache *memcache,
>> +				 phys_addr_t *mapped_top)
>> +{
>> +	struct realm *realm = &kvm->arch.realm;
>> +	unsigned long attr, flags = 0;
>> +	phys_addr_t rd = realm->rd_phys;
>> +	phys_addr_t phys = __pfn_to_phys(pfn);
>> +	unsigned long ipa_top = ipa + size;
>> +	unsigned int retries = 0;
>> +	long ret;
>> +
>> +	if (WARN_ON(!IS_ALIGNED(size, PAGE_SIZE)))
>> +		return -EINVAL;
>> +
>> +	switch (prot & (KVM_PGTABLE_PROT_DEVICE | KVM_PGTABLE_PROT_NORMAL_NC)) {
>> +	case KVM_PGTABLE_PROT_DEVICE | KVM_PGTABLE_PROT_NORMAL_NC:
>> +		return -EINVAL;
>> +	case KVM_PGTABLE_PROT_DEVICE:
>> +		attr = MT_S2_FWB_DEVICE_nGnRE;
>> +		break;
>> +	case KVM_PGTABLE_PROT_NORMAL_NC:
>> +		attr = MT_S2_FWB_NORMAL_NC;
>> +		break;
>> +	default:
>> +		attr = MT_S2_FWB_NORMAL;
>> +	}
>> +
>> +	flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_MEMATTR_MASK, attr);
>> +
>> +	/*
>> +	 * An instruction fetch from an unprotected IPA takes a Synchronous
>> +	 * External Abort in the Realm. KVM never handles an execute permission
>> +	 * fault for an unprotected mapping.
>> +	 */
>> +	if (prot & KVM_PGTABLE_PROT_R)
>> +		flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_READ);
>> +	if (prot & KVM_PGTABLE_PROT_W)
>> +		flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_WRITE);
>> +
>> +	/* TODO: Batch mappings with RMI_ADDR_TYPE_LIST. */
>> +	flags |= RMI_ADDR_TYPE_SINGLE;
>> +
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
> 
> Perhaps a comment on why that number of retries? Seems very specific!

I'll pull it out into a #define with a comment.

>> +			    level < realm->start_level)
>> +				return -ENXIO;
>> +
>> +			/* Replace an existing mapping to update its permissions. */
>> +			if (level >= req_level) {
>> +				realm_unmap_shared_range(kvm, ipa, ipa_top, false,
>> +							 memcache);
>> +				continue;
>> +			}
>> +
>> +			ret = realm_create_rtt_levels(realm, ipa, level,
>> +						      req_level,
>> +						      memcache);
>> +			if (ret)
>> +				return ret;
>> +
>> +			continue;
>> +		}
>> +
>> +		/* Retry the fault after releasing mmu_lock to service the IRQ. */
>> +		if (out_top == ipa)
>> +			return -EAGAIN;
>> +		if (WARN_ON_ONCE(out_top < ipa || out_top > call_top))
>> +			return -ENXIO;
>> +
>> +		phys += out_top - ipa;
>> +		ipa = out_top;
>> +		*mapped_top = ipa;
>> +		retries = 0;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +int realm_map_ipa(struct kvm *kvm, phys_addr_t ipa,
>> +		  kvm_pfn_t pfn, unsigned long map_size,
>> +		  enum kvm_pgtable_prot prot,
>> +		  struct kvm_mmu_memory_cache *memcache,
>> +		  phys_addr_t *mapped_top)
>> +{
>> +	struct realm *realm = &kvm->arch.realm;
>> +
>> +	*mapped_top = 0;
> 
> My gut instinct would say put that in the if block rather than
> having the ugly, set then set it to something else in the good path.
> I'd hope the caller never uses it anyway if we return an error and this
> is just defensive API stuff.

If the mapping size requested is large, but the mapping operation fails
part way through, then mapped_top is used to identify which part has
succeeded. So the intention is that mapped_top is valid even when
returning an error.

But I agree this is probably better in the if() rather than setting it
twice on the happy path. Hopefully the compiler would have optimised it
away, but I might as well be explicit.

Thanks,
Steve

>> +	if (kvm_realm_state(kvm) != REALM_STATE_ACTIVE)
>> +		return -EBUSY;
>> +
>> +	ipa = ALIGN_DOWN(ipa, map_size);
>> +	*mapped_top = ipa;
>> +	if (!kvm_realm_is_private_address(realm, ipa)) {
>> +		return realm_map_unprotected(kvm, ipa, pfn, map_size, prot,
>> +					    memcache, mapped_top);
>> +	}
>> +
>> +	/* It's impossible to map protected pages read-only. */
>> +	if (WARN_ON(!(prot & KVM_PGTABLE_PROT_W)))
>> +		return -EFAULT;
>> +	return realm_map_protected(kvm, ipa, pfn, map_size, memcache,
>> +				   mapped_top);
>> +}
>> +
>>  void kvm_destroy_realm(struct kvm *kvm)
>>  {
>>  	struct realm *realm = &kvm->arch.realm;
> 

