Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997944;
	b=cgOAdjsANVoRyAjOUASzmJFGBuvmm6MaSSr6F697c0OMQOWKDpIG+QH7ujARYdtjUclZ
	 vda7Qk/I1CD0M4gY4vb6qzlNiwrplddPmr7sjLJu2r+feXHQxcbQW2EVwg7B6X0OFzqMZ
	 3pwXFKM4xdenrnK0b0NR+YSF8O/t/1fpCv+Pe+twYktjqSg48wpit+HUFuUrzsO8cMFOZ
	 gzhvah2f0RasoRyG8hiQL/EufsV6/lCtNP0dogPQGwQAuUMJSE84NeiUsB3EQ/WPLa3Rf
	 aNOI9+gpdodGFFdYRjIcL8qEKWgbBBlxFPEy1xEI7Grcgq1kRGqBILO5TRvEmZ+Mlpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MCf5AhkZP7EpKEY0Jt15O5z5JR/Z0FdR53BKQfReeZQ=;
	b=CSW1NZKukwXe5wSbHIDRxnIEWGRqIwm0VhJAcqRH4kCvXM1/oCeHNip+YiTM0EuJJ75D
	 hSsT9dR6k0R9657QeDC/Tj4HoQHK2KaBaQgd4i76VHLMseihfeIuEAfh6JMF9UFm/grDn
	 DQaQXYTPOHMvf5vkv5uC0r1ZuK+BmQwrMjg4/c4i14+bfMRx1OelnElRvtvgxct7btatZ
	 cV7+EHkIWCAwwPOQ4W6F78jrRNsSSb497WNx8V7yZZVOr8TUH4HYOCB81h24wRZO2JZR4
	 jaA6Z7xBBQdt3rLL7bHqMetNFeZld7vFSdG8YtJ+5tVOgjryaMO6yGm5uRknTbSp7EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOfO0svs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA169606A33B;
	Wed, 23 Dec 2026 03:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOfO0svs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49ECD1F000D9;
	Wed, 23 Dec 2026 03:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797997943;
	bh=MCf5AhkZP7EpKEY0Jt15O5z5JR/Z0FdR53BKQfReeZQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DOfO0svsUYwO9O33mNwcdp/7kLf1DoQaqOghiamUMlVlURoSvljD5LMGC/F7CCvAz
	 dYCUoQhsW0zb1zynud3X1coouR1NDt/FrQMMeALIpHryu5eq9uDdnW1hKo2kOCVXmJ
	 LWVax8hbfVVZDh5Z3VXytm7QijX7VtvGQ/iGe8h7pAnvW5lCQtYHqYqIDJMupTU0rD
	 7mUYAQnjNhZeyT581ItiyfLae8cXA37mn3vDJ0LGdWi8miwUkXPnMTzWTT+7l3YvBD
	 8950tJHyGuuuvHXNXazYdNCBHL9cDIupcOPahGfO9BmNVgXiI+3QAtam4QSch0KfG+
	 z0xYBO3NhB6Ww==
Message-ID: <sashiko-outbox-285408@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 14/86] KVM: arm64: pvm: Save and clear the host
 generic authentication key
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-15-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-15-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 03:52:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: arm64: pvm: switch APGAKey_EL1 at vCPU load/put instead
  of entry/exit
- [Medium] KVM: arm64: pvm: missing __always_inline or NOKPROBE_SYMBOL
  on switch helpers
--

commit f8b8cd66ebeb8086c2c4a5d4ff1aa1613172025a
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Save and clear the host generic authentication key

This commit caches per-CPU generic pointer authentication support during
KVM context initialization in PVM mode, then saves and clears APGAKey_EL1
before guest entry and restores it on normal and panic exits.

> diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/swi=
tch.c
> index 23c128366abd7..c60c52eac314f 100644
> --- a/arch/arm64/kvm/hyp/vhe/switch.c
> +++ b/arch/arm64/kvm/hyp/vhe/switch.c

[ ... ]

> @@ -738,6 +739,13 @@ static void __sysreg_save_host_state_pvm(struct kvm_=
cpu_context *ctxt)
> =20
>  	ctxt_sys_reg(ctxt, SCTLR_EL1) =3D read_sysreg_el2(SYS_SCTLR);
>  	ctxt_sys_reg(ctxt, CPACR_EL1) =3D read_sysreg_el2(SYS_CPACR);
> +
> +	if (host_data_test_flag(PVM_GENERIC_AUTH)) {
> +		__ptrauth_save_key(ctxt, APGA);
> +		/* PVM exposes no PAuth state; never run PACGA with a host key. */
> +		write_sysreg_s(0, SYS_APGAKEYLO_EL1);
> +		write_sysreg_s(0, SYS_APGAKEYHI_EL1);
> +	}
>  }

[Severity: Medium]
Should APGAKey_EL1 be switched in kvm_vcpu_load_pvm() and
kvm_vcpu_put_pvm() rather than on every entry and exit?

In Linux arm64, APGAKey_EL1 is exclusively host-user state (stored in
struct ptrauth_keys_user and installed by ptrauth_keys_install_user()).
The EL1 host kernel does not use or modify it while a vCPU stays loaded,
and a PVM guest running at EL0 cannot change it, so its value is invariant
for the whole vCPU load just like TPIDR_EL0 and TPIDRRO_EL0.

Saving, clearing, and restoring APGAKey_EL1 in
__sysreg_save_host_state_pvm() and __sysreg_restore_host_state_pvm()
performs six system register accesses on every __kvm_vcpu_run_vhe() loop
iteration.  When an outer hypervisor traps APGAKey_EL1 (for example via
HCR_EL2.APK=3D0 or HFGRTR_EL2/HFGWTR_EL2), that can cause up to six traps
to the outer hypervisor on every inner VM exit.

Moving the save and clear to kvm_vcpu_load_pvm() and the restore to
kvm_vcpu_put_pvm() avoids that per-exit cost and also removes the need to
restore this user-only key on the panic path.

> =20
>  static void __sysreg_restore_host_state_pvm(struct kvm_cpu_context *ctxt)
> @@ -746,6 +754,10 @@ static void __sysreg_restore_host_state_pvm(struct k=
vm_cpu_context *ctxt)
>  		return;
> =20
>  	write_sysreg_el2(ctxt_sys_reg(ctxt, CPACR_EL1), SYS_CPACR);
> +	if (host_data_test_flag(PVM_GENERIC_AUTH)) {
> +		write_sysreg_s(ctxt_sys_reg(ctxt, APGAKEYLO_EL1), SYS_APGAKEYLO_EL1);
> +		write_sysreg_s(ctxt_sys_reg(ctxt, APGAKEYHI_EL1), SYS_APGAKEYHI_EL1);
> +	}
>  }

[Severity: Medium]
Can a kprobe on __sysreg_restore_host_state_pvm() or
__sysreg_save_host_state_pvm() panic the host or fire inside an RCU
extended quiescent state?

arch/arm64/kvm/hyp/vhe/switch.c is compiled into normal .text rather than
.hyp.text, so arch_populate_kprobe_blacklist() does not cover it.  With
these additions, __sysreg_restore_host_state_pvm() in particular has two
callers (__kvm_vcpu_run_vhe() and __hyp_call_panic()) and may be emitted
out of line without __always_inline or NOKPROBE_SYMBOL().

Both helpers run inside noinstr kvm_arm_vcpu_enter_exit() while DAIF is
masked and RCU is in an extended quiescent state, and
__sysreg_restore_host_state_pvm() runs before the synchronizing isb()
after __deactivate_traps() restores host vbar_el1.  A kprobe BRK taken
there can vector through __pvm_hyp_vector into hyp_panic() or trigger an
RCU violation.

Marking both helpers static __always_inline or adding NOKPROBE_SYMBOL()
would keep them out of kprobe reach.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D14
