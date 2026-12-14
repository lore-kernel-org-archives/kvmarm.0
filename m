Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256330;
	b=YhgZV9U6U78d6OnhqAcOWMeZMwowRbecQW8fUsCh0Hpm04ONQf4XbK2Xwd2lbIqveSRx
	 qB0VszEdhAznSnP8sQVlFUD6zyg3UQ7LtQsUgcCHhxkR3yb2JjdjqpSFLXU564BPJwgCy
	 qgJW0TIA1gCBf+7hJFC+tZTiZ1zXXFPdzhh9+IvSZaUC2BQatbnuyYiM2F5BmRqxLtD8F
	 F/PFYdnVqUgSLKmXBSLsl+yhRJaXUU01P24UrhGU0QcVUzrLK2GqeQotQvo1b3F5nAVhc
	 XrqzQ4S6xZA03V0Qcaz74oz7yxDqImg9+l96Tf2dipN6T/IlaA6rEPAgw7goodkh94A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256330;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ivlx0aPe/BqS0pPzjz0sRJDERYf+4qPQPb4Un6UQLys=;
	b=00RiuR/2WBKu4Trs2pS8ikuyGNO/nbDjn8+vg6gWU88Cu1SeVe/ZAbxR454Kwwz+VPPZ
	 dfDGsqqmvD5ErN7d4CFEebO1tYCDvxAMgLTutYCJDQY3ze+s7nLj+A1Fy0ze4rOXbzzfv
	 rF1tontV8sFXCr5cBx/TxzKPu8+YoMzDOTZC9/0ZqC3qibOVsasRZDnDaAThxD3M+O45x
	 VUKr0ImlSnglxEkU50sCMrWrjNISY/biSDHbJx7SmQm0FyyScPvu70oSCe2rHZnPWOOlJ
	 yIt+ctTtExAsBIAvBV4vwtKL2tJ9AjbiJ1wTGoo/ksNf2n82xnkNU7LsV3ulLX7ktlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=N4447fFF;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B08B7606A329;
	Mon, 14 Dec 2026 13:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B08B7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=N4447fFF
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5A452143D;
	Mon, 14 Dec 2026 05:52:06 -0800 (PST)
Received: from [10.57.34.193] (unknown [10.57.34.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 25B533F9A2;
	Mon, 14 Dec 2026 05:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797256329; bh=BS0qNHYhcxq5RZ4VjRybcnPdxYMvYKk1MjvNbnCHdTA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=N4447fFFC0A9inZ3C8XybexY5Y/q+gZh6Yi76g/5EnUvbJBrLJBHnbHDngmhqS4X5
	 c1VaaSfBtzXrtehScSZZc3ZPSgsKPwdAYkHY8FM2EF5keiaW6E0Fi4Qo4hrpEv8/+A
	 umgBoz/lCRh6uQJ8sdbaojEE1VBdYdqDSUzmOIGI=
Message-ID: <94091fe5-5c55-463d-9746-256cc7b742ca@arm.com>
Date: Mon, 14 Dec 2026 13:52:02 +0000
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
Subject: Re: [PATCH v7 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
To: Kohei Enju <enju.kohei@fujitsu.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 Suzuki K Poulose <suzuki.poulose@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei
 <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>,
 Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-12-steven.price@arm.com>
 <ax9GfB2FzFtkRe9h@FCCLS0092175.localdomain>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <ax9GfB2FzFtkRe9h@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 14/12/2026 01:39, Kohei Enju wrote:
> On 12/10 11:07, Steven Price wrote:
>> From: Suzuki K Poulose <suzuki.poulose@arm.com>
>>
>> Register the Realm stage-2 MMU operations now that the RMM mapping
>> and unmapping helpers are available. Route unmapping through the
>> RMM, and use the Realm-specific fault handler for Realm memory faults.
>>
>> The RMM handles TLB invalidation when stage-2 mappings change, so
>> the host has no separate TLB flush to perform. Realm stage-2 does
>> not support access flags, including for shared IPAs.
>>
>> Realm teardown destroys non-root RTTs through RMI, so the Realm
>> stage-2 destruction callback frees only the root RTT pages.
>>
>> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
>> Signed-off-by: Steven Price <steven.price@arm.com>
>> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 
> I have a few questions and comments below, but this looks good to me either way.
> Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>
> 
>> [...]
>> @@ -2753,6 +2786,10 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>>  	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>>  
>>  	if (esr_fsc_is_access_flag_fault(esr)) {
>> +		if (WARN_ON_ONCE(kvm_vm_is_realm(kvm))) {
> 
> How about adding a short comment above the WARN_ON_ONCE() explaining why
> a stage-2 access flag fault is unexpected for Realms? That detail is
> already in the commit message, so this might be considered redundant, but
> it would be helpful for readers.

No that's a good idea - it's a pain having to find a commit message that
understand the code - much better to have it as a comment as well.

>> +			ret = -EINVAL;
> 
> This is very minor, but is there any particular reason to return -EINVAL
> here? If not, I think -EFAULT would be more consistent with the earlier
> unsupported FSC handling.

No specific reason. I'll change it to be more consistent.

Thanks,
Steve

>> +			goto out_unlock;
>> +		}
>>  		handle_access_fault(vcpu, fault_ipa);
>>  		ret = 1;
>>  		goto out_unlock;

