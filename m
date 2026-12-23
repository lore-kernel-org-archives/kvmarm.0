Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000971;
	b=NsNTAS3WcP9jdIMIIk49+gwcs1epqteUaSF7mN1v4lNtygRwvebvkoIIfE69Nv9eI4Dk
	 MM6dZVemVnhW16AppRYTV9IpLgeiPyITjUEZ88kRFoAL7P617dsGdrdFWe9MuUeqZiZ9h
	 kvbHUNRxnDYroa49z63+RcOYyOzsVQXf8Z+iae4zelNkHms9VOtOPeFM2pwVvkdS6egGS
	 FPq6MlxvK+//0QbIY7BuffKt9ltdXK5wZVNpXDLDX4e2MIwm/ocLRUh3qgwYJgREpPYfg
	 s5UN/EBQ6aKwbo0L0T8pUBReL3p8Tp+3rATAyUI35mf8apb+nZ7vURnHDLlIpdGboaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hv0ms3B20Ed+quuMzcUjzSmUlWPIGsKVI//G0ZUNKfU=;
	b=Z0fEgN9XP9apV2dCRcLfJ/deCmx5dljhbx+raG5EiK5gq7l7cc6pXKIIlaAo00wndLtF
	 DxZUSNHksRD8ft1JPhqVjHew9qQpeTTS4wJZsGEt9DsV2zM8eDeajGBtTDN0bn4vxkRR8
	 ymAQQjQdhzpFGbzMxPhw6HjVsoYLabeYjkSaZR3EnwzRL6gM9q4MUs9Dui9fTr1ZwoU6j
	 axQMIlLUCZfe8PSwLhb1LY16Ft4R5ot3Ng7krFH6UlPO9FL2QwNao7tadV4wmn5GjLeqq
	 kI0v6g3nb1h55yZuQibPbMSP6lKICn3pPLVp5yvOYHHrLt6yUlxWkQgbDXfyvxcB5+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FpMMa/bb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093DB606A333;
	Wed, 23 Dec 2026 04:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpMMa/bb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8A01F000D9;
	Wed, 23 Dec 2026 04:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000970;
	bh=hv0ms3B20Ed+quuMzcUjzSmUlWPIGsKVI//G0ZUNKfU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FpMMa/bbqfOPVZJMzHe4lPNdTHzet77cKw3q3eQvbVx+QuobTgHiycENlzp95dCKp
	 GDW8sEvGlL9DOMRU7vOy2sNoVn/CkOKYgycvX72lUQa9fno8BrPC7NJaWPzOvAKiP3
	 419qx4grRggfg5umQKYeC/1U+w7ZbZL/8FJ2ceJGv9OdwiW3ysiyUgjV3NtnEwWQxL
	 c/tLZFdQgEEJk+oux/ddOpn/u9M0Y8IHuafe1D1Wn4JQTUJtvU2rAXIrLKuypK3UPK
	 1W3GC5acTpxF7M3ey/Ef2FVd6488XINL1HAEIbFO8ItRbdWhE74X7FWuHBXKT1YsFP
	 vUXjqskdZsUhw==
Message-ID: <sashiko-outbox-285519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 64/86] KVM: arm64: pvm: Restrict memory backing and
 pre-fault requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-65-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-65-jiangkunkun@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 04:42:49 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] KVM: arm64: pvm_s1_set_prot_attr() SH bits conflict with LPA2
  OA[51:50]
- [Medium] KVM: arm64: kvm_mmu_split_huge_pages() walks 4 KiB pages
  unnecessarily in PVM
- [Medium] KVM: arm64: PVM kernel base check shadows -EFAULT IPA limit
  check
- [Medium] KVM: arm64: pvm: uncapped 52-bit IPA limit in
  kvm_set_ipa_limit()
- [Medium] KVM: check_memory_region_flags() ignores
  kvm_arch_guest_memfd_supported()
--

commit 38ab9132e87d5cd6542a6c78ccb109138e56d8f6
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Restrict memory backing and pre-fault requests

This patch opts arm64 PVM mode out of guest_memfd, rejects memslots
overlapping the top 512 GiB reserved for the guest kernel on 48-bit IPA
VMs, limits reported block sizes to PAGE_SIZE, and disables
KVM_PRE_FAULT_MEMORY.

> diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.=
rst
> index d61b0777abe58..7bb53ed859ee3 100644
> --- a/Documentation/virt/kvm/api.rst
> +++ b/Documentation/virt/kvm/api.rst
> @@ -209,6 +209,13 @@ ioctl() at run-time.
>  Creation of the VM will fail if the requested IPA size (whether it is
>  implicit or explicit) is unsupported on the host.
> =20
> +On arm64 PVM hosts, KVM_CAP_ARM_VM_IPA_SIZE reports the IPA width.
> +With a 48-bit IPA, the top 512 GiB of the shadow address space is
> +reserved for the guest kernel. A memory slot must end at or below
> +0xff8000000000 (exclusive end address). KVM rejects slots overlapping
> +this range with -EINVAL. The reservation does not overlap smaller
> +IPA spaces.

[Severity: Medium]
Does KVM_CAP_ARM_VM_IPA_SIZE actually stay capped at 48 bits on FEAT_LPA2
hosts running in PVM mode?

CONFIG_KVM_PVM requires 4 KiB pages and 48-bit VAs, which leaves
CONFIG_ARM64_LPA2 disabled, but ARM64_HAS_LPA2 is still enabled on any
4 KiB host CPU advertising 4K LPA2 at Stage-1 and Stage-2.  Because
kvm_lpa2_is_enabled() wraps system_supports_lpa2(), kvm_set_ipa_limit()
in arch/arm64/kvm/reset.c does not clamp parange to 48 bits:

arch/arm64/kvm/reset.c:kvm_set_ipa_limit() {
    ...
	if (!kvm_lpa2_is_enabled() && PAGE_SIZE !=3D SZ_64K)
		parange =3D min(parange, (unsigned int)ID_AA64MMFR0_EL1_PARANGE_48);
    ...
}

On a 52-bit FEAT_LPA2 host, KVM_CAP_ARM_VM_IPA_SIZE reports 52 and
kvm_init_ipa_range() allows creating 49..52-bit IPA VMs, even though PVM
shadow Stage-1 tables are fixed at 48 bits and
kvm_arch_prepare_memory_region() rejects all memslots above
0xff8000000000.  Should kvm_set_ipa_limit() cap parange to
ID_AA64MMFR0_EL1_PARANGE_48 when is_pvm_mode() is true?

[ ... ]

> diff --git a/arch/arm64/include/asm/kvm_pgtable.h b/arch/arm64/include/as=
m/kvm_pgtable.h
> index d2ab7ee914a67..3e0068a137354 100644
> --- a/arch/arm64/include/asm/kvm_pgtable.h
> +++ b/arch/arm64/include/asm/kvm_pgtable.h
> @@ -198,24 +198,6 @@ static inline bool kvm_level_supports_block_mapping(=
s8 level)
>  	return level >=3D KVM_PGTABLE_MIN_BLOCK_LEVEL;
>  }
> =20
> -static inline u32 kvm_supported_block_sizes(void)

[Severity: High]
Can kvm_lpa2_is_enabled() in this header corrupt decoded physical addresses
for PVM shadow leaf PTEs on FEAT_LPA2 hosts?

With CONFIG_KVM_PVM depending on ARM64_4K_PAGES && ARM64_VA_BITS_48, the
host EL1 kernel runs with TCR_EL1.DS =3D=3D 0, so Stage-1 leaf PTE bits [9:=
8]
hold SH[1:0] and pvm_s1_set_prot_attr() unconditionally writes 0b11
(KVM_PTE_LEAF_ATTR_LO_S1_SH_IS) there:

arch/arm64/kvm/hyp/pgtable.c:pvm_s1_set_prot_attr() {
    ...
	attr |=3D FIELD_PREP(KVM_PTE_LEAF_ATTR_LO_S1_SH,
			   KVM_PTE_LEAF_ATTR_LO_S1_SH_IS);
    ...
}

However, kvm_lpa2_is_enabled() still returns true on a 4 KiB FEAT_LPA2
CPU, causing kvm_pte_to_phys() to extract bits [9:8] via
KVM_PTE_ADDR_51_50_LPA2 and OR 3ULL << 50 into every decoded address.
This makes pvm_clean_dcache() fail pfn_is_map_memory() and skip data cache
maintenance, and causes stage2_map_walker_try_leaf() to pass a corrupted
kernel VA from kvm_pte_follow() into invalidate_icache_guest_page(),
faulting the host kernel on CPUs without IDC/DIC when executing guest code.

[ ... ]

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 980f0eb3e8ecb..89e6d0eed343d 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -135,6 +135,20 @@ int kvm_arch_vcpu_should_kick(struct kvm_vcpu *vcpu)
>  	return kvm_vcpu_exiting_guest_mode(vcpu) =3D=3D IN_GUEST_MODE;
>  }
> =20
> +static u32 kvm_supported_block_sizes(void)
> +{
> +	s8 level =3D KVM_PGTABLE_MIN_BLOCK_LEVEL;
> +	u32 r =3D 0;
> +
> +	if (is_pvm_mode())
> +		return BIT(PAGE_SHIFT);
> +
> +	for (; level <=3D KVM_PGTABLE_LAST_LEVEL; level++)
> +		r |=3D BIT(kvm_granule_shift(level));
> +
> +	return r;
> +}

[ ... ]

> @@ -186,7 +200,8 @@ int kvm_vm_ioctl_enable_cap(struct kvm *kvm,
>  		if (kvm_are_all_memslots_empty(kvm)) {
>  			u64 new_cap =3D cap->args[0];
> =20
> -			if (!new_cap || kvm_is_block_size_supported(new_cap)) {
> +			if (!new_cap || (is_power_of_2(new_cap) &&
> +					 (new_cap & kvm_supported_block_sizes()))) {
>  				r =3D 0;
>  				kvm->arch.mmu.split_page_chunk_size =3D new_cap;
>  			}

[Severity: Medium]
If userspace enables KVM_CAP_ARM_EAGER_SPLIT_CHUNK_SIZE with the
advertised PAGE_SIZE in PVM mode, will kvm_mmu_split_huge_pages() walk
every 4 KiB page unnecessarily when dirty logging is enabled?

PVM never installs block mappings, yet kvm_mmu_split_huge_pages() only
returns early when chunk_size =3D=3D 0.  With split_page_chunk_size set to
PAGE_SIZE, enabling KVM_MEM_LOG_DIRTY_PAGES allocates two unused pages in
split_page_cache and calls kvm_pgtable_stage2_split() -- doing a
root-level walk and a dsb(ishst) -- once per 4 KiB page across the whole
memslot under write_lock(&kvm->mmu_lock).  Returning early in
kvm_mmu_split_huge_pages() when is_pvm_mode() or chunk_size <=3D PAGE_SIZE
would avoid that overhead.

[ ... ]

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index fc97f6d470fbc..64c89f51e3879 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -3213,6 +3213,11 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
>  	 * Prevent userspace from creating a memory region outside of the IPA
>  	 * space addressable by the KVM guest IPA space.
>  	 */
> +	if (is_pvm_mode() &&
> +	    (new->base_gfn + new->npages > (PVM_SHADOW_S1_KERNEL_BASE >> PAGE_S=
HIFT) ||
> +	     kvm_slot_has_gmem(new)))
> +		return -EINVAL;
> +
>  	if ((new->base_gfn + new->npages) > (kvm_phys_size(&kvm->arch.mmu) >> P=
AGE_SHIFT))
>  		return -EFAULT;

[Severity: Medium]
Does placing the PVM_SHADOW_S1_KERNEL_BASE check before the
kvm_phys_size() check shadow the -EFAULT return for out-of-range memslots?

On a 48-bit IPA VM, PVM_SHADOW_S1_KERNEL_BASE is below kvm_phys_size(), so
the -EFAULT check becomes unreachable.  On a smaller IPA VM such as the
default 40-bit IPA, a memslot ending above 0xff8000000000 returns -EINVAL
instead of -EFAULT, contradicting Documentation/virt/kvm/api.rst where the
reservation is described as not affecting smaller IPA spaces.  Checking
kvm_phys_size() first keeps -EFAULT for slots outside the VM's IPA space
and restricts -EINVAL to slots overlapping the reserved 512 GiB window.

[ ... ]

> diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
> index 7f6774c85f88b..a8b3d2c51e988 100644
> --- a/virt/kvm/kvm_main.c
> +++ b/virt/kvm/kvm_main.c

[ ... ]

> @@ -5491,6 +5493,11 @@ static long kvm_vm_ioctl(struct file *filp,
>  	case KVM_CREATE_GUEST_MEMFD: {
>  		struct kvm_create_guest_memfd guest_memfd;
> =20
> +		if (!kvm_arch_guest_memfd_supported()) {
> +			r =3D -EOPNOTSUPP;
> +			goto out;
> +		}
> +
>  		r =3D -EFAULT;
>  		if (copy_from_user(&guest_memfd, argp, sizeof(guest_memfd)))
>  			goto out;

[Severity: Medium]
Should check_memory_region_flags() in virt/kvm/kvm_main.c also gate
KVM_MEM_GUEST_MEMFD on kvm_arch_guest_memfd_supported()?

Right now check_memory_region_flags() adds KVM_MEM_GUEST_MEMFD to
valid_flags whenever CONFIG_KVM_GUEST_MEMFD is enabled.  In PVM mode,
KVM_SET_USER_MEMORY_REGION2 with KVM_MEM_GUEST_MEMFD on KVM_MR_CREATE
reaches kvm_gmem_prepare_memory_region() and returns -EBADF for a closed
or invalid fd instead of -EINVAL, and KVM_MR_DELETE on a regular memslot
succeeds despite the unsupported flag.

Because KVM_CREATE_GUEST_MEMFD is blocked and
kvm_gmem_prepare_memory_region() fails before kvm_set_memslot(), the
kvm_slot_has_gmem(new) check added to kvm_arch_prepare_memory_region() is
also unreachable.  Gating valid_flags |=3D KVM_MEM_GUEST_MEMFD on
kvm_arch_guest_memfd_supported() handles this consistently in generic code
and removes the need for the arch check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D64
