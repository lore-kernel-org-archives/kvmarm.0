Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256312;
	b=CJEQHbGbLseCpzsM39ejmdr6oEabl39BTanK8n/p73LgxCAIcxzc93IS8YzAIdgnWhJl
	 PaKkmcTPcvdR61TOUl488O0+nXdi9UTjeLaeLZU6Aa8DvEReThxQNBGBRKETb2gDvaaXK
	 a9aVfeTCAtk/jVWBgToqWfU3UOBn/J4e1zoxcwonm4vTb0G/C4GBHihi9D+iBzQbVYbKG
	 Yex8egB2C2T8ZGQF76zjcE3Lk8cnQw+o1lld0K7Q0sktkwtLzkcrCvBSf5g6LJQQeorwQ
	 3Qf5rHAWzrikDlQ5BAgw9vcCWkVYk9/9UgxEAOXMsXgy/cYv82DA2AbeCb5Miv++dQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256312;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4UH2wRbjimL5Tgl2X/eU0IBCoquKknfYuUB1/3YcHN4=;
	b=vFYLSNNScIGjwsEf8UksPFE+Hkb6UPRmVubEEoL5FC01Z82ZDgaQum/RfkZsHCkgCIjZ
	 KlWSqMw06evlcZU3VzzvMqQ9cns0wWclBiOzDZbiADMnKUKoCfYhDBYbDBgZp5SoWoOKW
	 XZurGd4xqnpXjnimUCkHuQRKl5IcVoniHPbXXzRwTbXbZVDQSjyxCcS11lMBf9hA7jsE+
	 oq7xmw75tN4AW3hSdOYOoVAmAclqTymGjswuPGX5LQL3c1hh2Ovs8fJmG2/XVUJFdwTIT
	 tN/iHe6Oo76CrCFUEVVC5UzxlVz8+YghmXiMfZXZXBqK0AwNwPpRG3Eb7Yzcj+QwbVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="oJ2VU/TC";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60A80606A327;
	Mon, 14 Dec 2026 13:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A80606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oJ2VU/TC
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1BF48143D;
	Mon, 14 Dec 2026 05:51:48 -0800 (PST)
Received: from [10.57.34.193] (unknown [10.57.34.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 702663F632;
	Mon, 14 Dec 2026 05:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797256310; bh=v0O21ridpYHfcp0tqWPZUjl9SaVWZlMt0HnSzW7pVII=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=oJ2VU/TCHmTso0CjM9HImWHqdaf+2V0uZKbQYo/KJXLBzM+aFHb0GeXIxL77LMyhb
	 7b02lIIIIBX4Muk3qqcIzsdrplmuD470e6e0keP4In5iBXPz/4wesI8TNP5YIDmSWO
	 jzCFR5q7gVb6Cjd0IF3Lbq1PyE2Wh1lIF4Y9GX4Y=
Message-ID: <5f14f18a-c4bc-4409-8c13-594c7bb156a3@arm.com>
Date: Mon, 14 Dec 2026 13:51:47 +0000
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
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
 sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-9-steven.price@arm.com>
 <sashiko-outbox-260906@kernel.org>
 <594f56be-f565-49b6-adc1-c73e0b53afde@arm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <594f56be-f565-49b6-adc1-c73e0b53afde@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 10/12/2026 16:23, Suzuki K Poulose wrote:
> On 10/12/2026 11:26, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] KVM: arm64: gmem_in_place_conversion bypasses non-Realm gmem
>>    guards
>> -- 
>>
>> commit f07cf83458fcfcf458b5d19733e6cbdd6946cbb8
>> Author: Steven Price <steven.price@arm.com>
>>
>> KVM: arm64: CCA: Advertise private memory support for Realms
>>
>> This commit defines kvm_arch_has_private_mem() for arm64 to return true
>> for Realm VMs, which also enables gmem_in_place_conversion in generic
>> KVM.
>>
>>> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/
>>> asm/kvm_host.h
>>> index 3ddeddfacd062..55673d08e3ebc 100644
>>> --- a/arch/arm64/include/asm/kvm_host.h
>>> +++ b/arch/arm64/include/asm/kvm_host.h
>>> @@ -1607,6 +1607,8 @@ struct kvm *kvm_arch_alloc_vm(void);
>>>     #define kvm_vm_is_realm(kvm)        ((kvm)->arch.vm_flavor ==
>>> VM_REALM)
>>>   +#define kvm_arch_has_private_mem(kvm) kvm_vm_is_realm(kvm)
>>> +
>>>   #define kvm_has_mte(kvm)                    \
>>>       (system_supports_mte() &&                \
>>>        test_bit(KVM_ARCH_FLAG_MTE_ENABLED, &(kvm)->arch.flags))
>>
>> [Severity: Medium]
>> Does enabling gmem_in_place_conversion bypass the non-Realm guest_memfd
>> guard and let non-Realm VMs map private guest_memfd pages?
>>
>> Defining kvm_arch_has_private_mem() sets gmem_in_place_conversion to
>> true,
>> so kvm_gmem_prepare_memory_region() marks every guest_memfd slot
>> KVM_MEMSLOT_GMEM_ONLY.  The !kvm_memslot_is_gmem_only(new) guard in
>> kvm_arch_prepare_memory_region() then becomes dead code.
>>
>> Binding a non-mappable, private-by-default guest_memfd (flags == 0) now
>> succeeds on non-Realm VMs instead of returning -EINVAL.
> 
> OK, but we established that (which you seconded here [0]), that this is
> a userspace issue with in-place conversion support.
> 
> [0] https://lore.kernel.org/all/sashiko-outbox-229096@kernel.org
> 
> 
>>
>> Because gmem_abort() and kvm_translate_vncr() call kvm_gmem_get_pfn()
>> without checking kvm_is_private_gfn(), non-Realm VMs silently map
>> KVM_MEMORY_ATTRIBUTE_PRIVATE pages instead of exiting with
>> KVM_EXIT_MEMORY_FAULT, contrary to the commit message.
> 
> Given none of the other VMs has private memory support, the GMEM
> attribute doesn't really matter. i.e., the attribute is simply a
> property of the Guest memfd and it only affects the VMM-Gmemfd
> interface.
> 
> 
>>
>> For VM_PROTECTED_PKVM, binding a flags == 0 guest_memfd also succeeds
>> even though protected_pkvm_mem_abort() ignores guest_memfd and pins
>> userspace_addr instead.
>>
>> Rejecting non-mappable guest_memfd slots for non-Realm VMs in
>> kvm_arch_prepare_memory_region() and checking kvm_is_private_gfn() in the
> 
> Like we have established already, there is no non-mappable gmem with
> inplace conversion.
> 
>> non-Realm gmem fault paths would preserve the non-Realm restrictions.
> 
> May be this is a reasonable thing to do. Exit to the VMM if the
> kvm_gmem_is_private_gfn() and !kvm_arch_has_private_mem().

There's two paths which we'd have to change gmem_abort() and 
kvm_translate_vncr() (for nested). Both are paths which aren't taken for 
realm VMs so the !kvm_arch_has_private_mem() test is trivially true.

With that we end up with the below diff.

But I'm still unsure if we actually want this behaviour. It's not as if
a VMM is going to be able to do anything useful with these faults.

Thanks,
Steve

----8<---
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 5eab3195d73c..294955bca311 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1860,6 +1860,17 @@ static int gmem_abort(const struct kvm_s2_fault_desc *s2fd,
 	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
 	smp_rmb();
 
+	if (kvm_gmem_is_private_gfn(kvm, canonical_gfn)) {
+		if (!result) {
+			kvm_prepare_memory_fault_exit(s2fd->vcpu,
+						      gfn_to_gpa(canonical_gfn),
+						      s2vi.vma_pagesize, write_fault,
+						      exec_fault, true);
+		}
+		kfree(mapping);
+		return -EFAULT;
+	}
+
 	ret = kvm_gmem_get_pfn(kvm, s2fd->memslot, canonical_gfn, &s2vi.pfn, NULL);
 	if (ret) {
 		/* If result is non-NULL this is a synthetic fault. */
diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 4d83281a7a28..50c26db8e36e 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -1615,6 +1615,12 @@ static int kvm_translate_vncr(struct kvm_vcpu *vcpu, bool *is_gmem)
 			return -EFAULT;
 		}
 	} else {
+		if (kvm_gmem_is_private_gfn(vcpu->kvm, gfn)) {
+			kvm_prepare_memory_fault_exit(vcpu, vt->wr.pa, PAGE_SIZE,
+						      write_fault, false, true);
+			return -EFAULT;
+		}
+
 		ret = kvm_gmem_get_pfn(vcpu->kvm, memslot, gfn, &pfn, NULL);
 		if (ret) {
 			kvm_prepare_memory_fault_exit(vcpu, vt->wr.pa, PAGE_SIZE,

