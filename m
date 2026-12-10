Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913351;
	b=bUPozffnRRyZ0/ZDjI2XMiLn7WOMVHo7VsjHkxr78oucMGic2cx68HV3ORx9kB/oP7kw
	 sciRK4m5krFHQIB0/U5hw2fvCCyvAuuKdq3/WP3zcwyiVOJ8kNZRBfiBPyvfOyti4h/w1
	 ma00jIKK570R94glfT784mKMN5HEMQNH6HYn7Mz6g8uy9Jf25r6UcfLGt1YiFoIlNTsUJ
	 R6eoOj2+yBjA/sM/XC4ZMM/xYsMN0oxyTrL9rDoCsQb/PXOaJXU9KpZwpTdNmhv5qx59b
	 T89cT27lkCaVzhgoOrjaWUxbxycz+AGW7xdVZq2z4KZsYIn60LAevMpuwLosf06Y2jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913351;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ugl4IQumS8IJ9mu9lBanEui6e3VSzLaIigrkCVy4Xao=;
	b=CcPi2/doRlfAZS8i2m4JewpkbYGZ4jX2w6khWNdiUehP+wuPq9+IWbNSNBx6yhoJkhuG
	 MoIuE/cE0yGHhvyV7nBK/BrrgI2q2OhBaohtw1dPzlB4gm90ptIBu+usZ8uZkNxA+/jAr
	 IDWaYhKOt6U2Hs63t6Ae1bJUyiPktVZznQ9yk4m++SGMsIxkw+nbqU9hPM0dVRUrOdnfw
	 uRgP2RktndskAy68wJDkSlJVglGLh+X00QdIiJsuudEa0zEvXR+hiw07L2eS8V+/lnTuO
	 6M4FtsoXPj92Ef+syiyB+Ugz6NRRTK7+z8CrxJrILLxGPZSjYODeJ/A50EAsC/jLzeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bh2cbnC9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D319606A31A;
	Thu, 10 Dec 2026 14:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bh2cbnC9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 728691F0092B;
	Thu, 10 Dec 2026 14:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913350;
	bh=ugl4IQumS8IJ9mu9lBanEui6e3VSzLaIigrkCVy4Xao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bh2cbnC9fdQ+rt1EWAE6fVIVV8YqYWvUvfAs1Z2mj95dAZ7I3Gah6hL1gHJI27VQh
	 yw2FH+UErFkO+xiCetXk6/u+MozQcDiz6FlM5Of1H6gl/nNvrEZ0E4ApbtAxmWQESo
	 Z7Ta18wjzSwV5vu0eAdorI6nCs4RUuOo1ZoXsCL/mHKDZB2U/hX40gjqgKhiKtYQv5
	 +3mYcbQMkOXTDICsfqxbmrEL8r1r7cnZ6s1ZrLIimfbC+BfXOxzf5NdTlV0IyQXsID
	 N9/qStZvJE5PDsyRBusIK9giRsyEgx4HNbxbTeXfvd2/s4i5wrrXI6i3Kl5LUWtkwG
	 xUxplPt3d/x4g==
Message-ID: <sashiko-outbox-261311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] KVM: selftests: arm64: Test the nested vtimer
 offset and an L2 timer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haseeb Ashraf" <haseebashraf091@gmail.com>, kvmarm@lists.linux.dev
Cc: kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <d876936c775d5a3f5f08427c174964212e72bb7e.1796901286.git.haseeb.ashraf@siemens.com>
References: <cover.1796901286.git.haseeb.ashraf@siemens.com>
 <d876936c775d5a3f5f08427c174964212e72bb7e.1796901286.git.haseeb.ashraf@siemens.com>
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
Date: Thu, 10 Dec 2026 14:35:50 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] selftests/kvm: silent ECV skip and raw printf SKIP in
  hello_el2.c
- [Low] selftests/kvm: main() omits TCR_EPD1_MASK when copying TCR_EL2
  to TCR_EL1
- [Low] KVM: selftests: arm64: broken !has_vgic fallback in hello_el2
  main()
- [Low] selftests/kvm: arm64: hello_el2 assumes raw host CNTPCT_EL0
  range
- [Low] kvm: arm64: l2_irq_handler() does not ignore IAR_SPURIOUS
  interrupts
--

commit a8c0873e759ae02a29aec25051fcfd75db0624e0
Author: Haseeb Ashraf <haseeb.ashraf@siemens.com>

KVM: selftests: arm64: Test the nested vtimer offset and an L2 timer

This commit extends hello_el2.c to verify EL02 virtual timer readback
across CNTVOFF_EL2 updates when FEAT_ECV is present, and adds an L2
guest subtest when a vGICv3 is available to check the virtual counter
offset and timer interrupt delivery.

> diff --git a/tools/testing/selftests/kvm/arm64/hello_el2.c b/tools/testin=
g/selftests/kvm/arm64/hello_el2.c
> index 3bd3596f5fb1e..793cc3065cfa6 100644
> --- a/tools/testing/selftests/kvm/arm64/hello_el2.c
> +++ b/tools/testing/selftests/kvm/arm64/hello_el2.c
> @@ -8,9 +8,130 @@

[ ... ]

> +static void l2_irq_handler(struct ex_regs *regs)
> +{
> +	u32 intid =3D gic_get_and_ack_irq();
> +
> +	GUEST_ASSERT_EQ(intid, l2_vtimer_irq);
> +	WRITE_ONCE(l2_irq_time, timer_get_cntct(VIRTUAL));
> +	timer_set_ctl(VIRTUAL, CTL_IMASK);
> +	WRITE_ONCE(l2_timer_irqs, READ_ONCE(l2_timer_irqs) + 1);
> +	gic_set_eoi(intid);
> +}

[Severity: Low]
Should l2_irq_handler() ignore IAR_SPURIOUS before asserting on intid?

After masking the timer and writing EOIR, the handler returns to
guest_l2_code() with IRQs still enabled.  On systems slow to retire
timer interrupts, a spurious interrupt returning IAR_SPURIOUS will abort
the test at GUEST_ASSERT_EQ(), as addressed for the other timer tests
in 056c15669a01 ("KVM: arm64: selftests: Deal with spurious timer
interrupts").  Returning early when intid =3D=3D IAR_SPURIOUS matches the
other GICv3 handlers in tools/testing/selftests/kvm/arm64/.

[ ... ]

> +static void test_timer_offset(void)
> +{
> +	u64 offset =3D read_sysreg(cntvoff_el2);
> +	u64 margin =3D msec_to_cycles(60000);
> +	u64 now =3D timer_get_cntct(PHYSICAL);
> +	u64 cval =3D now + margin;
> +
> +	GUEST_ASSERT(now < INT64_MAX - margin);

[Severity: Low]
Can this assert fail spuriously on a host whose raw CNTPCT_EL0 has bit
63 set?

Because main() does not configure a VM counter offset via
KVM_ARM_SET_COUNTER_OFFSET or KVM_REG_ARM_PTIMER_CNT,
kvm_timer_vcpu_init() leaves poffset at 0 and timer_get_cntct(PHYSICAL)
reads the host's raw CNTPCT_EL0.  When running inside a host VM with a
high physical counter value or negative offset, test_timer_offset() will
abort here, and guest_l2_code() similarly asserts upper bounds directly
against the raw physical counter.  Initializing the guest physical
counter in main() (as arch_timer_edge_cases.c does) or rebasing
cntvoff_el2 relative to now would avoid depending on the host's raw
counter value.

[ ... ]

> @@ -36,6 +157,13 @@ static void guest_code(void)
>  	else
>  		GUEST_ASSERT_EQ(e2h0, ID_AA64MMFR4_EL1_E2H0_NI_NV1);
> =20
> +	/* Trapping the EL02 timer registers, so that reads are exact, needs EC=
V */
> +	if (SYS_FIELD_GET(ID_AA64MMFR0_EL1, ECV, mmfr0))
> +		test_timer_offset();

[Severity: Low]
Should skipping test_timer_offset() when ID_AA64MMFR0_EL1.ECV is 0
report a skip reason instead of skipping silently?

Similarly, when !has_vgic in main(), the test prints a raw "SKIP: ..."
string via printf() and exits with a bare return 0 rather than using
kselftest.h wrappers (ksft_test_result_skip() / ksft_finished()) or the
shared print_skip() helper from test_util.h.

[ ... ]

> @@ -54,6 +182,36 @@ int main(void)

[ ... ]

> +		tcr_mask =3D GENMASK_ULL(5, 0) | TCR_IRGN0_MASK | TCR_ORGN0_MASK |
> +			   TCR_SH0_MASK | TCR_TG0_MASK | TCR_IPS_MASK | TCR_DS;
> +		tcr =3D vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TCR_EL1)) & ~tcr_mask;
> +		tcr |=3D vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TCR_EL2)) & tcr_mask;
> +		vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TCR_EL1), tcr);

[Severity: Low]
Should tcr_mask also include TCR_EPD1_MASK (and TCR_TBI1), or copy
SYS_TCR_EL2 directly as nv_pre_fault_memory_test.c does?

SYS_TCR_EL1 resets to 0 (EPD1=3D0, TG1=3D0b00, which is not a valid TG1
encoding in arch/arm64/tools/sysreg) and SYS_TTBR1_EL1 resets via
reset_unknown() to 0x1de7ec7edbadc0deULL.  This rests on an ARM64
architectural detail that could not be confirmed from the kernel source:
with SCTLR_EL1.M =3D=3D 1 and TCR_EL1.EPD1 =3D=3D 0, is an implementation
permitted to initiate speculative stage-1 walks through TTBR1_EL1 even
when guest_l2_code() performs no upper-half VA accesses?  If yes,
leaving EPD1=3D0 against the poison TTBR1_EL1 and reserved TG1=3D0b00
permits invalid speculative walks or unexpected faults in L2.

[ ... ]

> +	} else {
> +		printf("SKIP: L2 timer test requires a vGICv3\n");
> +	}
> +	sync_global_to_guest(vm, has_vgic);
> +	sync_global_to_guest(vm, l2_vtimer_irq);
>  	kvm_arch_vm_finalize_vcpus(vm);
> =20
>  	vcpu_run(vcpu);

[Severity: Low]
Can vcpu_run() succeed if the !has_vgic branch is ever taken?

On the first KVM_RUN of a vCPU with KVM_ARM_VCPU_HAS_EL2,
kvm_arch_vcpu_run_pid_change() unconditionally calls
kvm_vgic_vcpu_nv_init() -> kvm_vgic_set_owner(), which returns -EAGAIN
when !vgic_initialized(vcpu->kvm), causing vcpu_run() to abort rather
than skipping only the L2 timer test.  Because init_subsystems() in
arch/arm64/kvm/arm.c already requires GICv3 (or GICv5 with GICv3
compat) for KVM_MODE_NV, this else branch is unreachable today; using
TEST_REQUIRE(test_supports_el2()) or TEST_REQUIRE(vm->arch.has_gic)
would match vm_supports_el2() and remove the dead fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796901286.gi=
t.haseeb.ashraf@siemens.com?part=3D5
