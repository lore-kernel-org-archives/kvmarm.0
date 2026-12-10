Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893073;
	b=m626+zxpFN7hEydGQmiIiKABOVfPzwWTTA8jsPlWlETzOuW5w7UWg0zfzRkue+xd8nAD
	 f4ZCGz7sPv4roZRR2lZWlh86TBQfhxidEA+LNsS1r8cj9Vsf5h6wjvK3vT1Ouo0Jk6mqO
	 4ItQd0d3a8GBd4MtRedka7t2ooUYnXAGBFiL5cGjQWcb7oxjXpmNeOmDlRIs1qCwJ5YtM
	 QHBMWCK0EvAE3e0dVXkpzg6C5U6kAk6A9Fr8PVOQzqkfzpYNCERWszok5sLdh47YTH3Zm
	 /fbRbpsgYnIgMHc/8tLHC0ScHpKdGMSTzVsrXAyaShrfJkbGdZuOwmx+JgRe/VYKsMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r6zl0rxT1AFNhdONVweZr3KAPRtRfmfvVoaAFtAdo5U=;
	b=RB9FmSNOLds/M42FnE/xEJW4gNjsXF1igHgeneAaJYAcblHCH067XNPMdcF5YJhq5Ibm
	 9K03pw1Qyvzo4TFPkE9YE4m85/pUK0yqwuCcM0SVWYqZxNmzTNtuMJsrZ0IX5DBJhiSeH
	 89x2pbkNOiPvlSsFOR1/LHi30kZSFjgh7e1MGMomE4aQNBKi6+Cin0dmaxlOSIAI2Sqku
	 diA3zSXcCBiMcZ5ducEt0OmdQZwBT1D0fJy/Ofnts0PxB+pN9jUmNXwkYTW7lqG4GzA+F
	 wAFe7MwJEURCy/RraVWkk1kUnAz+Rih3cbfpmQSG1EbF35PvRIFJk5XaS3hTrfAbFxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSXmKTSJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FDA606A323;
	Thu, 10 Dec 2026 08:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSXmKTSJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11BB41F0092B;
	Thu, 10 Dec 2026 08:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893073;
	bh=r6zl0rxT1AFNhdONVweZr3KAPRtRfmfvVoaAFtAdo5U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cSXmKTSJE8ZxcUKDGt+CDI5voFNMDGHhhSGS9Z+0M256RLBZNBYtnSy9muPg4jyGl
	 15MtZZy12umxPGmAuZx/+tEEveVp3BvNhcj0zrr7Wg6Iwta7zjNBVQCbPcuDmx0dcJ
	 lgiwkZhnwLZ7daxyj0qzHkOL3RpSr7M9YMPT/bm6SVfnzEzfbbwAs8K/PcX7nDbtlJ
	 L1kIueJIoMv/P1EDJVH1l6xFPAi9p2tAfksr04th1oKigXawd/ImQfFzXkfjzkNnT/
	 FwCPx23CQ9IR0VxqAQptO68sQybGCvK2h0KYD4pM2p5By/o10u3W8fRxsTGKxgx5C+
	 FPq+uK8AZM3iQ==
Message-ID: <sashiko-outbox-260598@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/18] KVM: arm64: selftests: Add pkvm_id_regs
 register and trap test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fuad Tabba" <fuad.tabba@linux.dev>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261210083513.2257593-12-fuad.tabba@linux.dev>
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-12-fuad.tabba@linux.dev>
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
Date: Thu, 10 Dec 2026 08:57:52 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KVM: arm64: selftests: assert_id_regs() requires non-zero
  ID_AA64MMFR4_EL1
- [Low] kvm: arm64: unverified debug reg hardware readback in
  assert_debug_regs()
- [Low] KVM: arm64: guest_baseline() assumes SYS_ICC_SRE_EL1 always
  traps to EL2
- [Low] KVM: arm64: guest_sve() asserts clamped ZFR0 equals uncapped
  host EL0 value
--

commit eeca46d12821619973c448b48fef203942a361d1
Author: Fuad Tabba <fuad.tabba@linux.dev>

KVM: arm64: selftests: Add pkvm_id_regs register and trap test

This commit adds a new arm64 KVM selftest, pkvm_id_regs, that checks the ID
register view exposed to a protected VM, the register accesses that UNDEF,
debug registers, and the SVE and PtrAuth feature deltas.

> diff --git a/tools/testing/selftests/kvm/arm64/pkvm_id_regs.c b/tools/tes=
ting/selftests/kvm/arm64/pkvm_id_regs.c
> new file mode 100644
> index 0000000000000..57e0eca14de7b
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/arm64/pkvm_id_regs.c
> @@ -0,0 +1,284 @@

[ ... ]

> +static void assert_id_regs(void)
> +{

[ ... ]

> +	GUEST_ASSERT_EQ(read_sysreg_s(SYS_ID_AA64MMFR4_EL1), PVM_ID_AA64MMFR4_N=
I);
> +
> +	assert_aarch32_id_raz();
> +}

[Severity: Medium]
Can this assertion fail on pre-FEAT_FGT CPUs running pKVM?

pKVM does not require FEAT_FGT and uses HCR_EL2.TID3 in pvm_init_traps_hcr()
when ARM64_HAS_FGT is absent.  Without FEAT_FGT, CPUs need not trap all ID
registers under TID3, as noted in commit 75b2fdc1a821 ("KVM: arm64:
selftests: Cope with arch silliness in EL2 selftest").

On such hardware, reading SYS_ID_AA64MMFR4_EL1 returns 0 instead of trapping
to EL2 for PVM_ID_AA64MMFR4_NI, failing GUEST_ASSERT_EQ().  Since pKVM hides
ID_AA64MMFR0_EL1.FGT from protected guests, should this check also accept 0?

[ ... ]

> +static void assert_debug_regs(void)
> +{
> +	u64 addr =3D (u64)&brk_insn;
> +
> +	GUEST_ASSERT_RW(SYS_DBGBVRn_EL1(0), addr);
> +	GUEST_ASSERT_RW(SYS_DBGBCRn_EL1(0), DBGBCR_VAL);
> +	GUEST_ASSERT_RW(SYS_DBGWVRn_EL1(0), addr & ~7UL);
> +	GUEST_ASSERT_RW(SYS_DBGWCRn_EL1(0), DBGWCR_VAL);

[Severity: Low]
This rests on an ARM64 architecture detail that could not be confirmed from
the kernel source: can DBGBCR0_EL1, DBGWCR0_EL1, DBGBVR0_EL1, or DBGWVR0_EL1
read back any bit differently from DBGBCR_VAL, DBGWCR_VAL, addr, or
addr & ~7UL (such as RES1, RAO, RAZ/WI, or unimplemented bits)?

If so, assert_debug_regs() can fail intermittently.  Once the first trapped
read in GUEST_ASSERT_RW() assigns guest debug ownership in
pvm_trap_dbg_wb_reg(), each write_sysreg_s() loads hardware via
__debug_restore_state().

If a host exit occurs before the subsequent read_sysreg_s(),
__debug_switch_to_host_common() saves the hardware readback into
vcpu_debug_state, so GUEST_ASSERT_EQ() in GUEST_ASSERT_RW() will fail if any
bit differs from pattern.

[ ... ]

> +	/* EL2 emulates ICC_SRE_EL1 with a fixed value. */
> +	GUEST_ASSERT_EQ(read_sysreg_s(SYS_ICC_SRE_EL1),
> +			ICC_SRE_EL1_DIB | ICC_SRE_EL1_DFB | ICC_SRE_EL1_SRE);

[Severity: Low]
Does SYS_ICC_SRE_EL1 actually trap to EL2 on all hosts?

__vgic_v3_activate_traps() only clears ICC_SRE_EL2_ENABLE when
vgic_v3_has_v2_compat is enabled, and notes ICC_SRE_EL2.Enable may be
RAO/WI.  On GICv3-only or GICv5-legacy hosts that branch stays disabled, so
reads do not trap to pvm_gic_read_sre() and the comment above does not hold.

This also rests on an ARM64 architecture detail that could not be confirmed
from the kernel source: with ICC_SRE_EL2.Enable =3D=3D 1 and ICH_HCR_EL2.En=
 =3D=3D
1, can an untrapped EL1 read of SYS_ICC_SRE_EL1 return DIB or DFB as 0?

Host gic_enable_sre() only sets ICC_SRE_EL1_SRE, and no-vgic.c only checks
the SRE bit when reads do not trap.  If DIB or DFB can read 0, this
GUEST_ASSERT_EQ() will fail on GICv3-only, GICv5-legacy, or RAO/WI
ICC_SRE_EL2.Enable systems.

[ ... ]

> +static void guest_sve(void)
> +{
> +	pkvm_guest_init();
> +	GUEST_ASSERT_EQ(SYS_FIELD_GET(ID_AA64PFR0_EL1, SVE, read_sysreg_s(SYS_I=
D_AA64PFR0_EL1)),
> +			ID_AA64PFR0_EL1_SVE_IMP);
> +	GUEST_ASSERT_EQ(read_sysreg_s(SYS_ID_AA64ZFR0_EL1), host_zfr0);
> +	GUEST_DONE();
> +}

[Severity: Low]
Can this equality check fail on newer CPUs whose ID_AA64ZFR0_EL1 fields
exceed pKVM's caps?

host_zfr0 is read from host EL0 via arm64_ftr_reg_user_value(), which
exposes raw 4-bit hardware field values from init_cpu_ftr_reg() without
upper enum clamping.  For protected guests, pvm_calc_id_reg() clamps each
field in pvmid_aa64zfr0 with min(sys_val, pvm_max) (e.g. SVEver <=3D SVE2p3=
).

On a CPU advertising a field value above pvm_max, host_zfr0 will differ from
the clamped guest register and fail GUEST_ASSERT_EQ() even though pKVM is
behaving as intended.  Clamping host_zfr0 to pvmid_aa64zfr0's ceilings would
avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210083513.2257=
593-1-fuad.tabba@linux.dev?part=3D11
