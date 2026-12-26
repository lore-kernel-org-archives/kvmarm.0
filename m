Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273340;
	b=HZqGiHX/dbq793KdSgYfV96KGGro/PsORIm+oi4jtb+OqG6wN/TtyE8UhEahXWe+UEVK
	 Bg8mog492rmDEqvInr8eu9EARF2Hi3y2Bnw/Ljy/h55UoR4nUrRZJNq61e4jZ+7jYBIPA
	 gW3CEj66lipaxoXkhW5RlvQT5uxZpqyBlCeFJcDm8D0MHNu74eyEXoJVJpzsKfhnfvmEe
	 Lxms4alAMjFu7m5H+H04aYd/cGrbAAtq0offGvQnlqfYUvUrbaFJGUEDQhzgCkX+vKxx3
	 RPkl29lL7xdcgeZur0sstIcPxXuNhWCkdzPbswGUNYeC1J49GLAgevJTtzAsxx+hXkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273340;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vmSTbJNbNuvm9n/qqlVsfknULCPN2p2f87uhL0rhUmk=;
	b=XX+aNQNWRmLnPKf6aSdfQV+czK4tcjFkypBEW8islKUWEFPzVjmSded9yd66kBflnZgM
	 iGbgeyYusVur4VqMQKT4P1KImOK9tcT5wXoJ7vhYLCvVEXiMLZyVIORU0BMnxEDaD3vCK
	 NhOc27mVLwdatRy7MeXVdCl/tFZNDqn31/Ft76X1H4sBt0Fk1Nb/MNn6L7hpnw0wbtvxQ
	 MvZsm9wYhVrO1PPkKfCbPFOFfLNKZdE022IS/zHMxPJMjXDfkLKBRumRjKlZCaItABsKq
	 SJByDfOjfnpZBUBeUCNsjFn4UsfxFVtR06poLO2BJ0DwKTQtbsYU5lrELXUseBiyhKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgOp2Ad7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE9D606A31A;
	Sat, 26 Dec 2026 08:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgOp2Ad7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CD391F000DA;
	Sat, 26 Dec 2026 08:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273340;
	bh=vmSTbJNbNuvm9n/qqlVsfknULCPN2p2f87uhL0rhUmk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IgOp2Ad7h3nvwKHfq1ccFAcrPwEDGg/oAQ+fsL1jwGYsRqtAmY6rtcmkuIRdesQ2w
	 aL8kHWhNnW0OcucY2ieJdD5vaGgjw4hLRW5eKRCFAI0HuK2KJnDH5aTdiJ2NRnYkR8
	 +gAWHAAcK/xoCYEcGaO+7y62TjBFBLasak3/vxPa2NlitT+E8PHjcXfbUZs22jgz1K
	 UyrgXRjL/mouyPGznmu4ANXjxiaWOpqNkSYEFHNou+L353FAwAt5dZftlVStfFijJQ
	 p2HhRGY1L63b3gwI5GmxHYmHi3SW49cz2CyHpkSnXYu76cq4JB7y9WFChEXBaN/31p
	 50qmKlcACbgsg==
Message-ID: <sashiko-outbox-288731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 09/13] KVM: arm64: Derive the HDBSS buffer size from
 the dirty ring
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Zheng" <zhengtian10@huawei.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261226080223.1666764-10-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
 <20261226080223.1666764-10-zhengtian10@huawei.com>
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
Date: Sat, 26 Dec 2026 08:22:20 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] KVM: arm64: kvm_vcpu_put_vhe() saves unloaded HDBSSPROD_EL2
  over prod offset
- [Medium] KVM: arm64: 64x larger preempt-disabled drain in
  kvm_flush_hdbss_buffer()
- [Medium] KVM: arm64: Data race on hdbss_buffer_size and
  hdbss_prod_offset
- [Medium] KVM: arm64: High-order alloc_pages() exceeds
  PAGE_ALLOC_COSTLY_ORDER
- [Low] KVM: arm64: Unconfirmed HDBSSPROD_EL2.INDEX non-zero offset
  behavior
- [Low] KVM: arm64: Unconfirmed HDBSSBR_EL2.SZ below stage-2 granule
  size
- [Low] KVM: arm64: data race updating HDBSS sizing in
  kvm_arch_vcpu_create()
--

commit 1f027e15ed11e0646fef6581c30446c99ea3583e
Author: Tian Zheng <zhengtian10@huawei.com>

KVM: arm64: Derive the HDBSS buffer size from the dirty ring

This commit derives the per-VM HDBSS buffer size and producer start offset
from kvm->dirty_ring_size on vCPU creation, and exposes the usable entry
count to the dirty ring via kvm_cpu_dirty_log_size().

Link: https://lore.kernel.org/all/axGOdB0ZfoJEZsvD@LeoBrasDK/

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 4c35791171270..230485056b758 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -613,6 +613,13 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
>  	if (err)
>  		kvm_vgic_vcpu_destroy(vcpu);
> =20
> +	/*
> +	 * Derive the HDBSS buffer size from the dirty ring size before
> +	 * the generic ring allocation computes its soft limit from the
> +	 * reservation.
> +	 */
> +	kvm_arch_update_hdbss_buffer_size(vcpu->kvm);
> +
>  	return err;
>  }

[Severity: Low]
Can calling kvm_arch_update_hdbss_buffer_size() unconditionally on every
KVM_CREATE_VCPU trigger a data race on kvm->arch.hdbss_buffer_size and
kvm->arch.hdbss_prod_offset?

kvm_arch_vcpu_create() runs under kvm->lock and performs plain writes to
both fields on every vCPU creation.  Once vCPU 0 exists, it can run
kvm_flush_hdbss_buffer() under vcpu->mutex or kvm_arm_vcpu_alloc_hdbss()
under kvm->arch.config_lock without holding kvm->lock, performing plain
reads of the same fields and triggering KCSAN reports.

Computing the sizing only when creating the first vCPU and using
WRITE_ONCE()/READ_ONCE() for lockless readers would avoid the race.

> diff --git a/arch/arm64/kvm/dirty_bit.c b/arch/arm64/kvm/dirty_bit.c
> index c1dee79c401bf..113dc1daa2124 100644
> --- a/arch/arm64/kvm/dirty_bit.c
> +++ b/arch/arm64/kvm/dirty_bit.c
> @@ -34,7 +34,7 @@ int kvm_arm_vcpu_alloc_hdbss(struct kvm_vcpu *vcpu)
>  		return -ENOMEM;
> =20
>  	vcpu->arch.hdbss.hdbssbr_el2 =3D HDBSSBR_EL2(page_to_phys(hdbss_pg), sz=
_encoded);
> -	vcpu->arch.hdbss.hdbssprod_el2 =3D 0;
> +	vcpu->arch.hdbss.hdbssprod_el2 =3D vcpu->kvm->arch.hdbss_prod_offset;
>  	vcpu->arch.hdbss.buddy_order =3D buddy_order;
>  	/* Publish the buffer last: lockless readers gate on hdbss_pg. */
>  	WRITE_ONCE(vcpu->arch.hdbss.hdbss_pg, hdbss_pg);

[Severity: High]
Can kvm_vcpu_put_vhe() overwrite vcpu->arch.hdbss.hdbssprod_el2 with a
stale hardware SYS_HDBSSPROD_EL2 value and lose hdbss_prod_offset?

When dirty logging is enabled on a running VM (in commit "KVM: arm64:
Derive the VM hardware dirty mode from dirty logging"),
kvm_arm_vcpu_alloc_hdbss() runs without vcpu->mutex while a vCPU is
already loaded with hdbss_pg =3D=3D NULL:

CPU0 (vCPU)                       CPU1 (KVM_SET_USER_MEMORY_REGION)
kvm_vcpu_load_vhe()
  __load_hdbss()
    hdbss_pg =3D=3D NULL -> return
                                  kvm_arm_vcpu_alloc_hdbss()
                                    hdbssprod_el2 =3D hdbss_prod_offset
                                    WRITE_ONCE(hdbss_pg, pg)
kvm_vcpu_put_vhe()
  if (READ_ONCE(hdbss_pg))
    hdbssprod_el2 =3D read_sysreg_s(SYS_HDBSSPROD_EL2)
                                  <-- clobbers offset with stale 0

On reload, __load_hdbss() programs INDEX =3D 0 into SYS_HDBSSPROD_EL2, so
hardware writes dirty GPAs starting at index 0 while
kvm_flush_hdbss_buffer() only scans [hdbss_prod_offset, curr_idx),
silently dropping up to 384 dirty pages on a 4KB dirty ring during live
migration.

In addition, publishing hdbss_pg with WRITE_ONCE() rather than
smp_store_release() paired with smp_load_acquire() does not order
hdbssbr_el2 and hdbssprod_el2 visibility for lockless readers on arm64.

Tracking whether HDBSS state was actually loaded on the CPU before saving
SYS_HDBSSPROD_EL2 in kvm_vcpu_put_vhe(), and using release/acquire
ordering for hdbss_pg, would prevent both issues.

[ ... ]

> @@ -87,14 +87,15 @@ void kvm_flush_hdbss_buffer(struct kvm_vcpu *vcpu)
>  	prod =3D read_sysreg_s(SYS_HDBSSPROD_EL2);
>  	curr_idx =3D HDBSSPROD_IDX(prod);
> =20
> -	if (curr_idx =3D=3D 0)
> +	if (curr_idx =3D=3D kvm->arch.hdbss_prod_offset)
>  		return;
> =20
>  	hdbss_buf =3D page_address(pg);
> =20
> +	/* Entries live at [offset, curr_idx). */
>  	/* kvm_vcpu_mark_page_dirty() resolves the memslot under SRCU. */
>  	srcu_idx =3D srcu_read_lock(&kvm->srcu);
> -	for (idx =3D 0; idx < curr_idx; idx++) {
> +	for (idx =3D kvm->arch.hdbss_prod_offset; idx < curr_idx; idx++) {
>  		u64 gpa;
> =20
>  		gpa =3D hdbss_buf[idx];

[Severity: Medium]
Can draining a full HDBSS buffer here hold preemption disabled for too
long now that the buffer scales up to 256KB?

kvm_arch_vcpu_ioctl_run() calls kvm_flush_hdbss_buffer() inside its
preempt_disable() section.  With a 1MB dirty ring, this patch grows the
buffer from 512 entries (4KB) to 32,768 entries (256KB), so one full
drain executes up to 32,768 memslot lookups and kvm_dirty_ring_push()
calls into vmalloc-backed ring memory without re-enabling preemption,
causing scheduling latency spikes on that host CPU.

Since vcpu->mode is already OUTSIDE_GUEST_MODE and
kvm_vcpu_put_vhe()/kvm_vcpu_load_vhe() save and restore SYS_HDBSSPROD_EL2
across preemption, moving the drain out of the preempt-disabled region
would avoid the latency regression.

[ ... ]

> @@ -106,7 +107,8 @@ void kvm_flush_hdbss_buffer(struct kvm_vcpu *vcpu)
>  	}
>  	srcu_read_unlock(&kvm->srcu, srcu_idx);
> =20
> -	prod &=3D ~HDBSSPROD_EL2_INDEX_MASK;
> +	prod =3D (prod & ~HDBSSPROD_EL2_INDEX_MASK) |
> +	       kvm->arch.hdbss_prod_offset;
>  	write_sysreg_s(prod, SYS_HDBSSPROD_EL2);
>  	vcpu->arch.hdbss.hdbssprod_el2 =3D prod;
>  	isb();

[Severity: Low]
Does FEAT_HDBSS impose any restriction on programming a non-zero initial
or reset value into HDBSSPROD_EL2.INDEX, or change how hardware computes
the buffer-full point when INDEX starts non-zero?

This rests on an architecture detail that could not be confirmed from the
kernel source.  For 4KB and 8KB dirty rings on 4KB hosts,
hdbss_prod_offset is 384 or 256, and kvm_flush_hdbss_buffer() drains only
[hdbss_prod_offset, curr_idx) before resetting INDEX to hdbss_prod_offset;
if the architecture restricts non-zero starting offsets or wraps below the
offset, hardware could raise unexpected faults or silently drop dirty page
entries.

[ ... ]

> @@ -136,3 +138,33 @@ int kvm_handle_hdbss_fault(struct kvm_vcpu *vcpu)
>  	write_sysreg_s(prod & ~HDBSSPROD_EL2_FSC_MASK, SYS_HDBSSPROD_EL2);
>  	return -EFAULT;
>  }
> +
> +void kvm_arch_update_hdbss_buffer_size(struct kvm *kvm)
> +{
> +	unsigned long usable_entries;
> +
> +	if (!system_supports_hdbss())
> +		return;
> +
> +	if (!kvm->dirty_ring_size)
> +		return;
> +
> +	/*
> +	 * Half the ring's entries, rounded down to keep the size a
> +	 * power of two for the HDBSSBR_EL2.SZ encoding.
> +	 */
> +	usable_entries =3D rounddown_pow_of_two(kvm->dirty_ring_size /
> +					      (2 * sizeof(struct kvm_dirty_gfn)));
> +
> +	kvm->arch.hdbss_buffer_size =3D
> +		clamp(usable_entries * sizeof(u64), KVM_ARM_HDBSS_MIN_SIZE,
> +		      KVM_ARM_HDBSS_MAX_SIZE);

[Severity: Medium]
Can clamping hdbss_buffer_size only at KVM_ARM_HDBSS_MAX_SIZE (2MB) push
kvm_arm_vcpu_alloc_hdbss() into costly high-order allocations that stall
or fail on fragmented hosts?

Large dirty rings up to 1MB are allocated with __vmalloc(), whereas
kvm_arm_vcpu_alloc_hdbss() calls alloc_pages() per vCPU while holding
kvm->arch.config_lock in __kvm_vcpu_set_target().  On 4KB hosts, 256KB to
1MB rings request order 4 to 6 contiguous pages (order 4 on 16KB hosts),
exceeding PAGE_ALLOC_COSTLY_ORDER, which triggers direct compaction and
reclaim stalls or -ENOMEM failures that abort vCPU initialization.

Capping the auto-derived size at PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER (or
falling back to a smaller order) would avoid fragmentation failures.

[Severity: Low]
Does FEAT_HDBSS forbid encoding an HDBSSBR_EL2.SZ buffer size smaller than
the stage-2 translation granule configured in VTCR_EL2.TG0?

This rests on an architecture detail that could not be confirmed from the
kernel source.  On 16KB hosts with a 16KB dirty ring (or 64KB hosts with a
64KB or 128KB ring), hdbss_buffer_size is set to 4KB (or 16KB/32KB) and
encoded directly into HDBSSBR_EL2.SZ; if the architecture disallows buffer
sizes below the stage-2 granule, those configurations would program an
invalid HDBSSBR_EL2.SZ and risk unpredictable behavior or HDBSS faults.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index c1f733d7d2a41..b3edec08c42b4 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -3176,3 +3176,15 @@ static int kvm_vm_init_vm_s2_ops(struct kvm *kvm)
>  		return -EINVAL;
>  	return 0;
>  }
> +
> +int kvm_cpu_dirty_log_size(struct kvm *kvm)
> +{
> +	if (!kvm->dirty_ring_size)
> +		return 0;
> +
> +	if (!system_supports_hdbss())
> +		return 0;
> +
> +	return kvm->arch.hdbss_buffer_size / sizeof(u64) -
> +	       kvm->arch.hdbss_prod_offset;
> +}

[Severity: Medium]
Is there a data race on kvm->arch.hdbss_buffer_size and
kvm->arch.hdbss_prod_offset when kvm_cpu_dirty_log_size() reads them
without kvm->lock?

kvm_vm_ioctl_enable_dirty_log_ring() calls kvm_dirty_ring_get_rsvd_entries()
before taking kvm->lock, so a concurrent KVM_ENABLE_CAP(KVM_CAP_DIRTY_LOG_R=
ING)
races with KVM_CREATE_VCPU(0) updating both fields from their initial
defaults:

CPU0 (KVM_CREATE_VCPU)          CPU1 (KVM_CAP_DIRTY_LOG_RING)
mutex_lock(&kvm->lock)
kvm_arch_vcpu_create()
  kvm_arch_update_hdbss_buffer_size()
    hdbss_buffer_size =3D ...
    hdbss_prod_offset =3D ...
                                kvm_vm_ioctl_enable_dirty_log_ring()
                                  kvm_dirty_ring_get_rsvd_entries()
                                    kvm_cpu_dirty_log_size()
                                      reads hdbss_buffer_size and
                                      hdbss_prod_offset  <-- data race
                                  mutex_lock(&kvm->lock)

Besides triggering KCSAN reports, observing an inconsistent pair of
hdbss_buffer_size and hdbss_prod_offset can cause the concurrent
KVM_CAP_DIRTY_LOG_RING ioctl to return an inconsistent errno (-EINVAL vs
-E2BIG).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226080223.1666=
764-1-zhengtian10@huawei.com?part=3D9
