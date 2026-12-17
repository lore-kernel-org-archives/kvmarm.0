Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548114;
	b=2UVRv8DUReBiwmMrwSQuNw3+Ww6EmZkoBjchaB2kBtuaR3kkjr9JadnyI+NGL9PdJMPN
	 OI681Ay4avR1CgFQsbpJK9jdJYAniU2TSsZI3tzPytjozag8ifY0eGslynyvOTPhS18cI
	 AahT0iKxH/SK19MokjOz5lvziuNUsSyxX1WOx0WQlx6aWZQeo0x4AXhuKPvWPFoLV/svO
	 Z1N4ercUk+G9rop1drdKxv0a2UGytc+gPS9rgcsMREX2SrXJjNDeYO9dCoCi7o4cS969P
	 kUDbRtT2h9XuDMY4E2otLM0A8qemJPuDVyPqSdXz90rlOZETBTwdFJ7N8pLsw+ndFEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548114;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=++4TmwHw1xPtx64Ol+HvwIbg1aQY+HbZBsXXjk7dYAA=;
	b=2UBYi32JgK4zWXsAXOJSyfdpleVQMiXo1J5bfPuBj1DQhCBsVfYmpQaF6/zJsxeAb09R
	 o99XNwM7zxLUzIqw+EdacyuHUnHA1QK9C1bReeTXz0Aut9cLo8xzrzenF1n6CmjgXJRQb
	 iodY4+ZGd5NgHxAFOqY/BENleprXOL1YD33ZBRbiqZP8UN6qsGfW9AB836AH2sKFxPWJS
	 mMcxZ2N2et56Lql8tzDCDhi/VOi8DeqJGj346Oo+LTB1tq4EHac5+ppcQZB1ROWyFZcMt
	 j75+oQ0Vbgmc0iI4jZtcw3AaNhfmuL6Ehitxwt05KDGfA+5pPl2alJbXPz9uYMEp3PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CsTqHcNS;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1114E606A323;
	Thu, 17 Dec 2026 22:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1114E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CsTqHcNS
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5FC3C143D;
	Thu, 17 Dec 2026 14:55:09 -0800 (PST)
Received: from [10.57.32.195] (unknown [10.57.32.195])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3B8AC3F628;
	Thu, 17 Dec 2026 14:55:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797548112; bh=UPkBRB6PHnSyJCShk0Jz6f0r6ZyFkqEyOuwQoU52fNg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=CsTqHcNSMib3fIHPuyRBYBfiHnyB72sdbCvDyTo6KxZTDPcaZKyXXfa4N2KkcyP++
	 k7bn63QNShI2EtwI2nK3y/E9mMnJpCpKtjwvLXSxrhvxGAs+i0KQAvWJDQTBccDnPz
	 UdxFaq5BbrujSLshwxc2UIJhPio2mASy37XhACFU=
Message-ID: <6bea8903-d3e9-49b3-8fa9-d1859a2dc3f0@arm.com>
Date: Thu, 17 Dec 2026 22:55:06 +0000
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
Subject: Re: [PATCH v8 07/12] KVM: arm64: CCA: Destroy RTTs
Content-Language: en-GB
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org,
 kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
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
 Kohei Enju <enju.kohei@fujitsu.com>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-8-steven.price@arm.com>
 <b5105b8e-b122-4764-9695-1948bfdf36ef@arm.com>
 <6df3a9c6-6b59-415b-8459-15d6c3546e0a@arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <6df3a9c6-6b59-415b-8459-15d6c3546e0a@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 17/12/2026 16:16, Steven Price wrote:
> On 17/12/2026 11:11, Suzuki K Poulose wrote:
>> Hi Steven
>>
>> On 16/12/2026 16:17, Steven Price wrote:
>>> The RMM owns the stage 2 page tables for a realm, and KVM must request
>>> that the RMM creates/destroys entries as necessary. The physical pages
>>> to store the page tables are delegated to the realm as required, and can
>>> be undelegated when no longer used.
>>>
>>> Creating new RTTs is the easy part, destroying them is a little more
>>> tricky. The result of realm_rtt_destroy() can be used to effectively
>>> walk the tree and destroy the entries (undelegating pages that were
>>> given to the realm).
>>>
>>> REALM_DESTROY requires no RECs, live mappings, or non-root RTTs. During
>>> stage-2 teardown, mark a NEW or ACTIVE Realm DYING and unmap the
>>> protected
>>> IPA half. Also unmap it when failed activation has already marked the
>>> Realm DEAD. After the RECs have been destroyed, use REALM_TERMINATE to
>>> move the Realm to ZOMBIE, then destroy non-root RTTs before destroying
>>> the RD. Unprotected entries are not live and need no explicit unmap.
>>> On successful teardown, undelegate the root RTTs only after the RD has
>>> gone away. If teardown fails, retain references to root RTT pages that
>>> may still be delegated while releasing host bookkeeping.
>>
>> The patch looks good to me overall. Since we have to repost this in the
>> next cycle, one minor nit below.
>>
>>
>>>
>>> Signed-off-by: Steven Price <steven.price@arm.com>
>>> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
>>>
>>
>> ...
>>
>>> +
>>>    void kvm_uninit_stage2_mmu(struct kvm *kvm)
>>>    {
>>> -    kvm_free_stage2_pgd(&kvm->arch.mmu);
>>> +    if (kvm_realm_is_created(kvm))
>>> +        kvm_realm_uninit_stage2(&kvm->arch.mmu);
>>> +    else
>>> +        kvm_free_stage2_pgd(&kvm->arch.mmu);
>>
>>
>> ^^^ Could we free the stage2 pgd for Realm in a single place, in
>> kvm_destroy_realm() ? See below.
>>
>>      if (kvm_vm_is_realm(kvm))
>>          kvm_realm_uninit_stage2(&kvm->arch.mmu);
>>      else
>>          kvm_free_stage2_pgd(&kvm->arch.mmu);
>>
> 
> That doesn't handle the cases where kvm_arch_init_vm() can fail after
> allocating the stage2 tables (but before kvm_init_realm()) - in that
> case we don't call kvm_destroy_realm() and it would seem a little odd to
> do so.
> 
> Obviously we could further special case in kvm_arch_init_vm(), but what
> I've got seems neater overall.

Oh, I see. i.e., if the kvm_arch_init_vm() fails, we don't get a 
kvm_arch_destroy_vm() call and thus no kvm_destroy_realm(). Instead
there is only kvm_uninit_stage2_mmu() from the cleanup path.

Yep, I agree, what we have is the cleaner one.

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


