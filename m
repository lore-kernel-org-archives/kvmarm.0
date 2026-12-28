Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442875;
	b=WXGOdY31oLI0FprizPoFUKqDHX2RUZ4WXOmQwRMAZBcN1aXKuF/DXbMaqH/Nes7u3HTQ
	 1ewFDbNBX6kWM6wH6jMLzJUwaH+Y6UTN0MYlE34tnvgRkVVGYCbdHrwZKq0ZdXCydNRzI
	 r99JqqqEFyWBPwpxsnvhYkyvNj1ZOW1yjbsfE3pbkgYVUCin5+bRMwhZJWJ4c9jhX1Lpk
	 20ecWG4qRHOBXLwWWOat9Uep91gQhW/J7N0fP9Ioq/E7ILMxTu8eGdmY4Q1aUXmKF36uK
	 tfpa2jf5utGFeKrK4JAwWEATu8oddBmV0vzwVMDBelZDuY1AfKv9QtXe4hVcqouTrwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aSe+VcCRHMUEX9lGBfw+FaVuV0MVwj4w6wAWUynRVFU=;
	b=zKk3ZmQKys1QNG/kDlcWDJ1K7Xx8l/zNvOK3YAFL8YJ9aWoGLJS8P9JK+wzQ9a7+LeMu
	 LrP8WrgE59yLSthVa1BKLQZY1NSfIqws2AUoFje3KxIXaTvWMODl47fZu2P5z667k1xgs
	 MXkEh8EzLRaPN6SXC6H5zHri2luQb0e/kmI0Hv9dbpY8EuTrYTVpwI3+FnXhB3jLs3h55
	 hlvdGGWbe3ypzFSg4e0uFX8xgC9QOauaok7OShq/jy/lX3WJWleLl3EiPknfUMSAkkOIO
	 7S3flEI2+B26B+93s+DyG0ruCvH5OWxSbW46egFRWnvY89olMgbHum7P59eBVPgc8og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZjMcO3Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44720606A682;
	Mon, 28 Dec 2026 07:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZjMcO3Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E41FB1F000D9;
	Mon, 28 Dec 2026 07:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442875;
	bh=aSe+VcCRHMUEX9lGBfw+FaVuV0MVwj4w6wAWUynRVFU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aZjMcO3Q000YcWAxcbbAFnPgTtCieFcA1TEdKk2V28kfhKT728R3qyjGnV3bj3+0K
	 +GcEUEMdvr0TfwpvG5zpsB8GLGgjL9snpJxOB6SDjF088jU8EuYPpga6T2j6va7UuH
	 UpL/QUK69xV0nlVUXi+HX6qJIjKPU7GaGGzs2tgLt15NZW0Nn8EJ9pc/DdIxXg6Iae
	 jm0eBmJ+PC73DjB6uVnmbl9Ln0SuLA5IVfcZwAhptn2fHjr5bxY6S9Vq/XREUCksIe
	 08DT1VTQfX0lWc/WEvxCSc5z9wyWfnJ8Ncyzs4yQzyFCYrKv1GvU+f1b87Wn+L5h+9
	 /GIpbnamAfoZQ==
Message-ID: <sashiko-outbox-290114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] KVM: arm64: Work around AmpereOne timer erratum
 AC04_CPU_14
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haseeb Ashraf" <haseebashraf091@gmail.com>, kvmarm@lists.linux.dev
Cc: kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <a5882c208600997cd11050cb191d9af3244ee0e1.1798440271.git.haseeb.ashraf@siemens.com>
References: <cover.1798440271.git.haseeb.ashraf@siemens.com>
 <a5882c208600997cd11050cb191d9af3244ee0e1.1798440271.git.haseeb.ashraf@siemens.com>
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
Date: Mon, 28 Dec 2026 07:27:54 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KVM: arm64: disabling has_cntpoff() traps physical counter
  reads
- [Medium] KVM: arm64: AC04_CPU_14 lacks nested-virt gating and timer
  integration
- [Low] KVM: arm64: Does CNTHCTL_EL1TVT trap unhandled AArch32 CNTV_* on
  AC04?
- [Low] KVM: arm64: kvm_hyp_handle_timer() forces slow path for nested
  timer reads
--

commit 679394d8a6559f5eabfacd407c3110f5d5896f47
Author: Haseeb Ashraf <haseeb.ashraf@siemens.com>

KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14

This commit adds detection and a KVM workaround for AmpereOne erratum
AC04_CPU_14 by trapping guest physical and virtual timer registers on
affected CPUs with FEAT_ECV, clamping the programmed hardware CVAL, and
disabling CNTPOFF_EL2 under the workaround.

> diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
> index da5546fb71f73..032b6b35e11ed 100644
> --- a/arch/arm64/kvm/arch_timer.c
> +++ b/arch/arm64/kvm/arch_timer.c

[ ... ]

> @@ -837,6 +851,12 @@ static void timer_set_traps(struct kvm_vcpu *vcpu, s=
truct timer_map *map)
>  			tvt =3D tpt =3D true;
>  	}
> =20
> +	/* AC04_CPU_14: trap the timer registers, whatever the context */
> +	if (has_broken_timer_cval()) {
> +		tvt =3D true;
> +		tpt =3D true;
> +	}

[Severity: Low]
This rests on architecture and hardware details that could not be confirmed
from the kernel source: does CNTHCTL_EL2.EL1TVT trap AArch32 CP15 accesses =
to
CNTV_TVAL, CNTV_CTL, and CNTV_CVAL, and does AmpereOne AC04 / AC04_1 r0p0
implement AArch32 at EL0 or EL1?

If both are true, setting CNTHCTL_EL1TVT unconditionally here (and in
__timer_enable_traps()) will trap those CP15 accesses from an AArch32 guest=
 or
compat EL0 task.  Because cp15_regs[] and cp15_64_regs[] in
arch/arm64/kvm/sys_regs.c omit AArch32 CNTV_TVAL, CNTV_CTL, and CNTV_CVAL,
kvm_handle_cp_32() and kvm_handle_cp_64() would fall through to
unhandled_cp_access() and inject an undefined instruction exception.

[ ... ]

> diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/swi=
tch.c
> index dc7cb4136cc8d..0c5673cd73169 100644
> --- a/arch/arm64/kvm/hyp/vhe/switch.c
> +++ b/arch/arm64/kvm/hyp/vhe/switch.c
> @@ -292,6 +292,17 @@ static bool kvm_hyp_handle_timer(struct kvm_vcpu *vc=
pu, u64 *exit_code)
>  	if ((esr & ESR_ELx_SYS64_ISS_DIR_MASK) !=3D ESR_ELx_SYS64_ISS_DIR_READ)
>  		return false;
> =20
> +	/* With AC04_CPU_14 the HW CVAL and status are not the guest's: slow pa=
th */
> +	if (has_broken_timer_cval() && vcpu_el2_e2h_is_set(vcpu)) {
> +		switch (esr_sys64_to_sysreg(esr)) {
> +		case SYS_CNTP_CTL_EL0:
> +		case SYS_CNTV_CTL_EL0:
> +		case SYS_CNTP_CVAL_EL0:
> +		case SYS_CNTV_CVAL_EL0:
> +			return false;
> +		}
> +	}

[Severity: Low]
Does kvm_hyp_handle_timer() need to bail out to the host slow path for nest=
ed
VHE guest hypervisor timer reads?

Returning false forces a full guest-to-host world switch plus a
timer_save_state() and timer_restore_state() cycle in
kvm_arm_timer_read_sysreg() on every trapped read.  Since timer writes trap
and timer_save_state() preserves the memory copy, __vcpu_sys_reg(vcpu,
CNTHP_CVAL_EL2) and CNTHV_CVAL_EL2 already hold the guest's exact CVAL, and
ISTATUS can be computed in EL2 just like compute_emulated_cntx_ctl_el0().

[ ... ]

> diff --git a/include/kvm/arm_arch_timer.h b/include/kvm/arm_arch_timer.h
> index 80f96ea59f1ae..da2014f4ce197 100644
> --- a/include/kvm/arm_arch_timer.h
> +++ b/include/kvm/arm_arch_timer.h
> @@ -157,9 +157,41 @@ static inline bool has_broken_cntvoff(void)
>  	return static_branch_unlikely(&broken_cntvoff_key);
>  }
> =20
> +/*
> + * AmpereOne AC04_CPU_14: the HW inverts the timer condition when CVAL i=
s 2^63
> + * or more counts away from the counter. The guest timer registers trap =
(the
> + * virtual ones need FEAT_ECV), the vcpu holds the guest's CVAL, and the=
 HW
> + * gets a value derived from it: see timer_hw_cval().
> + */
> +static inline bool has_broken_timer_cval(void)
> +{
> +	return IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
> +	       !is_protected_kvm_enabled() &&
> +	       cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14) &&
> +	       cpus_have_final_cap(ARM64_HAS_ECV);
> +}

[Severity: Medium]
As reported by Marc Zyngier on v1 [1], should AC04_CPU_14 be gated against
nested virtualization and integrated with the existing timer workarounds?

Because L0 exposes host MIDR_EL1 and FEAT_ECV (via limit_nv_id_reg()) to L1,
has_broken_timer_cval() also activates inside an L1 KVM guest on an affected
host.  L1 then traps L2's timer registers, causing L0's triage_sysreg_trap()
to forward L2 traps to L1 and amplify them back into L0 even though L0 alre=
ady
translates L2's CVAL.  Whether AmpereOne AC04 implements
ID_AA64MMFR4_EL1.E2H0 =3D=3D 0 like the broken_cntvoff_key heuristic in
kvm_timer_handle_errata() would need to be verified against the hardware
before reusing that check.

In kvm_hyp_handle_timer(), the early bail-out also bypasses the existing
SYS_CNTP_CVAL_EL0 and SYS_CNTV_CVAL_EL0 branches that already serve the mem=
ory
CVAL for !has_cntpoff() and has_broken_cntvoff().  In timer_restore_state(),
timer_hw_cval() is stacked after timer_apply_offset() with a second
kvm_phys_timer_read() and repeated has_broken_cntvoff() check rather than
sampling the counter once in a single CVAL translation helper.

>  static inline bool has_cntpoff(void)
>  {
> -	return (has_vhe() && cpus_have_final_cap(ARM64_HAS_ECV_CNTPOFF));
> +	return has_vhe() && cpus_have_final_cap(ARM64_HAS_ECV_CNTPOFF) &&
> +	       !has_broken_timer_cval();
> +}

[Severity: Medium]
Does disabling has_cntpoff() under AC04_CPU_14 needlessly trap guest physic=
al
counter reads?

With has_cntpoff() returning false, timer_set_traps() clears CNTHCTL_EL1PCT=
EN
whenever a VM has a non-zero physical counter offset (such as after
KVM_ARM_SET_COUNTER_OFFSET or live migration), trapping every guest CNTPCT_=
EL0
and CNTPCTSS_EL0 read into kvm_handle_cntxct() instead of offsetting in
hardware.  Since AC04_CPU_14 only affects the CVAL comparator and tpt =3D t=
rue
already keeps the guest's physical CVAL in memory, CNTPOFF_EL2 could stay
enabled by clamping hardware CVAL with timer_hw_cval() in __activate_traps()
and __deactivate_traps() without reading hardware CVAL back.

[1] https://lore.kernel.org/r/86v751urnz.wl-maz@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798440271.gi=
t.haseeb.ashraf@siemens.com?part=3D2
