Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916293;
	b=SHwdNkAgVmweCFTLynPvGUIhvN7hOuFKYnKUON59Bep7MoVr1vaeW3/a5rvc9BsRn9c1
	 g5XiSNnW2yZo012jWxB7urJWCyi7Q/8eeNFYzgXy8tJRJB8xG3cX2XkORN41XNS+i9KhW
	 9aelk17uFtqTOv7iusbhz/Q5N4++H1SF+orVuD/k/YY9rloTSpPrxn/Epl0RCKbBEC5n5
	 d6MShGhJVJgzivolbz/0zHgC6B4frtaFFHU68KAUVgKYhuzhBv4IQYoBYX8iGCon3ktNN
	 Bvnzbhd7j37jAcmdW4bzh4putjhghT5v4aYROtBvLBuKevSoT6o5m/mSKsb9bcEBQLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916293;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1eROFiYd3lQvFgPz2yku5ptaYK9zwbttRMI1jRTPSAE=;
	b=EURCt5STa8z/d4Mvkdvkl0BGbqkZpbpS8/aMhiQjWm/IkiMqj+uXDhA9jFakuvVr/+Uo
	 Et5hLjxGrfBmrMuMdLs882uC8YywhtqNEj26uRA6DRDmfaeqfR/h8DNid57wXeNRT9RAw
	 IUJl9FaD6B0b1lk0beJjI6cD7qNfYL939Durikz9ItFt/GdS+T/2ZxsP8uHcaNChtr6Ne
	 a0HD9UPQR0Y4kcMVNlWvRPrMNx9cC+yfx0AQem0xzKVgsFi3jwhZIrPdlfaHSiugMsXP/
	 7RDTUwimUPwTrLqy78qbihI/9QdCzzgth4BcMmjbDJZ4qsO0OyKgxi27rHZZLcM05Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t5Fsc+Xt;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7EFB8606A327;
	Thu, 10 Dec 2026 15:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EFB8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t5Fsc+Xt
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1DC101476;
	Thu, 10 Dec 2026 07:24:50 -0800 (PST)
Received: from [10.0.130.28] (Suzukis-MBP.cambridge.arm.com [10.0.130.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EEA633F7B4;
	Thu, 10 Dec 2026 07:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796916292; bh=oOFtHWMBritnDGLJXhhy0zjEd3Nqg+z1nXSZFNAPsfU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=t5Fsc+XtfhPJJVSJg450YQVaWfOoq3OlvgAWLHR1Z8ZbmbaKxWyFWCQeF3w05m4lK
	 3NvukB+4nEMD+OvNuR1f9zIdUroTTbuiWKD1H1PRpYnMAB9Q9AtmVi8KOa9lZq8IDf
	 XU/7Vl8IVUaDDlfovlVTEh5cMW93lw69Zn0gtQf0=
Message-ID: <79a199d0-b6b2-4a2c-8530-5f1f585174fa@arm.com>
Date: Thu, 10 Dec 2026 15:24:50 +0000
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
Subject: Re: [PATCH v7 09/11] KVM: arm64: Select protected VM behaviour by VM
 flavour
Content-Language: en-GB
To: sashiko-reviews@lists.linux.dev, Steven Price <steven.price@arm.com>,
 kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-10-steven.price@arm.com>
 <sashiko-outbox-260911@kernel.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <sashiko-outbox-260911@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/12/2026 11:30, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: KVM_CAP_PRE_FAULT_MEMORY still advertised for Realm
>    VMs
> --
> 
> commit c403737a615a88d04b4a89959059e901a4bd85ae
> Author: Steven Price <steven.price@arm.com>
> 
> KVM: arm64: Select protected VM behaviour by VM flavour
> 
> This commit switches the stage-2 fault lock, fault memcache topup, pre-fault
> policy, and stage-2 ptdump visibility checks from is_protected_kvm_enabled()
> to kvm_vm_hyp_is_distrusting() to prepare for Realm VMs.  It also moves
> kvm_vm_hyp_is_distrusting() outside the __KVM_NVHE_HYPERVISOR__ guard.
> 
> [ ... ]
> 
>> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
>> index 8a34579485cb1..9356683074483 100644
>> --- a/arch/arm64/kvm/mmu.c
>> +++ b/arch/arm64/kvm/mmu.c
> 
> [ ... ]
> 
>> @@ -3136,7 +3136,7 @@ pre_fault_bytes_consumed(gpa_t gpa, unsigned long granule_size,
>>   
>>   int kvm_arch_pre_fault_allowed(struct kvm_vcpu *vcpu)
>>   {
>> -	if (is_protected_kvm_enabled())
>> +	if (kvm_vm_hyp_is_distrusting(vcpu->kvm))
>>   		return -EOPNOTSUPP;
>>   	if (!kvm_vcpu_initialized(vcpu))
>>   		return -ENOEXEC;
> 
> [Severity: Low]
> Should kvm_vm_ioctl_check_extension() also stop advertising
> KVM_CAP_PRE_FAULT_MEMORY for VMs where kvm_vm_hyp_is_distrusting() is true?

This is part of the later CCA series which will actually allow Realm 
creation. As of now with this series it is not allowed.

Cheers
Suzuki


> 
> Previously, kvm_pkvm_ext_allowed() hid KVM_CAP_PRE_FAULT_MEMORY whenever
> is_protected_kvm_enabled() was true, matching the old check here.  For Realm
> VMs, is_protected_kvm_enabled() is false, so a per-VM KVM_CHECK_EXTENSION
> query still returns 1 even though KVM_PRE_FAULT_MEMORY fails with -EOPNOTSUPP.
> 
> Returning !kvm || !kvm_vm_hyp_is_distrusting(kvm) for KVM_CAP_PRE_FAULT_MEMORY
> in kvm_vm_ioctl_check_extension() would keep capability advertisement in sync
> with kvm_arch_pre_fault_allowed().
> 

