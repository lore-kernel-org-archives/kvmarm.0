Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273598;
	b=DEUjOmM7D/1SwHJEic8a9qY5rsQG1odTLVqyDM4eNuJNraMY0ih/5rbXm7RbWT51VZa6
	 uTghGKAjoC1OztGkNjiapJOU97g5unamki8CoP1WMpxP31FoR8DUo7G/FHbUrv0DnzuaV
	 Wc+4AUTXhP0Mw2ZID0AGiNbmf5HVrPzlKLupZbYC+oWok5qKEo729bEBBoTjJkWoy7M+M
	 FAd1XQ4KLcBIt5koR++c7+DTYo6fhVxwUo2/RdCxvlSuxu4ULSPJm3bSXWtohCCv89qF9
	 gWQbZAArfFbt/WYozhWZpVg2EtMuxFxkA4BgLsZoNPm+NSYNu1knsZOgj3KYB7BHvTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rjrJBCZU7q5AASxPQQ0caQV7r38yCDh29ZlqeJ5H6Ao=;
	b=Bt2lNoB5yr04NL5nQL02gDRbEc55KsPPftzlwtDtWQjhxauhoarXTkB/txixbTD6S+cU
	 WUD/MTi2v2lLQFK7t9iHT6WiPX4JjJz8HCXpj3upfWc1J0cRv6r6pzt41w+RPlx7DQaau
	 2xAOhNp2X5NWREF5djii4Y5jPmShF24uQBioL8FG3C65RKRJXwZpns36Ocye1HUB3c37e
	 qbqSh9Vn5VxbBWh8WV40y6IXiDmh4Rh0ZkDJ/w9YJbNZAm+OUrYZXq/Bf3R2esMhoUCe4
	 dTWSsYgEgcRQEuYvLOyz/Vu7cE2PoYibVg5Oh2jQPz4xs0yc+qmkOnp6xUc5kg2GY/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+hRlvOg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D800606A31A;
	Sat, 26 Dec 2026 08:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+hRlvOg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B743E1F000DA;
	Sat, 26 Dec 2026 08:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273598;
	bh=rjrJBCZU7q5AASxPQQ0caQV7r38yCDh29ZlqeJ5H6Ao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c+hRlvOgZ6QpAkLMaK6tTXoQc/mpCdqlAagaQPagKnoBh6nQkw4Mk0fcaB3npkbOX
	 ovEEZa2ZWhF+/5wfX/Yoankikgpq8pl9f6cd/P6XoWCNk95VKIfc0t9xZo6udKgaDw
	 WOIIQXimK0bjQSA5X5yoNw3sfn4nRfOYojKivuTHVGVC0DFoUy6fAkIRZYnARz6T82
	 Y32juXZt5c6M71wcRKZlLJAQIDidpMkEd7V0cx8ymhsPkwnWLhj+VqtejhTZdIAvHM
	 Y3oCLFqBdE40PBT27wyA7wa2zNa0tYgB94zvP+UtUmmDY3yXSugJIib9Mb/i0KrDK4
	 dIoyX8y8bF4OA==
Message-ID: <sashiko-outbox-288741@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 11/13] KVM: arm64: Add HDBSS buffer size ioctl for
 dirty-bitmap mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Zheng" <zhengtian10@huawei.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261226080223.1666764-12-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
 <20261226080223.1666764-12-zhengtian10@huawei.com>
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
Date: Sat, 26 Dec 2026 08:26:37 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] KVM: arm64: TOCTOU race on dirty_ring_size in
  kvm_vm_ioctl_enable_cap()
- [High] KVM: arm64: racy lockless hdbss_pg publication in
  kvm_arm_vcpu_alloc_hdbss()
- [Medium] KVM: arm64: inactive vCPUs retain hdbss_pg and wedge HDBSS
  size ioctl
- [Medium] KVM: arm64: __kvm_vcpu_set_target() leaks hdbss_pg on
  kvm_setup_vcpu() error
- [Medium] KVM: arm64: HDBSS buffer size cap omits kvm_supports_hafdbs()
  check
- [Medium] KVM: arm64: 2 MiB HDBSS buffer drained inside
  preempt_disable() on VM exit
- [Medium] KVM: arm64: costly HDBSS alloc_pages() lacks __GFP_NORETRY
  and __GFP_NOWARN
- [Medium] KVM: arm64: data race in kvm_arch_update_hdbss_buffer_size()
- [Low] KVM: arm64: HDBSS buffer size cap ignores dirty-ring and
  nested-virt modes
- [Low] KVM: arm64: unmarked data race on hdbss_buffer_size in
  check_extension
--

commit 7169590df329e559cb3c7f01dcac8c0faf7794de
Author: Tian Zheng <zhengtian10@huawei.com>

KVM: arm64: Add HDBSS buffer size ioctl for dirty-bitmap mode

This commit adds KVM_CAP_ARM_HDBSS_BUFFER_SIZE so userspace can query and
configure the per-vCPU HDBSS buffer size between SZ_4K and SZ_2M in
dirty-bitmap mode.

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index e3346221457c1..839593828fea9 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c

[ ... ]

> @@ -130,6 +131,17 @@ bool is_kvm_arm_initialised(void)
>  	return kvm_arm_initialised;
>  }
> =20
> +static bool kvm_any_vcpu_hdbss_buffer(struct kvm *kvm)
> +{
> +	struct kvm_vcpu *vcpu;
> +	unsigned long i;
> +
> +	kvm_for_each_vcpu(i, vcpu, kvm)
> +		if (READ_ONCE(vcpu->arch.hdbss.hdbss_pg))
> +			return true;
> +	return false;
> +}
> +

[Severity: Medium]
Can a failed KVM_ARM_VCPU_INIT leave hdbss_pg pinned and permanently wedge
KVM_CAP_ARM_HDBSS_BUFFER_SIZE?

In __kvm_vcpu_set_target(), kvm_arm_vcpu_alloc_hdbss() runs before
kvm_setup_vcpu().  If kvm_setup_vcpu() fails (for example, when
kvm_arm_set_default_pmu() returns -ENODEV or kvm_vcpu_init_nested() fails),
the error path jumps to out_unlock without calling
kvm_arm_vcpu_free_hdbss().

Because VCPU_INITIALIZED is never set, kvm_vcpu_first_run_init() rejects
KVM_RUN with -ENOEXEC, so the vCPU can never process KVM_REQ_RELOAD_STAGE2
to free hdbss_pg.  Up to 2 MiB stays pinned until VM teardown and
kvm_any_vcpu_hdbss_buffer() keeps returning true, failing
KVM_CAP_ARM_HDBSS_BUFFER_SIZE with -EBUSY for the rest of the VM's life.

[Severity: High]
Is publishing hdbss_pg with plain WRITE_ONCE() in kvm_arm_vcpu_alloc_hdbss()
safe against concurrent vCPU load/put and VM exits?

kvm_arch_update_hw_dirty_mode() allocates and publishes hdbss_pg for every
vCPU under slots_lock and config_lock without holding vcpu->mutex, while a
target vCPU may already be loaded on another pCPU whose SYS_HDBSSPROD_EL2
still holds a value left by a previous vCPU:

CPU0                                CPU1
kvm_arch_update_hw_dirty_mode()     kvm_vcpu_load_vhe()
                                      __load_hdbss()  /* hdbss_pg =3D=3D NU=
LL */
  kvm_arm_vcpu_alloc_hdbss(vcpu)
    hdbssprod_el2 =3D offset
    WRITE_ONCE(hdbss_pg, pg)
                                    kvm_vcpu_put_vhe()
                                      if (READ_ONCE(hdbss_pg))
                                        hdbssprod_el2 =3D
                                          read_sysreg_s(SYS_HDBSSPROD_EL2)
                                          <-- saves stale pCPU register

In dirty-ring mode, saving a stale 0 over hdbss_prod_offset causes hardware
to log dirty GPAs below hdbss_prod_offset, which kvm_flush_hdbss_buffer()
skips, silently losing dirty pages.  The same stale register is read in
kvm_flush_hdbss_buffer() on VM exit before KVM_REQ_RELOAD_STAGE2 runs,
which can also carry stale FSC bits across VMs.

In addition, kvm_arm_vcpu_alloc_hdbss() publishes hdbss_pg with plain
WRITE_ONCE() and kvm_arch_update_hw_dirty_mode() writes kvm->arch.mmu.vtcr
with plain WRITE_ONCE(), while __load_hdbss() uses plain READ_ONCE() after
__load_stage2().  Without acquire/release ordering on arm64, a concurrent
kvm_vcpu_load_vhe() can observe VTCR_EL2_HDBSS set with uninitialized
hdbssbr_el2 (PA 0) or skip __load_hdbss() and enter the guest with another
VM's SYS_HDBSSBR_EL2.

[ ... ]

> @@ -200,6 +212,37 @@ int kvm_vm_ioctl_enable_cap(struct kvm *kvm,
>  		r =3D 0;
>  		set_bit(KVM_ARCH_FLAG_EXIT_SEA, &kvm->arch.flags);
>  		break;
> +	case KVM_CAP_ARM_HDBSS_BUFFER_SIZE: {
> +		u64 size =3D cap->args[0];
> +
> +		if (!system_supports_hdbss())
> +			break;

[Severity: Medium]
Should KVM_CAP_ARM_HDBSS_BUFFER_SIZE also check kvm_supports_hafdbs()?

ARM64_HAS_HDBSS is registered outside #ifdef CONFIG_ARM64_HW_AFDBM, so
system_supports_hdbss() can be true while kvm_supports_hafdbs() is false
(for example with CONFIG_ARM64_HW_AFDBM=3Dn or
ARM64_WORKAROUND_AMPERE_AC03_CPU_38).  kvm_arch_update_hw_dirty_mode()
returns early when !kvm_supports_hafdbs() and never arms VTCR_EL2_HDBSS,
yet KVM_CHECK_EXTENSION advertises HDBSS, KVM_ENABLE_CAP succeeds, and
kvm_supports_hdbss() still causes dirty-ring mode to reserve half the ring
for unused HDBSS buffers.

> +		if (kvm->dirty_ring_size)
> +			break;
> +		if (size < KVM_ARM_HDBSS_MIN_SIZE ||
> +		    size > KVM_ARM_HDBSS_MAX_SIZE)
> +			break;

[Severity: Medium]
Can draining a 2 MiB HDBSS buffer inside preempt_disable() cause
multi-millisecond scheduling latency spikes on VM exit?

Allowing SZ_2M expands the dirty-bitmap HDBSS buffer to 262,144 entries
(512x the 4KB default).  kvm_arch_vcpu_ioctl_run() calls
kvm_flush_hdbss_buffer() before preempt_enable(), iterating every entry
under srcu_read_lock(&kvm->srcu) with a memslot lookup and atomic
dirty-bitmap update per valid GPA.

Neither handle_exit_early() nor kvm_nested_sync_hwstate() depends on HDBSS,
and kvm_vcpu_put_vhe()/kvm_vcpu_load_vhe() already save and restore
SYS_HDBSSPROD_EL2, so flushing after preempt_enable() would avoid holding
off preemption across the full drain.

[Severity: Medium]
Will costly-order alloc_pages() in kvm_arm_vcpu_alloc_hdbss() stall under
VM locks and emit warn_alloc() dumps when userspace configures SZ_2M?

SZ_2M is order 9 on 4KB kernels (above PAGE_ALLOC_COSTLY_ORDER), and
kvm_arch_update_hw_dirty_mode() calls kvm_arm_vcpu_alloc_hdbss() for every
vCPU while holding kvm->slots_lock and kvm->arch.config_lock.  Because
kvm_arm_vcpu_alloc_hdbss() passes GFP_KERNEL_ACCOUNT | __GFP_ZERO without
__GFP_NORETRY or __GFP_NOWARN, a fragmented host will stall in direct
compaction and reclaim per vCPU under both locks and dump warn_alloc() on
failure even though kvm_arch_update_hw_dirty_mode() already falls back to
write-protect tracking and logs pr_warn_once().

Passing __GFP_NORETRY | __GFP_NOWARN for costly-order HDBSS allocations
would avoid stalling under VM locks and suppress the redundant warnings.

> +		if (!is_power_of_2(size))
> +			break;
> +
> +		/*
> +		 * kvm->lock guards the size, config_lock serializes
> +		 * against the HDBSS arm and VCPU_INIT paths.
> +		 */
> +		mutex_lock(&kvm->lock);
> +		mutex_lock(&kvm->arch.config_lock);
> +		if (size !=3D kvm->arch.hdbss_buffer_size &&
> +		    kvm_any_vcpu_hdbss_buffer(kvm)) {
> +			/* HDBSS is on, or a disable is still freeing. */
> +			r =3D -EBUSY;
> +		} else {
> +			kvm->arch.hdbss_buffer_size =3D size;
> +			r =3D 0;
> +		}
> +		mutex_unlock(&kvm->arch.config_lock);
> +		mutex_unlock(&kvm->lock);
> +		break;
> +	}

[Severity: High]
Can kvm->dirty_ring_size change between the unlocked check above and
acquiring kvm->lock?

CPU0                                CPU1
kvm_vm_ioctl_enable_cap()
  if (kvm->dirty_ring_size)  /* 0 */
                                    kvm_vm_ioctl_enable_dirty_log_ring()
                                      mutex_lock(&kvm->lock)
                                      kvm->dirty_ring_size =3D 4096
                                      mutex_unlock(&kvm->lock)
                                    kvm_vm_ioctl_create_vcpu()
                                      mutex_lock(&kvm->lock)
                                      kvm_arch_update_hdbss_buffer_size()
                                      kvm_dirty_ring_alloc()  /* 256 */
                                      mutex_unlock(&kvm->lock)
  mutex_lock(&kvm->lock)
  mutex_lock(&kvm->arch.config_lock)
  kvm->arch.hdbss_buffer_size =3D SZ_2M  <-- breaks ring reservation

Because kvm_any_vcpu_hdbss_buffer() is false before dirty logging is
enabled, CPU0 overwrites hdbss_buffer_size to SZ_2M while hdbss_prod_offset
and ring->size remain sized for 256 entries.  Once dirty logging starts,
kvm_flush_hdbss_buffer() -> kvm_dirty_ring_push() overflows the ring,
triggering host WARN_ON_ONCE(kvm_dirty_ring_full(ring)) and overwriting
unharvested dirty entries.

Checking kvm->dirty_ring_size after acquiring kvm->lock closes this race.

[Severity: Medium]
Can inactive vCPUs retain hdbss_pg indefinitely and wedge
KVM_CAP_ARM_HDBSS_BUFFER_SIZE with -EBUSY?

kvm_arch_update_hw_dirty_mode() allocates hdbss_pg for every online vCPU,
including stopped, suspended, paused, or uninitialized ones, and relies
solely on kvm_make_all_cpus_request(kvm, KVM_REQ_RELOAD_STAGE2) to free
them on disable or on partial -ENOMEM rollback.

In check_vcpu_requests(), KVM_REQ_SLEEP and KVM_REQ_SUSPEND run before
KVM_REQ_RELOAD_STAGE2.  A stopped vCPU (for example, started with
KVM_ARM_VCPU_POWER_OFF or put into PSCI CPU_OFF) re-sleeps in
kvm_vcpu_sleep() on vcpu_can_run() and never reaches
kvm_handle_reload_stage2(), keeping up to 2 MiB pinned and causing
kvm_any_vcpu_hdbss_buffer() to return true indefinitely=E2=80=94which also =
blocks
userspace from shrinking the buffer size after an -ENOMEM fallback.

[ ... ]

> @@ -518,6 +561,14 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, lo=
ng ext)
>  		else
>  			r =3D KVM_ARM_EAGER_SPLIT_CHUNK_SIZE_DEFAULT;
>  		break;
> +	case KVM_CAP_ARM_HDBSS_BUFFER_SIZE:
> +		if (kvm)
> +			r =3D kvm->arch.hdbss_buffer_size;
> +		else if (system_supports_hdbss())
> +			r =3D KVM_ARM_HDBSS_MAX_SIZE;
> +		else
> +			r =3D 0;
> +		break;

[Severity: Low]
Should KVM_CAP_ARM_HDBSS_BUFFER_SIZE return 0 in dirty-ring and
nested-virtualization modes?

kvm_arch_init_vm() initializes kvm->arch.hdbss_buffer_size to PAGE_SIZE
whenever system_supports_hdbss() is true, so kvm_vm_ioctl_check_extension()
advertises a non-zero value on dirty-ring VMs even though
kvm_vm_ioctl_enable_cap() statically rejects them with -EINVAL (and before
the first vCPU is created, it returns the stale default rather than the
ring-derived size).

On nested-virtualization VMs (kvm_has_nv(kvm)), kvm_supports_hdbss() is
false and HDBSS is never armed, yet both kvm_vm_ioctl_check_extension() and
kvm_vm_ioctl_enable_cap() check only system_supports_hdbss() instead of
kvm_supports_hdbss(kvm).

[Severity: Low]
Is this lockless plain read of kvm->arch.hdbss_buffer_size a data race?

kvm_vm_ioctl_check_extension() runs without kvm->lock or
kvm->arch.config_lock, while kvm_vm_ioctl_enable_cap() and
kvm_arch_update_hdbss_buffer_size() update kvm->arch.hdbss_buffer_size with
plain stores.  Pairing READ_ONCE() here with WRITE_ONCE() in the writers
(or taking kvm->lock) would avoid KCSAN reports.

[Severity: Medium]
Does kvm_arch_update_hdbss_buffer_size() race with lockless and
config_lock-only readers during vCPU creation?

kvm_arch_vcpu_create() calls kvm_arch_update_hdbss_buffer_size() on every
vCPU creation while holding only kvm->lock, performing plain stores to
kvm->arch.hdbss_buffer_size and kvm->arch.hdbss_prod_offset.  Those stores
execute concurrently with kvm_vm_ioctl_check_extension() (no lock),
kvm_arm_vcpu_alloc_hdbss() (only config_lock), kvm_flush_hdbss_buffer()
(no lock on VM exit), and kvm_cpu_dirty_log_size() (called before kvm->lock
in kvm_vm_ioctl_enable_dirty_log_ring()).

Computing these fields once before any vCPU exists or synchronizing readers
with config_lock / READ_ONCE() and WRITE_ONCE() would eliminate the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226080223.1666=
764-1-zhengtian10@huawei.com?part=3D11
