Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001652;
	b=TdQLuyz7FuzrgZa8LP7T1M2FyT9iAfupJaIkW8l49E5gmRhJxIwqUL5OBL3su/D7nydX
	 t+z9Wes+8UgfoYnXgHaUqvlaTAJDXDix2r6KLkhS0ZQSU0ICxNv3kORCa/hrgz/HZ0/WY
	 0lpgvID5j1wRp2iQOD/sCYiSYkCyMYOb6ntLyCljIBqkqFP1AqGI5a1FNuB+GDWYtyuGG
	 Y48QWEvywIaYDA5Lxp+i9LYVZND9/rqWCwgbs0qzJnEAZvq4l/QEwTV5hHSCyp0nQggoF
	 GyxVHG/1bb0L6ktefxBsbg8A/kL8aCiV7BaORgFUj826ZH6UJo0YKio7fO8lkjcY1Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001652;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ejhsFp80fXC8ELF7fYqvgFDp0wXCDGiaBsmKbz5WJoc=;
	b=Pedtvx4zFY0IAYgEG6XXRTVDTVS6PUZ90jnH3vzIhWqpDlvm03kpGFUpz8+W/G5WJB+Q
	 9sYTdLAZxwH51/7gwuEsReDMRwuDPUhVxvjOkRiHqp6roy/tskcBaRcXcc4ReRTEUGntS
	 /1tNiFmD9UURr6YYQ+VXrPm/HeSyJHu3G7hkozPm1pwRldkVtN5/1nL3u+DbNvUhtia52
	 iZNXAAgq6D4YSwe3lPBFwcvZww2PwVx8DCH4nnU0RPsaB31Ok9AAY8pP2IjgRhrRreMoT
	 +UOaNBzF0yGYCYycUwfJy5W/ihmXZslLKQw8xZnsJDLDv4hnKzSYqeXE1R3hBsaSwWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npvUyJFy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413BE606A31A;
	Wed, 23 Dec 2026 04:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npvUyJFy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDA711F000D9;
	Wed, 23 Dec 2026 04:54:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001652;
	bh=ejhsFp80fXC8ELF7fYqvgFDp0wXCDGiaBsmKbz5WJoc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=npvUyJFyLF1ZKBg/7wbAjmgNVGxfFoOJ4XT5AYnZw0uTEpd26/zfYNpUW19QiROsl
	 wmOhP7faoNU54UvnDi7vTEC2vK+5lC5ksRaREwJD/YYxL0oMPj6xqUBV2qfS3B3m6G
	 lhO3MS7TuBYpYrS570+IutkEys/rIsksL+xPxSp2KeC9nN+91mVDQQaRIRpXs4DowF
	 ZX3QvbJckOtsJkTDDTD8FGX995GZmXacxsgEvE5FPkgGTA19J8hfnk1BjSLApgC0eG
	 9CXxHF+0K6y4sjMivZpP/9Jxsu0uxzfkxuPWgHgG+RgENueK3GdAkftGX31ixGcRM3
	 5TqdhR3wx8HWw==
Message-ID: <sashiko-outbox-285541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 74/86] KVM: arm64: pvm: Allocate private hardware
 ASIDs for shadow translations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-75-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-75-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:54:11 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] KVM: arm64: pvm: kvm_pvm_unmap_all() bypassed on normal VM
  teardown
- [High] KVM: arm64: pvm: unprivileged host-wide shadow ASID exhaustion
- [Medium] KVM: arm64: pvm: kvm_arch_flush_shadow_all() skips PVM shadow
  unmap
- [Medium] KVM: arm64: pvm: unbatched broadcast TLBI ASIDE1IS in
  pvm_asid_free()
- [Medium] KVM: arm64: pvm: non-preemptible mmu_lock stall in
  kvm_pvm_destroy_mmu()
- [Medium] KVM: arm64: pvm: host/PVM ASID collision on mismatched
  EL2/EL1 boot modes
- [Low] KVM: arm64: pvm: pvm_tlbi_operand() duplicates __TLBI_VADDR()
--

commit 00dda3c263a9a1f7f0feee0ae0cc0fa65daf682f
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Allocate private hardware ASIDs for shadow translations

This commit reserves the upper half of the 16-bit ASID space on EL1 hosts
when PVM is requested, allocates private shadow ASIDs for VM identity and
user shadow contexts, marks shadow leaves non-global, and broadcasts
TLBI ASIDE1IS before returning freed ASIDs to the pool.

[ ... ]

> diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
> index 18bebb2544ec2..ccbcbae847665 100644
> --- a/arch/arm64/kvm/pvm/mmu.c
> +++ b/arch/arm64/kvm/pvm/mmu.c
> @@ -18,6 +19,45 @@
>  #include <asm/pgtable.h>
> =20
>  #include "mmu.h"
> +#include "tlbi.h"
> +
> +#define PVM_SHADOW_ASID_FIRST 0x8000U
> +#define PVM_SHADOW_ASID_NR 0x8000U
> +static DEFINE_SPINLOCK(pvm_asid_lock);
> +static DECLARE_BITMAP(pvm_asid_map, PVM_SHADOW_ASID_NR);
> +static unsigned int pvm_asid_next;
> +
> +static u16 pvm_asid_alloc(void)
> +{
> +	unsigned long index, flags;
> +
> +	spin_lock_irqsave(&pvm_asid_lock, flags);
> +	index =3D find_next_zero_bit(pvm_asid_map, PVM_SHADOW_ASID_NR,
> +				   pvm_asid_next);
> +	if (index =3D=3D PVM_SHADOW_ASID_NR)
> +		index =3D find_first_zero_bit(pvm_asid_map, PVM_SHADOW_ASID_NR);
> +	if (index < PVM_SHADOW_ASID_NR) {
> +		__set_bit(index, pvm_asid_map);
> +		pvm_asid_next =3D (index + 1) % PVM_SHADOW_ASID_NR;
> +	}
> +	spin_unlock_irqrestore(&pvm_asid_lock, flags);
> +	return index < PVM_SHADOW_ASID_NR ? PVM_SHADOW_ASID_FIRST + index : 0;
> +}

[Severity: High]
Can an unprivileged /dev/kvm user exhaust the global shadow ASID pool for
the entire host?

Each VM pins one identity_shadow_asid plus online_vcpus * mmus_per_vcpu
ASIDs for its lifetime, and pvm_asid_alloc() has no generation rollover,
reclaim, or per-user limit.  Because closing a vCPU fd leaves it accounted
in kvm->online_vcpus, holding 8 VM fds with 512 vCPUs each (using one
transient vCPU fd at a time and zero guest RAM) pins all 32768 ASIDs,
causing KVM_CREATE_VM and KVM_ARM_VCPU_INIT to return -ENOSPC for every
other user on the host.

> +
> +static void pvm_asid_free(u16 asid)
> +{
> +	unsigned long flags;
> +
> +	if (!asid)
> +		return;
> +	if (WARN_ON_ONCE(asid < PVM_SHADOW_ASID_FIRST))
> +		return;
> +	/* Complete invalidation before another owner can obtain this tag. */
> +	kvm_pvm_flush_tlb_asid(asid);
> +	spin_lock_irqsave(&pvm_asid_lock, flags);
> +	__clear_bit(asid - PVM_SHADOW_ASID_FIRST, pvm_asid_map);
> +	spin_unlock_irqrestore(&pvm_asid_lock, flags);
> +}

[Severity: Medium]
Does calling kvm_pvm_flush_tlb_asid() inside pvm_asid_free() serialize a
broadcast TLBI ASIDE1IS and dsb(ish) for every individual ASID on teardown?

kvm_pvm_destroy_mmu() frees up to online_vcpus * mmus_per_vcpu + 1 ASIDs
(4097 to 8193 on a 512-vCPU VM), and pvm_grow_pool() error unwind also
runs through pvm_free_mmu() for contexts that were never published or
loaded on any CPU.  Issuing all TLBI ASIDE1IS instructions before a single
__tlbi_sync_s1ish_kernel() and clearing the bitmap under one pvm_asid_lock
acquisition, while skipping invalidation for unpublished contexts, would
avoid this overhead.

[ ... ]

> @@ -309,6 +365,9 @@ void kvm_pvm_destroy_mmu(struct kvm *kvm)
>  	struct kvm_arch *arch =3D &kvm->arch;
>  	size_t i;
> =20
> +	write_lock(&kvm->mmu_lock);
> +	kvm_pvm_unmap_all(kvm, false);
> +	write_unlock(&kvm->mmu_lock);
>  	for (i =3D 0; i < arch->suser_mmus_size; i++)
>  		pvm_free_mmu(arch->suser_mmus[i]);
>  	for (i =3D 0; i < arch->skern_mmus_size; i++)
> @@ -322,6 +381,9 @@ void kvm_pvm_destroy_mmu(struct kvm *kvm)
>  	arch->skern_mmus_size =3D 0;
>  	arch->suser_mmus_next =3D 0;
>  	arch->skern_mmus_next =3D 0;
> +
> +	pvm_asid_free(arch->identity_shadow_asid);
> +	arch->identity_shadow_asid =3D 0;
>  	if (arch->kern_pgd_page) {
>  		__free_page(arch->kern_pgd_page);
>  		arch->kern_pgd_phys =3D 0;

[Severity: High]
Is kvm_pvm_unmap_all() always bypassed here on normal VM teardown?

kvm_destroy_vm() runs mmu_notifier_unregister() before
kvm_arch_destroy_vm(), which invokes kvm_arch_flush_shadow_all() ->
kvm_free_stage2_pgd(&kvm->arch.mmu) and clears kvm->arch.mmu.pgt to NULL.
When kvm_pvm_destroy_mmu() later calls kvm_pvm_unmap_all(), pvm_unmap()
returns early on !kvm->arch.mmu.pgt without unmapping suser_mmus or
skern_mmus.

As a result, pvm_free_mmu() frees the shadow tables without calling
pvm_clean_dcache() on shadow-mapped guest pages and without withdrawing
borrowed kern_pgd slots before freeing skern_mmus (which also happens
before pvm_asid_free(arch->identity_shadow_asid) flushes that ASID).
Gating only the identity unmap on identity && kvm->arch.mmu.pgt would let
pvm_unmap() still tear down the shadow pools.

[Severity: Medium]
Should kvm_arch_flush_shadow_all() also unmap PVM's suser_mmus and
skern_mmus?

Because kvm_arch_flush_shadow_all() only frees kvm->arch.mmu.pgt and
nested_mmus, an exit_mmap() -> mmu_notifier_release() path while the VM fd
is still open leaves live PVM shadow PTEs pointing at freed host pages,
violating the mmu_notifier release contract.

[Severity: Medium]
Does passing may_block =3D false to kvm_pvm_unmap_all() cause a
non-preemptible mmu_lock stall?

Both callers of kvm_pvm_destroy_mmu() (kvm_arch_init_vm() error unwind and
kvm_arch_destroy_vm()) run in sleepable process context.  When
kvm->arch.mmu.pgt is non-NULL, such as on a failed 48-bit IPA
KVM_CREATE_VM after pvm_asid_alloc() returns -ENOSPC, stage2_apply_range()
walks up to 255.5 TiB (PVM_SHADOW_S1_KERNEL_BASE) in 1 GiB chunks without
calling cond_resched_rwlock_write(&kvm->mmu_lock), risking softlockups.
Passing true here matches the other sleepable callers of
kvm_pvm_unmap_all().

[ ... ]

> diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
> index 05d6b1a9f2906..64db0f0940c4d 100644
> --- a/arch/arm64/kvm/pvm/tlbi.c
> +++ b/arch/arm64/kvm/pvm/tlbi.c
> @@ -8,11 +8,26 @@
> =20
>  #include <asm/insn.h>
>  #include <asm/kvm_emulate.h>
> +#include <asm/kvm_mmu.h>
> +#include <asm/kvm_pvm.h>
> +#include <asm/tlbflush.h>
>  #include <asm/virt.h>
> =20
>  #include "mmu.h"
>  #include "tlbi.h"
> =20
> +static u64 pvm_tlbi_operand(u64 addr, u16 asid)
> +{
> +	return ((addr >> 12) & GENMASK_ULL(43, 0)) | ((u64)asid << 48);
> +}

[Severity: Low]
Can this reuse __TLBI_VADDR(addr, asid) from asm/tlbflush.h, which this
file already includes and which computes the same operand layout?

[ ... ]

> diff --git a/arch/arm64/mm/context.c b/arch/arm64/mm/context.c
> index 0f4a28b874692..ca0bd8d96fccc 100644
> --- a/arch/arm64/mm/context.c
> +++ b/arch/arm64/mm/context.c
> @@ -401,6 +404,16 @@ arch_initcall(asids_update_limit);
>  static int asids_init(void)
>  {
>  	asid_bits =3D get_cpu_asid_bits();
> +	num_user_asids =3D 1UL << asid_bits;
> +	/*
> +	 * Fix the reservation before allocating the bitmaps. Without EL2,
> +	 * retain it even if PVM initialization later fails; allocator capacity
> +	 * must not change after initialization. Keep the hardware ASID width
> +	 * unchanged for generation accounting.
> +	 */
> +	if (kvm_get_mode() =3D=3D KVM_MODE_PVM && !is_hyp_mode_available() &&
> +	    asid_bits =3D=3D 16)
> +		num_user_asids >>=3D 1;
>  	atomic64_set(&asid_generation, ASID_FIRST_VERSION);
>  	asid_map =3D bitmap_zalloc(NUM_USER_ASIDS, GFP_KERNEL);
>  	if (!asid_map)

[Severity: Medium]
Can host processes and PVM shadow contexts collide on ASIDs 0x8000..0xFFFF
when CPUs boot in mismatched EL2/EL1 modes?

early_initcall(asids_init) runs before smp_init().  If CPU0 boots at EL2,
is_hyp_mode_available() is true during asids_init(), so num_user_asids is
not halved and the host ASID allocator owns 0x0000..0xFFFF.  If a
secondary CPU then boots at EL1, __boot_cpu_mode[0] becomes
BOOT_CPU_MODE_EL1, hyp_mode_check() logs WARN_TAINT and continues in EL1,
and kvm_arm_init_pvm() later sees !is_hyp_mode_available() and enables PVM
without verifying that the upper ASID half was actually reserved.

Checking is_hyp_mode_mismatched() or recording the reservation explicitly
for kvm_arm_init_pvm() to verify would prevent the ASID collision.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D74
