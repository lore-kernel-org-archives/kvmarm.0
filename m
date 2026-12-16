Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405943;
	b=rCE+Sf4fte7mI/rBF1p+7J7sf3+rup0yCSm2dPLFuQXeiPd7jxvLUCOBgBQ80PUx5Eqj
	 YRqyV01jUcmPR6nwUSPtqAD+4qt3pL/8+pfx2IKibOHq0YhwOzU4b+zrN1CfyH1fzZlXO
	 fmCpkU48i82bBO2P4QGk299ukvyycIyx0KXQ7Q8hXsmRewfGI3huY+a0HUIKkbn6pM6KG
	 8B92Oe9SBUMOW8n5yv6p8NmmjSk6YUrXSltIfkMMXSI7peIjrH1N9b2S5AjVUpooVlI25
	 m/yWas7CX5PCMiaxg5SJp6esyFkXMcMY9o0YSPvTNkkvET6Jk4u9mr/zTkFbjsYimEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2Wvt/DzA8R6v/nwqXk2rYa9j1s4BClE2HD8vE0Jlorg=;
	b=ZfknBkXG0a1J7nsHrHqWS4ADruu6+bFit5W+jP7VZDQYCiq+bl4N7/yL1sCdfs7Eb1b4
	 fWVpVLDciyI7SRMAneZIPBCWSK+4jAxVAOajATPuSegf9GkcsOWxB91HRIe0xC6zDhpSc
	 ar0PkOH3euRgxUZf6jNHe0nCD3G6C2lkO3peHA0E5v1cEyvh6RmzV/f84MELVyCJEMcXM
	 nKan/FgHA5mu9n6vMKBIlPzJHAngYClMFOb/sRfRbs1XdxJZLpPB2mYX8d2ceAWX8b7AI
	 9MuhDzoc7vo841+Z1VPZ0+EVIR5flUXYOAf5b8Jzy6ItaKna4o6TrqWOG6rlcv9hOpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BigAwuwg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6222C606A31D;
	Wed, 16 Dec 2026 07:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BigAwuwg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C63D01F00936;
	Wed, 16 Dec 2026 07:25:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797405943;
	bh=2Wvt/DzA8R6v/nwqXk2rYa9j1s4BClE2HD8vE0Jlorg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BigAwuwgfhxOmIGSI4Bqb9Ea167Sk9Jl6BYk8xjKLB5cbSqWJy9p0RW395LJMWfz9
	 1tZlAYbrqx44pcfJRltq6Cbzt/E7uLSDd/Q+axNV6cEk9cZuNyuejTRWHXnhXPYS89
	 CDK5kMEbxOBoyeAsvo5zEFxrlqeFBdyUxqi0y/QjJge0DE5Pb+OoZCxoo4hmBQB1AN
	 4mm433qw9kzOzSU3TeV0XsXnbUVnJw5pNjevHEL6ukUu/oaX+ADEKmE3O3bBupRiOo
	 +X7AWJaO9lIWjP/DfRN2DNI26Q8KcSPm9WcLOfMibCC5PRtqtVm2Vx8jDygt/7SwHp
	 OZxx6jZhdcZ1g==
Message-ID: <sashiko-outbox-272371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] KVM: arm64: selftests: Test exceptions injected
 with KVM_SET_VCPU_EVENTS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dan Carpenter" <dan@pereq.eu>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261216-nv-selftests-v1-3-edf9df930080@pereq.eu>
References: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
 <20261216-nv-selftests-v1-3-edf9df930080@pereq.eu>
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
Date: Wed, 16 Dec 2026 07:25:41 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] selftests/kvm: missing noinline on body() with global asm
  label mmio_load
- [Medium] selftests/kvm: L1_EL1 SError MMIO read_outcome() and docs
  contradict KVM
- [Low] selftests/kvm: test_case() misattributes libkvm KSFT_SKIP exits
  as NMEA
- [Low] selftests/kvm: describe_exit() reads kvm_run.mmio union on
  non-MMIO exits
- [Low] selftests/kvm: duplicates external_aborts.c helpers and fork
  isolation
- [Low] KVM: arm64: selftests: run() does not retry __vcpu_run() on
  EINTR
- [Low] KVM: arm64: selftests: unchecked waitpid() reads uninitialized
  status
- [Low] KVM: arm64: selftests: question on SCTLR2_EL1.NMEA and virtual
  SError
--

commit b36ab3cfb54148ed1bc96e7b9d8fac2634189aa8
Author: Dan Carpenter <dan@pereq.eu>

KVM: arm64: selftests: Test exceptions injected with KVM_SET_VCPU_EVENTS

This commit adds an arm64 KVM selftest that injects an SError or synchronous
external data abort via KVM_SET_VCPU_EVENTS across EL1, vEL2, and L2
contexts, masking states, exit types, and intervening userspace operations,
verifying that the guest takes the exception once with the expected target
EL, vector, and ESR.

> diff --git a/tools/testing/selftests/kvm/arm64/pending_exceptions.c b/too=
ls/testing/selftests/kvm/arm64/pending_exceptions.c
> new file mode 100644
> index 0000000000000..0e2be043b43ae
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/arm64/pending_exceptions.c
> @@ -0,0 +1,562 @@

[ ... ]

> +static void body(void)
> +{
> +	if (g_masked =3D=3D MASKED_NMEA)
> +		write_sysreg_s(read_sysreg_s(SYS_SCTLR2_EL1) | SCTLR2_EL1_NMEA, SYS_SC=
TLR2_EL1);
> +	if (g_masked !=3D UNMASKED)
> +		local_serror_disable();
> +	else
> +		local_serror_enable();
> +	isb();
> +
> +	if (g_exit =3D=3D EXIT_UCALL) {
> +		GUEST_SYNC(0);
> +	} else {
> +		u64 val =3D 0;
> +
> +		asm volatile(".global mmio_load\n"
> +			     "mmio_load: ldr %0, [%1]"
> +			     : "+r" (val) : "r" (MMIO_ADDR) : "memory");
> +		WRITE_ONCE(loaded, val);
> +	}

[Severity: Medium]
Should body() be marked noinline?  Because enter_l2() takes the address of
body() (forcing an out-of-line copy) while guest_code() calls it directly,
the compiler at -O2 can inline or clone body() into guest_code(), duplicati=
ng
the global mmio_load label and failing assembly (or breaking PC matching in
skip_aborted_load()).

[ ... ]

> +static int read_outcome(int context, int masked)
> +{
> +	if (context =3D=3D L2_TO_L1)
> +		return READ_DROPPED;
> +	if (masked !=3D UNMASKED)
> +		return READ_COMPLETES;

[Severity: Low]
This rests on an ARM64 architectural detail that could not be confirmed from
the kernel source: does SCTLR2_EL1.NMEA unmask a pending virtual SError
(HCR_EL2.VSE) at EL1 when PSTATE.A is set?  If so, taking the virtual SError
on mmio_load (taken_elr =3D=3D exit_pc, reads =3D=3D 2) in the L1_EL1 MASKE=
D_NMEA
MMIO-read case would be valid, and returning READ_COMPLETES here would cause
run_case() to fail the test.

> +	return context =3D=3D L1_EL1 ? READ_EITHER : READ_DROPPED;
> +}

[Severity: Medium]
Should read_outcome() return READ_COMPLETES for L1_EL1 unmasked SErrors
instead of READ_EITHER?

For a vCPU without EL2, kvm_inject_serror_esr() sets HCR_EL2_VSE without
setting PENDING_EXCEPTION, so commit_pending_events() leaves mmio_needed se=
t.
On the next KVM_RUN, kvm_handle_mmio_return() checks
kvm_pending_external_abort() (which only tests PENDING_EXCEPTION), completes
the MMIO read, and advances PC past mmio_load before guest entry.

The vCPU therefore never re-executes mmio_load with the virtual SError
pending, which contradicts the header comment and commit message (and
run_case()'s reads !=3D (on_load ? 2 : 1) check would reject a re-run load =
that
took a stage-2 abort first anyway).  Accepting READ_EITHER also lets a
regression that emulates SError entry on non-NV vCPUs, as fixed in commit
3bd107ed6b23 ("KVM: arm64: Only emulate an SError's entry for vCPUs with
NV"), pass silently.

[ ... ]

> +static bool vcpu_has_ras(struct kvm_vcpu *vcpu)
> +{
> +	u64 pfr0 =3D vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_ID_AA64PFR0_EL1));
> +
> +	return SYS_FIELD_GET(ID_AA64PFR0_EL1, RAS, pfr0);
> +}

[Severity: Low]
This duplicates vcpu_has_ras(), MMIO_ADDR, and SERROR_ISS from
arm64/external_aborts.c, which already tests KVM_SET_VCPU_EVENTS SError and
SEA injection.  Could these cases extend external_aborts.c or share common
helpers?  Similarly, test_case() hand-rolls fork()/waitpid() isolation and
TAP comments that kselftest_harness.h already provides (as used by
arm64/nv_s2_tlbi_test.c).

[ ... ]

> +static int run(struct kvm_vcpu *vcpu, struct ucall *uc, char *buf, size_=
t len)
> +{
> +	struct kvm_run *r =3D vcpu->run;
> +	int cmd;
> +
> +	if (__vcpu_run(vcpu)) {
> +		snprintf(buf, len, "KVM_RUN failed, errno %d", errno);
> +		return -1;
> +	}

[Severity: Low]
Should this retry __vcpu_run() while it returns -1 with errno =3D=3D EINTR,=
 as
_vcpu_run() in lib/kvm_util.c does?  Without the retry loop, a signal
interrupting KVM_RUN causes a spurious test failure.

[ ... ]

> +static void describe_exit(struct kvm_vcpu *vcpu, char *buf, size_t len, =
const char *what)
> +{
> +	struct kvm_run *r =3D vcpu->run;
> +
> +	snprintf(buf, len, "%s: exit reason %u, MMIO %s 0x%llx, pc 0x%lx", what=
, r->exit_reason,
> +		 r->mmio.is_write ? "write to" : "read from", r->mmio.phys_addr,
> +		 (unsigned long)vcpu_get_reg(vcpu, ARM64_CORE_REG(regs.pc)));
> +}

[Severity: Low]
Does describe_exit() read inactive kvm_run union members when r->exit_reason
is not KVM_EXIT_MMIO?  run_case() calls it on the exit_reason !=3D
KVM_EXIT_MMIO error path, so formatting r->mmio only for KVM_EXIT_MMIO (and
using exit_reason_str()) would avoid garbled failure messages.

[ ... ]

> +static void test_case(int kind, int context, int masked, int exit_kind, =
int op, bool el2)
> +{
> +	char name[128], buf[512];
> +	const char *err;
> +	int status;
> +	pid_t pid;

[ ... ]

> +	if (!pid) {
> +		err =3D run_case(kind, context, masked, exit_kind, op, buf, sizeof(buf=
));
> +		if (err =3D=3D SKIPPED)
> +			_exit(KSFT_SKIP);
> +		if (err)
> +			printf("# %s: %s\n", name, err);
> +		fflush(stdout);
> +		_exit(err ? 1 : 0);
> +	}
> +
> +	waitpid(pid, &status, 0);

[Severity: Low]
Can waitpid() return -1 (for example on EINTR) and leave status
uninitialized?  The WIFEXITED/WIFSIGNALED checks below would then read
uninitialized stack memory while leaving the child unreaped.

> +	if (WIFEXITED(status) && !WEXITSTATUS(status))
> +		ksft_test_result_pass("%s\n", name);
> +	else if (WIFEXITED(status) && WEXITSTATUS(status) =3D=3D KSFT_SKIP)
> +		ksft_test_result_skip("%s: no FEAT_DoubleFault2 and FEAT_SCTLR2\n", na=
me);

[Severity: Low]
Does mapping every child KSFT_SKIP exit to missing FEAT_DoubleFault2 and
FEAT_SCTLR2 misattribute skips coming from libkvm?  test_assert() on EACCES
and __TEST_REQUIRE() also exit the child with KSFT_SKIP, so using a distinct
exit code or probing vcpu_has_nmea() up front like test_supports_el2() would
keep the skip reason accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-nv-selftes=
ts-v1-0-edf9df930080@pereq.eu?part=3D3
