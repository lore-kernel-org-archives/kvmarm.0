Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273654;
	b=42Te+I6vDTL13z6+N1JZw9VELHcxucWGWu2n4eLX1sT3KouQMDx2Hdzvyyu1/UKqYyOa
	 Heayn8vOikMadDzhgMxaqAh364AN4r2cTu+fJJcjDhDyTbuTU7bXIrJmAlH1/8546aCYt
	 jOmjAgmxwJ2P1R3WJ73LecjHmNDDc4dtF1HuNASgOIjBs75VYOvZjyDM4PqkTOIjZSWxv
	 /EOyPCTFhLMa0xsgFga/RmpBGFDt/5I76MkSo28Rn+bWgU29b81k3bYGnCOX/PoWAVsEn
	 /WdBqnyighKSA16//a7uyhaw4NhTo+IkmR8jH7FqdgbsN/+5cPFIdAcSQy9MupR6Y8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273654;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xL0FLMW5huGinXjT1mxcCziwuG/xgxB2M/Aa1LkhfZc=;
	b=mWdrnpxRQ5A9yeRorRpnS0qJcDpQw7irBicDnQibpdNVqxk9v0Yz3l+NlLg8E7QfiY3M
	 XoadtFKYhHK1eRg1nDqp/x6tPbsbG9o2ZKQ9O7UByU7mKLtx9g9NhQLwMTNBjtJOuTg/R
	 YZLxCv/fnDmzqmcGk31hExF8gLzlWkwewgaoul+6Q0kznVXDKtSnIq5HQsEALR+ZEbwRI
	 A/RKXxbxB7JMeTPsBBYU4aSk9y5qn80QQbJgUIa7065C1aHQxwYD4pyBDDHxA6vzswhMz
	 GIICO4XuW+IfnA+ou0s7HuS5oz8pmr7+ZmRBFTrB4Kjjmp7ZUvWUeiTSflpH3EaDO2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hV6495ak;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E11B606A31A;
	Sat, 26 Dec 2026 08:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hV6495ak
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0E2B1F000D9;
	Sat, 26 Dec 2026 08:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273653;
	bh=xL0FLMW5huGinXjT1mxcCziwuG/xgxB2M/Aa1LkhfZc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hV6495ak+gH61FAUtoSnsnD1AP3yUILfQ7VWjMpzZhO82MvJMqivCOs4nMLYWv3x2
	 my1KXSSAu0PzsDo0LUYz863pwBXnB9vBaHEyhBfI3PvTjI6klydyDIdCde/wLpHtq2
	 aSLoQHXYFL6k83vC0ZWxvDfoVy2ywjKoLwFp4/y3fGrFhheLleQAXyM5zvxehT1ypt
	 Q4lxR12c6V402IHheDNYB2TlnMZFtt7iiMkci6bXGoyfcJsMrGkMGCmTGxFMRIbwse
	 KTE0+YTOPyxdOG1U7AQWrYI9XJrHQuMPlsfuULYsN0+zxvEa/REg2O8gVmErOLpqRS
	 0K6uvle/5lt+Q==
Message-ID: <sashiko-outbox-288743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 10/13] KVM: arm64: Derive the VM hardware dirty mode
 from dirty logging
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Zheng" <zhengtian10@huawei.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261226080223.1666764-11-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
 <20261226080223.1666764-11-zhengtian10@huawei.com>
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
Date: Sat, 26 Dec 2026 08:27:33 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Critical] KVM: arm64: TLB flush loads VTCR_EL2.HDBSS before
  SYS_HDBSSBR_EL2
- [High] KVM: arm64: missing release/acquire barriers publishing
  hdbss_pg and vtcr
- [High] KVM: arm64: remote hdbss_pg publish exposes stale
  SYS_HDBSSPROD_EL2
- [Medium] KVM: arm64: HDBSS buffer allocated too early in
  __kvm_vcpu_set_target()
- [Medium] KVM: arm64: kvm_cpu_dirty_log_size() mischecks NV and HAFDBS
  gates
- [Medium] KVM: arm64: unlocked kvm_has_nv() races with
  __kvm_vcpu_set_target()
- [Medium] KVM: arm64: repeated HDBSS alloc stalls and IPIs after
  allocation failure
- [Medium] KVM: arm64: wp before eager split strips DBM and defeats
  HDBSS on huge pages
- [Low] KVM: arm64: kvm_supports_hdbss() omits kvm_supports_hafdbs()
  check
- [Low] KVM: arm64: __free_pages() serialized under config_lock on HDBSS
  disarm
- [Low] KVM: arm64: deferred HDBSS free retains buffers on non-running
  vCPUs
- [Low] KVM: arm64: unmarked mmu->vtcr reads race with WRITE_ONCE on
  stage-2 faults
--

commit facc808993c914d1e7550e4b1beb2e75c18a7171
Author: Tian Zheng <zhengtian10@huawei.com>

KVM: arm64: Derive the VM hardware dirty mode from dirty logging

This commit adds kvm_arch_update_hw_dirty_mode() to enable VTCR_EL2.HD and
VTCR_EL2.HDBSS only while dirty logging is active on a VHE, non-nested VM,
allocating per-vCPU HDBSS buffers before arming and freeing them in
kvm_handle_reload_stage2() on disarm.  It also factors kvm_has_nv() out of
vcpu_has_nv() and gates kvm_cpu_dirty_log_size() on kvm_supports_hdbss().

Link: https://lore.kernel.org/all/20260901171558.2674031-6-leo.bras@arm.com/

> diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kv=
m_mmu.h
> index 69de28228c7fc..f0caa5ecc0f52 100644
> --- a/arch/arm64/include/asm/kvm_mmu.h
> +++ b/arch/arm64/include/asm/kvm_mmu.h
> @@ -332,7 +332,7 @@ static __always_inline u64 kvm_get_vttbr(struct kvm_s=
2_mmu *mmu)
>   */
>  static __always_inline void __load_stage2(struct kvm_s2_mmu *mmu)
>  {
> -	write_sysreg(mmu->vtcr, vtcr_el2);
> +	write_sysreg(READ_ONCE(mmu->vtcr), vtcr_el2);
>  	write_sysreg(kvm_get_vttbr(mmu), vttbr_el2);

[Severity: High]
Are plain READ_ONCE() and WRITE_ONCE() sufficient to order hdbss_pg and
mmu->vtcr publication on arm64?

CPU0                              CPU1
kvm_arch_update_hw_dirty_mode()
  kvm_arm_vcpu_alloc_hdbss()
    hdbssbr_el2 =3D ...
    WRITE_ONCE(hdbss_pg, pg)
  WRITE_ONCE(mmu->vtcr, ...HDBSS)
                                  kvm_vcpu_load_vhe()
                                    __load_stage2()
                                      READ_ONCE(mmu->vtcr) -> HDBSS=3D1
                                    __load_hdbss()
                                      READ_ONCE(hdbss_pg) -> NULL
                                  enter guest  <-- HDBSS writes stale PA
  kvm_make_all_cpus_request(...)

In kvm_arm_vcpu_alloc_hdbss() and kvm_arch_update_hw_dirty_mode(), hdbss_pg
and mmu->vtcr are published with plain WRITE_ONCE(), and __load_stage2() and
__load_hdbss() read them with plain READ_ONCE().  On arm64, a control
dependency after READ_ONCE(hdbss_pg) does not order the subsequent loads of
hdbssbr_el2 and hdbssprod_el2, nor is hdbss_pg ordered before mmu->vtcr.

A vCPU scheduled in before kvm_make_all_cpus_request() can enter guest mode
with VTCR_EL2.HDBSS=3D1 while SYS_HDBSSBR_EL2 holds zero or a stale physical
address, letting hardware write 8-byte dirty entries to arbitrary physical
memory.  Pairing smp_store_release() on hdbss_pg and mmu->vtcr with
smp_load_acquire() in __load_stage2() and __load_hdbss() closes the ordering
gap.

[ ... ]

> @@ -402,6 +402,13 @@ static inline bool kvm_supports_cacheable_pfnmap(voi=
d)
>  	       cpus_have_final_cap(ARM64_HAS_CACHE_DIC);
>  }
> =20
> +static inline bool kvm_supports_hdbss(struct kvm *kvm)
> +{
> +	return system_supports_hdbss() && !kvm_has_nv(kvm);
> +}
> +
> +void kvm_arch_update_hw_dirty_mode(struct kvm *kvm);

[Severity: Low]
Should kvm_supports_hdbss() also check kvm_supports_hafdbs()?

kvm_arch_update_hw_dirty_mode() returns early when !kvm_supports_hafdbs(),
but ARM64_HAS_HDBSS is registered outside CONFIG_ARM64_HW_AFDBM and does not
check ARM64_HW_DBM or ARM64_WORKAROUND_AMPERE_AC03_CPU_38.  On an
HDBSS-capable VHE host with hardware DBM disabled, kvm_cpu_dirty_log_size()
still reserves up to half of every vCPU dirty ring even though HDBSS can
never be armed.

[ ... ]

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 230485056b758..e3346221457c 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -1274,7 +1274,16 @@ static void kvm_handle_reload_stage2(struct kvm_vc=
pu *vcpu)
> =20
>  	local_irq_save(flags);
>  	__load_stage2(vcpu->arch.hw_mmu);
> +	__load_hdbss(vcpu);
>  	local_irq_restore(flags);
> +
> +	if (READ_ONCE(vcpu->arch.hdbss.hdbss_pg) &&
> +	    !kvm_hdbss_enabled(vcpu->kvm)) {
> +		mutex_lock(&vcpu->kvm->arch.config_lock);
> +		if (!kvm_hdbss_enabled(vcpu->kvm))
> +			kvm_arm_vcpu_free_hdbss(vcpu);
> +		mutex_unlock(&vcpu->kvm->arch.config_lock);
> +	}
>  }

[Severity: Low]
Should kvm_arm_vcpu_free_hdbss() detach hdbss_pg under config_lock and call
__free_pages() after dropping the mutex?

On disarm, kvm_arch_update_hw_dirty_mode() broadcasts KVM_REQ_RELOAD_STAGE2
while holding config_lock, so all kicked vCPUs queue on config_lock here and
serialize their __free_pages() calls under the VM-wide mutex, extending the
pause and stalling unrelated config_lock callers on large VMs.

[ ... ]

> @@ -1909,6 +1918,9 @@ static int __kvm_vcpu_set_target(struct kvm_vcpu *v=
cpu,
>  	/* Now we know what it is, we can reset it. */
>  	kvm_reset_vcpu(vcpu);
> =20
> +	/* Keep HDBSS off for nested. */
> +	kvm_arch_update_hw_dirty_mode(kvm);
> +
>  	set_bit(KVM_ARCH_FLAG_VCPU_FEATURES_CONFIGURED, &kvm->arch.flags);
>  	vcpu_set_flag(vcpu, VCPU_INITIALIZED);
>  	ret =3D 0;

[Severity: Medium]
Does __kvm_vcpu_set_target() allocate the HDBSS buffer too early?

Earlier in __kvm_vcpu_set_target(), kvm_arm_vcpu_alloc_hdbss() runs before
vcpu_features is copied, before kvm_setup_vcpu() succeeds, and before
kvm_arch_update_hw_dirty_mode() disarms HDBSS for nested VMs.  If dirty
logging is enabled on a memslot before KVM_ARM_VCPU_INIT for a nested VM,
this allocates a contiguous high-order buffer right before disarming HDBSS,
which can fail KVM_ARM_VCPU_INIT with -ENOMEM under memory pressure.

Also, if kvm_setup_vcpu() fails, the error path jumps to out_unlock without
freeing that buffer, leaving high-order pages pinned on an uninitialized
vCPU until kvm_arm_vcpu_destroy().  Moving the kvm_hdbss_enabled()
allocation after kvm_setup_vcpu() and kvm_arch_update_hw_dirty_mode() avoids
both problems.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index b3edec08c42b4..8b10f66025152 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -2760,6 +2760,61 @@ int __init kvm_mmu_init(u32 hyp_va_bits)
>  	return err;
>  }
> =20
> +void kvm_arch_update_hw_dirty_mode(struct kvm *kvm)
> +{
> +	unsigned long cur, target, vtcr;
> +	bool logging =3D atomic_read(&kvm->nr_memslots_dirty_logging) !=3D 0;
> +
> +	lockdep_assert_held(&kvm->arch.config_lock);
> +
> +	if (!kvm_supports_hafdbs())
> +		return;
> +
> +	if (logging && kvm_supports_hdbss(kvm))
> +		target =3D VTCR_EL2_HD | VTCR_EL2_HA | VTCR_EL2_HDBSS;
> +	else
> +		target =3D VTCR_EL2_HA;
> +
> +	vtcr =3D READ_ONCE(kvm->arch.mmu.vtcr);
> +	cur =3D vtcr & (VTCR_EL2_HD | VTCR_EL2_HA | VTCR_EL2_HDBSS);
> +	if (cur =3D=3D target)
> +		return;
> +
> +	if (target & VTCR_EL2_HDBSS) {
> +		struct kvm_vcpu *vcpu;
> +		unsigned long i;
> +		int err =3D 0;
> +
> +		kvm_for_each_vcpu(i, vcpu, kvm) {
> +			err =3D kvm_arm_vcpu_alloc_hdbss(vcpu);
> +			if (err)
> +				break;
> +		}

[Severity: High]
Can publishing vcpu->arch.hdbss.hdbss_pg remotely for already-loaded vCPUs
expose stale hardware SYS_HDBSSPROD_EL2 before __load_hdbss() runs?

CPU0                              CPU1 (vCPU loaded, hdbss_pg =3D=3D NULL)
kvm_arch_update_hw_dirty_mode()
  kvm_arm_vcpu_alloc_hdbss(vcpu)
    hdbssprod_el2 =3D offset
    WRITE_ONCE(hdbss_pg, pg)
                                  VM exit / preempt (before RELOAD)
                                  kvm_flush_hdbss_buffer()
                                    reads stale SYS_HDBSSPROD_EL2
                                      <-- OOB read if INDEX > buf entries
                                  kvm_vcpu_put_vhe()
                                    hdbssprod_el2 =3D read_sysreg_s(...)
                                      <-- clobbers offset with stale reg

While HDBSS is disabled, __load_hdbss() returns early without writing
SYS_HDBSSPROD_EL2, so the CPU retains its uninitialized reset value or
another vCPU's value.  Once hdbss_pg is published remotely,
kvm_flush_hdbss_buffer() (which runs on VM exit before check_vcpu_requests()
processes KVM_REQ_RELOAD_STAGE2) reads the unloaded SYS_HDBSSPROD_EL2
without bounding curr_idx by the buffer entry count, allowing an
out-of-bounds read past hdbss_pg and preserving stale FSC bits.

If the vCPU is preempted or put before __load_hdbss() executes,
kvm_vcpu_put_vhe() also overwrites vcpu->arch.hdbss.hdbssprod_el2 with the
stale hardware register.  On a small-dirty-ring VM with a non-zero
hdbss_prod_offset, saving INDEX=3D0 causes hardware to log entries below
hdbss_prod_offset where kvm_flush_hdbss_buffer() never scans, silently
dropping dirty pages.

> +		if (err) {
> +			pr_warn_once("kvm: HDBSS buffer allocation failed, falling back to wr=
ite-protect tracking\n");
> +			/*
> +			 * VTCR is left unarmed. Let each vCPU drop any
> +			 * buffer (new or stale) and disarm in its own reload
> +			 * context.
> +			 */
> +			kvm_make_all_cpus_request(kvm, KVM_REQ_RELOAD_STAGE2);
> +			return;
> +		}
> +	}

[Severity: Low]
Will non-running vCPUs retain their HDBSS buffers until VM destruction on
this error path and on HDBSS disarm?

kvm_handle_reload_stage2() only runs in check_vcpu_requests() during
KVM_RUN, after kvm_vcpu_first_run_init(), KVM_REQ_SLEEP, KVM_REQ_SUSPEND,
and kvm_dirty_ring_check_request().  Powered-off, suspended, uninitialized,
or parked vCPUs never execute KVM_REQ_RELOAD_STAGE2 and keep their
contiguous buffers pinned until kvm_arm_vcpu_destroy(), even immediately
after an -ENOMEM fallback.

[Severity: Medium]
After an allocation failure here, will every subsequent memslot update or
KVM_ARM_VCPU_INIT repeat the high-order allocation loop and broadcast IPI?

Because VTCR_EL2_HDBSS stays clear and no fallback flag is recorded,
cur !=3D target remains true as long as any memslot has dirty logging enabl=
ed.
Every later kvm_arch_commit_memory_region() (such as enabling dirty logging
across multiple memslots) or __kvm_vcpu_set_target() re-enters
kvm_arm_vcpu_alloc_hdbss() under slots_lock and config_lock, stalling in
direct reclaim and compaction without __GFP_NORETRY and broadcasting another
waiting KVM_REQ_RELOAD_STAGE2 IPI to all vCPUs.

> +	WRITE_ONCE(kvm->arch.mmu.vtcr,
> +		   (vtcr & ~(VTCR_EL2_HD | VTCR_EL2_HA | VTCR_EL2_HDBSS)) |
> +		   target);
> +
> +	kvm_make_all_cpus_request(kvm, KVM_REQ_RELOAD_STAGE2);

[Severity: Critical]
Can a VHE Stage-2 TLB flush load VTCR_EL2.HDBSS=3D1 into hardware before
SYS_HDBSSBR_EL2 is programmed for a loaded vCPU?

CPU0                              CPU1 (vCPU loaded, HDBSS unarmed)
kvm_arch_update_hw_dirty_mode()
  WRITE_ONCE(mmu->vtcr, ...HDBSS)
                                  Stage-2 perm fault
                                    kvm_pgtable_stage2_relax_perms()
                                      enter_vmid_context()
                                        __load_stage2() -> vtcr_el2.HDBSS=
=3D1
                                  check_vcpu_requests() (no RELOAD yet)
                                  enter guest  <-- HDBSS writes stale PA
  kvm_make_all_cpus_request(...)

When a vCPU is loaded with HDBSS disabled, __load_hdbss() leaves
SYS_HDBSSBR_EL2 untouched, so it still holds whatever physical address was
last programmed on that CPU, including a freed HDBSS buffer from an earlier
cycle or another VM's active buffer.  In the preemptible window between
WRITE_ONCE(kvm->arch.mmu.vtcr, ...) and setting KVM_REQ_RELOAD_STAGE2 on the
target vCPU, any VHE TLB invalidation on that CPU invokes
enter_vmid_context() / exit_vmid_context() -> __load_stage2(), loading
VTCR_EL2.HD=3D1 and VTCR_EL2.HDBSS=3D1 without calling __load_hdbss().

Because KVM_REQ_RELOAD_STAGE2 is not yet set, the vCPU enters guest mode and
writes to writable-clean (DBM=3D1, S2AP_W=3D0) pages trigger hardware HDBSS
writes directly into freed or foreign host physical memory.

[Severity: Low]
Does mutating kvm->arch.mmu.vtcr at runtime introduce a data race with
Stage-2 fault paths that still read mmu->vtcr without READ_ONCE()?

kvm_handle_guest_abort() reads mmu->vtcr via VTCR_EL2_IPA(mmu->vtcr) and
kvm_phys_size(mmu), and topup_mmu_memcache() reads it via
kvm_stage2_levels(mmu), all without holding config_lock or slots_lock.
Although those paths only inspect immutable fields (T0SZ and SL0), the
unmarked loads race with this WRITE_ONCE() under KCSAN.

[ ... ]

> @@ -2767,6 +2822,10 @@ void kvm_arch_commit_memory_region(struct kvm *kvm,
>  {
>  	bool log_dirty_pages =3D new && new->flags & KVM_MEM_LOG_DIRTY_PAGES;
> =20
> +	mutex_lock(&kvm->arch.config_lock);
> +	kvm_arch_update_hw_dirty_mode(kvm);
> +	mutex_unlock(&kvm->arch.config_lock);
> +
>  	/*
>  	 * At this point memslot has been committed and there is an
>  	 * allocated dirty_bitmap[], dirty pages will be tracked while the

[Severity: Medium]
Does write-protecting before eager page splitting strip DBM and defeat HDBSS
for huge-page-backed memory?

Below this point, kvm_arch_commit_memory_region() calls
kvm_mmu_wp_memory_region() before kvm_mmu_split_memory_region() (and
kvm_arch_mmu_enable_log_dirty_pt_masked() similarly calls
kvm_stage2_wp_range() before kvm_mmu_split_huge_pages()).
stage2_wrprotect_walker() clears KVM_PTE_LEAF_ATTR_HI_S2_DBM on block PTEs,
and stage2_split_walker() then copies those cleared permissions via
kvm_pgtable_stage2_pte_prot() into every newly created 4KB L3 PTE.

Because the split L3 PTEs have DBM=3D0 and S2AP_W=3D0, hardware cannot perf=
orm
DBM promotion or HDBSS logging, forcing a Stage-2 permission fault on the
first write to every split 4KB page across the first dirty-logging pass.

[ ... ]

> @@ -3182,7 +3241,7 @@ int kvm_cpu_dirty_log_size(struct kvm *kvm)
>  	if (!kvm->dirty_ring_size)
>  		return 0;
> =20
> -	if (!system_supports_hdbss())
> +	if (!kvm_supports_hdbss(kvm))
>  		return 0;
> =20
>  	return kvm->arch.hdbss_buffer_size / sizeof(u64) -

[Severity: Medium]
Does gating on kvm_supports_hdbss(kvm) here actually prevent dirty-ring
reservation for nested VMs?

kvm_cpu_dirty_log_size() is only called from kvm_dirty_ring_alloc() during
KVM_CREATE_VCPU, which computes ring->soft_limit once and never updates it,
while KVM_ARM_VCPU_HAS_EL2 is only copied into kvm->arch.vcpu_features later
during KVM_ARM_VCPU_INIT in __kvm_vcpu_set_target().  kvm_has_nv(kvm) is
therefore still false for vCPU 0 (and for all vCPUs if userspace creates
them before initializing them), so nested VMs still reserve up to half of
their dirty ring and get inconsistent soft_limit values across vCPUs if
creation and init are interleaved, contrary to the commit message.  As noted
above, kvm_supports_hdbss() also omits kvm_supports_hafdbs(), so the same
reservation occurs when hardware DBM is unavailable.

[Severity: Medium]
Can the unlocked kvm_has_nv(kvm) check here race with a failing
KVM_ARM_VCPU_INIT and leave a non-nested vCPU without HDBSS ring headroom?

CPU0 (KVM_ARM_VCPU_INIT, vCPU 0)  CPU1 (KVM_CREATE_VCPU, vCPU 1)
mutex_lock(&config_lock)          mutex_lock(&kvm->lock)
__kvm_vcpu_set_target()
  bitmap_copy(vcpu_features,
    ...HAS_EL2)
                                  kvm_dirty_ring_alloc()
                                    kvm_cpu_dirty_log_size()
                                      kvm_has_nv() -> true  <-- unlocked
                                    ring->soft_limit =3D size - 64
  kvm_setup_vcpu() -> fails
  bitmap_zero(vcpu_features)
mutex_unlock(&config_lock)

kvm_dirty_ring_alloc() calls kvm_cpu_dirty_log_size() under kvm->lock
without kvm->arch.config_lock, and kvm_has_nv() does not check
KVM_ARCH_FLAG_VCPU_FEATURES_CONFIGURED.  If userspace then initializes both
vCPUs as non-nested and enables dirty logging, HDBSS flushes up to
ring->size / 2 entries into vCPU 1's unreserved ring, overwriting
unharvested entries and triggering WARN_ON_ONCE(kvm_dirty_ring_full(ring))
in kvm_dirty_ring_push().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226080223.1666=
764-1-zhengtian10@huawei.com?part=3D10
