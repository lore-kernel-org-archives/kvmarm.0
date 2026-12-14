Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256321;
	b=2CLiafd4AmVdxqpdeTwyO5xu0VrH9zlXI5tmHrnQAMmoVLB/lvzwl1kgm8QT+rfijsYV
	 0RwK+jXYroYLYXQ5L3FPeQQaZPqDbCLm19EdC2kGZDe1HE5RJy4TFFPo0E+lB8hw5Cb6Z
	 9tZyIvGZ/5yeGCrnoiRCqYycb6jdtjAOTfMaTAKCbx6/iAoxmbnCVi7o8non6bwU9B3bY
	 eV2NZtvPTETInqedS4/EBCJe9mLqNM9IJpBJRZKj0zz4gEJfplVfiJkSPFe49p2oUlaJp
	 u0vXQBBmpA5KfS8eNNvk+gmocNLZCNcjtEj/mahNLJaGY2wei0hwfQn2ab7xPRV6LZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256321;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wEHi+gC9+hkBdrJU2toi3vzqZnEfymhdsV4OMp4MihU=;
	b=xYJ2djF2NVChzc7zBe/jWOWfIw9r9jYA3egFKnFd2sTx8mA8TczXbIwozWLPxzKOCq56
	 7zRZ7YBkze8qZH4aspqAoXSKcw+ya6IG5b0hR0pD5DKDKnoJES2UB6dCv3u86c/FF21G1
	 HV11jOh4Y9zOreWlamZP4pHR1ciKtN4gsSYMm7kbykEXXDsSejWYBeeJ2T7mQsXvgDw5p
	 yJRRDxop8TKexi08Sm8PO1E5wh25XcPQOL/ix77xFXh4jpX9R6EeuAst2mnUYxG4RmIme
	 xOFcGQohgZ1hZd76R3TE1sz7Ur0S0i5BOP0CWh8twAVmcKw2qgJix/GO74yF4J3ZjhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=g83wPS3t;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00756606A31D;
	Mon, 14 Dec 2026 13:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00756606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=g83wPS3t
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A7B00143D;
	Mon, 14 Dec 2026 05:51:57 -0800 (PST)
Received: from [10.57.34.193] (unknown [10.57.34.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C8CBD3F632;
	Mon, 14 Dec 2026 05:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797256320; bh=P+PXexK1nqalnoWQhBSVXIO/4xuJU+Hw0MHOm1nZAuo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=g83wPS3tMgw5PNP48asOt4qESyV6qfX/Gea+Er2yM73ZbnziEEiUqsh73ECtcU2qm
	 7Mbuxp48X+Uowq1UPfa0sYP5mtcLhRmHsFxjtYzdVZkYMxVnWONFDCc88ZYG0aP34m
	 kNCv6wCfzw5aJ7l6r30EnOifEoXv9zo+K0zF8IOs=
Message-ID: <b2f2c386-e2c4-45c8-8219-839da82513d5@arm.com>
Date: Mon, 14 Dec 2026 13:51:57 +0000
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
To: Kohei Enju <enju.kohei@fujitsu.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
 sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org,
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
 <dcf03baf-021b-4d22-9ccb-3b3d4d8c7e45@arm.com>
 <ax86K7B-ehhL0TgU@FCCLS0092175.localdomain>
 <ax-lrHjPPhcKQ5FT@FCCLS0092175.localdomain>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <ax-lrHjPPhcKQ5FT@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 14/12/2026 08:41, Kohei Enju wrote:
> On 12/14 09:52, Kohei Enju wrote:
>> [...]
>>> The upshot is I have the below patch. I don't have a good test case to 
>>> trigger the problematic behaviour so it's possible I've still missed 
>>> something, but the logic seems sound to me and it seems to work in the 
>>> happy paths. Let me know if you spot anything or hit further bugs.
>>
>> Thanks, the following diff looks reasonable to me. I'll test this series
>> again with the diff report whether it fixes the issue for me.
> 
> Hello,
> 
> I tested this series with the diff you proposed, booted Realm VMs
> several times, and I haven't encountered the issue so far. Given that
> the diff itself looks reasonable to me, I think it's okay.

Great, thanks for testing!

Regards,
Steve

> Thanks,
> Kohei
> 
>>
>> Thanks,
>> Kohei
>>
>>>
>>> Thanks,
>>> Steve
>>>
>>> ---8<----
>>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
>>> index 9851ae67e4a2..a0d14441e092 100644
>>> --- a/arch/arm64/kvm/rmi.c
>>> +++ b/arch/arm64/kvm/rmi.c
>>> @@ -753,11 +753,12 @@ static int realm_map_protected(struct kvm *kvm,
>>>         phys_addr_t phys = __pfn_to_phys(pfn);
>>>         phys_addr_t rd = realm->rd_phys;
>>>         phys_addr_t delegated_phys;
>>> -       phys_addr_t phys_top;
>>>         unsigned long ipa_top;
>>>         unsigned int retries = 0;
>>>         long ret = 0;
>>>  
>>> +       lockdep_assert_held_write(&kvm->mmu_lock);
>>> +
>>>         if (WARN_ON(!IS_ALIGNED(map_size, PAGE_SIZE) ||
>>>                     !IS_ALIGNED(ipa, map_size)))
>>>                 return -EINVAL;
>>> @@ -836,13 +837,15 @@ static int realm_map_protected(struct kvm *kvm,
>>>  
>>>  err_undelegate:
>>>         /*
>>> -        * Keep completed mappings: unmapping them would destroy their RIPAS.
>>> -        * A range which cannot be undelegated remains owned by the RMM.
>>> +        * Only release unmapped granules covered by delegation progress.
>>> +        * mmu_lock excludes other mappings until cleanup completes. If a
>>> +        * previous fault already mapped the granule, delegation made no
>>> +        * progress and there is nothing to undelegate.
>>>          */
>>> -       phys_top = phys + ipa_top - ipa;
>>> -       if (WARN_ON(rmi_undelegate_range(phys, phys_top - phys))) {
>>> +       if (phys < delegated_phys &&
>>> +           WARN_ON(rmi_undelegate_range(phys, delegated_phys - phys))) {
>>>                 /* Progress is unknown, so pin the whole range. */
>>> -               for (; phys < phys_top; phys += PAGE_SIZE)
>>> +               for (; phys < delegated_phys; phys += PAGE_SIZE)
>>>                         get_page(phys_to_page(phys));
>>>         }
>>>         return ret < 0 ? ret : -ENXIO;
>>>

