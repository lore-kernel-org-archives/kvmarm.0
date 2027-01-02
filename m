Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874570;
	b=In9y/wgpL1dldNaxsSbbRzNJeUZ7vnFlxKf27YXvd3BS3uUqG/fO94KPo7WINEDXShVO
	 BdVGtCifRhiCvbL6hMleudI4J2IV8AMcFeTPPVozpKENJy1aCWRcFYANrcxsfOrKzgbKc
	 I/Ccm1T6Q0Uaz5phn8iCzp9cg4ceqij/92yYkqqnuauuwOg5FNGRnRsjuzID1C2SdvNJp
	 lJ0DJtKIqQaidgGvKfO9mXKM4NeSm4YrVaXyx999OhyGD4LnTTqP7uuujQ0JzYnJ96iPO
	 d7wHVWqtl+KPteG3/mV6ECrJGYfjdqcmHVrwNmj/6Z+m5NQgVt20o7ofn56iT1JJX6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874570;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4lZiTRHhQLU5wcPFMAczfG8I77it1ksiBLcwLT1A9h0=;
	b=5npvMRporhtNE/TrI+T4MxmcIUllkLNiZyhi4nuReZbjRM3N7+ezLtRiD4EJyw+xXw8N
	 ZxoQNhp0zk9/uG31d9ormUlowY4ZoeflPDaqCpQpX8QsBJqss+uiasvstWYWAul19eOLI
	 Eo7NuUalPQ2qOPi17q2dc7vxK4SqSwA8qUQyl2MSeuXhis46o8DKQd4sqDeXe/CqQ9ZLB
	 p7duI634NLCY+WRRiJsaOvoaPN4tPCWycU2F1RjJ9WZnU/N/wuz18uTn2Wyfvx8kcU1aw
	 ZpCb+ZDZInedo2xTFagYkyRalAn6dooOh/ojCMBoDUtl+Rms35R0Ylgd0woAy1uVwnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hImEbKzz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CEC606A687;
	Sat,  2 Jan 2027 07:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hImEbKzz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F5141F000CA;
	Sat,  2 Jan 2027 07:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798874569;
	bh=4lZiTRHhQLU5wcPFMAczfG8I77it1ksiBLcwLT1A9h0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hImEbKzz3WpounE7/rboYQMUwWCo1XTzdTUUbLXSvQvZWh8OwkwDmn2iP5KPO8Qoy
	 8VYy/ZXi9DOg9TOY0INfWulGq16hTotzTms5ufciLp2oXr/QCoQTqldukGolxF1OKh
	 8b+12lZ3M/IfJn9WFANmybcLUTPf2mOzHvCzrXvx58DEbSB4El7wxcqzS9xKakPX63
	 D5PMY68wv2TWYtic0mZWZwlDB0DZVqMEEbuNZVgH7miZNCdOAbU7AsU2zlc+zCdH4W
	 26A1yLtImGNhfNkKKlGSdKmeJeuz55TtZ6dPqeUHDAWtFosUsO5+WIgE3ocwQmPcDJ
	 L6q61ckpeB8rg==
Message-ID: <sashiko-outbox-295232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] KVM: selftests: arm64: Test timer deadlines 2^63
 counts ahead
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haseeb Ashraf" <haseebashraf091@gmail.com>, kvmarm@lists.linux.dev
Cc: kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20270102071158.347246-5-haseebashraf091@gmail.com>
References: <20270102071158.347246-1-haseebashraf091@gmail.com>
 <20270102071158.347246-5-haseebashraf091@gmail.com>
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
Date: Sat, 02 Jan 2027 07:22:49 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/kvm: CVAL width probe in check_far_ahead() bypassed
  when trapped
- [Low] selftests/kvm: silent skips in test_zero_offset() and
  check_far_ahead()
- [Low] selftests/kvm: 64-bit CVAL wraparound in check_far_ahead() with
  zero offset
- [Low] selftests/kvm: leaked local_irq_disable() in
  test_timers_far_ahead()
--

commit 8e9bdb6e7216bf9a5c4f9abe976c7d480a4e2b33
Author: Haseeb Ashraf <haseeb.ashraf@siemens.com>

KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead

This commit adds tests to arch_timer_edge_cases.c for timer deadlines
around 2^63 counts ahead and at all ones, including a VM with zeroed
counter offsets, to cover AmpereOne erratum AC04_CPU_14.

> diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/=
tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
> index d46799ff91dc1..6d9fb71eec19d 100644
> --- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
> +++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
> @@ -605,6 +605,73 @@ static void test_set_cnt_after_tval_max(enum arch_ti=
mer timer, irq_wait_method_t

[ ... ]

> +static void check_far_ahead(enum arch_timer timer)
> +{
> +	u64 margin =3D msec_to_cycles(1000);
> +	u64 cnt;
> +
> +	/* CVAL may be narrower than 64 bits if the counter is: nothing to test=
 */
> +	timer_set_cval(timer, UINT64_MAX);
> +	if (timer_get_cval(timer) !=3D UINT64_MAX)
> +		return;

[Severity: Medium]
Can this CVAL width check detect a narrower hardware register when KVM traps
CVAL accesses?

test_timers_far_ahead() calls reset_timer_state() first, which configures a
non-zero counter offset.  On VHE hosts without FEAT_ECV_CNTPOFF (or with
has_broken_cntvoff() for virtual timers), a non-zero offset causes KVM to
trap guest CVAL accesses.  kvm_arm_timer_write() stores the untruncated
UINT64_MAX in software state, and timer_save_state() skips reading hardware
CVAL back while the offset is non-zero, so timer_get_cval() returns
UINT64_MAX regardless of hardware width.

With the guard bypassed, check_cval_unmet() programs cnt + BIT_ULL(63) -
margin.  timer_restore_state() writes the translated deadline to hardware
CVAL, where BIT_ULL(63) truncates away on narrower hardware, leaving a
deadline in the past that asserts CTL_ISTATUS and falsely fails the test.

Separately, on untrapped paths, it is an unconfirmed architectural detail
whether hardware with a narrower-than-64-bit counter can retain all 64 bits
in CVAL while comparing fewer bits; if so, reading back UINT64_MAX would
still miss narrower comparators.

> +	/* Just below 2^63 counts ahead */
> +	local_irq_disable();
> +	cnt =3D timer_get_cntct(timer);
> +	check_cval_unmet(timer, cnt + BIT_ULL(63) - margin);
> +
> +	/* Just above */
> +	local_irq_disable();
> +	cnt =3D timer_get_cntct(timer);
> +	check_cval_unmet(timer, cnt + BIT_ULL(63) + margin);

[Severity: Low]
Can these additions wrap around 64 bits when called from
guest_code_zero_offset()?

test_zero_offset() zeroes the counter offsets, so timer_get_cntct() reads
the live host counter.  If the host counter is already at or above
BIT_ULL(63) - margin (such as inside a nested-virtualization L1 VM with a
high L0 offset), cnt + BIT_ULL(63) + margin wraps below cnt, making the
deadline immediately met and failing check_cval_unmet() on healthy
hardware.  Checking that the computed cval is greater than cnt before
testing it would avoid false failures.

[ ... ]

> +static void test_timers_far_ahead(enum arch_timer timer)
> +{
> +	/* Valid counter values for any counter width */
> +	u64 cnts[] =3D { 0, BIT_ULL(55) };
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(cnts); i++) {
> +		local_irq_disable();
> +		reset_timer_state(timer, cnts[i]);
> +		check_far_ahead(timer);
> +	}
> +}

[Severity: Low]
Does test_timers_far_ahead() leave local IRQs disabled when
check_far_ahead() returns early?

Each loop iteration calls local_irq_disable() without a matching
local_irq_enable(), relying on check_cval_unmet() to re-enable IRQs.  When
CVAL is narrower than 64 bits, check_far_ahead() returns before reaching
check_cval_unmet(), returning to guest_run_iteration() with IRQs still
masked.  Pairing this with local_irq_enable() or dropping the redundant
disable here would keep IRQ state balanced across all paths.

[ ... ]

> @@ -982,6 +1064,22 @@ static void test_vm_cleanup(struct kvm_vm *vm)
>  	kvm_vm_free(vm);
>  }
> =20
> +/* The virtual counter offset is not zero by default, so set both to zer=
o */
> +static void test_zero_offset(enum arch_timer timer)
> +{
> +	struct kvm_arm_counter_offset offset =3D {};
> +	struct kvm_vcpu *vcpu;
> +	struct kvm_vm *vm;
> +
> +	if (!kvm_has_cap(KVM_CAP_COUNTER_OFFSET))
> +		return;

[Severity: Low]
Should this skip log why it was skipped when KVM_CAP_COUNTER_OFFSET is
unavailable, and similarly in check_far_ahead() when CVAL reads back
narrower than 64 bits?

Returning silently makes skipped coverage indistinguishable from a passing
run, whereas kselftest expects skips to report the missing prerequisite.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102071158.3472=
46-1-haseebashraf091@gmail.com?part=3D4
