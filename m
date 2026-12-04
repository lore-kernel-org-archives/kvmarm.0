Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401639;
	b=BthIYP1egkQO6Fzk8fziJPFgc+mhNTgv7m+PcdlFyCa6jgHIxB9LZe+RIwkQOOsp+vqP
	 sgdSlPM7kjbwPssPXLYCojDHcTiprq/Vxw0204W3EIi76Y+Y0QiSSDzPlURZ/X1lT6GDx
	 JsfhWuMsn0klCQuLIW7IFW4i8FHUHwdT7JcbXUwhEKfuGsEYOkq1HGN0UDXjLovBuodBf
	 XbhVjYz7NFPlbJ6r/EE3VrwTAoevzMTpX7dv7p0gi2iTpoLNkY41zZe45y86cr+ixxeQV
	 /c/VHEfKFFi7vYkPVKsryoAkkhqQjTJmwAHZkpENAfQXbVeZCmgmpAVM9zEXhmUcswA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401639;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=i/9YEwST45KQ05CZZ+BLweR5RihfZcu2sozw+aMPwpc=;
	b=cQTxMN+RF1MOc4q6jBHYYIW2IrD6GsTELulRzTP2tkf8DyRgwJXvy3tYblsa9uYpRf1d
	 VzeR/tn/pYHRtCAhQGdiVdPEGcBylXs8E2Y5SummsHg19b2MQ/RXcmT5zkjDzSfe0hYKY
	 Q3QzhT9NcVFZVLdDYhHqz+QUFK4mQCdx6EzGi1oMAE6+rVoTrCxReQ4T8OsxBrN5IotQC
	 96VIRAn/dcZnfzlkbcTAiAF9rZ/xDMaXSsmd3M9y1r1G6BxV34E5RdKZ+0x4rcis/orZ1
	 YNK3jK55GOzCG8HJs07+JVJ9pnbp0mLFION50YaoWc9X83hoUy8hboEBtV0Pxd1Gt/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ulIgPPQK;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12D60606A334;
	Fri,  4 Dec 2026 16:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D60606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ulIgPPQK
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9A26D1655;
	Fri,  4 Dec 2026 08:27:15 -0800 (PST)
Received: from [10.0.128.193] (e122027.cambridge.arm.com [10.0.128.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 054103F632;
	Fri,  4 Dec 2026 08:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796401638; bh=x/WwFhKGLt9StA7BXi+eB0kzYkqBLFnTN3Gs9WJwgaU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ulIgPPQKy6IlapkdPQW6uy5A7P9xRdGga+pwhv3ZXSOp2+sujf2cWGFisEz5IQweX
	 TTJ3SwQdaAeW/9sHZ1l68zYCIzwdlnyodmRRHS+M6/jJdNRhpyEynVLwdd8LgEx5Gu
	 R8C9JIGo7wbHyI8aBOR6caWQmiO4GLVOAY9N628M=
Message-ID: <e0a8752b-fbd4-43ba-9a6e-9cb1734a6365@arm.com>
Date: Fri, 4 Dec 2026 16:27:07 +0000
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
Subject: Re: [PATCH v6 07/11] KVM: arm64: CCA: Restrict Realm memslots to the
 lower IPA half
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
 Lorenzo Pieralisi <lpieralisi@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-8-steven.price@arm.com>
 <axLf1Jx68TI9KPga@FCCLS0092175.localdomain>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <axLf1Jx68TI9KPga@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 04/12/2026 15:48, Kohei Enju wrote:
> On 12/04 11:57, Steven Price wrote:
>> From: Suzuki K Poulose <suzuki.poulose@arm.com>
>>
>> The upper half of a Realm's IPA space aliases its lower, protected
>> half. Restrict memslots to the lower half so a memslot cannot be
>> created in the shared alias.
>>
>> Keep the existing post-creation move/delete restriction scoped to
>> pKVM. Protected VMs, including Realms, continue to reject dirty
>> logging and read-only memslots.
>>
>> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
>> Signed-off-by: Steven Price <steven.price@arm.com>
>> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
>>
>> ---
>> Changes since v4:
>> - Remove the Realm guest_memfd memslot change restriction; private
>>   Realm faults now validate guest_memfd backing and attributes.
>> - Split out private-memory support and drop the unused early
>>   memslot validation hook.
>>
>> Changes since v3:
>> - Explain the arm64-wide in-place conversion effect and keep the
>>   general IPA limit comment.
>>
>> Changes since v1:
>> - Preserve private mappings if KVM invalidates a Realm guest_memfd
>>   slot before the prepare hook rejects its deletion.
>> ---
>>  arch/arm64/kvm/mmu.c | 13 ++++++++++---
>>  1 file changed, 10 insertions(+), 3 deletions(-)
>>
>> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
>> index 37adc20f0042..ce7cea447f58 100644
>> --- a/arch/arm64/kvm/mmu.c
>> +++ b/arch/arm64/kvm/mmu.c
>> @@ -2860,11 +2860,13 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
>>  				   enum kvm_mr_change change)
>>  {
>>  	hva_t hva, reg_end;
>> +	gfn_t ipa_limit;
>>  	int ret = 0;
>>  
>>  	if (kvm_vm_is_protected(kvm)) {
>>  		/* Cannot modify memslots once a pVM has run. */
>> -		if (pkvm_hyp_vm_is_created(kvm) &&
>> +		if (kvm->arch.vm_flavor == VM_PROTECTED_PKVM &&
>> +		    pkvm_hyp_vm_is_created(kvm) &&
>>  		    (change == KVM_MR_DELETE || change == KVM_MR_MOVE)) {
>>  			return -EPERM;
>>  		}
>> @@ -2881,9 +2883,14 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
>>  
>>  	/*
>>  	 * Prevent userspace from creating a memory region outside of the IPA
>> -	 * space addressable by the KVM guest IPA space.
>> +	 * space addressable by the KVM guest IPA space. Realm shared IPAs alias
>> +	 * the corresponding private IPAs, so Realm memslots must reside entirely
>> +	 * in the lower half of that space.
>>  	 */
>> -	if ((new->base_gfn + new->npages) > (kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT))
>> +	ipa_limit = kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT;
> 
> Not a big deal, but if you resend this series, how about renaming
> ipa_limit to gfn_limit? The current name is a bit confusing to me
> because the value is GFNs rather than bytes.

Yes sure - that makes sense.

Thanks,
Steve

> Thanks,
> Kohei
> 
>> +	if (kvm_vm_is_realm(kvm))
>> +		ipa_limit >>= 1;
>> +	if (new->base_gfn + new->npages > ipa_limit)
>>  		return -EFAULT;
>>  
>>  	/*
>> -- 
>> 2.43.0
>>

