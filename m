Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273103;
	b=0Nit2fiVRLblf8KJqdPVqRLbDBxFsFgoO+HrEW1PE2xgqgsNstR1Blo5M7pnooOr5biQ
	 ZnnNb0oiHBDjk+xg+UV1VPCbGiu4Qm9ruU8fjc3cEAu0WDxagvylpWJJsZ1rj36lhfjwq
	 V+zjz0qnxQN8BvMYaZtR3XVqr/juNP7wFk253x7oGwpMIPbiR14NL5K5kIJs5x3jCpSlQ
	 xDWJP1TJPCR/9EJcupEJTeTs6UPNF4kxMQypRK92gEBVgsQmKsGyQjYiMhKF8BXz2oktz
	 9Z+C9qoC6dVzwE3FDI1wpioTK92CppqlUghcEijoHVPUiTJAZHFE0CorPbri+Ab4gnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273103;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WDCNY1TvPJ05WkBQeGqhtIFpxstIA9IFXppMevfS0qo=;
	b=IjwEYhOJ/L19CwvYelO9TD7SyytTu18VVMX+VWJYc8EmtYXEZV2uA8UtLxx1opsuH91O
	 QW3LmG972GVlCt856G2W9o6c6tbLpJqxLaaxzxmhDJ9qeSIOPZd6b5vnzPQ+WGgGDAfNR
	 NcyoedP01qnQ0sio+0sSvCG2J+4+Z5PR7tOoNMYYS+WZrEzH0tinJCAyOiNTe0HqcGCBg
	 OGGohbhsv8gXHjQXeihkhvbb/jafwn9Dt7A798Jj7lJsCKRC9t7vD+QEGY4v1lHfFlAVD
	 QYELKoHIBuPjWLtqvgRbM3xDI6nqYKEXzoXyWbV9f8zXLZgevyNCpZzq1sZYpM7G3JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccFFTyCd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265DD606A31F;
	Sat, 26 Dec 2026 08:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccFFTyCd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE8921F000D9;
	Sat, 26 Dec 2026 08:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273103;
	bh=WDCNY1TvPJ05WkBQeGqhtIFpxstIA9IFXppMevfS0qo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ccFFTyCd1/zOyxBflWosZpf1bj1pRj22UHhxkp7mwAcUiaNkdd8exu5xzfIsNlnIu
	 ei6cub/UD8LpJI5jO/ipxGt5A/BOeDpNAFsJGqKRN1b3eYuWh0w8aEnazhc+BkNM8L
	 IYa4iip19LmPtTDcb4vHJ/INQ8qghRSRK748a8ix13KEqLH1PAiAFjAOK2CQE+jB4G
	 FM5ovYsPEChxncB9GmhRnpRpiBrmkDiQurDDnzIap7/VPGbLqkFq4LdSRwiNCR0jG6
	 OMUPwkjL4y/g4zbn4bbvFq7XB9P/dLplCdhJtwEyN94VyV2PnTcoa4imEeFkkuiV1Q
	 L0R8C/HMtmC3g==
Message-ID: <sashiko-outbox-288728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 04/13] KVM: arm64: Add KVM_REQ_RELOAD_STAGE2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Zheng" <zhengtian10@huawei.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261226080223.1666764-5-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
 <20261226080223.1666764-5-zhengtian10@huawei.com>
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
Date: Sat, 26 Dec 2026 08:18:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: arm64: KVM_REQ_RELOAD_STAGE2 omits KVM_REQUEST_NO_WAKEUP
- [Low] KVM: arm64: missing has_vhe() guard in
  kvm_handle_reload_stage2()
- [Low] KVM: arm64: stale VTCR_EL2 during handle_exit() AT emulation
--

commit 4d359e0234aff8b65024b379a1374c50076c6f72
Author: Leonardo Bras <leo.bras@arm.com>

KVM: arm64: Add KVM_REQ_RELOAD_STAGE2

This commit adds the KVM_REQ_RELOAD_STAGE2 vCPU request and handles it in
check_vcpu_requests() by reloading stage-2 via __load_stage2().

Link: https://lore.kernel.org/all/20260901171558.2674031-5-leo.bras@arm.com/

> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/k=
vm_host.h
> index 69c895caaad37..b1e3b0a16f237 100644
> --- a/arch/arm64/include/asm/kvm_host.h
> +++ b/arch/arm64/include/asm/kvm_host.h
> @@ -62,6 +62,8 @@
>  #define KVM_REQ_MAP_L1_VNCR_EL2		KVM_ARCH_REQ(10)
>  #define KVM_REQ_VGIC_PROCESS_UPDATE	KVM_ARCH_REQ(11)
>  #define KVM_REQ_RELOAD_GICv5		KVM_ARCH_REQ(12)
> +#define KVM_REQ_RELOAD_STAGE2 \
> +	KVM_ARCH_REQ_FLAGS(13, KVM_REQUEST_WAIT)

[Severity: Medium]
Should KVM_REQ_RELOAD_STAGE2 include KVM_REQUEST_NO_WAKEUP?

Without KVM_REQUEST_NO_WAKEUP, kvm_make_all_cpus_request() wakes every
halted or sleeping vCPU.  Neither kvm_vcpu_check_block() nor
kvm_vcpu_sleep() handles this request, so woken vCPUs cycle through
kvm_arch_vcpu_load()/put() and sleep again, skewing halt_wakeup stats.

Using KVM_REQUEST_WAIT | KVM_REQUEST_NO_WAKEUP (as in KVM_REQ_SLEEP and
x86's KVM_REQ_UPDATE_CPU_DIRTY_LOGGING) avoids those spurious wakeups.

[ ... ]

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 87ba67110a85c..86ed0b34ea2fe 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -1257,6 +1257,15 @@ static int kvm_vcpu_suspend(struct kvm_vcpu *vcpu)
>  	return 1;
>  }
> =20
> +static void kvm_handle_reload_stage2(struct kvm_vcpu *vcpu)
> +{
> +	unsigned long flags;
> +
> +	local_irq_save(flags);
> +	__load_stage2(vcpu->arch.hw_mmu);
> +	local_irq_restore(flags);
> +}

[Severity: Low]
Should kvm_handle_reload_stage2() guard __load_stage2() with has_vhe()?

__load_stage2() writes vtcr_el2 and vttbr_el2 directly and must execute at
EL2.  Calling it from EL1 under nVHE, hVHE, or pKVM will trap and panic
the host or hypervisor, and non-VHE modes already reload stage-2 at EL2 on
every guest entry in __kvm_vcpu_run().

Current callers in the series are gated on has_vhe() via
kvm_supports_hafdbs(), so this is not reachable today, but checking
has_vhe() here is a cheap hardening guard for a generic request handler.

[ ... ]

> @@ -1319,6 +1328,9 @@ static int check_vcpu_requests(struct kvm_vcpu *vcp=
u)
>  		if (kvm_dirty_ring_check_request(vcpu))
>  			return 0;
> =20
> +		if (kvm_check_request(KVM_REQ_RELOAD_STAGE2, vcpu))
> +			kvm_handle_reload_stage2(vcpu);

[Severity: Low]
Could handle_exit() execute hardware AT emulation with a stale VTCR_EL2
after kvm_make_all_cpus_request(kvm, KVM_REQ_RELOAD_STAGE2) returns?

This rests on ARM64 architectural details not confirmed from the kernel
source: whether a non-nested guest can reach handle_at_s1e01() or
handle_at_s1e2() without HCR_EL2.AT/NV (or future callers use nested VMs),
and whether AT with HCR_EL2.VM set consults VTCR_EL2.{HA,HD,HDBSS}.

In kvm_arch_vcpu_ioctl_run(), a vCPU sets OUTSIDE_GUEST_MODE and re-enables
IRQs before handle_exit(), while KVM_REQ_RELOAD_STAGE2 is only processed on
the next loop iteration in check_vcpu_requests():

CPU0                              CPU1
                                  kvm_arch_vcpu_ioctl_run()
                                    vcpu->mode =3D OUTSIDE_GUEST_MODE
                                    local_irq_enable()
kvm_make_all_cpus_request(
  kvm, KVM_REQ_RELOAD_STAGE2)
  sees OUTSIDE_GUEST_MODE,
  returns
                                    handle_exit()
                                      __kvm_at_s1e01_fast()
                                        __kvm_at()  <-- stale VTCR_EL2
                                    check_vcpu_requests()
                                      __load_stage2()

If the answer is yes, __kvm_at_s1e01_fast() (when !mmu_cs) and
__kvm_at_s1e2() skip __load_stage2() and run hardware __kvm_at() with
HCR_EL2.VM enabled against the stale VTCR_EL2 after the requester has
already returned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226080223.1666=
764-1-zhengtian10@huawei.com?part=3D4
