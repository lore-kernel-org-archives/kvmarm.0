Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998138;
	b=PqesIBdXBDjUUmHKG/29hmw8cpUu0tDesJK0I9TkXwjzrHninUGCLrj32BDBLL89LY3p
	 LmwZ9Zgi8ni3dztBMpYRmtSbcFJ61bJVQOiCGUQoK5NLdoo5SKMGAJqgSdxycjld45G/U
	 boZ2ciERVTM7pGsp1W4vAgubhLaqnTF4leM6aFZkdLveDoqm57mBRmvJREjmDjC6FYY6h
	 maMZj9+TACSCExhK/eQNE10OkeaQcGQs+5SBrztoYwv7hI9+tHJzfUOzGm76ERfsfruwv
	 RnihWAhMJ8PcIHtcT5ZRtaD5oHgr/RVh0lHC0JERyvj04GuHfRiJX8uV5YMizBCVJIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998138;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YhjaKfWo2LvjtslklFsZ4AhkDsjerCB6SSHSlbgUAfA=;
	b=mrfck+hC5cRim40JB4TjlwVZdY51Zn0ZjDVmheoZaJHYDl+2jG3yRFzU/y5CSfVistuA
	 9PulsFomSajvPg6XhearL2tw2kxOReWc3QwuYt80Z/N0A8Rw5My4EQvLsFU92Vztcbzqr
	 27WSL19bNomVr6K7sDcx5Vt1Jzr9eWncNlWNTlgft+GuLUlmZiXXGymd0HmHw0CR9Ofmq
	 yDMy98f2pQ7Nu9uKDeXFn6VBl2nDoJBzRxpIpeZcU3kzZv9uAtU5Hwrn7GtGKY9Hesx66
	 bfYmqgqLaOQDh3TIJYYlS+GaPlCeLJiPzgjQZJbCbYhhGHdPMMfOaVoBLUyAI9bbhhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWySxmMB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB75606A31A;
	Wed, 23 Dec 2026 03:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWySxmMB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16CC71F000D9;
	Wed, 23 Dec 2026 03:55:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998138;
	bh=YhjaKfWo2LvjtslklFsZ4AhkDsjerCB6SSHSlbgUAfA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fWySxmMB1CUuHb/BqwFKZ5i65JaIMYQ9Rij+Y8/7KPIeok9NmHwi21qTQWQzLolZ2
	 txkZK6stpT0kXWSZ+SCCNwyWFSVjqA2v/QF8m1UfAEPcLYWKPzHpIG6KExZF+U2vPu
	 pNx22XHqevEqdzs0gArONiYskjzobYwTJOA/O/UP+v/gKXZG8kmf8Zst5Hyl3ppJ8W
	 61UTtUrrv/wnFNYp1BBXjV65lYVeoE+mpnuio+sUxSzYXCGnuYUtCqfSszPtW/rx0p
	 hA5RHByKpzXvRm1bs2cHIE+Utx8TOOtgHSHNT3BDxhvgpd1opdU1eBSb8J+7DX4gmA
	 jwWyU2Favhj/Q==
Message-ID: <sashiko-outbox-285421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 13/86] KVM: arm64: pvm: Context-switch SCTLR_EL1
 across the guest run loop
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-14-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-14-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 03:55:37 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] KVM: arm64: pvm: ungated guest TWEDEn/TWEDEL loaded into
  SCTLR_EL1
- [Medium] KVM: arm64: pvm: PVM_SCTLR_CLEAR clears SCTLR_EL1.SPAN
  without ARM64_HAS_PAN
- [Medium] KVM: arm64: PVM unconditionally clears SCTLR_EL1_nTWE,
  ignoring WFE policy
- [Medium] KVM: arm64: PVM unconditionally clears SCTLR_EL1_UCT,
  trapping all CTR_EL0 reads
- [Low] KVM: arm64: pvm: __pvm_load_sctlr() overrides host SCTLR_EL1.UCI
  errata trap
- [Low] KVM: arm64: pvm: verify if clearing ATA0/TCF0 blocks EL0 MTE
  IRG/GMI state
--

commit 762ceb3d68d59274c5054ae0b80f6eb9257326cb
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Context-switch SCTLR_EL1 across the guest run loop

This commit saves the host's SCTLR_EL1 before entering a PVM guest, loads a
composite SCTLR_EL1 that preserves host EL1 controls while applying guest
EL0 controls, and restores the host value on exit and on the panic path.

> diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/swi=
tch.c
> index efde374bd55db..23c128366abd7 100644
> --- a/arch/arm64/kvm/hyp/vhe/switch.c
> +++ b/arch/arm64/kvm/hyp/vhe/switch.c
> @@ -34,6 +34,59 @@ DEFINE_PER_CPU(struct kvm_host_data, kvm_host_data);
>  DEFINE_PER_CPU(struct kvm_cpu_context, kvm_hyp_ctxt);
>  DEFINE_PER_CPU(unsigned long, kvm_hyp_vector);
> =20
> +/*
> + * Controls shared by both guest modes. Keep the host's EL1 controls
> + * unless overridden below, as the host handles exits under the same SCT=
LR.
> + * In particular, EE controls host data accesses and translation table w=
alks.
> + */
> +#define PVM_SCTLR_GUEST_MASK	(SCTLR_EL1_TWEDEn | SCTLR_EL1_TWEDEL_MASK |=
 \
> +				 SCTLR_EL1_nAA)

[Severity: Medium]
Should SCTLR_EL1_TWEDEn and SCTLR_EL1_TWEDEL_MASK be excluded or gated here?

Unlike SCTLR_EL1_nAA, __pvm_load_sctlr() copies TWEDEn and TWEDEL without
checking FEAT_TWED (ID_AA64MMFR1_EL1.TWED). Because access_vm_reg() and
userspace KVM_SET_ONE_REG writes store those bits unmasked, a guest or VMM
can write non-zero values into RES0 bits when FEAT_TWED is absent or hidden
from the VM.

Even when FEAT_TWED is exposed, PVM_SCTLR_CLEAR clears nTWE so KVM can trap
WFE and yield via kvm_handle_wfx() -> kvm_vcpu_on_spin(). Copying guest
TWEDEn/TWEDEL lets a guest delay host WFE traps in both virtual EL1 and
virtual EL0 (even when guest nTWE is 1), stalling pCPU yielding under
oversubscription. Compare __compute_hcr() in this file, which clears
HCR_EL2_TWEDEn and HCR_EL2_TWEDEL when the guest has not set TWE.

[ ... ]

> +#define PVM_SCTLR_CLEAR		(SCTLR_ELx_A | SCTLR_EL1_E0E | SCTLR_EL1_UCT | \

[Severity: Medium]
Does clearing SCTLR_EL1_UCT unconditionally cause unnecessary VM exits on
CTR_EL0 reads?

Guest kernel cache-maintenance helpers (such as read_ctr) and userspace
cache-sync paths read CTR_EL0 at physical EL0 under PVM, and CTR_EL0 is not
handled in hyp_exit_handlers[], so every read takes a full exit out of
__kvm_vcpu_run_vhe(). On uniform CPUs (!ARM64_MISMATCHED_CACHE_TYPE) where
the VM's CTR_EL0 matches hardware, VHE/nVHE (vcpu_set_hcr()) and pKVM avoid
trapping CTR_EL0.

PVM could preserve SCTLR_EL1_UCT when host UCT is set, cache types are
uniform, the VM's CTR_EL0 matches hardware, and either the vCPU is in
virtual EL1 or guest SCTLR_EL1.UCT is set.

> +				 SCTLR_EL1_ATA0 | SCTLR_EL1_TCF0_MASK | \

[Severity: Low]
This rests on an ARM64 architectural detail I could not confirm from the
kernel source: when FEAT_MTE is implemented and SCTLR_EL1.ATA0 and
SCTLR_EL1.TCF0 are cleared, do EL0 tag-generation instructions (such as IRG
and GMI) still execute at physical EL0 using live GCR_EL1 and RGSR_EL1?

If so, because PVM does not switch SYS_GCR_EL1 or SYS_RGSR_EL1, a guest on
an MTE-capable host (particularly with CONFIG_KASAN_HW_TAGS, where
mte_set_kernel_gcr leaves KERNEL_GCR_EL1 loaded) could observe the host's
GCR_EL1 exclude mask or observe and advance the host CPU's RGSR_EL1 seed.

> +				 SCTLR_EL1_nTWI | SCTLR_EL1_nTWE | \

[Severity: Medium]
Can PVM honor kvm_vcpu_should_clear_twe() instead of unconditionally
clearing SCTLR_EL1_nTWE?

Always clearing nTWE forces every guest WFE to take a full VM exit into
kvm_handle_wfx() -> kvm_vcpu_on_spin() even on non-oversubscribed CPUs
where single_task_running() is true or when kvm-arm.wfe_trap_policy=3Dnotrap
is configured. Unlike vhe_vcpu_load(), nvhe_vcpu_load(), and
pkvm_vcpu_load(), pvm_vcpu_load() does not call vcpu_set_wfx_traps().

Virtual EL1, and virtual EL0 when guest SCTLR_EL1.nTWE is set, could leave
SCTLR_EL1_nTWE set when kvm_vcpu_should_clear_twe() returns true.

> +				 SCTLR_EL1_SPAN | SCTLR_EL1_UMA | \

[Severity: Medium]
Is it safe to clear SCTLR_EL1_SPAN unconditionally when ARM64_HAS_PAN is
disabled?

SCTLR_EL1.SPAN is architecturally RES1 when FEAT_PAN is not implemented.
When ARM64_HAS_PAN is disabled on a PAN-capable CPU (for example, an L1 VM
whose outer hypervisor masks ID_AA64MMFR1_EL1.PAN), clearing SPAN causes
guest exit to EL1 to set PSTATE.PAN=3D1 in hardware while host
uaccess_enable_privileged() is patched to a nop, breaking subsequent host
uaccess.

When ARM64_HAS_PAN is enabled, cpu_enable_pan() already clears SPAN in the
host's SCTLR_EL1, so dropping SCTLR_EL1_SPAN from PVM_SCTLR_CLEAR and
inheriting the host bit handles both cases.

[ ... ]

> +static __always_inline void __pvm_load_sctlr(struct kvm_vcpu *vcpu,
> +					     struct kvm_cpu_context *host_ctxt)
> +{
> +	u64 host =3D ctxt_sys_reg(host_ctxt, SCTLR_EL1);
> +	u64 guest =3D ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1);
> +	u64 mask =3D SCTLR_EL1_SA0 | SCTLR_EL1_UCI | SCTLR_EL1_DZE;
> +	u64 sctlr;

[ ... ]

> +	sctlr &=3D ~mask;
> +	if (vcpu_mode_priv(vcpu)) {
> +		if (guest & SCTLR_ELx_SA)
> +			sctlr |=3D SCTLR_EL1_SA0;
> +
> +		/* Allow guest EL1 to maintain caches by VA and issue DC ZVA. */
> +		sctlr |=3D SCTLR_EL1_UCI | SCTLR_EL1_DZE;
> +	} else {
> +		sctlr |=3D guest & mask;
> +	}

[Severity: Low]
Can setting SCTLR_EL1_UCI here bypass ARM64_WORKAROUND_CLEAN_CACHE?

When that workaround is active, cpu_enable_cache_maint_trap() clears
SCTLR_EL1_UCI in the host's SCTLR_EL1 so EL0 DC CVAU and DC CVAC trap to
user_cache_maint_handler() and get promoted to DC CIVAC. Unconditionally
enabling UCI at virtual EL1 (or copying guest UCI at virtual EL0) lets a
PVM guest execute raw DC CVAU and DC CVAC at physical EL0 without trapping.

Masking SCTLR_EL1_UCI with the host's SCTLR_EL1 bit, or rejecting
ARM64_WORKAROUND_CLEAN_CACHE when initializing PVM, would preserve the
workaround.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D13
