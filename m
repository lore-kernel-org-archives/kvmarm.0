Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001413;
	b=J5FwVAV/JDIqyw4MtbTro5HVyRae5baPMYx6MJ1FjY9SnqhFWmXsq4FXCKL+/FriR9PR
	 NNUeiQNhUDjuQmVD3NPTSSpCPTmqC3KyGWBxGTpledpfb6FJHsqfOEcsH1Ly9d4qdNPoJ
	 k7K1DJQ1ltbTg4MiZOl1jISXsLms8tGMbvbqbfTyI9bvINwlPVzcaxUw3szECmOenS+jH
	 Rm5RrB50dLoEbFtNMj0Pm0XAQ5k6tLGpCE7e4mYfFnm6UuUqJbr/klUNY1yuKKaj9/toA
	 jIyfo1I7mm4taWzQOGaiaZl9smsHg1H/0vKgcUjN2Tba7lPdrI3hCZLVtFs1OV6lfPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Oui6bd1OJlr97bykfhR+nKLyAz35ynpauZeXZtd/LXM=;
	b=psKlqWMB6dLMXpuZC57Fe2gCDNqQ0lBkt+jjbll9vKxNF6ceGqjb/BHRYOPznCfnMZQk
	 VAlhpG2nRxmcOSQa+DtkgqxbkGaSeKqk6woWisFh1jEalAmi6F9m6nwIut2q26GNW/gGH
	 WQBx79UFvdxtxooShUEeDosFVdaUCDH/kzInr2PYMZ9mzNTxsBtDbTQ+s8Oe/39aMMvZ1
	 ccmy3vJdzt5lXJwjMmCT7WB6z2zQxy3aYm4OB+sJEHBJc7gvqch+rW/maYDqYTSIconF+
	 JcLzsIdPttFseXnfXUeuCJTSigUHr/WuwafzgJwRj1LMC7z9bXT1gt8jWVsXrQXAYxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FndLZhj2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09D6606A31A;
	Wed, 23 Dec 2026 04:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FndLZhj2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B15C1F000D9;
	Wed, 23 Dec 2026 04:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001412;
	bh=Oui6bd1OJlr97bykfhR+nKLyAz35ynpauZeXZtd/LXM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FndLZhj2wuUw6yxPqLXm0n9R3L3AhWq5k7NbuYVckXwUF8tRTjKMDcIsUaV7yGqa9
	 quC/whBwBIhOvkVI25dJzvfitN9kI1lrPbmgD6KAdDaJZEiVs0wkmdannjOH8tgZZy
	 wjuE8dyHM8q/jhkkukwBiA5nr0ITe4phKsF3ZuMWZ/qXaNJURzOugsdyrbVJXGQbci
	 R73tn0OCxg+jzvmAbylP8aVveZMvJ5+HJruIUxdTrO5NqM64Y9YI3I97JsUkm/3YIj
	 72G4RHvs81q7hkXcEFHxFgzVvz6L/fwKgCJwUMXcZiaV5bnyMbmaZeNenmktJDotAX
	 4MIhEzangwdIg==
Message-ID: <sashiko-outbox-285530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 67/86] KVM: arm64: pvm: Enable PVM on compatible EL1
 hosts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-68-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-68-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:50:12 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] KVM: arm64: kvm_supports_cacheable_pfnmap() allows PFNMAP in
  PVM mode
- [High] KVM: arm64: PVM leaf PA corruption and CMO crash when
  ARM64_HAS_LPA2 is set
- [Medium] KVM: arm64: kvm_hyp_trace_init() runs in PVM mode without EL2
  or hyp_pgtable
- [Medium] KVM: arm64: kvm_set_ipa_limit() fails to cap PVM IPA limit to
  48 bits
- [Medium] KVM: arm64: PVM guest entry/exit does not save, clear, or
  restore PMUSERENR_EL0
- [Medium] KVM: arm64: PVM does not reject FEAT_GCS hosts or switch
  GCSCRE0_EL1/GCSPR_EL0
- [Medium] KVM: arm64: kvm_arm_init_pvm() does not reject hosts with
  KPTI enabled
- [Medium] KVM: arm64: kvm_arm_init_pvm() misses per-CPU and late-CPU
  checks for FEAT_S1PIE
- [Low] KVM: arm64: CONFIG_KVM_PVM lacks CONFIG_ARM64_E0PD for late CPU
  hotplug
- [Low] KVM: arm64: kvm_arm_init_pvm() does not reject mismatched
  EL2/EL1 CPU boot modes
--

commit cfafd4e85a8ab60e56c9bf76b0f143ae41d28031
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Enable PVM on compatible EL1 hosts

This commit wires up kvm-arm.mode=3Dpvm initialization on compatible EL1
hosts, validates host requirements before enabling the PVM static key,
and documents host and guest configuration.

> diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
> index 03f671b9e6d17..499995029f203 100644
> --- a/arch/arm64/kvm/Kconfig
> +++ b/arch/arm64/kvm/Kconfig
> @@ -45,11 +45,17 @@ config KVM_PVM
>  	bool "Software virtualization without EL2"
>  	depends on ARM64_4K_PAGES && ARM64_VA_BITS_48

[Severity: Low]
Should CONFIG_KVM_PVM select or depend on CONFIG_ARM64_E0PD?

When CONFIG_ARM64_E0PD is disabled, the ARM64_HAS_E0PD system capability
entry in arch/arm64/kernel/cpufeature.c is compiled out.  Because
ID_AA64MMFR2_EL1.E0PD is FTR_NONSTRICT and kvm_arm_init_pvm() only checks
the sanitised register once at init time, a late-hotplugged CPU without
FEAT_E0PD will be accepted and run PVM guests with TCR_EL1.E0PD1 treated
as RES0.

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 4a99546f5dcbf..a33218d29e080 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c

[ ... ]

> -	if (!in_hyp_mode) {
> +	if (!in_hyp_mode && !is_pvm_mode()) {
>  		err =3D init_hyp_mode();
>  		if (err)
>  			goto out_err;

[Severity: Medium]
Can init_subsystems() safely call kvm_hyp_trace_init() when init_hyp_mode()
was skipped in PVM mode?

When CONFIG_NVHE_EL2_TRACING is enabled, kvm_hyp_trace_init() only returns
early for is_kernel_in_hyp_mode() and does not check is_pvm_mode().  On a
host with a read_cntvct_el0 timer erratum workaround this returns
-EOPNOTSUPP and aborts PVM initialization.

Otherwise it registers the nVHE hypervisor tracefs callbacks even though
hyp_pgtable is NULL and no EL2 hypervisor is installed.  Loading the trace
buffer via tracefs calls hyp_trace_load() -> __create_hyp_mappings() ->
kvm_pgtable_hyp_map(), which triggers a NULL pointer dereference on
hyp_pgtable in _kvm_pgtable_walk(), and other callbacks issue nVHE HVC
calls.  Returning 0 early for is_pvm_mode() in kvm_hyp_trace_init() avoids
both paths.

> diff --git a/arch/arm64/kvm/pvm/pvm.c b/arch/arm64/kvm/pvm/pvm.c
> index dd505a2d8381f..b89b4d14f2249 100644
> --- a/arch/arm64/kvm/pvm/pvm.c
> +++ b/arch/arm64/kvm/pvm/pvm.c

[ ... ]

> +	if (is_hyp_mode_available()) {
> +		kvm_err("PVM: not supported when EL2 is available\n");
> +		return;
> +	}

[Severity: Low]
Should this also reject is_hyp_mode_mismatched() (or
is_kernel_in_hyp_mode())?

is_hyp_mode_available() is only true when all CPUs booted in EL2, so on a
system where CPUs started in inconsistent EL2/EL1 modes this check passes
and PVM initializes with mixed EL1 and EL2 CPUs instead of refusing to
start.

[ ... ]

> +	mmfr2 =3D read_sanitised_ftr_reg(SYS_ID_AA64MMFR2_EL1);
> +	if (!cpuid_feature_extract_unsigned_field(mmfr2, ID_AA64MMFR2_EL1_E0PD_=
SHIFT)) {
> +		kvm_err("PVM: FEAT_E0PD is required for the guest kernel window\n");
> +		return;
> +	}

[Severity: High]
Does PVM corrupt shadow leaf physical addresses and crash the host when
ARM64_HAS_LPA2 is enabled?

CONFIG_KVM_PVM forces CONFIG_ARM64_LPA2=3Dn, so the host uses 48-bit
non-LPA2 stage-1 descriptors.  However, has_lpa2() in
arch/arm64/kernel/cpufeature.c still enables ARM64_HAS_LPA2 whenever
ID_AA64MMFR0_EL1 advertises 4K LPA2 at stage-1 and stage-2, making
kvm_lpa2_is_enabled() return true.

pvm_s1_set_prot_attr() unconditionally sets KVM_PTE_LEAF_ATTR_LO_S1_SH_IS
(0b11) in PTE bits [9:8], which kvm_pte_to_phys() decodes as OA[51:50]
when kvm_lpa2_is_enabled() is true, ORing 0x000c000000000000 into every
decoded leaf PA:

arch/arm64/include/asm/kvm_pgtable.h:kvm_pte_to_phys() {
	if (kvm_lpa2_is_enabled()) {
		pa =3D pte & KVM_PTE_ADDR_MASK_LPA2;
		pa |=3D FIELD_GET(KVM_PTE_ADDR_51_50_LPA2, pte) << 50;
	} else {
...
}

In stage2_map_walker_try_leaf(), pvm_clean_dcache() then skips D-cache
maintenance because pfn_is_map_memory() returns false for the corrupted
PFN, and mm_ops->icache_inval_pou() passes an unmapped linear address to
invalidate_icache_guest_page(), causing a host kernel data abort on the
first executable guest page fault.

[Severity: Medium]
Should kvm_arm_init_pvm() reject hosts where arm64_kernel_unmapped_at_el0()
is enabled?

pvm_copy_host_pgd() copies all host kernel TTBR1 mappings into the guest
TTBR1 root protected only by hierarchical table permissions, and
__pvm_load_stage1() clears TCR_E0PD1 whenever the guest runs in virtual
EL1.  On a KPTI-enabled host, untrusted guest code running at physical EL0
in virtual EL1 therefore executes with the full host kernel mapped in
TTBR1_EL1 and kernel-mapped PVM vectors in VBAR_EL1, bypassing host KPTI.

> +	mmfr3 =3D read_sanitised_ftr_reg(SYS_ID_AA64MMFR3_EL1);
> +	if (cpuid_feature_extract_unsigned_field(mmfr3, ID_AA64MMFR3_EL1_S1PIE_=
SHIFT)) {
> +		kvm_err("PVM: FEAT_S1PIE hosts are not supported\n");
> +		return;
> +	}
> +
> +	if (cpuid_feature_extract_unsigned_field(mmfr3, ID_AA64MMFR3_EL1_S1POE_=
SHIFT)) {
> +		kvm_err("PVM: FEAT_S1POE hosts are not supported\n");
> +		return;
> +	}

[Severity: Medium]
Is checking the sanitised ID_AA64MMFR3_EL1 register enough to rule out
FEAT_S1PIE on secondary or late-onlined CPUs?

ID_AA64MMFR3_EL1.S1PIE is FTR_NONSTRICT and FTR_LOWER_SAFE, and
ARM64_HAS_S1PIE is an ARM64_CPUCAP_BOOT_CPU_FEATURE.  If CPU 0 lacks
FEAT_S1PIE, the sanitised field is 0 and a secondary or late-hotplugged
CPU with FEAT_S1PIE is still allowed online, where __cpu_setup enables
TCR2_EL1.PIE from that CPU's raw ID_AA64MMFR3_EL1.  A PVM guest scheduled
onto that CPU then runs with hierarchical table permissions disabled and
direct shadow PTE permissions misinterpreted as PIE indices.

[Severity: Medium]
Does kvm_arm_init_pvm() also need to reject FEAT_GCS hosts, or switch
GCSCRE0_EL1 and GCSPR_EL0 on guest entry and exit?

ARM64_HAS_GCS only checks ID_AA64PFR1_EL1.GCS without requiring S1PIE, and
cpu_enable_gcs() sets GCSCRE0_EL1_nTR on every CPU while gcs_set_el0_mode()
leaves the host VMM's GCS controls active across KVM_RUN.  Because
__sysreg_save_host_state_pvm() does not save or clear SYS_GCSCRE0_EL1 or
SYS_GCSPR_EL0, a PVM guest running at physical EL0 can read the host VMM's
shadow stack pointer and, if the VMM uses GCS, run with its GCS controls
active or corrupt its SYS_GCSPR_EL0.

[ ... ]

> +	if (kvm_pvm_is_configured())
> +		static_branch_enable(&kvm_pvm_is_available);

[Severity: High]
Once kvm_pvm_is_available is enabled, does kvm_supports_cacheable_pfnmap()
incorrectly advertise KVM_CAP_ARM_CACHEABLE_PFNMAP_SUPPORTED in PVM mode?

kvm_supports_cacheable_pfnmap() checks only ARM64_HAS_STAGE2_FWB and
ARM64_HAS_CACHE_DIC, both of which are read from EL1 ID registers and can
be true on an EL1 PVM host.  If userspace attaches a cacheable non-RAM
VM_PFNMAP memslot, kvm_s2_fault_compute_prot() sets KVM_PGTABLE_PROT_X,
causing stage2_map_walker_try_leaf() to call
invalidate_icache_guest_page(__va(phys), granule).

On CPUs without ARM64_HAS_CACHE_IDC, invalidate_icache_guest_page() then
runs dcache_clean_pou() on __va(phys), which has no linear mapping for
non-map-memory PFNs and triggers a host kernel data abort.  Even with IDC,
PVM has no hardware stage-2 FWB to override guest Non-Cacheable or Device
stage-1 aliases while pvm_clean_dcache() skips CMOs for !pfn_is_map_memory()
PFNs.  Gating kvm_supports_cacheable_pfnmap() on !is_pvm_mode() prevents
both issues.

[Severity: Medium]
When PVM mode is active, does guest entry leave the host's PMUSERENR_EL0
enabled for the guest?

Because has_vhe() is false in PVM mode, kvm_set_pmuserenr() returns false
and drivers/perf/arm_pmuv3.c writes hardware PMUSERENR_EL0 directly when
host EL0 perf access is active.  Neither __activate_traps() nor
__sysreg_save_host_state_pvm() saves, clears, or restores PMUSERENR_EL0,
allowing an untrusted PVM guest at physical EL0 to read host PMU event and
cycle counters despite PMU virtualization being hidden from the guest.

> diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
> index 10eb7249aa9e8..bedd0f01f3ed5 100644
> --- a/arch/arm64/kvm/reset.c
> +++ b/arch/arm64/kvm/reset.c
> @@ -245,6 +245,10 @@ int __init kvm_set_ipa_limit(void)
>  	if (!kvm_lpa2_is_enabled() && PAGE_SIZE !=3D SZ_64K)
>  		parange =3D min(parange, (unsigned int)ID_AA64MMFR0_EL1_PARANGE_48);
> =20
> +	/* PVM uses stage-1 shadow tables and never installs a stage-2 root. */
> +	if (is_pvm_mode())
> +		goto set_limit;

[Severity: Medium]
Should kvm_set_ipa_limit() cap parange to 48 bits in PVM mode even when
kvm_lpa2_is_enabled() is true?

On a 4K VA48 host advertising 52-bit PARange and 4K LPA2,
kvm_lpa2_is_enabled() is true so the clamp above is skipped and
kvm_ipa_limit becomes 52.  KVM_CAP_ARM_VM_IPA_SIZE and
kvm_init_ipa_range() then advertise and accept 52-bit IPA VMs even though
PVM enforces a 48-bit IPA ceiling everywhere else.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D67
