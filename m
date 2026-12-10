Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919832;
	b=1nDtgfBhUFLDxvDPyes6JRmMlVufsuDeqMz0EzuaaueD7NgAbYZDVDYDGa4+M4RJmI2I
	 O/eIXgY8cNY92eRYbj2aNocR4nq28wu3KiWPIqmml0/54lC1FL713/hMVSSIYV6X9dDFV
	 9ZhFKHyMqX7czzl6X9mdPBiQsdYe1RpMrRgUN1x7knTHDgcBuP3bsAbodNlVDOpmvoJUX
	 IgTjuWGG0RMMIL1xTVwjE5NTGX6kd9UE8U5j0q3XistNKRe0uNei5Crc8FZsuX/VedczW
	 sSQZMOXvxjJ8UB7sx8epm8yEGrrJ3INYLga+BUfO0LB0u4TWxPBxYleWsP7hHqXvIqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919832;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=t7dQarNptav8dZzkw4VfVmXn0YlvEfUAMlbfM61bstE=;
	b=QFB7yCMrPyCT1fPUGUEbqCeEhza0tLnEJYHmNvvlqgrzZJiXM2xbimI33kyub88aeRKt
	 a7kx92Xg79WWQw2hzpD2UprqbCk+O/BDyUq5n/Usw+quc2fIrfy5uDmt4LGOzVGnUtnRZ
	 ex8nkjqurcWOuq79z2QtX7IGmJzwiQOIjB4ILckQO8tlrjFdC+lbup9vw12jNeZchbyQa
	 scnraeC1Ai7PmrDH2d/pkvt9N59MAeahN9SBKzTWwP788ZQ5ozGtjsfQfWHfsK7nBbB2i
	 2fH4Si2BcCe2HB+d2BMUl2U3PKmeW5gm7rPJ3Nfm577Qz5F1/z4TAmIYHuq4Do5AyXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=aL2vWJZx;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 140A5606A31D;
	Thu, 10 Dec 2026 16:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=aL2vWJZx
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6B4271476;
	Thu, 10 Dec 2026 08:23:47 -0800 (PST)
Received: from [10.0.130.28] (Suzukis-MBP.cambridge.arm.com [10.0.130.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 475323F632;
	Thu, 10 Dec 2026 08:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796919830; bh=Puz7oXpkUZxpb+GUNvMlyYxGO7/cUzm30akpv5cIgt8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=aL2vWJZx8Vj+6/XddZbvM3laT+AzJv16RX59aTCUDj6tPg/3BVdoZR64cA6qHKh49
	 1afEK3kwrnVDtsZ78O/A+3y2nsxYBut8Lx1w9ikI23MKvGXWfNDttwrBudaoPCegGn
	 dRZtB2xZA9tQb2NYw6jx7LJrq49aqcqyTOUKubG8=
Message-ID: <594f56be-f565-49b6-adc1-c73e0b53afde@arm.com>
Date: Thu, 10 Dec 2026 16:23:47 +0000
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
Subject: Re: [PATCH v7 08/11] KVM: arm64: CCA: Advertise private memory
 support for Realms
Content-Language: en-GB
To: sashiko-reviews@lists.linux.dev, Steven Price <steven.price@arm.com>,
 kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-9-steven.price@arm.com>
 <sashiko-outbox-260906@kernel.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <sashiko-outbox-260906@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/12/2026 11:26, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: arm64: gmem_in_place_conversion bypasses non-Realm gmem
>    guards
> --
> 
> commit f07cf83458fcfcf458b5d19733e6cbdd6946cbb8
> Author: Steven Price <steven.price@arm.com>
> 
> KVM: arm64: CCA: Advertise private memory support for Realms
> 
> This commit defines kvm_arch_has_private_mem() for arm64 to return true
> for Realm VMs, which also enables gmem_in_place_conversion in generic
> KVM.
> 
>> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
>> index 3ddeddfacd062..55673d08e3ebc 100644
>> --- a/arch/arm64/include/asm/kvm_host.h
>> +++ b/arch/arm64/include/asm/kvm_host.h
>> @@ -1607,6 +1607,8 @@ struct kvm *kvm_arch_alloc_vm(void);
>>   
>>   #define kvm_vm_is_realm(kvm)		((kvm)->arch.vm_flavor == VM_REALM)
>>   
>> +#define kvm_arch_has_private_mem(kvm) kvm_vm_is_realm(kvm)
>> +
>>   #define kvm_has_mte(kvm)					\
>>   	(system_supports_mte() &&				\
>>   	 test_bit(KVM_ARCH_FLAG_MTE_ENABLED, &(kvm)->arch.flags))
> 
> [Severity: Medium]
> Does enabling gmem_in_place_conversion bypass the non-Realm guest_memfd
> guard and let non-Realm VMs map private guest_memfd pages?
> 
> Defining kvm_arch_has_private_mem() sets gmem_in_place_conversion to true,
> so kvm_gmem_prepare_memory_region() marks every guest_memfd slot
> KVM_MEMSLOT_GMEM_ONLY.  The !kvm_memslot_is_gmem_only(new) guard in
> kvm_arch_prepare_memory_region() then becomes dead code.
> 
> Binding a non-mappable, private-by-default guest_memfd (flags == 0) now
> succeeds on non-Realm VMs instead of returning -EINVAL.

OK, but we established that (which you seconded here [0]), that this is
a userspace issue with in-place conversion support.

[0] https://lore.kernel.org/all/sashiko-outbox-229096@kernel.org


> 
> Because gmem_abort() and kvm_translate_vncr() call kvm_gmem_get_pfn()
> without checking kvm_is_private_gfn(), non-Realm VMs silently map
> KVM_MEMORY_ATTRIBUTE_PRIVATE pages instead of exiting with
> KVM_EXIT_MEMORY_FAULT, contrary to the commit message.

Given none of the other VMs has private memory support, the GMEM
attribute doesn't really matter. i.e., the attribute is simply a
property of the Guest memfd and it only affects the VMM-Gmemfd
interface.


> 
> For VM_PROTECTED_PKVM, binding a flags == 0 guest_memfd also succeeds
> even though protected_pkvm_mem_abort() ignores guest_memfd and pins
> userspace_addr instead.
 >
> Rejecting non-mappable guest_memfd slots for non-Realm VMs in
> kvm_arch_prepare_memory_region() and checking kvm_is_private_gfn() in the

Like we have established already, there is no non-mappable gmem with
inplace conversion.

> non-Realm gmem fault paths would preserve the non-Realm restrictions.

May be this is a reasonable thing to do. Exit to the VMM if the
kvm_gmem_is_private_gfn() and !kvm_arch_has_private_mem().

Cheers
Suzuki


