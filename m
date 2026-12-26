Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273185;
	b=E1vamljoz3Gp7NUIQrIISxBXmcRNwCkEKSsJUv9SFjo4gaz2qv/DokTaxP5XD+62Y0Vj
	 +Nkn+dxVehL6ZN3tsFcw91izx0+75l9NWR8vBccG7LztYj0a+XNNlk0K6WR1jxfIgLLTb
	 u5U1U72h6Bva5sO13pSRs3Vi8IC1fRAw+COFMEsrxoGotFe2WgHWYBuCfU/aYcvf/FdfG
	 e+oEO8t55XBiKCuwhl3xdX7Ns+G4n3O71NJ4dxIuqTE2tU9VpNHL9sJdyY8RdQqbrlTdb
	 dIBfe/Nn7XJltrI4wUCk7HX4WnXkU7XUvu7jNc7GnxWW1udRCt3LxEsqwGdF/aunbHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273185;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hTJtLdMC/3TNgi+jpnTvtJVIQzpUboW+BesvaO//4gQ=;
	b=YcEFhDKvLXMIKeq2/lq5GrOB1QI2xU//YzUYwptKnQpyXf/Kv/G9zC3tpVa6Z7Pc/Pp+
	 KFwa1qCwWJhwGm7qA6N2X4bwaVeweWkmR91TUOe9gZZvk/aN/AO80qU/kLEG4pXn4Gw2V
	 afmndzuY7v9fIjKFF0ue7OC6whK7CZv4GixzTPvVd1MhwiuOi+v47+T5yy+dkNJ0hSIW5
	 FdrW2frWtTPZWuP5mMScnwuyggXVpG/uIcc/YQ+u0+LKAu+C/UxjBYuNZ8PVcZmgqXb4s
	 MlRhqvOv2K81nMFFQFz4ehY81KKfvIOn2PHocAKiBh/kCOM/Id6MvmlYtTVmMCOVZBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBQ04cym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381A4606A31A;
	Sat, 26 Dec 2026 08:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBQ04cym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D037F1F000DB;
	Sat, 26 Dec 2026 08:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273185;
	bh=hTJtLdMC/3TNgi+jpnTvtJVIQzpUboW+BesvaO//4gQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LBQ04cymZt8Hv4GlZ2mugD/7LsvKraPYROk68H23pdsuqYbAz5RZTyiC/6EjXhPPS
	 xEuCi7wCdMHqWBi79MGY7ViChf+Pk1rzXqVQFbpVHYIZhK9mlaxBDNosHqUw+RVgDJ
	 7SDkT4de6WfW9JwtTHpkXzBcR0MpIzEWnYOISVNcWUP5wWRnhQAt+IxohRSG7pvJUC
	 2ZnVCjX4A2XKXigbISITcrPLlX4CnqgUGuCsgpUeg0Z+BDNC0LAkkPG6ySM6itIDBf
	 VTNeYcXMZfyoCx/pAfxKD3xcub2XkiOBsLN6b3B+fjXl6Z8oUai9GhqARk5X7QIJbi
	 QkqKVqhLxGrWQ==
Message-ID: <sashiko-outbox-288729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 07/13] KVM: arm64: Flush the HDBSS buffer on VM exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Zheng" <zhengtian10@huawei.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261226080223.1666764-8-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
 <20261226080223.1666764-8-zhengtian10@huawei.com>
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
Date: Sat, 26 Dec 2026 08:19:44 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] KVM: arm64: unbounded stale SYS_HDBSSPROD_EL2 read in
  kvm_flush_hdbss_buffer()
- [High] KVM: arm64: missing release/acquire ordering on lockless
  hdbss_pg publication
- [Medium] KVM: arm64: kvm_flush_hdbss_buffer() runs O(N) drain loop
  under preempt_disable()
- [Medium] KVM: arm64: kvm_arch_sync_dirty_log() wakes idle vCPUs via
  kvm_vcpu_kick()
- [Low] KVM: arm64: clarify whether dsb(nsh) is needed in
  kvm_flush_hdbss_buffer()
- [Low] KVM: arm64: clarify if HDBSS slots must be cleared in
  kvm_flush_hdbss_buffer()
--

commit eb098084300a92ef0c3266b474867885dba9f29b
Author: Eillon <yezhenyu2@huawei.com>

KVM: arm64: Flush the HDBSS buffer on VM exit

This commit adds kvm_flush_hdbss_buffer() to drain per-vCPU HDBSS entries
into the dirty bitmap or dirty ring on every VM exit in
kvm_arch_vcpu_ioctl_run().  It also implements kvm_arch_sync_dirty_log() by
kicking all vCPUs when HDBSS is enabled.

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 89818d3273421..4c35791171270 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -1580,6 +1580,8 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
> =20
>  		trace_kvm_exit(ret, kvm_vcpu_trap_get_class(vcpu), *vcpu_pc(vcpu));
> =20
> +		kvm_flush_hdbss_buffer(vcpu);
> +
>  		/* Exit types that need handling before we can be preempted */
>  		handle_exit_early(vcpu, ret);

[Severity: Medium]
Does kvm_flush_hdbss_buffer() need to run with preemption disabled?

kvm_arch_vcpu_ioctl_run() calls it before preempt_enable(), so the drain lo=
op
in kvm_flush_hdbss_buffer() performs memslot lookups and dirty-bitmap or
dirty-ring updates for every entry in the buffer (up to 8192 entries at 64KB
PAGE_SIZE, or 262144 entries with a 2MB buffer) with preemption disabled.
That blocks scheduling and threaded IRQs on this CPU on VM exits during dir=
ty
logging.

Since kvm_vcpu_put_vhe() and __load_hdbss() already save and restore
SYS_HDBSSBR_EL2 and SYS_HDBSSPROD_EL2 across preemption, moving the call
after preempt_enable() and disabling preemption only around the
SYS_HDBSSPROD_EL2 read and reset avoids the stall.

[ ... ]

> @@ -2217,7 +2219,19 @@ long kvm_arch_vcpu_unlocked_ioctl(struct file *fil=
p, unsigned int ioctl,
> =20
>  void kvm_arch_sync_dirty_log(struct kvm *kvm, struct kvm_memory_slot *me=
mslot)
>  {
> +	unsigned long i;
> +	struct kvm_vcpu *vcpu;
> +
> +	if (!kvm_hdbss_enabled(kvm))
> +		return;
> =20
> +	/*
> +	 * The buffer is drained on every VM exit, so kicking running
> +	 * vCPUs is enough to flush them; the dirty-log GET/CLEAR
> +	 * protocol tolerates bits set concurrently with the snapshot.
> +	 */
> +	kvm_for_each_vcpu(i, vcpu, kvm)
> +		kvm_vcpu_kick(vcpu);
>  }

[Severity: Medium]
Will calling kvm_vcpu_kick() on every vCPU wake halted vCPUs unnecessarily?

__kvm_vcpu_kick() calls kvm_vcpu_wake_up() before checking vcpu->mode, so
every KVM_GET_DIRTY_LOG and chunked KVM_CLEAR_DIRTY_LOG ioctl during live
migration wakes all WFI-halted vCPUs just to context-switch them in and put
them back to sleep, even though they already flushed their HDBSS buffers on
exit.

Using kvm_make_all_cpus_request(kvm, KVM_REQUEST_NO_ACTION |
KVM_REQUEST_NO_WAKEUP) would kick only vCPUs currently in guest mode.

> diff --git a/arch/arm64/kvm/dirty_bit.c b/arch/arm64/kvm/dirty_bit.c
> index 39029ae89e7c2..75dc9dfe67182 100644
> --- a/arch/arm64/kvm/dirty_bit.c
> +++ b/arch/arm64/kvm/dirty_bit.c
> @@ -62,3 +62,52 @@ void kvm_arm_vcpu_free_hdbss(struct kvm_vcpu *vcpu)
>  	__free_pages(pg, order);
>  }
> =20
> +void kvm_flush_hdbss_buffer(struct kvm_vcpu *vcpu)
> +{

[ ... ]

> +	pg =3D READ_ONCE(vcpu->arch.hdbss.hdbss_pg);
> +	if (!pg)
> +		return;

[Severity: High]
Is relaxed WRITE_ONCE()/READ_ONCE() on vcpu->arch.hdbss.hdbss_pg sufficient
to order buffer initialization against lockless readers on ARM64?

When dirty logging is enabled concurrently with running vCPUs, another CPU
allocates and publishes hdbss_pg without holding anything that serializes
against kvm_flush_hdbss_buffer() or __load_hdbss():

CPU0                                CPU1
kvm_arm_vcpu_alloc_hdbss()
  alloc_pages(__GFP_ZERO)
  hdbssbr_el2 =3D HDBSSBR_EL2(...)
  hdbssprod_el2 =3D 0
  WRITE_ONCE(hdbss_pg, pg)
                                    kvm_flush_hdbss_buffer()
                                      pg =3D READ_ONCE(hdbss_pg)
                                      gpa =3D hdbss_buf[idx]  <-- unzeroed
                                      hdbssprod_el2 =3D prod  <-- data race

Without smp_store_release() in kvm_arm_vcpu_alloc_hdbss() paired with
smp_load_acquire() in the lockless readers, ARM64 can reorder the __GFP_ZERO
stores and metadata writes after hdbss_pg becomes visible.  Besides reading
unzeroed entries and racing on hdbssprod_el2 here, __load_hdbss() has only a
control dependency on hdbss_pg and can load stale hdbssbr_el2 =3D=3D 0,
programming physical address 0 into SYS_HDBSSBR_EL2.

> +
> +	prod =3D read_sysreg_s(SYS_HDBSSPROD_EL2);
> +	curr_idx =3D HDBSSPROD_IDX(prod);
> +
> +	if (curr_idx =3D=3D 0)
> +		return;

[Severity: Low]
Does FEAT_HDBSS require a dsb(nsh) after exiting guest mode before reading
SYS_HDBSSPROD_EL2 and hdbss_buf[]?

This rests on a FEAT_HDBSS architectural detail that could not be confirmed
from the kernel source: on CPUs with ARM64_HAS_RAS_EXTN, __guest_exit() tak=
es
the RAS fast path without dsb sy, and __kvm_vcpu_run_vhe() executes only
isb() before returning to kvm_arch_vcpu_ioctl_run().  If the architecture
requires dsb(nsh) to complete in-flight Stage-2 walks and make their HDBSS
writes observable to EL2, omitting it here could leave stale entries in
hdbss_buf[] or miss an in-flight INDEX update, silently dropping dirty pages
when INDEX is reset.

> +
> +	hdbss_buf =3D page_address(pg);
> +
> +	/* kvm_vcpu_mark_page_dirty() resolves the memslot under SRCU. */
> +	srcu_idx =3D srcu_read_lock(&kvm->srcu);
> +	for (idx =3D 0; idx < curr_idx; idx++) {
> +		u64 gpa;
> +
> +		gpa =3D hdbss_buf[idx];

[Severity: High]
Can kvm_flush_hdbss_buffer() read a stale SYS_HDBSSPROD_EL2 from another VM
and index past the end of hdbss_buf?

When a vCPU was loaded while hdbss_pg was NULL, __load_hdbss() returned ear=
ly
without programming SYS_HDBSSBR_EL2 or SYS_HDBSSPROD_EL2, and
kvm_vcpu_put_vhe() never clears SYS_HDBSSPROD_EL2.  If another CPU then
enables dirty logging, publishes hdbss_pg, and kicks this vCPU with
KVM_REQ_RELOAD_STAGE2, kvm_arch_vcpu_ioctl_run() calls
kvm_flush_hdbss_buffer() on exit before check_vcpu_requests() calls
__load_hdbss().

Because kvm_flush_hdbss_buffer() gates only on hdbss_pg !=3D NULL and does =
not
bound curr_idx (the 19-bit HDBSSPROD_EL2.INDEX field) against the allocated
buffer capacity, it reads whatever SYS_HDBSSPROD_EL2 value another VM left =
on
this CPU, copies any stale FSC fault bits into vcpu->arch.hdbss.hdbssprod_e=
l2
and SYS_HDBSSPROD_EL2, and can read out of bounds past hdbss_buf (especially
if HDBSSPROD_EL2 can reset to a non-zero value on boot, an architectural
detail not confirmed from the kernel source).

Tracking whether HDBSS registers are actually loaded for this vCPU on the
current CPU and clamping curr_idx to (PAGE_SIZE << buddy_order) / sizeof(u6=
4)
would prevent both the cross-VM leak and any out-of-bounds read.

> +		if (!(gpa & HDBSS_ENTRY_VALID))
> +			continue;
> +
> +		gpa &=3D HDBSS_ENTRY_IPA;
> +		kvm_vcpu_mark_page_dirty(vcpu, gpa >> PAGE_SHIFT);
> +	}
> +	srcu_read_unlock(&kvm->srcu, srcu_idx);
> +
> +	prod &=3D ~HDBSSPROD_EL2_INDEX_MASK;
> +	write_sysreg_s(prod, SYS_HDBSSPROD_EL2);
> +	vcpu->arch.hdbss.hdbssprod_el2 =3D prod;
> +	isb();

[Severity: Low]
Does FEAT_HDBSS hardware guarantee that it overwrites HDBSS_ENTRY_VALID in
every slot before advancing INDEX, or must kvm_flush_hdbss_buffer() clear
consumed slots before resetting HDBSSPROD_EL2.INDEX?

This rests on a FEAT_HDBSS architectural detail that could not be confirmed
from the kernel source: the loop skips slots where HDBSS_ENTRY_VALID is
clear, but INDEX is reset for buffer reuse without clearing HDBSS_ENTRY_VAL=
ID
in consumed slots.  If hardware is permitted to advance INDEX past an
unwritten slot, stale valid entries from earlier flushes would be re-consum=
ed
and spuriously mark previously flushed pages dirty again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226080223.1666=
764-1-zhengtian10@huawei.com?part=3D7
