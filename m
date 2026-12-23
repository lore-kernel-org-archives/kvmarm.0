Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001479;
	b=eGbHkGumcMzy6RyJYjtU5r5fyB3lOd6BzaJXBTar6d2LG3wzUSfCFGU5yT4+55YEJ72W
	 cqo1sr8RwLgw1k/pZuMe8HHaa9/Q3/bfkxNJriCtvv643synN8qxSATxkIpGcqkSZt8Lb
	 ZAOyET6okHNjsW6h/EEhkL9gLJKc3FSvyKp2KvTPV65434h7y0QXxlGV1nfB17QnIGDcI
	 K2+uQneKCGiMkEqh5G/WP9GVfJfkB+Q2Cc8MFyQ/Poi2cW+d81YUCI3WNdujdYvFsdbqm
	 9MZ1pog+Oim6sNoD53vKJrXWSQ3pzGXAtdKDPRsZfmPSsxbqfohz/DbI7pyX544nSIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001479;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=21l9RtpZztqtn9qFhCu9/7qQOIWyN3CEV/Z8bteV9E8=;
	b=lKo4tS24ruEqdYxUO1uztCKQge3ntq8TAPKTUpPP0QfEJv0fpKhiIiZOQPO029jfKysQ
	 8ciChkI9FEEN/77VDKWep8lEBs/ewsaNWKAlqRrQIMAucyWTG0RS6aBsxQryanDGmfvFm
	 o/1NK/avctBc8vBNxIq0FVDzIgH86sqbht57+pgvVUhdRQcsC8gYck09uEVlWKMUpAaXL
	 kd8sU0cgUDuVs7Po8T6fm+4uM3Jm+DLjt7NRKPu5tbMI+snLkMb3dKaXhB8+FCRGC8ZTK
	 wYeCkvK0H3/QrAmoXZ/R3d+gI/0SAzT/9QN+QDPfF8gc+KbbnTPtsOY67/Ay7A8aXiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcKua1+I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D97606A31A;
	Wed, 23 Dec 2026 04:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcKua1+I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E8E11F000D9;
	Wed, 23 Dec 2026 04:51:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001478;
	bh=21l9RtpZztqtn9qFhCu9/7qQOIWyN3CEV/Z8bteV9E8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DcKua1+IfZ4D9mHjMrpFsv8ZG8l8B/dCIaIEE38DjL4KggHgFC5f7alroGj5Qw00+
	 /tMvWF7enYGsjrI+OOdrXr9GxHZcJKDKlXMWm8Wo6fFCr98/O9ZWNpZ+1MqJptoMrI
	 C1bkzyVHlS8fermomHGho4jSNXOtaZlh33+dtOq6ThmCzGF5yfWIzRAB1+a2PSYpNv
	 HQ/T1jHU1p9jeuAfF880x1W+v0gfzFz6Ghmoq+N3bp7yRAI36hHlz8ng2QVd/O3X1F
	 oE8AJ5hTwxnY11XkkohEr1uPubaEPD4M4srPB15BNEoubza6WJcV8AnrQ090ALLnCI
	 S1uQ99D6qHKUQ==
Message-ID: <sashiko-outbox-285532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 71/86] KVM: arm64: pvm: Deliver guest SVCs in the
 vCPU run loop
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-72-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-72-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:51:17 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: arm64: pvm: unconditional SCTLR_EL1 write and ISB in run
  loop
- [Low] KVM: arm64: pvm: unconfirmed TLB maintenance need for
  E0PD0/E0PD1 updates
- [Low] KVM: arm64: pvm: kvm_pvm_vcpu_mmu_enabled() lacks
  NOKPROBE_SYMBOL
--

commit 1a5bc4b64dec77ced360bc6f766bea46fde4cb5c
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Deliver guest SVCs in the vCPU run loop

This commit adds a fast-path handler to deliver guest SVC exceptions direct=
ly
inside the PVM vCPU run loop, and moves the EL0 control updates (E0PD0/E0PD=
1,
SA0, UCI, and DZE) into the loop so they track virtual mode changes.

> diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/swi=
tch.c
> index b706d93c2c271..bfbe82360ed4b 100644
> --- a/arch/arm64/kvm/hyp/vhe/switch.c
> +++ b/arch/arm64/kvm/hyp/vhe/switch.c

[ ... ]

> +/*
> + * Hyp fixups can change the virtual EL without leaving the run loop.
> + * Both guest modes run at EL0, so use SA0 to enforce the SP alignment
> + * check for the current virtual EL without changing the host's SA.
> + * E0PD only affects EL0 accesses and needs no TLB maintenance. The
> + * guest-entry ERET synchronizes the update.
> + */
> +static __always_inline void __pvm_load_el0_controls(struct kvm_vcpu *vcp=
u,
> +						    u64 sctlr)
> +{
> +	u64 guest_tcr =3D kvm_pvm_vcpu_mmu_enabled(vcpu) ?
> +		ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1) : 0;

[Severity: Low]
Should kvm_pvm_vcpu_mmu_enabled() be marked NOKPROBE_SYMBOL() or made static
inline?

It is an out-of-line global symbol in arch/arm64/kvm/pvm/mmu.c, called here
from __kvm_vcpu_run_vhe() while VBAR_EL1 points to __pvm_hyp_vector.  If a
kprobe is attached to kvm_pvm_vcpu_mmu_enabled(), the EL1 BRK is routed by
pvm_host_sync to kvm_unexpected_el2_exception() and triggers hyp_panic().

> +	u64 tcr =3D read_sysreg_el2(SYS_TCR);
> +	u64 val =3D tcr & ~(TCR_E0PD0 | TCR_E0PD1);
> +	u64 guest_sctlr =3D ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1);
> +	u64 mask =3D SCTLR_EL1_SA0 | SCTLR_EL1_UCI | SCTLR_EL1_DZE;
> =20
>  	sctlr &=3D ~mask;
>  	if (vcpu_mode_priv(vcpu)) {
> -		if (guest & SCTLR_ELx_SA)
> +		if (guest_sctlr & SCTLR_ELx_SA)
>  			sctlr |=3D SCTLR_EL1_SA0;
> =20
>  		/* Allow guest EL1 to maintain caches by VA and issue DC ZVA. */
>  		sctlr |=3D SCTLR_EL1_UCI | SCTLR_EL1_DZE;
>  	} else {
> -		sctlr |=3D guest & mask;
> +		sctlr |=3D guest_sctlr & mask;
> +		val |=3D guest_tcr & TCR_E0PD0;
> +		val |=3D TCR_E0PD1;
>  	}
> =20
> +	if (val !=3D tcr)
> +		write_sysreg_el2(val, SYS_TCR);
> +
>  	write_sysreg_el2(sctlr, SYS_SCTLR);
>  	isb();
>  }

[Severity: Low]
This question rests on an ARM64 architecture detail that could not be
confirmed from the kernel source: does the architecture permit TCR_EL1.E0PD0
or TCR_EL1.E0PD1 to be cached in TLB entries, or otherwise require TLB
maintenance when toggling them dynamically?

Previously __pvm_load_stage1() bracketed SYS_TCR updates with
local_flush_tlb_all(), whereas __pvm_load_el0_controls() updates E0PD0 and
E0PD1 with no TLB invalidation.  If hardware can cache E0PD in the TLB,
clearing E0PD0/E0PD1 on an EL0-to-EL1 SVC without invalidation could cause
spurious translation faults on guest kernel accesses, and setting E0PD1 on a
later EL1-to-EL0 transition could leave stale E0PD1=3D0 entries that let gu=
est
EL0 bypass E0PD1 isolation.

[ ... ]

> @@ -908,15 +927,17 @@ static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
>  		/* A pending exception may have changed the virtual mode. */
>  		__pvm_load_cpacr(vcpu, ctxt_sys_reg(host_ctxt, CPACR_EL1));
>  		__pvm_load_stage1(vcpu, host_ctxt);
> -		__pvm_load_sctlr(vcpu, host_ctxt);
> +		run_sctlr =3D __pvm_prepare_sctlr(vcpu, host_ctxt);
>  	}
> =20
>  	do {
>  		/* Jump in the fire! */
> -		if (is_pvm_mode())
> +		if (is_pvm_mode()) {
> +			__pvm_load_el0_controls(vcpu, run_sctlr);
>  			exit_code =3D __pvm_guest_enter(vcpu);
> -		else
> +		} else {
>  			exit_code =3D __guest_enter(vcpu);
> +		}
> =20
>  		/* And we're baaack! */
>  	} while (fixup_guest_exit(vcpu, &exit_code));

[Severity: Medium]
Does calling __pvm_load_el0_controls() unconditionally inside the run loop
regress fast-path traps that do not change virtual privilege mode?

High-frequency guest kernel traps such as kvm_hyp_handle_daif() and
kvm_pvm_try_fast_sysreg() loop back into __pvm_guest_enter() without changi=
ng
vcpu_mode_priv(vcpu), SCTLR_EL1, or TCR_EL1, yet each iteration now makes an
out-of-line call to kvm_pvm_vcpu_mmu_enabled(), reads SYS_TCR, and executes
an unconditional SYS_SCTLR write followed by isb().  Tracking the loaded
virtual mode or skipping the SYS_SCTLR write and isb() when unchanged would
avoid this overhead on the common non-mode-changing path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D71
