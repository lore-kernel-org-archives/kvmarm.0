Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524198;
	b=ZxIjfAJnQ4eGjWYtCPgaB3tx+mtmNKxBFIHMGA54up2vJ6tNpy9VzMNnrO5DXypPaRrl
	 UK/WGc+PoyQ+QzW2Wf9Kelqh3MCWF+SYQq1Ht4g0WVp0elgd/XSHscfYYsE1hh2xzlhK5
	 Dja5oWdtkA+jW5G60FAIQ6kGH1mhmqXpxSXJSgbv2iFERCQ6f+GIQTWREV3vxsGAihjkN
	 ApPxOSCoYiS9hxUDU8kI2N1rS264xpto1s1m62qbgpw+chtTyB5Bgq2vS9rP5k442pXBa
	 5H9xn44jZgGGQtLD1UgIv/Jv8rk/xDb2O4lGFLkjshL2nrVial3sVTZ6M8rFfeGJaCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524198;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=g6FrbNJT0CMIdvdmKb7i9m2AHVSpopaOxWiOZUCAgsI=;
	b=xFEFc9bqGGYB7A8VFY0R5CEurIq/GRuhIHa0mYFhvwaxyrHHXLiwpbiBriYiiVl3nJ/x
	 hJTIUi40sO2u99PkKFbIjLLgTwgE7ohZp34V9/5LeCaLLIvnrf0uk0pdNBZhUZlweqBqT
	 kHXjV3fiUSvH//NGNihcQ/QAQmQrxM97oPA8BDc4xKOXMq5gunlZb45oTxikJzE0oIhOa
	 iMBkDDtqzPHfySW2YNpUxe+Vv0Vw/J2z663qTewIKH628H48NccGrhVheNYLcydA175tN
	 UqzYe5fwosbXA0MV8MAjzskyXQR7heU8oRmFj3govs5KQs6cbKlSf9GKdjI74OWyIqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=iHSRqQR4;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 083C8606A32D;
	Thu, 17 Dec 2026 16:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 083C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=iHSRqQR4
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7E608143D;
	Thu, 17 Dec 2026 08:16:34 -0800 (PST)
Received: from [10.0.128.178] (e122027.cambridge.arm.com [10.0.128.178])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 00DBD3F628;
	Thu, 17 Dec 2026 08:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797524197; bh=GolL4fGOgMW4X9B0tsrML1wwLK3Udf69Yab2zoRcm+I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=iHSRqQR4oGn5xz5sDmTtAo8uXanUUsKNEGmSb8pGK80GSmB2r0FhP1QaTBZqSTO8Y
	 Jtyl7Yr3Nr8EvzKqVcYdT0+nQgXOH9R2xC8Iuk+GRIzlBUdryfzlgLVZWp/6Enfz7n
	 VUj1CXEyUVuWI603IrdUEyHCB2MXkZOlNvHZ4h2s=
Message-ID: <6df3a9c6-6b59-415b-8459-15d6c3546e0a@arm.com>
Date: Thu, 17 Dec 2026 16:16:29 +0000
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
To: Suzuki K Poulose <suzuki.poulose@arm.com>, kvm@vger.kernel.org,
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
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <b5105b8e-b122-4764-9695-1948bfdf36ef@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 17/12/2026 11:11, Suzuki K Poulose wrote:
> Hi Steven
> 
> On 16/12/2026 16:17, Steven Price wrote:
>> The RMM owns the stage 2 page tables for a realm, and KVM must request
>> that the RMM creates/destroys entries as necessary. The physical pages
>> to store the page tables are delegated to the realm as required, and can
>> be undelegated when no longer used.
>>
>> Creating new RTTs is the easy part, destroying them is a little more
>> tricky. The result of realm_rtt_destroy() can be used to effectively
>> walk the tree and destroy the entries (undelegating pages that were
>> given to the realm).
>>
>> REALM_DESTROY requires no RECs, live mappings, or non-root RTTs. During
>> stage-2 teardown, mark a NEW or ACTIVE Realm DYING and unmap the
>> protected
>> IPA half. Also unmap it when failed activation has already marked the
>> Realm DEAD. After the RECs have been destroyed, use REALM_TERMINATE to
>> move the Realm to ZOMBIE, then destroy non-root RTTs before destroying
>> the RD. Unprotected entries are not live and need no explicit unmap.
>> On successful teardown, undelegate the root RTTs only after the RD has
>> gone away. If teardown fails, retain references to root RTT pages that
>> may still be delegated while releasing host bookkeeping.
> 
> The patch looks good to me overall. Since we have to repost this in the
> next cycle, one minor nit below.
> 
> 
>>
>> Signed-off-by: Steven Price <steven.price@arm.com>
>> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
>>
> 
> ...
> 
>> +
>>   void kvm_uninit_stage2_mmu(struct kvm *kvm)
>>   {
>> -    kvm_free_stage2_pgd(&kvm->arch.mmu);
>> +    if (kvm_realm_is_created(kvm))
>> +        kvm_realm_uninit_stage2(&kvm->arch.mmu);
>> +    else
>> +        kvm_free_stage2_pgd(&kvm->arch.mmu);
> 
> 
> ^^^ Could we free the stage2 pgd for Realm in a single place, in
> kvm_destroy_realm() ? See below.
> 
>     if (kvm_vm_is_realm(kvm))
>         kvm_realm_uninit_stage2(&kvm->arch.mmu);
>     else
>         kvm_free_stage2_pgd(&kvm->arch.mmu);
> 

That doesn't handle the cases where kvm_arch_init_vm() can fail after
allocating the stage2 tables (but before kvm_init_realm()) - in that
case we don't call kvm_destroy_realm() and it would seem a little odd to
do so.

Obviously we could further special case in kvm_arch_init_vm(), but what
I've got seems neater overall.

>>       kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
>>   }
>>   
> 
> ...
> 
>> @@ -351,26 +484,58 @@ void kvm_destroy_realm(struct kvm *kvm)
>>   {
>>       struct realm *realm = &kvm->arch.realm;
>>       size_t pgd_size = kvm_pgtable_stage2_pgd_size(kvm->arch.mmu.vtcr);
>> +    phys_addr_t pgd_phys;
>> +    phys_addr_t phys;
>> +
>> +    /*
>> +     * Serialize final Realm destruction with Realm creation and
>> stage-2 unmapping,
> 
> minor nit: s/stage-2 unmapping/stage-2 tear down/ ?
> 
> This could be confused with stage2 unmapping triggered by other things
> (e.g., conversions)

Ack.

Thanks,
Steve

> 
>> +     * which also access Realm state under config_lock.
>> +     */
>> +    mutex_lock(&kvm->arch.config_lock);
>>         if (!kvm_realm_is_created(kvm))
>>           goto out_free_sro;
> 
> goto out_free_pgd;
> 
> ...
> 
>> +out_free_pgd:
>> +    /* Release host bookkeeping and any unreferenced root RTT pages. */
>> +    kvm_free_stage2_pgd(&kvm->arch.mmu);
>>   out_free_sro:
>>       kfree(realm->sro);
>>       realm->sro = NULL;
>> +    mutex_unlock(&kvm->arch.config_lock);
>>   }
>>     int kvm_init_realm(struct kvm *kvm)
> 
> With that
> 
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> 

