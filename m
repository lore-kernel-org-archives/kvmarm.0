Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275690;
	b=MfrDJKxBuix7JlD6FMP3hwkZNL5XnUB67ZLQuxTngQgytxPSE7Gs8JYt8LMurg1JLBr5
	 9lbVgTkCzz9VsCgKnE6qspoZ2m3+sPBaPwzzbHLf8BxeceEya4DdCO23Sk0jxh4tE36jN
	 X3H+YRNR6eSKFSl0n+2UkdxKrIy+i9F3oGlKZuaVmEq7D/HurKUoT2O3Tuk7HwWvlZg7f
	 qSV+Npn4s0gc+yJkdZ2K5YMPoyKpA/pdzPtRQ37zB0anMMEgl8eknUW1dpL3r/BShEouI
	 ZsdWy9We5TkNe2xzTmeEq98hq63y6RFbn2Vip2/MsP7lbMbXvUpteAzPeb5HvbS183g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275690;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=I2Qg8nbhFBe7/I72/Up/4CY+8exoZTUSK8lL40lrNBQ=;
	b=BcczhQDBBE7xrU4xxKgw5SOnBfY8AXnHLQypdGZA/aru41iAoJreaylxoM1JHaneMfTh
	 M+wD4nEn+jYJGu0gSgb2r3KVFZ8iFf58lB07jsAP3xCiaBBDiCDVN9WS3QurEAiT8oYww
	 EQbUYcw2pPeUe4O78LyzbqqQiAi/mRSPXBcMNCcXwKdk43a6w9CQ1WU3e6a1j/84MorLv
	 pnqh1f4/zDOiq75Gcb0lBmqD177jatcfu9OEdcaXFhyTM/4tjVD//uEs2B6qVVjSTH0V4
	 huRVwT8u2Nbska8HAQAMaI0fbcYfEBtP2HmNRDeHXKLX80P+TJLDitd8drlUO/bbNvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=seO5veTs;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A60DD606A31F;
	Mon, 14 Dec 2026 19:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=seO5veTs
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CCFEC1476;
	Mon, 14 Dec 2026 11:14:45 -0800 (PST)
Received: from [10.57.35.112] (unknown [10.57.35.112])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D7F863F632;
	Mon, 14 Dec 2026 11:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797275688; bh=hpzHrLE3TJtfTVu1nX3BpXtGmkYXhbPAwDWo2AA+o+w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=seO5veTs3Aa3A9l9+r+4as4nB8qU/MGgDPVKaT3qpo7S7H6KWUP1zL4NU5+fwbUX4
	 FRXiwqyAMXycLIIr/4/53CwejpvIBqrlayA609/PhsZSuMzECflD7giBiowse7HIX2
	 Dgrenll2mPOBXH1kYoZqtXA7kGNxIbyJb/GK8Blc=
Message-ID: <0d775e01-43fc-412b-ad35-43a6a8267301@arm.com>
Date: Mon, 14 Dec 2026 19:14:43 +0000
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
Content-Language: en-GB
To: Steven Price <steven.price@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-coco@lists.linux.dev, Catalin Marinas <catalin.marinas@arm.com>,
 Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
 Oliver Upton <oliver.upton@linux.dev>, James Morse <james.morse@arm.com>,
 Zenghui Yu <yuzenghui@huawei.com>, Joey Gouly <joey.gouly@arm.com>,
 Alexandru Elisei <alexandru.elisei@arm.com>,
 Christoffer Dall <christoffer.dall@arm.com>, Fuad Tabba <tabba@google.com>,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-12-steven.price@arm.com>
 <20261214085807.3421539-1-fuad.tabba@linux.dev>
 <021eb1ea-12cd-4f55-8706-dad231bd58a0@arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <021eb1ea-12cd-4f55-8706-dad231bd58a0@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 14/12/2026 13:52, Steven Price wrote:
> On 14/12/2026 08:58, Fuad Tabba wrote:
>> Hi Steven, Suzuki,
>>
>> On Thu, 10 Dec 2026 11:07:21 +0000, Steven Price <steven.price@arm.com> wrote:
>> [...]
>>> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
>> [...]
>>> @@ -2753,6 +2786,10 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>>>   	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>>>
>>>   	if (esr_fsc_is_access_flag_fault(esr)) {
>>> +		if (WARN_ON_ONCE(kvm_vm_is_realm(kvm))) {
>>> +			ret = -EINVAL;
>>> +			goto out_unlock;
>>> +		}
>>>   		handle_access_fault(vcpu, fault_ipa);
>>>   		ret = 1;
>>>   		goto out_unlock;
>>
>> Could you check kvm_vm_is_protected(kvm) here instead? Protected guests
>> in pKVM don't take stage-2 access-flag faults either, and
>> pkvm_pgtable_stage2_mkyoung() only warns while kvm_handle_guest_abort()
>> still returns 1.
> 
> Ack. I wasn't entirely sure whether pKVM could in theory handle
> access-flag faults. But I'm happy to change it.
> 

Please could we keep this as a preparatory patch on its own ?

Cheers
Suzuki

> Thanks,
> Steve
> 

