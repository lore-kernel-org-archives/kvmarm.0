Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665400;
	b=UpzOOIua/Rc2g+PH11e95zlCpXM2Xg+Y0Ufb3PJQnLG1KV8/iMInaHFaVEIanY9d427j
	 yBdnlQH7xNxua7usjRjIMCvmRtEIOKOboGMJNG1Uhwbf8+ZvywQOfMN68qafDc6jZFoS5
	 JQivaq0+xz5gTNTRSBHlVvHAtlDnqTtTDfWDjzpuc+RE8fqaIVr5Jp67s/0/lqDaBDtey
	 dBLPHnaudShJedPpNLMfXH89XYbXJTOORSMtqUHbseZyjy8oKmFgDBduw5ijmdYrRZIJ1
	 gV73MwYeUSvUWVm3Bf+kYDL/LefCaa24s0ziEhPWn212/iLXFUyzIoDOpEMqk8Wfaiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665400;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3nsJE0iwyYbjzOeDJ578hsVJfQir8ypBQ9S9n9KFVQw=;
	b=tSxM7DoRMSj8UuUoHDNmp6Zeqw6nsB0swEF78XuTuWR4bx8iYtUpd9vF96hYkikq3vGf
	 qyUxeDvn9a65VrBmS94s5Ns8E6FTWaj15L1zI+GsTZoPQScc1oqbE3hEiBgB2364rk1rI
	 aCuwr1i1sKmxM1lpNZwf15md3U2Usn0C0x2dJNOoUROPjD8sEW/PzkA91c2xP/H/mJfq3
	 sNgzJo6uBEQdoxKz4oMPujIJyTonT+j9dhbIyjlP0R+Z8OWXCKZ/S9A8gzy+FjPTlrgAO
	 u9kMN6hOGMvhZl1WNJ2yTHdwrGq2GY4NgKyHdnv8c8VgBcKRfFa7YN1Z+0qGzMqoumA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nffUyQ29;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40742606A683;
	Wed, 30 Dec 2026 21:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40742606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nffUyQ29
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CF0C2497;
	Wed, 30 Dec 2026 13:16:29 -0800 (PST)
Received: from thinkpad-e142931.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A2FF73F85F;
	Wed, 30 Dec 2026 13:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798665392; bh=O3qVr0yZimVhGVuFEmzj2+d6GdbAXKueltYF6xrB8xU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=nffUyQ29+OUv9zukJPmAQSuwxCE2c8byxQ7D5brWabjJAjbFYFq+AxT097TfrEAO+
	 P0iGUeThXiQn9+j5w609e1+tZf/GzAdaOfp3lNYHZVNoC2uNw41zGxyhLgXEZjqJb6
	 IRq5rbD8EW6Q9WaQiXSXFiwQfpwZ/221b6YPbPXM=
Date: Wed, 30 Dec 2026 21:16:20 +0000
From: Wei-Lin Chang <weilin.chang@arm.com>
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org, 
	kvmarm@lists.linux.dev
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Zenghui Yu <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Kohei Enju <enju.kohei@fujitsu.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v8 02/12] KVM: arm64: CCA: Introduce Realms
Message-ID: <bnrgi6qg3r5jpufqmmxhma3g42ochzxbllazu5thn5kqc27gc5@gwr4pqywbb24>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-3-steven.price@arm.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216161749.161009-3-steven.price@arm.com>

On Wed, Dec 16, 2026 at 04:17:36PM +0000, Steven Price wrote:
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> Introduce the Realm VM flavor and per-VM state tracking. Realm and
> protected pKVM states are mutually exclusive, so share their storage
> in kvm_arch. Update pKVM callers of the protected VM helpers to
> check the VM flavor.
> 
> Realm VMs cannot be created yet; RMI initialization and the creation
> UABI follow in later patches.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 
> ---
> Changes since v6:
> - Clarify which Realm states are internal to KVM.
> 
> Changes since v3:
> - Keep protected-VM helper semantics specific to pKVM in nVHE,
>   and use VM flavor checks for pKVM power-state handling.
> 
> Changes since v1:
> - Move RMI initialization to the RMI checks patch and Realm vCPU
>   feature restrictions to the follow-on integration series. Keep
>   this patch focused on the Realm VM flavor and per-VM state.
> - Limit pKVM power state handling to pKVM vCPUs.
> ---
>  arch/arm64/include/asm/kvm_emulate.h | 16 ++++++++
>  arch/arm64/include/asm/kvm_host.h    | 17 +++++---
>  arch/arm64/include/asm/kvm_rmi.h     | 60 ++++++++++++++++++++++++++++
>  arch/arm64/kvm/arm.c                 |  4 +-
>  arch/arm64/kvm/mmu.c                 |  1 +
>  arch/arm64/kvm/pkvm.c                |  2 +-
>  arch/arm64/kvm/psci.c                |  3 +-
>  7 files changed, 95 insertions(+), 8 deletions(-)
>  create mode 100644 arch/arm64/include/asm/kvm_rmi.h
> 
> diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
> index 334211b8b2ee..32021bdf2610 100644
> --- a/arch/arm64/include/asm/kvm_emulate.h
> +++ b/arch/arm64/include/asm/kvm_emulate.h
> @@ -831,4 +831,20 @@ static inline void kvm_reset_vcpu_psci(struct kvm_vcpu *vcpu,
>  	vcpu_set_reg(vcpu, 0, reset_state->r0);
>  }
>  
> +static inline enum realm_state kvm_realm_state(struct kvm *kvm)
> +{
> +	return READ_ONCE(kvm->arch.realm.state);
> +}
> +
> +static inline void kvm_set_realm_state(struct kvm *kvm,
> +				       enum realm_state new_state)
> +{
> +	WRITE_ONCE(kvm->arch.realm.state, new_state);
> +}
> +
> +static inline bool kvm_realm_is_created(struct kvm *kvm)
> +{
> +	return kvm_vm_is_realm(kvm) && kvm_realm_state(kvm) != REALM_STATE_NONE;
> +}
> +

Sorry for bringing this up again, I had a closer look at the kvm headers
and I think we can move realm-related stuff out of kvm_emulate.h.

We can roughly divide new realm-related header code into 2 categories:

(a) Code that needs to include linux/kvm_host.h (for struct kvm,
    struct kvm_vcpu, etc.), like kvm_realm_state().
(b) Types that are embedded in struct kvm, etc., like struct realm,
    enum realm_state.

kvm_emulate.h is selected for (a), and kvm_rmi.h is where (b) lives.

However if we look at pkvm, it has kvm_pkvm.h for the pkvm version of
(a), and pkvm's (b) is in asm/kvm_host.h itself (like
struct kvm_protected_vm). Maybe we can follow that?

That means, add both enum realm_state and struct realm to
asm/kvm_host.h, everything else in kvm_rmi.h. kvm_rmi.h includes
linux/kvm_host.h. rmi.c would then include kvm_rmi.h instead of
kvm_emulate.h.

Creating a new kvm_realm_types.h with only enum realm_state and struct
realm can also work.

Does this make sense?

Thanks,
Wei-Lin Chang

>  #endif /* __ARM64_KVM_EMULATE_H__ */
> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
> index 97332ffcb130..8438251e1d1b 100644
> --- a/arch/arm64/include/asm/kvm_host.h
> +++ b/arch/arm64/include/asm/kvm_host.h
> @@ -29,6 +29,7 @@
>  #include <asm/kvm.h>
>  #include <asm/kvm_asm.h>
>  #include <asm/kvm_hcall.h>
> +#include <asm/kvm_rmi.h>
>  #include <asm/vncr_mapping.h>
>  
>  #define __KVM_HAVE_ARCH_INTC_INITIALIZED
> @@ -408,6 +409,7 @@ enum kvm_arm_vm_flavor {
>  	VM_PKVM,		/* Normal guests on pKVM */
>  	MARKER(__VM_PROTECTED),
>  	VM_PROTECTED_PKVM,	/* Protected VM */
> +	VM_REALM,		/* CCA */
>  	VM_FLAVOR_MAX
>  };
>  
> @@ -501,11 +503,14 @@ struct kvm_arch {
>  	/* Count the number of VNCR_EL2 TLBs */
>  	atomic_t vncr_tlb_count;
>  
> -	/*
> -	 * For an untrusted host VM, 'pkvm.handle' is used to lookup
> -	 * the associated pKVM instance in the hypervisor.
> -	 */
> -	struct kvm_protected_vm pkvm;
> +	union {
> +		/*
> +		 * For an untrusted host VM, 'pkvm.handle' is used to lookup
> +		 * the associated pKVM instance in the hypervisor.
> +		 */
> +		struct kvm_protected_vm pkvm;
> +		struct realm realm;
> +	};
>  
>  #ifdef CONFIG_PTDUMP_STAGE2_DEBUGFS
>  	/* Nested virtualization info */
> @@ -1596,6 +1601,8 @@ struct kvm *kvm_arch_alloc_vm(void);
>  
>  #endif	/* __KVM_NVHE_HYPERVISOR__ */
>  
> +#define kvm_vm_is_realm(kvm)		((kvm)->arch.vm_flavor == VM_REALM)
> +
>  #define kvm_has_mte(kvm)					\
>  	(system_supports_mte() &&				\
>  	 test_bit(KVM_ARCH_FLAG_MTE_ENABLED, &(kvm)->arch.flags))
> diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
> new file mode 100644
> index 000000000000..0913d9b9f6bb
> --- /dev/null
> +++ b/arch/arm64/include/asm/kvm_rmi.h
> @@ -0,0 +1,60 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Copyright (C) 2023-2026 ARM Ltd.
> + */
> +
> +#ifndef __ASM_KVM_RMI_H
> +#define __ASM_KVM_RMI_H
> +
> +/**
> + * enum realm_state - State of a Realm
> + *
> + * REALM_STATE_NEW and REALM_STATE_ACTIVE mirror the RMM's Realm lifecycle
> + * states. REALM_STATE_NONE, REALM_STATE_DYING and REALM_STATE_DEAD are
> + * KVM-internal states. KVM does not track REALM_SYSTEM_OFF or REALM_ZOMBIE
> + * separately as they naturally lead to teardown.
> + */
> +enum realm_state {
> +	/**
> +	 * @REALM_STATE_NONE:
> +	 *      Realm has not yet been created. rmi_realm_create() has not
> +	 *      yet been called.
> +	 */
> +	REALM_STATE_NONE,
> +	/**
> +	 * @REALM_STATE_NEW:
> +	 *      Realm is under construction, Realm Descriptor has been created,
> +	 *      but it is not yet activated. Memory may be populated.
> +	 */
> +	REALM_STATE_NEW,
> +	/**
> +	 * @REALM_STATE_ACTIVE:
> +	 *      Realm has been created and is eligible for execution with
> +	 *      rmi_rec_enter(). Memory may no longer be populated with known
> +	 *	contents.
> +	 */
> +	REALM_STATE_ACTIVE,
> +	/**
> +	 * @REALM_STATE_DYING:
> +	 *      Realm teardown is in progress or stopped after an RMI error.
> +	 */
> +	REALM_STATE_DYING,
> +	/**
> +	 * @REALM_STATE_DEAD:
> +	 *      Realm is unavailable for use. Set during activation so a failure
> +	 *      cannot be retried, and after root RTT undelegation during teardown.
> +	 *      It does not guarantee that all delegated pages were reclaimed.
> +	 */
> +	REALM_STATE_DEAD,
> +};
> +
> +/**
> + * struct realm - Additional per VM data for a Realm
> + *
> + * @state: The lifetime state machine for the realm
> + */
> +struct realm {
> +	enum realm_state state;
> +};
> +
> +#endif /* __ASM_KVM_RMI_H */
> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 157bf4b81202..d79e5451923d 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -877,7 +877,8 @@ static void __kvm_arm_vcpu_power_off(struct kvm_vcpu *vcpu, u32 mp_state)
>  /* The guest's own CPU_OFF: EL2 has already powered the vCPU off. */
>  void kvm_arm_vcpu_power_off(struct kvm_vcpu *vcpu)
>  {
> -	u32 mp_state = vcpu_is_protected(vcpu) ? KVM_MP_STATE_UNINITIALIZED : KVM_MP_STATE_STOPPED;
> +	u32 mp_state = vcpu->kvm->arch.vm_flavor == VM_PROTECTED_PKVM ?
> +		       KVM_MP_STATE_UNINITIALIZED : KVM_MP_STATE_STOPPED;
>  
>  	spin_lock(&vcpu->arch.mp_state_lock);
>  	__kvm_arm_vcpu_power_off(vcpu, mp_state);
> @@ -2312,6 +2313,7 @@ static const struct kvm_vcpu_ops *arm64_vcpu_ops[] = {
>  	KVM_VCPU_OPS(VM_VHE, vhe_vcpu_ops),
>  	KVM_VCPU_OPS(VM_PKVM, pkvm_vcpu_ops),
>  	KVM_VCPU_OPS(VM_PROTECTED_PKVM, pkvm_vcpu_ops),
> +	[VM_REALM] = NULL,
>  };
>  
>  static void kvm_init_vcpu_ops(struct kvm_vcpu *vcpu)
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 0607ee9dc5d2..819f881d6925 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -3170,6 +3170,7 @@ static const struct kvm_vm_s2_ops *arm64_vm_s2_ops[] = {
>  	KVM_VM_S2_OPS(VM_NVHE, kvm_default_vm_s2_ops),
>  	KVM_VM_S2_OPS(VM_PKVM, pkvm_vm_s2_ops),
>  	KVM_VM_S2_OPS(VM_PROTECTED_PKVM, protected_pkvm_vm_s2_ops),
> +	[VM_REALM] = NULL,
>  };
>  
>  static int kvm_vm_init_vm_s2_ops(struct kvm *kvm)
> diff --git a/arch/arm64/kvm/pkvm.c b/arch/arm64/kvm/pkvm.c
> index 016997288fd2..8241a05e25d1 100644
> --- a/arch/arm64/kvm/pkvm.c
> +++ b/arch/arm64/kvm/pkvm.c
> @@ -192,7 +192,7 @@ static int __pkvm_create_hyp_vcpu(struct kvm_vcpu *vcpu)
>  	 * Mirror EL2's seeding of power_state from mp_state. The hyp vCPU is
>  	 * published, so take mp_state_lock against kvm_psci_vcpu_on().
>  	 */
> -	if (vcpu_is_protected(vcpu)) {
> +	if (vcpu->kvm->arch.vm_flavor == VM_PROTECTED_PKVM) {
>  		spin_lock(&vcpu->arch.mp_state_lock);
>  		if (kvm_arm_vcpu_stopped(vcpu))
>  			WRITE_ONCE(vcpu->arch.mp_state.mp_state, KVM_MP_STATE_UNINITIALIZED);
> diff --git a/arch/arm64/kvm/psci.c b/arch/arm64/kvm/psci.c
> index b01f8d44033f..d14414d66dd5 100644
> --- a/arch/arm64/kvm/psci.c
> +++ b/arch/arm64/kvm/psci.c
> @@ -68,7 +68,8 @@ static unsigned long kvm_psci_vcpu_on(struct kvm_vcpu *source_vcpu)
>  	 * STOPPED before that is the VMM's pause.
>  	 */
>  	if (!kvm_arm_vcpu_stopped(vcpu) ||
> -	    (vcpu_is_protected(vcpu) && !kvm_pkvm_vcpu_is_powered_off(vcpu))) {
> +	    (vcpu->kvm->arch.vm_flavor == VM_PROTECTED_PKVM &&
> +	     !kvm_pkvm_vcpu_is_powered_off(vcpu))) {
>  		if (kvm_psci_version(source_vcpu) != KVM_ARM_PSCI_0_1)
>  			ret = PSCI_RET_ALREADY_ON;
>  		else
> -- 
> 2.43.0
> 
