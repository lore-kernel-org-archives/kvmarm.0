Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273040;
	b=Ir6vYRz/ZvACyeSnRTNKOeuGwG7H8/VM5EBiV8yYlTM47l1h4ifxvcisazdCyzReVpQK
	 vCKBONJioVh0hstYQRXGZOSA12nbqiqCzk7XbHenGlDchT+n92P5pIz43wGRTRO+TaHb2
	 9FgDvRDZSP/W7mi4XG/FMHoWN2tmuZMxU27nkiiUAcKO0s2pYgZ8i+Z8wkCryXWuVrDBp
	 oVSooMNXnv22HzJFOScVnEEbEhwuVZHoNAyKQrSP3pEmLg6LpzgOMQjgBdBD3NfjKmJMD
	 ZsZOWvDRfGTFyMxKiAD3NJc5tsVCvKLvlhUzenlNjYI4Z6It4Um97vIWVgK/xkME7iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273040;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/94N8aUXb2m4LLvJgSVxNtyvb3aouSyFbAgG3x6+lGg=;
	b=L/vCmmfXgSY9gi2bzsk7lvLbnSk4BLWCnhiBFPNZuCO0kDcLvNDoRh+i33LV3gG1KvKS
	 ryljR3q24zGqH+bie9qXUa3RnJF5BDJl9ezQ1+NfHpsWZx71X9qSQl8+uZoYbW5Lnr3uf
	 PgUu/P90EWb90qEiCyrN8awpza5tMHmjzbIwBVzyzNKtky4FO7q1X0E5VpEJbwoG+sVd9
	 CpUyno0W791PZgg7ADwNUMPx7FCczDH+/IF6npCKtqdl1URYytiFX9AwiEjD4EYF9JF56
	 L0hfH05n0+RbamgBBqXUWKhr1bZmLWx1Fbi/GrKdTHo7cV0ALbW16PwhOaPi15YFvBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QD4pietW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8826606A31A;
	Sat, 26 Dec 2026 08:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QD4pietW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D781F000D9;
	Sat, 26 Dec 2026 08:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273039;
	bh=/94N8aUXb2m4LLvJgSVxNtyvb3aouSyFbAgG3x6+lGg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QD4pietW7BvLd0QAb0WFZofhscvuZPQQdQlCsQmS1uGXIvrmgwRwq0H8FRmr7W29Z
	 59KYIVgzNXlDMtUfWrceGGO5nhb/ExcVCh6ANoILRmC/ywbrysL1By1bgmf1viwgTe
	 TuC5xhe8zjeM2rzVWnxHr2/2cDr6L15KLBwrgH1NX6YgaZlRHH/vk1Lzy/SMGa+kvT
	 lSgm2hliNjhWsE6ccOJW7B3bEnnRbPH405Wqn0Ch/DY643/+IQzK/J6stGpprmFWNg
	 abQHt2sOsuy1DaVeDR8uqdB1qBQXx0cFHXlKXU6XRgC9rCb24PxH2ydVwVGlDehYc2
	 nQuWsBJbvpf/Q==
Message-ID: <sashiko-outbox-288725@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 06/13] KVM: arm64: Add HDBSS per-vCPU buffer
 management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Zheng" <zhengtian10@huawei.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261226080223.1666764-7-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
 <20261226080223.1666764-7-zhengtian10@huawei.com>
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
Date: Sat, 26 Dec 2026 08:17:19 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] KVM: arm64: missing release-acquire ordering on hdbss_pg
  publication
- [High] KVM: arm64: kvm_vcpu_put_vhe() saves stale SYS_HDBSSPROD_EL2 on
  lazy alloc
- [Medium] KVM: arm64: HDBSS buffer not freed when kvm_setup_vcpu()
  fails
- [Low] KVM: arm64: possible missing DSB before reading
  SYS_HDBSSPROD_EL2 on put
--

commit 998b66b09460dbdf2da742229fab46371efe5393
Author: Eillon <yezhenyu2@huawei.com>

KVM: arm64: Add HDBSS per-vCPU buffer management

This commit adds lazy per-vCPU HDBSS buffer allocation and teardown helpers,
ensures buffers are allocated on VCPU_INIT when HDBSS is enabled, and
switches HDBSSBR_EL2 and HDBSSPROD_EL2 on VHE vCPU load and put.

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 86ed0b34ea2fe..89818d3273421 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c

[ ... ]

> @@ -1868,6 +1872,17 @@ static int __kvm_vcpu_set_target(struct kvm_vcpu *=
vcpu,
>  	    kvm_vcpu_init_changed(vcpu, init))
>  		goto out_unlock;
> =20
> +	/*
> +	 * A vCPU created while HDBSS was being armed may have missed the
> +	 * arm-side allocation. It is visible in the vcpu array by now, so
> +	 * make sure it has a buffer before it can be run.
> +	 */
> +	if (kvm_hdbss_enabled(kvm)) {
> +		ret =3D kvm_arm_vcpu_alloc_hdbss(vcpu);
> +		if (ret)
> +			goto out_unlock;
> +	}
> +
>  	bitmap_copy(kvm->arch.vcpu_features, &features, KVM_VCPU_MAX_FEATURES);
> =20
>  	ret =3D kvm_setup_vcpu(vcpu);

[Severity: Medium]
Does __kvm_vcpu_set_target() leak the HDBSS buffer until VM teardown if
kvm_setup_vcpu() fails?

When kvm_setup_vcpu() returns an error (for example from
kvm_arm_set_default_pmu() or kvm_vcpu_init_nested()), the error path rolls
back vcpu_features and PMU state without calling kvm_arm_vcpu_free_hdbss().
Because the vCPU stays uninitialized and cannot enter KVM_RUN, the allocated
pages remain pinned on it even after HDBSS is disabled, until
kvm_arm_vcpu_destroy() runs.  Deferring kvm_arm_vcpu_alloc_hdbss() until
after kvm_setup_vcpu() succeeds (or freeing it on error) would avoid this.

> diff --git a/arch/arm64/kvm/dirty_bit.c b/arch/arm64/kvm/dirty_bit.c
> new file mode 100644
> index 0000000000000..39029ae89e7c2
> --- /dev/null
> +++ b/arch/arm64/kvm/dirty_bit.c
> @@ -0,0 +1,64 @@

[ ... ]

> +int kvm_arm_vcpu_alloc_hdbss(struct kvm_vcpu *vcpu)
> +{

[ ... ]

> +	vcpu->arch.hdbss.hdbssbr_el2 =3D HDBSSBR_EL2(page_to_phys(hdbss_pg), sz=
_encoded);
> +	vcpu->arch.hdbss.hdbssprod_el2 =3D 0;
> +	vcpu->arch.hdbss.buddy_order =3D buddy_order;
> +	/* Publish the buffer last: lockless readers gate on hdbss_pg. */
> +	WRITE_ONCE(vcpu->arch.hdbss.hdbss_pg, hdbss_pg);

[Severity: High]
Can __load_hdbss() on another CPU observe a non-NULL hdbss_pg while reading
a stale hdbssbr_el2 of 0?

kvm_arm_vcpu_alloc_hdbss() publishes hdbss_pg with plain WRITE_ONCE(), and
__load_hdbss() checks it with plain READ_ONCE() before loading hdbssbr_el2
and hdbssprod_el2.  On arm64, those sibling loads only have a control
dependency on hdbss_pg and can be reordered ahead of it, programming
physical address 0 into SYS_HDBSSBR_EL2 so hardware HDBSS writes corrupt
host physical memory.

Similarly, kvm_vcpu_load_vhe() calls __load_stage2() before __load_hdbss()
without acquire/release ordering between mmu->vtcr and hdbss_pg, so a vCPU
can enter the guest with VTCR_EL2_HDBSS enabled while SYS_HDBSSBR_EL2 still
holds a stale value.  Publishing hdbss_pg with smp_store_release(), reading
it with smp_load_acquire() in __load_hdbss(), and ordering mmu->vtcr against
hdbss_pg would close both windows.

> diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/swi=
tch.c
> index dc7cb4136cc8d..edc7ce0c5d1ec 100644
> --- a/arch/arm64/kvm/hyp/vhe/switch.c
> +++ b/arch/arm64/kvm/hyp/vhe/switch.c

[ ... ]

> @@ -230,6 +231,17 @@ static void __vcpu_put_deactivate_traps(struct kvm_v=
cpu *vcpu)
>  	local_irq_restore(flags);
>  }
> =20
> +void __load_hdbss(struct kvm_vcpu *vcpu)
> +{
> +	if (!READ_ONCE(vcpu->arch.hdbss.hdbss_pg))
> +		return;
> +
> +	write_sysreg_s(vcpu->arch.hdbss.hdbssbr_el2, SYS_HDBSSBR_EL2);
> +	write_sysreg_s(vcpu->arch.hdbss.hdbssprod_el2, SYS_HDBSSPROD_EL2);
> +
> +	isb();
> +}
> +
>  void kvm_vcpu_load_vhe(struct kvm_vcpu *vcpu)
>  {
>  	host_data_ptr(host_ctxt)->__hyp_running_vcpu =3D vcpu;
> @@ -237,10 +249,15 @@ void kvm_vcpu_load_vhe(struct kvm_vcpu *vcpu)
>  	__vcpu_load_switch_sysregs(vcpu);
>  	__vcpu_load_activate_traps(vcpu);
>  	__load_stage2(vcpu->arch.hw_mmu);
> +	__load_hdbss(vcpu);
>  }
> =20
>  void kvm_vcpu_put_vhe(struct kvm_vcpu *vcpu)
>  {
> +	/* Saved under the same ownership condition as __load_hdbss(). */
> +	if (READ_ONCE(vcpu->arch.hdbss.hdbss_pg))
> +		vcpu->arch.hdbss.hdbssprod_el2 =3D read_sysreg_s(SYS_HDBSSPROD_EL2);
> +
>  	__vcpu_put_deactivate_traps(vcpu);
>  	__vcpu_put_switch_sysregs(vcpu);

[Severity: High]
Can kvm_vcpu_put_vhe() save another vCPU's stale SYS_HDBSSPROD_EL2 into
hdbssprod_el2 when a buffer is lazily allocated while this vCPU is loaded?

CPU0 (vCPU loaded)                CPU1 (dirty logging enabled)
kvm_vcpu_load_vhe()
  __load_hdbss()
    hdbss_pg is NULL -> returns
                                  kvm_arm_vcpu_alloc_hdbss(vcpu)
                                    hdbssprod_el2 =3D 0
                                    WRITE_ONCE(hdbss_pg, pg)
<preempted or KVM_RUN exits>
kvm_vcpu_put_vhe()
  hdbss_pg is non-NULL
  hdbssprod_el2 =3D read_sysreg_s(...)
    <-- saves foreign stale SYS_HDBSSPROD_EL2

Because __load_hdbss() returned early without programming SYS_HDBSSPROD_EL2,
the CPU register still holds whatever value was left by a previously loaded
vCPU (potentially from another VM).  Saving it overwrites the freshly
initialized hdbssprod_el2, leaking cross-VM INDEX/FSC state and corrupting
dirty-page tracking on the next load.  Gating the save in kvm_vcpu_put_vhe()
on a vCPU flag set when __load_hdbss() actually loaded the hardware
registers would prevent this.

[Severity: Low]
Does FEAT_HDBSS require a DSB (such as dsb(nsh)) after guest exit and
restoring HCR_EL2.TGE before reading SYS_HDBSSPROD_EL2, so in-flight
hardware HDBSS appends from EL1&0 stage-2 translation walks have completed
and updated the register?

This rests on an ARM64 architectural detail that could not be confirmed from
the kernel source.  If a DSB is required, __kvm_vcpu_run_vhe() currently
restores HCR_HOST_VHE_FLAGS and executes only isb() without a dsb(), and
neither vcpu_put() nor kvm_sched_out() issues a DSB before kvm_vcpu_put_vhe=
()
reads SYS_HDBSSPROD_EL2 (by contrast, __vcpu_load_switch_sysregs() notes
that EL1&0 translation walks may remain in flight until a DSB).  In that
case, kvm_vcpu_put_vhe() could save a stale producer index or miss an FSC
fault status, causing the next __load_hdbss() to rewind SYS_HDBSSPROD_EL2
and drop dirty entries or fault status.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226080223.1666=
764-1-zhengtian10@huawei.com?part=3D6
