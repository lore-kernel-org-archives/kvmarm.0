Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818891;
	b=OlPGVHVeFOXs1oyRQgtGwvGH1VqiDw6D3nPqAuY75dg9V02AnVUAUjgnf2SZhU5alkeu
	 pyCYw2pGVVDSIcmuVpBQMLtLIWI8wj/PT+J8diJLs1yTHvtlk2KIM227wCkb3vuXKavvJ
	 sIgkO/zzsbQoiQYMgFlTqeANVmzBxMKQWvuYLXFaHXeMo8tpmJVSe8B3E3bUU4T+59V14
	 iJ6nXXpwdQEMTOTroE8ymgmOzMPdIjj0p0km2pB6jDFmKV/UwmIfmKXs5LZpciyoNW+oA
	 6a6x8x/LpOdNBrRY5C8hye1W7gdqcy1LupDPZ58suwOPW0CBzYdOfCMdEyKyq49F91Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818891;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=raMbUeLfTKaadzrc9wpbL/IDMydDCBKMT69TFKpKXbg=;
	b=KArfLCKOXfmHVFsVI14XHU2dWE5+wHiEag+2/oNMcGaAm//XvxJ5YWs4B9ck3Z0rB+i1
	 GhBBJ1imJwUq1wKHR6OLYOvGWSNGTAPnmfkZQqqsYCdCe1NY3zKgTBpqxBCWhRHRO9m6R
	 Cofmy3dqsLREU6PyZSn80R1hWSV6d3CAiHo7KE4kyulOuPg7CRMM0AmkI8KRHOOZbtY/E
	 tIS45mgCYvZLYD8iq4GLf8Zv4P/U7gzteJZX6WrKBrQZogYbPhi95MA2Hakd3Hs8qMZgC
	 yhXVI8bGBSDJY1H7L3j5cpGASjpzYiy4SX18sAQWY9pWtgBYN13SgpA6fufg5d0dPuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DATX7ena;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F57D606A32F;
	Wed,  9 Dec 2026 12:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F57D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DATX7ena
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0F3BE1477;
	Wed,  9 Dec 2026 04:21:27 -0800 (PST)
Received: from [10.57.33.5] (unknown [10.57.33.5])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6A0C63F7B4;
	Wed,  9 Dec 2026 04:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796818889; bh=wBic0qBP23tGKqRYbm11MjAAUUHKxo89JHbJnqwGWMs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=DATX7enazOgvFU4Hd2hDJ2jIlfUUK4AlotoEDUABt8QJuvXFHetv86EhyoVRjmHmI
	 lqnukbHmwEgBO1C70pIrjZmScNasOzJUuidQ5eTjfk4SupvYQxEd+w5kr7C23D8oIy
	 xWxBRKFlkOqSGT14m6LgUTrA6JrFMMARruXqx2GY=
Message-ID: <18b7e6a5-00c3-4ebc-a336-4005ca8a227f@arm.com>
Date: Wed, 9 Dec 2026 12:21:23 +0000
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
Subject: Re: [PATCH v6 04/11] KVM: arm64: CCA: Add basic infrastructure for
 creating a realm
To: Kohei Enju <enju.kohei@fujitsu.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
 <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>,
 Alexandru Elisei <alexandru.elisei@arm.com>,
 Christoffer Dall <christoffer.dall@arm.com>, Fuad Tabba <tabba@google.com>,
 linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-5-steven.price@arm.com>
 <axd1ixjHudReH9Pm@FCCLS0092175.localdomain>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <axd1ixjHudReH9Pm@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 08/12/2026 03:22, Kohei Enju wrote:
> On 12/04 11:57, Steven Price wrote:
>> Introduce the skeleton functions for creating and destroying a realm.
>> The requested IPA size is checked against both the KVM and RMM limits.
>>
>> The actual work of constructing the realm will be added in future
>> patches.
>>
>> Signed-off-by: Steven Price <steven.price@arm.com>
>> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
>>
>> ---
>> Changes since v4:
>> - Simplify RD teardown now that a created Realm always has an RD.
>>
>> Changes since v3:
>> - Use the preceding destruction dispatch instead of a temporary
>>   Realm-specific check in kvm_stage2_destroy().
>>
>> Changes since v2:
>> - Move ARM_RMM_RMI selection and rmi.o build registration here.
>>   Store the RD physical address from the outset and free SRO state
>>   on Realm teardown errors.
>>
>> Changes since v1:
>> - Cap the Realm IPA size at the smaller KVM and RMM limit, and record
>>   the selected IPA size when initializing Realm state.
>> ---
>>  arch/arm64/include/asm/kvm_rmi.h | 23 +++++++++++++
>>  arch/arm64/kvm/Kconfig           |  1 +
>>  arch/arm64/kvm/Makefile          |  2 +-
>>  arch/arm64/kvm/arm.c             |  9 +++++
>>  arch/arm64/kvm/mmu.c             |  7 +++-
>>  arch/arm64/kvm/rmi.c             | 58 ++++++++++++++++++++++++++++++++
>>  6 files changed, 98 insertions(+), 2 deletions(-)
>>  create mode 100644 arch/arm64/kvm/rmi.c
>>
>> diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
>> index 67f16793b4d0..4ac1af622872 100644
>> --- a/arch/arm64/include/asm/kvm_rmi.h
>> +++ b/arch/arm64/include/asm/kvm_rmi.h
>> @@ -6,6 +6,9 @@
>>  #ifndef __ASM_KVM_RMI_H
>>  #define __ASM_KVM_RMI_H
>>  
>> +#include <linux/arm-smccc-rmi.h>
>> +#include <linux/kvm.h>
>> +
>>  /**
>>   * enum realm_state - State of a Realm
>>   *
>> @@ -50,10 +53,30 @@ enum realm_state {
>>  /**
>>   * struct realm - Additional per VM data for a Realm
>>   *
>> + * @rd_phys: Physical address of the RMM-managed Realm Descriptor (RD) granule
>> + * @sro: Preallocated SRO state context for Realm MMU operations
>>   * @state: The lifetime state machine for the realm
>> + * @ia_bits: Number of valid Input Address bits in the IPA
>> + * @start_level: Starting level of the Realm Translation Table
>>   */
>>  struct realm {
>> +	phys_addr_t rd_phys;
>> +	/*
>> +	 * Reused by RTT map/unmap SRO commands. Those commands are only
>> +	 * issued from Realm stage-2 map/unmap paths while kvm->mmu_lock is
>> +	 * held for write, including Realm fault handling where
>> +	 * kvm_fault_lock() takes the write side, so concurrent use is
>> +	 * serialized.
>> +	 */
>> +	struct rmi_sro_state *sro;
>>  	enum realm_state state;
>> +	unsigned int ia_bits;
>> +	int start_level;
>>  };
>>  
>> +u32 kvm_rmm_ipa_limit(void);
>> +
>> +int kvm_init_realm(struct kvm *kvm);
>> +void kvm_destroy_realm(struct kvm *kvm);
>> +
>>  #endif /* __ASM_KVM_RMI_H */
>> diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
>> index cecea0820e52..d067063a3686 100644
>> --- a/arch/arm64/kvm/Kconfig
>> +++ b/arch/arm64/kvm/Kconfig
>> @@ -34,6 +34,7 @@ menuconfig KVM
>>  	select GUEST_PERF_EVENTS if PERF_EVENTS
>>  	select KVM_GUEST_MEMFD
>>  	select KVM_GENERIC_PRE_FAULT_MEMORY
>> +	select ARM_RMM_RMI
>>  	help
>>  	  Support hosting virtualized guest machines.
>>  
>> diff --git a/arch/arm64/kvm/Makefile b/arch/arm64/kvm/Makefile
>> index 7aaeeb84e788..66a719ab5b6b 100644
>> --- a/arch/arm64/kvm/Makefile
>> +++ b/arch/arm64/kvm/Makefile
>> @@ -16,7 +16,7 @@ CFLAGS_handle_exit.o += -Wno-override-init
>>  kvm-y += arm.o mmu.o mmio.o psci.o hypercalls.o pvtime.o \
>>  	 inject_fault.o va_layout.o handle_exit.o config.o \
>>  	 guest.o debug.o reset.o sys_regs.o stacktrace.o \
>> -	 vgic-sys-reg-v3.o fpsimd.o pkvm.o \
>> +	 vgic-sys-reg-v3.o fpsimd.o pkvm.o rmi.o \
>>  	 arch_timer.o trng.o vmid.o emulate-nested.o nested.o at.o \
>>  	 vgic/vgic.o vgic/vgic-init.o \
>>  	 vgic/vgic-irqfd.o vgic/vgic-v2.o \
>> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
>> index d79e5451923d..7c22d9474a38 100644
>> --- a/arch/arm64/kvm/arm.c
>> +++ b/arch/arm64/kvm/arm.c
>> @@ -300,6 +300,13 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
>>  
>>  	bitmap_zero(kvm->arch.vcpu_features, KVM_VCPU_MAX_FEATURES);
>>  
>> +	/* Initialise the realm bits after the generic bits are enabled */
>> +	if (kvm_vm_is_realm(kvm)) {
>> +		ret = kvm_init_realm(kvm);
>> +		if (ret)
>> +			goto err_uninit_mmu;
>> +	}
>> +
>>  	return 0;
>>  
>>  err_uninit_mmu:
>> @@ -364,6 +371,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
>>  
>>  	kvm_destroy_nested(kvm);
>>  	kvm_arm_teardown_hypercalls(kvm);
>> +	if (kvm_vm_is_realm(kvm))
>> +		kvm_destroy_realm(kvm);
>>  }
>>  
>>  static bool kvm_has_full_ptr_auth(void)
>> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
>> index df79d7dfb720..5e34555d4fa6 100644
>> --- a/arch/arm64/kvm/mmu.c
>> +++ b/arch/arm64/kvm/mmu.c
>> @@ -981,10 +981,14 @@ static struct kvm_pgtable_mm_ops kvm_s2_mm_ops = {
>>  
>>  static int kvm_init_ipa_range(struct kvm_s2_mmu *mmu, unsigned long type)
>>  {
>> +	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
>>  	u32 kvm_ipa_limit = get_kvm_ipa_limit();
>>  	u64 mmfr0, mmfr1;
>>  	u32 phys_shift;
>>  
>> +	if (kvm_vm_is_realm(kvm))
>> +		kvm_ipa_limit = min(kvm_ipa_limit, kvm_rmm_ipa_limit());
>> +
>>  	phys_shift = KVM_VM_TYPE_ARM_IPA_SIZE(type);
>>  	if (is_protected_kvm_enabled()) {
>>  		phys_shift = kvm_ipa_limit;
>> @@ -1097,6 +1101,8 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
>>  		return -EINVAL;
>>  	}
>>  
>> +	mmu->arch = &kvm->arch;
>> +
>>  	err = kvm_init_ipa_range(mmu, type);
>>  	if (err)
>>  		return err;
>> @@ -1105,7 +1111,6 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
>>  	if (!pgt)
>>  		return -ENOMEM;
>>  
>> -	mmu->arch = &kvm->arch;
>>  	err = KVM_PGT_FN(kvm_pgtable_stage2_init)(pgt, mmu, &kvm_s2_mm_ops);
>>  	if (err)
>>  		goto out_free_pgtable;
>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
>> new file mode 100644
>> index 000000000000..6a8bff1d8d46
>> --- /dev/null
>> +++ b/arch/arm64/kvm/rmi.c
>> @@ -0,0 +1,58 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * Copyright (C) 2023-2026 ARM Ltd.
>> + */
>> +
>> +#include <linux/arm-rmi-cmds.h>
>> +#include <linux/kvm_host.h>
>> +
>> +#include <asm/kvm_emulate.h>
>> +#include <asm/kvm_mmu.h>
>> +#include <asm/kvm_pgtable.h>
>> +#include <asm/virt.h>
>> +
>> +u32 kvm_rmm_ipa_limit(void)
>> +{
>> +	return u64_get_bits(rmi_feat_reg(0), RMI_FEATURE_REGISTER_0_S2SZ);
>> +}
>> +
>> +void kvm_destroy_realm(struct kvm *kvm)
>> +{
>> +	struct realm *realm = &kvm->arch.realm;
>> +	size_t pgd_size = kvm_pgtable_stage2_pgd_size(kvm->arch.mmu.vtcr);
>> +
>> +	if (!kvm_realm_is_created(kvm))
>> +		goto out_free_sro;
>> +
>> +	kvm_set_realm_state(kvm, REALM_STATE_DYING);
>> +
>> +	if (WARN_ON(rmi_realm_terminate(realm->rd_phys, realm->sro)))
>> +		goto out_free_sro;
>> +
>> +	if (WARN_ON(rmi_realm_destroy(realm->rd_phys, realm->sro)))
>> +		goto out_free_sro;
>> +	rmi_free_delegated_page(realm->rd_phys);
>> +
>> +	if (WARN_ON(rmi_undelegate_range(kvm->arch.mmu.pgd_phys,
>> +					 pgd_size)))
>> +		goto out_free_sro;
>> +
>> +	kvm_set_realm_state(kvm, REALM_STATE_DEAD);
>> +
>> +out_free_sro:
>> +	kfree(realm->sro);
>> +	realm->sro = NULL;
>> +}
> 
> Hi Steve,
> 
> Maybe it's not an issue, but I don't understand the meaning of
> REALM_STATE_DEAD here.
> 
> What does it mean here?
>  1. rmi_realm_destroy() succeeded
>  2. Both the RD and root RTT pages were undelegated (and the RD was
>     also freed)

So it's intended to mean that the Realm (RD) will not be used by KVM.
The comment in the enum is misleading because it implies that the data
has been freed which isn't necessarily the case. I'll update that.

> From the previous patch, I understand it means "Realm has been
> destroyed", but I'm not sure what exactly "Realm" refers to here.
> 
> An RD undelegation failure still allows the transition to DEAD, while a
> root RTT undelegation failure leaves the state in DYING. Is that
> distinction intentional?

Not specifically, although undelegation failure means that the teardown
hasn't completed. There isn't much functional difference between the two
states DEAD and DYING - mostly it provides an indication of incomplete
teardown which can be handy for debugging, but has no functional effect.

Thanks,
Steve

