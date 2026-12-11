Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005501;
	b=QxxGqUBm/GSMQ+sdKBsl+dn3pRyCnKo82dg+bln46W5NGi+rfuc2jxvo07kY4X+deLXE
	 azByMMwRd0ZnQUR8u9D4NbP5MBClveY6DQdyDZRCTTOZMERWdE6PWzBiZaATuvIeLQv35
	 PvEuRq3Ozw9t+6koXL3a/V1RcKZDpZKUYkiqxye1pAZLdGStw0rgSPuXmBrCD+3JuGcv9
	 NgpXYvpvNiC28baQvUboxsEf0bYr9liiwyv7WWXmEC08QWhz/6fHgXA1llDxQMJEkIXFE
	 h7VLe28H0gMa56Ln2EKcyvH+NGpFoEBV5GPeydETxBApKXW2E/PupxURUR+pZT4G4FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005501;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Z6r1stzpGlFeFQlrmPKmpA55lICPbz4fcWiH/xtiHPY=;
	b=JGfMaiDFFj734aVw3HPum9EF6/RUd4T9pF8vDUux3xrX+7UXNA2Qx7sSvLP9vsLz7Nyg
	 WxM1B8TZHjCQ2WDUKmgxtBPR5I8DpzocZTGPaM1Pmdm/lTQI5bTn0wkUtCepInpfSCI5a
	 +lxIHzVhe6gX1Nk8g/cjc/Cg4XdTvsSvOHBCMc7/VXKS4bGARjg5rwN189bA65Wx+fs3D
	 4ZlmuH94c30fcVx6XeqL16Ngu4YLkkpoAerWGjw1g0bPqqphAczbC5UliBkY2kKsrnZ3R
	 cBU6bJo3ugMQCd0CzPY+Q/EjibZBDq100fmYuNVxDK3mBEPF+yV9eBu9FiSBUNewdWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="bOoSp/S7";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7095D606A31D;
	Fri, 11 Dec 2026 16:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7095D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bOoSp/S7
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AF7BB143D;
	Fri, 11 Dec 2026 08:11:36 -0800 (PST)
Received: from [10.0.129.60] (e122027.cambridge.arm.com [10.0.129.60])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 433E43F632;
	Fri, 11 Dec 2026 08:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797005499; bh=mU7QyACIJYzecgCDnths40RzgWFXQffrV1o7PRW0CBI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=bOoSp/S7J4IDV3tD0KuzMy0H5BmbAWzDPseZz4YDpQRs+qczMkSytawBKEkTepzND
	 89GpB2Mn3VxkqnHAPql1/QbP/viBi8Jb1b/hlI47yrLlhHBcI+9rjguwOgOm5f++tC
	 dfEEP16cLDh+HPHS/P6vxY42txxo4N0n9z2bgcG4=
Message-ID: <dcf03baf-021b-4d22-9ccb-3b3d4d8c7e45@arm.com>
Date: Fri, 11 Dec 2026 16:11:36 +0000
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
To: Kohei Enju <enju.kohei@fujitsu.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org,
 kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
 Marc Zyngier <maz@kernel.org>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-11-steven.price@arm.com>
 <sashiko-outbox-260928@kernel.org>
 <axqkM0kkCn7dYNfJ@FCCLS0092175.localdomain>
 <7ac0e7eb-41c2-4699-8a88-9c125390b8cb@arm.com>
 <axtMARp_JffnfwSk@FCCLS0092175.localdomain>
 <978a0435-9b68-4b83-b9b1-689b4b508dcd@arm.com>
 <axvQfRDKtqaI9q7n@FCCLS0092175.localdomain>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <axvQfRDKtqaI9q7n@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/12/2026 10:40, Kohei Enju wrote:
> On 12/11 10:19, Suzuki K Poulose wrote:
>> On 11/12/2026 01:34, Kohei Enju wrote:
>>> On 12/10 15:34, Suzuki K Poulose wrote:
>>>> On 10/12/2026 13:28, Kohei Enju wrote:
>>>>> On 12/10 11:39, sashiko-bot@kernel.org wrote:
>>>>>> Thank you for your contribution! Sashiko AI review found 3 potential
>>>>>> issues to consider:
>>>>>> - [High] KVM: arm64: realm_map_protected() undelegates granules it did
>>>>>>     not delegate
>>>>>
>>>>> Hi Steve,
>>>>>
>>>>> I tested this series on our hardware and believe this issue reported by
>>>>> sashiko is valid.
>>>>>
>>>>> Please see the details below.
>>>>>
>>>>>> [ ... ]
>>>>>>> +err_undelegate:
>>>>>>> +	/*
>>>>>>> +	 * Keep completed mappings: unmapping them would destroy their RIPAS.
>>>>>>> +	 * A range which cannot be undelegated remains owned by the RMM.
>>>>>>> +	 */
>>>>>>> +	phys_top = phys + ipa_top - ipa;
>>>>>>> +	if (WARN_ON(rmi_undelegate_range(phys, phys_top - phys))) {
>>>>>>> +		/* Progress is unknown, so pin the whole range. */
>>>>>>> +		for (; phys < phys_top; phys += PAGE_SIZE)
>>>>>>> +			get_page(phys_to_page(phys));
>>>>>>> +	}
>>>>>>> +	return ret < 0 ? ret : -ENXIO;
>>>>>>> +}
>>>>>>
>>>>>> [Severity: High]
>>>>>> Can err_undelegate try to undelegate a live granule that this call did not
>>>>>> delegate, firing a guest-drivable WARN_ON and leaking a folio reference?
>>>>>
>>>>> [Linux/KVM]
>>>>>     [  563.866697] ------------[ cut here ]------------
>>>>>     [  563.866726] WARNING: arch/arm64/kvm/rmi.c:838 at realm_map_ipa+0x464/0x598, CPU#49: CPU 35/KVM/5009
>>>>>     [...]
>>>>>     [  563.866965] pstate: 61402009 (nZCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
>>>>>     [  563.866970] pc : realm_map_ipa+0x464/0x598
>>>>>     [  563.866975] lr : realm_map_ipa+0x1dc/0x598
>>>>>     [  563.866979] sp : ffff8000f4ddb550
>>>>>     [  563.866982] x29: ffff8000f4ddb590 x28: fffffffffffffff5 x27: 0000086057fd8000
>>>>>     [  563.866989] x26: ffff082f95330ec8 x25: 0000000000000000 x24: ffff082f95330000
>>>>>     [  563.866995] x23: 0000000000000000 x22: 0000000107204000 x21: ffff8000f4ddb5f8
>>>>>     [  563.867001] x20: 0000086057fd9000 x19: 0000000107205000 x18: ffff8000a4b69060
>>>>>     [  563.867007] x17: 0000000000000000 x16: 0000000000000000 x15: 0000000000000000
>>>>>     [  563.867012] x14: 0000000000000000 x13: 0000000000000000 x12: 0000000000000000
>>>>>     [  563.867018] x11: 0000000000000000 x10: 0000000000000000 x9 : 0000000000000000
>>>>>     [  563.867024] x8 : 0000000000000000 x7 : 0000000000000000 x6 : 0000000000000000
>>>>>     [  563.867029] x5 : 0000000000000000 x4 : 0000000000000000 x3 : 0000000000000000
>>>>>     [  563.867035] x2 : 0000000000000000 x1 : 0000000000000000 x0 : 0000000000000001
>>>>>     [  563.867042] Call trace:
>>>>>     [  563.867046]  realm_map_ipa+0x464/0x598 (P)
>>>>>     [  563.867052]  realm_mem_abort+0x284/0x3e0
>>>>>     [  563.867080]  kvm_handle_guest_abort+0x484/0x708
>>>>>     [  563.867085]  handle_exit+0xb8/0x208
>>>>>     [  563.867095]  kvm_arch_vcpu_ioctl_run+0x274/0xcc8
>>>>>     [  563.867100]  kvm_vcpu_ioctl+0x304/0x9d8
>>>>>     [  563.867128]  __arm64_sys_ioctl+0xd4/0x168
>>>>>     [  563.867146]  invoke_syscall+0xa8/0x130
>>>>>     [  563.867160]  el0_svc_common.constprop.0+0x4c/0x140
>>>>>     [  563.867164]  do_el0_svc+0x28/0x58
>>>>>     [  563.867168]  el0_svc+0x48/0x310
>>>>>     [  563.867186]  el0t_64_sync_handler+0xc0/0x108
>>>>>     [  563.867191]  el0t_64_sync+0x1b8/0x1c0
>>>>>     [  563.867199] ---[ end trace 0000000000000000 ]---
>>>>>
>>>>> [RMM]
>>>>>     SMC_RMI_GRANULE_RANGE_DELEGATE    86057fd8000 86057fd9000 > RMI_ERROR_INPUT
>>>>>     SMC_RMI_GRANULE_RANGE_UNDELEGATE  86057fd8000 86057fd9000 > RMI_ERROR_INPUT
>>>>
>>>> No, this is an RMM bug. RMI_GRANULE_RANGE_DELEGATE is supposed to skip
>>>> granules in the UNDELEGATED state. See Failure condition `state`, which
>>>> says:
>>>>
>>>> "While processing the target range, the RMM encountered a Granule whose
>>>> state is neither GRAN_DELEGATED nor GRAN_UNDELEGATED."
>>>
>>> I'm not sure why we would expect the granule state to be in the
>>> GRAN_UNDELEGATED (or GRAN_DELEGATED) here.
>>>
>>> If another vCPU has already completed RMI_RTT_DATA_MAP for the same IPA
>>> using the same PA, wouldn't the granule be in GRAN_DATA state, in which
>>> case RMI_ERROR_INPUT from RMI_GRANULE_RANGE_DELEGATE is expected?
>>>
>>>>
>>>> The interesting question is, did RMI_RTT_DATA_MAP also fail ?
>>>
>>> I didn't see RMI_RTT_DATA_MAP return an error for that IPA range.
>>>
>>> However, realm_map_protected() explicitly handles RMI_SUCCESS with
>>> out_top == ipa by setting ret = -EAGAIN and jumping to err_undelegate.
>>
>> There are two things here :
>>
>> 1. RMM must not return out_top == ipa if there already exists a mapping, it
>> should report the ranges that it matched.
>>
>> 2. Lets say the first CPU succeeded in the Granule delegate and is in
>> the DATA_MAP. Since we use the write lock for faults, only one should
>> proceed with the DATA_MAP and complete it before the lock is released.
>> So, definitely the second CPU must not see the partial progress and
>> hit a RMI_BLOCKED or RMI_BUSY. So the second CPU must observe GRAN_DATA
>> like you said, but the RMM must behave as (1).
> 
> I agree with (2).
> 
> On (1), I agree that out_top must advance once the RMM has matched the
> entry. But TF-RMM checks for a pending IRQ **before** checking whether the
> first leaf entry matches the requested PA, so it can return RMI_SUCCESS
> with out_top == ipa even if the mapping already exists. My log doesn't
> show out_top, so I can't confirm that this was the path taken.
> 
> Does this make sense to you?

I've taken a look at this - and I think you're right there's a real 
issue here. Ultimately it comes from the loosening of the behaviour when 
the delegate fails - previously this code just returned assuming another 
CPU was handling it. Now we continue and try the map and get things in a 
twist if the map returns early.

Ultimately we should be holding a write_lock on mmu_lock so we can't 
actually race within the sequence (but we can have a pending fault from 
before the mapping, so we still have a minor race). Based on that we 
know that we only need to undelegate if we delegated in the first place. 
So we can use delegated_phys to decide whether to do the undelegate in 
the error path.

The upshot is I have the below patch. I don't have a good test case to 
trigger the problematic behaviour so it's possible I've still missed 
something, but the logic seems sound to me and it seems to work in the 
happy paths. Let me know if you spot anything or hit further bugs.

Thanks,
Steve

---8<----
diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
index 9851ae67e4a2..a0d14441e092 100644
--- a/arch/arm64/kvm/rmi.c
+++ b/arch/arm64/kvm/rmi.c
@@ -753,11 +753,12 @@ static int realm_map_protected(struct kvm *kvm,
        phys_addr_t phys = __pfn_to_phys(pfn);
        phys_addr_t rd = realm->rd_phys;
        phys_addr_t delegated_phys;
-       phys_addr_t phys_top;
        unsigned long ipa_top;
        unsigned int retries = 0;
        long ret = 0;
 
+       lockdep_assert_held_write(&kvm->mmu_lock);
+
        if (WARN_ON(!IS_ALIGNED(map_size, PAGE_SIZE) ||
                    !IS_ALIGNED(ipa, map_size)))
                return -EINVAL;
@@ -836,13 +837,15 @@ static int realm_map_protected(struct kvm *kvm,
 
 err_undelegate:
        /*
-        * Keep completed mappings: unmapping them would destroy their RIPAS.
-        * A range which cannot be undelegated remains owned by the RMM.
+        * Only release unmapped granules covered by delegation progress.
+        * mmu_lock excludes other mappings until cleanup completes. If a
+        * previous fault already mapped the granule, delegation made no
+        * progress and there is nothing to undelegate.
         */
-       phys_top = phys + ipa_top - ipa;
-       if (WARN_ON(rmi_undelegate_range(phys, phys_top - phys))) {
+       if (phys < delegated_phys &&
+           WARN_ON(rmi_undelegate_range(phys, delegated_phys - phys))) {
                /* Progress is unknown, so pin the whole range. */
-               for (; phys < phys_top; phys += PAGE_SIZE)
+               for (; phys < delegated_phys; phys += PAGE_SIZE)
                        get_page(phys_to_page(phys));
        }
        return ret < 0 ? ret : -ENXIO;

