Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916878;
	b=hL9KW0lt5sGTfzBVnsREhkwFT7GsOJSIq5UoBSkZ4EuFydmoSD3/89yCdP4YmX28TiX1
	 6+DIuag8EKriXadAR9DoKyV9+h5DawVBqbnbsGvW4mR+qFvbSvpsREez25W2f/bZSlMgE
	 tRJvf7tWHQG21yccCF92OAbQT+KjYehGKNH3YhYbHtwsmF7rACSM+dX8XbvCqwCf+2y2l
	 x20ULjeRFiuB9x4Qg/3339jpiN/AIA3Gj1ZXZJKnjQYFpsKj/q/tcNKQCd0vxU0DR74Wa
	 BJ9lvoKf39lG+RXYj+l1pO5oc8wg6HIam2aaDDnaOcCfv5c1mHOtuqrFN7Txsh0WAqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916878;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UzNHLalA8HSPuJ5GptzevcwGh9smj1le3jpsQk3/o2A=;
	b=JeKLvTCb0FXS8myQYG1dwlzS+ApmSr3x/V91iBraUzWlUdTY6GDL3DtMHvMo+A8S07oX
	 YPBWTJkwVKPYctEbwCnqGHSZP9W1ojp6K7qr8fh5BXZDsyO/64FKc3EBGLoBeKg5Sx7sK
	 rKX3Vwzxe3vlIQ6bkRSV8EJ4UnyCombAk3OeDzfWkbTIFTI6BEGL1qWs+61Qb6Dmlva3v
	 h8GSnF9iJvPBKgA7stD6VBGLbfHfLLedM1btd7nzVSeviC4HeeO4gqwkWWX0YTuHq6jTk
	 vwMV9nksh3cVuqDtXDBGGPO5lOT9SZEkMiQaseCzEQsVXFou7P9uH2Ji7ZgRZ5KDSGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ki6fZaga;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2451E606A31A;
	Thu, 10 Dec 2026 15:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2451E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ki6fZaga
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 59FFB1476;
	Thu, 10 Dec 2026 07:34:34 -0800 (PST)
Received: from [10.0.130.28] (Suzukis-MBP.cambridge.arm.com [10.0.130.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 178943F7B4;
	Thu, 10 Dec 2026 07:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796916877; bh=LpWW1iLDp5ukZMzrnNcrjDzeAvyE6RL27FLetNsUsxk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Ki6fZagaQCbXqmAx3CBhUzv/8BUzs/QiAa+IzAyAB9JtauX/wMKPGOS+/xC/rmV05
	 yA6krTXy3IC6baVp4S/fOZvXROUCYjnvNYmJw/GSuxC6Bw5GNKoGl5Ug+0bHcNYk9I
	 /kuJJjvuqrCpsswoWnfxmhMnQ4pwQfs/TOedS8DA=
Message-ID: <7ac0e7eb-41c2-4699-8a88-9c125390b8cb@arm.com>
Date: Thu, 10 Dec 2026 15:34:34 +0000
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
Subject: Re: [PATCH v7 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Content-Language: en-GB
To: Kohei Enju <enju.kohei@fujitsu.com>, Steven Price <steven.price@arm.com>,
 sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-11-steven.price@arm.com>
 <sashiko-outbox-260928@kernel.org>
 <axqkM0kkCn7dYNfJ@FCCLS0092175.localdomain>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <axqkM0kkCn7dYNfJ@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/12/2026 13:28, Kohei Enju wrote:
> On 12/10 11:39, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 3 potential
>> issues to consider:
>> - [High] KVM: arm64: realm_map_protected() undelegates granules it did
>>    not delegate
> 
> Hi Steve,
> 
> I tested this series on our hardware and believe this issue reported by
> sashiko is valid.
> 
> Please see the details below.
> 
>> [ ... ]
>>> +err_undelegate:
>>> +	/*
>>> +	 * Keep completed mappings: unmapping them would destroy their RIPAS.
>>> +	 * A range which cannot be undelegated remains owned by the RMM.
>>> +	 */
>>> +	phys_top = phys + ipa_top - ipa;
>>> +	if (WARN_ON(rmi_undelegate_range(phys, phys_top - phys))) {
>>> +		/* Progress is unknown, so pin the whole range. */
>>> +		for (; phys < phys_top; phys += PAGE_SIZE)
>>> +			get_page(phys_to_page(phys));
>>> +	}
>>> +	return ret < 0 ? ret : -ENXIO;
>>> +}
>>
>> [Severity: High]
>> Can err_undelegate try to undelegate a live granule that this call did not
>> delegate, firing a guest-drivable WARN_ON and leaking a folio reference?
> 
> [Linux/KVM]
>    [  563.866697] ------------[ cut here ]------------
>    [  563.866726] WARNING: arch/arm64/kvm/rmi.c:838 at realm_map_ipa+0x464/0x598, CPU#49: CPU 35/KVM/5009
>    [...]
>    [  563.866965] pstate: 61402009 (nZCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
>    [  563.866970] pc : realm_map_ipa+0x464/0x598
>    [  563.866975] lr : realm_map_ipa+0x1dc/0x598
>    [  563.866979] sp : ffff8000f4ddb550
>    [  563.866982] x29: ffff8000f4ddb590 x28: fffffffffffffff5 x27: 0000086057fd8000
>    [  563.866989] x26: ffff082f95330ec8 x25: 0000000000000000 x24: ffff082f95330000
>    [  563.866995] x23: 0000000000000000 x22: 0000000107204000 x21: ffff8000f4ddb5f8
>    [  563.867001] x20: 0000086057fd9000 x19: 0000000107205000 x18: ffff8000a4b69060
>    [  563.867007] x17: 0000000000000000 x16: 0000000000000000 x15: 0000000000000000
>    [  563.867012] x14: 0000000000000000 x13: 0000000000000000 x12: 0000000000000000
>    [  563.867018] x11: 0000000000000000 x10: 0000000000000000 x9 : 0000000000000000
>    [  563.867024] x8 : 0000000000000000 x7 : 0000000000000000 x6 : 0000000000000000
>    [  563.867029] x5 : 0000000000000000 x4 : 0000000000000000 x3 : 0000000000000000
>    [  563.867035] x2 : 0000000000000000 x1 : 0000000000000000 x0 : 0000000000000001
>    [  563.867042] Call trace:
>    [  563.867046]  realm_map_ipa+0x464/0x598 (P)
>    [  563.867052]  realm_mem_abort+0x284/0x3e0
>    [  563.867080]  kvm_handle_guest_abort+0x484/0x708
>    [  563.867085]  handle_exit+0xb8/0x208
>    [  563.867095]  kvm_arch_vcpu_ioctl_run+0x274/0xcc8
>    [  563.867100]  kvm_vcpu_ioctl+0x304/0x9d8
>    [  563.867128]  __arm64_sys_ioctl+0xd4/0x168
>    [  563.867146]  invoke_syscall+0xa8/0x130
>    [  563.867160]  el0_svc_common.constprop.0+0x4c/0x140
>    [  563.867164]  do_el0_svc+0x28/0x58
>    [  563.867168]  el0_svc+0x48/0x310
>    [  563.867186]  el0t_64_sync_handler+0xc0/0x108
>    [  563.867191]  el0t_64_sync+0x1b8/0x1c0
>    [  563.867199] ---[ end trace 0000000000000000 ]---
> 
> [RMM]
>    SMC_RMI_GRANULE_RANGE_DELEGATE    86057fd8000 86057fd9000 > RMI_ERROR_INPUT
>    SMC_RMI_GRANULE_RANGE_UNDELEGATE  86057fd8000 86057fd9000 > RMI_ERROR_INPUT

No, this is an RMM bug. RMI_GRANULE_RANGE_DELEGATE is supposed to skip
granules in the UNDELEGATED state. See Failure condition `state`, which 
says:

"While processing the target range, the RMM encountered a Granule whose
state is neither GRAN_DELEGATED nor GRAN_UNDELEGATED."

The interesting question is, did RMI_RTT_DATA_MAP also fail ? If so,
that is again an RMM bug. i.e., RMM must skip if the RTTE entry matches
the oaddr the command is requesting (a race with multiple vcpus faulting
on the same address)

(walk.rtte.state == RTTE_DATA
&& walk.rtte.addr != oaddr_first)

Otherwise, we hae a serious problem with the KVM RMM driver, trying to
map two different PAs to the same IPA.

Suzuki


> 
> These logs appear to confirm the issue reported by sashiko.
> 
> How about limiting the undelegation range to [phys, delegated_phys) in
> err_undelegate, as shown in the following diff?
> 
> Thanks,
> Kohei
> 
> -----8<-----
> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index 8987f5058b55..2750ee38b32e 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c
> @@ -748,7 +748,6 @@ static int realm_map_protected(struct kvm *kvm,
>          phys_addr_t phys = __pfn_to_phys(pfn);
>          phys_addr_t rd = realm->rd_phys;
>          phys_addr_t delegated_phys;
> -       phys_addr_t phys_top;
>          unsigned long ipa_top;
>          unsigned int retries = 0;
>          long ret = 0;
> @@ -830,14 +829,10 @@ static int realm_map_protected(struct kvm *kvm,
>          return 0;
> 
>   err_undelegate:
> -       /*
> -        * Keep completed mappings: unmapping them would destroy their RIPAS.
> -        * A range which cannot be undelegated remains owned by the RMM.
> -        */
> -       phys_top = phys + ipa_top - ipa;
> -       if (WARN_ON(rmi_undelegate_range(phys, phys_top - phys))) {
> +       /* Only undelegate granules covered by this call's delegation progress. */
> +       if (WARN_ON(rmi_undelegate_range(phys, delegated_phys - phys))) {
>                  /* Progress is unknown, so pin the whole range. */
> -               for (; phys < phys_top; phys += PAGE_SIZE)
> +               for (; phys < delegated_phys; phys += PAGE_SIZE)
>                          get_page(phys_to_page(phys));
>          }
>          return ret < 0 ? ret : -ENXIO;
> 
>>
>> In realm_gmem_abort(), two vCPUs faulting on the same unmapped private IPA
>> read the same mmu_invalidate_seq and serialize on kvm_fault_lock()
>> (write_lock(&kvm->mmu_lock), which leaves IRQs enabled):
>>
>> CPU0                              CPU1
>> realm_gmem_abort()                realm_gmem_abort()
>>    read mmu_invalidate_seq           read mmu_invalidate_seq
>>    kvm_gmem_get_pfn(..., &pfn)       kvm_gmem_get_pfn(..., &pfn)
>>    kvm_fault_lock(kvm)
>>      realm_map_protected()
>>        rmi_delegate_range()
>>        rmi_rtt_data_map()
>>    kvm_fault_unlock(kvm)
>>                                    kvm_fault_lock(kvm)
>>                                      realm_map_protected()
>>                                        rmi_delegate_range() fails
>>                                        rmi_rtt_data_map() -> out_top == ipa
>>                                        err_undelegate:
>>                                          rmi_undelegate_range() <-- WARN_ON
>>                                          get_page()             <-- leak
>>
>> Because CPU0's mapping does not increment mmu_invalidate_seq, CPU1 enters
>> realm_map_protected() for the already-mapped page and hits
>> delegated_phys == phys.  If an IRQ stops RMM before the first entry
>> (out_top == ipa), err_undelegate calls rmi_undelegate_range() on CPU0's live
>> granule.  That fails, triggers WARN_ON, and pins the page with get_page()
>> with no matching put_page(), leaking the page permanently and causing
>> __folio_has_outstanding_references() to fail later shared-to-private
>> conversions with -EAGAIN.
>>
>> In the recovery case noted in the comment (a granule left delegated after an
>> earlier err_undelegate failure), that earlier failure already pinned the
>> page, so a later retry either leaks that pin on success or pins it a second
>> time on failure.
>>
>> Tracking the range actually delegated by this call (or skipping
>> err_undelegate when delegated_phys == phys) avoids undelegating or pinning
>> granules that this invocation did not delegate.

