Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510084;
	b=IUuVTOY3CLwbpwl6jCwGt2lMtbG87O24tNNWGVfmfn0tv3BPC5nqxRAC8pvig0aX6nIW
	 ve31+PGyysV6JokuCCHBwkUNMfZZK1yQhEZ5jL5WvnRWhoC9ZUFJHsD0JAykOatiefBQe
	 zG0eV8SU1/8M0u2wwy6o0SqzoZpTBg/ugSdwqP8x+BKS7JyuYLbhTEDreRE10j8eRYt3o
	 GdZqn8MCzFtWKbMIE85Rvl1T1qlBS6ZJhdqM/njuzeA8C2gwx6jhwLdMnahJgxJh4sFKm
	 /4JPRI3qyAqcfpr0eaZ623TdmQtUpHUWDlNEBUHJ3A4fRkijUkenbM9RCdSB7C0ZOfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510084;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=HjQuhAL4XViaU1fzyc+aGe05jMzhy3ay5Df5mKonAHI=;
	b=iZF/m6lLnakGDmwBhlHojX0tdU78dz8/QmMQbLNszji3ZLFKNSEyxhvqibT3CZ2EDd2q
	 6SISHjnAWo6plGoHQqljKZemZ39mRPvPvIlreF4+s8DnV7Mk6oPnTqalhJcASbtU6E3ug
	 OOsrd16zl/k2U5t8RzTE2hNBoz9iwvJWPpTXDicDJLIvHCiCNlCEkjTOLIMo9wtvyIqYn
	 dEsM1ZK5abVbLDavDZF7g3g1rjyGx1bojTfc86QCsTPyCnHbT3mUUvqTz43w1k3KtGdgX
	 vrtwviTXc1ANQWo0oIy3HaQelLC3HiIxyvZdRuHAeh1AvJxwsshnCxTgr+85RxcDSSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GkBpwB9+;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86BDE606A33E;
	Thu, 17 Dec 2026 12:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86BDE606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GkBpwB9+
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4024A19F6;
	Thu, 17 Dec 2026 04:21:20 -0800 (PST)
Received: from [10.57.34.6] (unknown [10.57.34.6])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EAFE83F628;
	Thu, 17 Dec 2026 04:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797510082; bh=JeE9XAcbEHOVgvPc7UcbdnahhwqHcUuPfbMo8WprGNA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GkBpwB9+AlREcj6FeKdYN0oEQKwPFZS6P0FjtnuOyYBsceCSSGBqXo5ucHVysby4Y
	 QxDeT2knqoqE6ZTuASN0fQ0j+AbG/MH1z85IbQ/1DfOW4q1cbVX8/EKUL+PaG4jz8O
	 /EjufgANDgSe7EGYMmzomarRAWuiLl0CXB1iUd+k=
Message-ID: <9091b366-b5ba-4ded-916c-b9e2e86b176b@arm.com>
Date: Thu, 17 Dec 2026 12:21:20 +0000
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
To: Kohei Enju <enju.kohei@fujitsu.com>
Cc: Steven Price <steven.price@arm.com>, sashiko-reviews@lists.linux.dev,
 kvm@vger.kernel.org, kvmarm@lists.linux.dev, Oliver Upton
 <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-11-steven.price@arm.com>
 <sashiko-outbox-260928@kernel.org>
 <axqkM0kkCn7dYNfJ@FCCLS0092175.localdomain>
 <7ac0e7eb-41c2-4699-8a88-9c125390b8cb@arm.com>
 <axtMARp_JffnfwSk@FCCLS0092175.localdomain>
 <978a0435-9b68-4b83-b9b1-689b4b508dcd@arm.com>
 <axvQfRDKtqaI9q7n@FCCLS0092175.localdomain>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <axvQfRDKtqaI9q7n@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Kohei

On 11/12/2026 10:40, Kohei Enju wrote:
> On 12/11 10:19, Suzuki K Poulose wrote:
>> On 11/12/2026 01:34, Kohei Enju wrote:
>>> On 12/10 15:34, Suzuki K Poulose wrote:
>>>> On 10/12/2026 13:28, Kohei Enju wrote:
>>>>> On 12/10 11:39, sashiko-bot@kernel.org wrote:
>>>>>> Thank you for your contribution! Sashiko AI review found 3 potential
>>>>>> issues to consider:
>>>>>> - [High] KVM: arm64: realm_map_protected() undelegates granules it did
>>>>>>      not delegate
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
>>>>>      [  563.866697] ------------[ cut here ]------------
>>>>>      [  563.866726] WARNING: arch/arm64/kvm/rmi.c:838 at realm_map_ipa+0x464/0x598, CPU#49: CPU 35/KVM/5009
>>>>>      [...]
>>>>>      [  563.866965] pstate: 61402009 (nZCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
>>>>>      [  563.866970] pc : realm_map_ipa+0x464/0x598
>>>>>      [  563.866975] lr : realm_map_ipa+0x1dc/0x598
>>>>>      [  563.866979] sp : ffff8000f4ddb550
>>>>>      [  563.866982] x29: ffff8000f4ddb590 x28: fffffffffffffff5 x27: 0000086057fd8000
>>>>>      [  563.866989] x26: ffff082f95330ec8 x25: 0000000000000000 x24: ffff082f95330000
>>>>>      [  563.866995] x23: 0000000000000000 x22: 0000000107204000 x21: ffff8000f4ddb5f8
>>>>>      [  563.867001] x20: 0000086057fd9000 x19: 0000000107205000 x18: ffff8000a4b69060
>>>>>      [  563.867007] x17: 0000000000000000 x16: 0000000000000000 x15: 0000000000000000
>>>>>      [  563.867012] x14: 0000000000000000 x13: 0000000000000000 x12: 0000000000000000
>>>>>      [  563.867018] x11: 0000000000000000 x10: 0000000000000000 x9 : 0000000000000000
>>>>>      [  563.867024] x8 : 0000000000000000 x7 : 0000000000000000 x6 : 0000000000000000
>>>>>      [  563.867029] x5 : 0000000000000000 x4 : 0000000000000000 x3 : 0000000000000000
>>>>>      [  563.867035] x2 : 0000000000000000 x1 : 0000000000000000 x0 : 0000000000000001
>>>>>      [  563.867042] Call trace:
>>>>>      [  563.867046]  realm_map_ipa+0x464/0x598 (P)
>>>>>      [  563.867052]  realm_mem_abort+0x284/0x3e0
>>>>>      [  563.867080]  kvm_handle_guest_abort+0x484/0x708
>>>>>      [  563.867085]  handle_exit+0xb8/0x208
>>>>>      [  563.867095]  kvm_arch_vcpu_ioctl_run+0x274/0xcc8
>>>>>      [  563.867100]  kvm_vcpu_ioctl+0x304/0x9d8
>>>>>      [  563.867128]  __arm64_sys_ioctl+0xd4/0x168
>>>>>      [  563.867146]  invoke_syscall+0xa8/0x130
>>>>>      [  563.867160]  el0_svc_common.constprop.0+0x4c/0x140
>>>>>      [  563.867164]  do_el0_svc+0x28/0x58
>>>>>      [  563.867168]  el0_svc+0x48/0x310
>>>>>      [  563.867186]  el0t_64_sync_handler+0xc0/0x108
>>>>>      [  563.867191]  el0t_64_sync+0x1b8/0x1c0
>>>>>      [  563.867199] ---[ end trace 0000000000000000 ]---
>>>>>
>>>>> [RMM]
>>>>>      SMC_RMI_GRANULE_RANGE_DELEGATE    86057fd8000 86057fd9000 > RMI_ERROR_INPUT
>>>>>      SMC_RMI_GRANULE_RANGE_UNDELEGATE  86057fd8000 86057fd9000 > RMI_ERROR_INPUT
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

Just an update on this one. We had a discussion on this w.r.t the RMM
spec angle and confirmed that the behavior of the tf-RMM needs to be
fixed. i.e., tf-RMM must return RMI_BUSY instead of RMI_SUCCESS, when
it yields without making any "meaningful progress".

Section B4.2 RMI command return codes (RMM-v2.0-beta4) :

"
The command failed to make progress, for an IMPDEF reason.
The reason for the lack of progress may be temporary, and may be 
resolved without requiring any action to be taken by the Host.
The command did not result in any changes of system state.
"

Steven has addressed this in the series, but wanted to update you
on the RMM behavioral change.


Cheers
Suzuki
