Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525897;
	b=fnknqdoX+h8qD1fr6mVQeGmKKNFD/z4jkTmJifnezOrzC4EKY8fDWPe/VTLNbeioTns8
	 PQwvywAXD5XijKhHK9IasUovDkKGD8dhnhOsi46l7Pm9X5v8tD7f2e/qt4X5L6DPe2BSz
	 PtU8S8CqsL3RROBENfPi4IWEpRRQ6ZLlbm+bma+auo7vHWBcQogKc/nfyXnfonuO0q0b6
	 E6gWWm4wV1unDj6id1Eg+2gdtCWBS6WrYd6NccVMzfTPQxX1hA5DMGB7gkcdZLCX7iB0T
	 CuiECpmsmI72p+vHw8BZH/zmPiWff12srZX0csOcezH9dwPh5XQ8rXr5CfIV6l7yPDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525897;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gCLoVX81c+xXhum766crJkSL2ni9BtcZSJ4OU5kXpXk=;
	b=ZL3WFkI6rE9leMEx4okYNyjhkbK4dDbxLWbV/QG53i2I0Nc6Wf4h6GvnYqg7JPAmGwBh
	 U42wsd3y/pueDudMpVC5BMcEi4B/yKh+TWQmJ1MkpkB98g2Bt4xAO9jqIOwYWBjBAXMc+
	 QllX8a8ze5ucClhwgj8d00+cwVNfVo5LT7uu31drq+AlUtk3puZHRj2m9lNXNke5vWGiD
	 QqeFIAARCPWXQat+10AufmedI5naH1KzJDv1xycu6RxS2YxG0lID7S9slpiuQ2sOFx5ns
	 7LEmAlu7UGDI9Y/bInQsVRI8A2mT6+ZQL2tjoFk+CSjLP2sr0H89Rh6f37QCA7irfPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Q6Vl9G4k;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DB06606A31D;
	Thu, 17 Dec 2026 16:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Q6Vl9G4k
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9840E143D;
	Thu, 17 Dec 2026 08:44:52 -0800 (PST)
Received: from [10.0.128.178] (e122027.cambridge.arm.com [10.0.128.178])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2A11A3F628;
	Thu, 17 Dec 2026 08:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797525895; bh=Jd0nfazd6DHbPA9kkKGOKeqmMh4fnKyg5YZhYFmGgdQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Q6Vl9G4kptjfTR+0utMPMk6UiR0k5XAk0CiqimR371piLpbEe8/ZJe4AcFuUJ1Zmk
	 HA7Eb8fYJsHHLXljonQHBGdMe4N3IzgLjF7Ma1JdRg0LPFISSzWBICtRxvufCwagce
	 4ZK0ueibb4Ji1Yrr4VUhA8TEZKftruaSdDpC3/jk=
Message-ID: <2998c2a2-c728-44d5-96bd-243cadc1e490@arm.com>
Date: Thu, 17 Dec 2026 16:44:51 +0000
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
To: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org,
 kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-13-steven.price@arm.com>
 <sashiko-outbox-273530@kernel.org>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <sashiko-outbox-273530@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 16/12/2026 16:48, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] KVM: arm64: realm_map_protected() discards
>   rmi_delegate_range() status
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
>>  	.vm_mem_abort			= kvm_vm_mem_abort,
>>  };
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

This was covered in my reply to the previous email from Sashiko.

> On a private fault, realm_gmem_abort() -> realm_map_ipa() ->
> realm_map_protected() discards the return value of rmi_delegate_range():
> 
> arch/arm64/kvm/rmi.c:realm_map_protected() {
>     ...
> 	if (rmi_delegate_range(phys, map_size, &delegated_phys)) {
> 		if (delegated_phys == phys) {
> 			...
> 			map_size = PAGE_SIZE;
> 		} else {
> 			/* Partial delegation - map as much as we can */
> 			map_size = delegated_phys - phys;
> 		}
> 	}
>     ...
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
> 
> [Severity: Low]
> This question rests on an RMM architectural detail that could not be
> confirmed from the kernel source: can a Realm guest access MTE allocation
> tags on unprotected Normal Cacheable (MT_S2_FWB_NORMAL) stage-2 mappings,
> and is KVM_CAP_ARM_MTE intended to be permitted for VM_REALM?

MTE is not permitted in realms and the VMM can't enable it.

Steve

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

