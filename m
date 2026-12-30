Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622821;
	b=kAxbSvag8WGZ5Jva7LaMDt1vsLTvbrUNGyXBrnEF8PnZiyG6YKmCDM8Q8hJvyVq+WNy6
	 ToLAxVqqtpcNudJA9n07JD8iSGREwhB1DAy7sQd7Q+pxHAzhR45U84/kTPKIMnThY+Xf9
	 a9K7TF3Y2RrJR0ANERLcU4zrOaQJ/EgTu4GUY+8goR2dJVL0Au5FGg0JV0L2etDWUSZGx
	 r8Xkb0ZaCDbpjGLxxY5alDrf0V/keU7BBkJ97Sgc91mRgKVr1no1tfdJHGZGiieRe2cPt
	 te8uHkZ1fHL6v4wRhN6nT1SnxayXhsIwjtkcoM268RG8c+F2TDgKdOK6wmiPmlkvMsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4c4+Lm/EBzRWeelBR893U2B9giyIZGZq5BmZfN7P9pQ=;
	b=WxuGpyVsk1LPLGZWPc2i+hCh1WRV5O/LaNP65Fk3uBVSd+/8OWCktD3Fn/JK+ATy3r3l
	 fVUynTD2xSmmiIbMfOJzFVrG6qH+bhEfKD1wKj6x7kCLnhW0cmOr7LQtsrgQtFZOilt/4
	 f+zXQWjMUAIXNZKo2a5UrBqYMzOqYn72ZPX8xRcs4CKNsgxPZ+KFfH4jGAxx4occXzLfE
	 WFD1eUFtSlEioqYhOw/wo1CY5CgruacFzvL9Iju/FhUBdIasfrp5dyGaiR0f5EmHE6CFU
	 CzXcj75V04k8P6fJE/+98/Tg0mp+8w4UWV6gMOPk+z3OIEslb7J4Muxmy9H1I/bbFFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QYu/z4zO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB33606A31F;
	Wed, 30 Dec 2026 09:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYu/z4zO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1E181F000D9;
	Wed, 30 Dec 2026 09:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622821;
	bh=4c4+Lm/EBzRWeelBR893U2B9giyIZGZq5BmZfN7P9pQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QYu/z4zORmXaDMZvkz9SXohzYbFEuzY/TZoUgLLD8ckLN7qEVVUivjE5T0ACCPoN7
	 yu8So766Lt6/PgbLG1/EAs4Wu3bwSrq8vaLYOHBHVRpxoWsJufGb6WhrRroKuCEFMa
	 cuifrDf4fMnEoml3PnkTdUyOdEx2Sfi8p2/e6nAkErsn6dPlThVzZwmSdvIUiU6vtB
	 szkoOVlZ99sYOxT6TOpvptHsJ4B+vR8xmrbpyxqBT5JrH5gWqJ46WLBRJV7FPwpmEs
	 2CF902/a+ZWzWUIkmbv2BH2/fZSrc1Q6LMNrvs54fyyG017fooPq0sWHSUCIpLsVzH
	 sKqwSAKPDnjQw==
Message-ID: <sashiko-outbox-292591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] KVM: selftests: arm64: Test timer deadlines 2^63
 counts ahead
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haseeb Ashraf" <haseebashraf091@gmail.com>, kvmarm@lists.linux.dev
Cc: kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261230091347.346701-5-haseebashraf091@gmail.com>
References: <20261230091347.346701-1-haseebashraf091@gmail.com>
 <20261230091347.346701-5-haseebashraf091@gmail.com>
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
Date: Wed, 30 Dec 2026 09:27:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] KVM: selftests: arm64: test_timers_far_ahead() omits zero timer
  offset path
- [Low] selftests/kvm: unconfirmed 64-bit CVAL width in
  test_timers_far_ahead()
--

commit 2ab1038f8bad290bb9809f6928c2616890b7a107
Author: Haseeb Ashraf <haseeb.ashraf@siemens.com>

KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead

This commit adds test_timers_far_ahead() to arch_timer_edge_cases to
verify that enabled, unmasked timers programmed near or above 2^63 counts
ahead, or at UINT64_MAX, stay unmet across vCPU migration.

> diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/=
tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
> index d46799ff91dc1..0681e8d9d1f17 100644
> --- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
> +++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
> @@ -605,6 +605,63 @@ static void test_set_cnt_after_tval_max(enum arch_ti=
mer timer, irq_wait_method_t
>  	local_irq_enable();
>  }
> =20
> +/* Enable the timer with 'cval', which must not be met, and check it hol=
ds */
> +static void check_cval_unmet(enum arch_timer timer, u64 cval)
> +{
> +	set_cval_irq(timer, cval, CTL_ENABLE);
> +	isb();
> +	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
> +	GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
> +
> +	/*
> +	 * Exit and reload the timer on another physical CPU. A HW timer that
> +	 * wrongly fired is injected on the way back, and taken as soon as IRQs
> +	 * are unmasked.
> +	 */
> +	local_irq_enable();
> +	userspace_migrate_vcpu();
> +	isb();
> +	assert_irqs_handled(0);
> +	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
> +	GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
> +	timer_set_ctl(timer, CTL_IMASK);
> +}
> +
> +/*
> + * CVAL is compared with the counter as an unsigned 64-bit value, so a
> + * deadline is not met before the counter reaches it, however far away it
> + * is. Some HW (AmpereOne AC04_CPU_14) inverts the condition when CVAL is
> + * 2^63 or more counts ahead. That is visible as soon as the timer is
> + * enabled, so nothing needs to wait here.
> + */
> +static void test_timers_far_ahead(enum arch_timer timer)
> +{
> +	u64 margin =3D msec_to_cycles(1000);
> +	/* Valid counter values for any counter width */
> +	u64 cnts[] =3D { 0, BIT_ULL(55) };
> +	u64 cval;
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(cnts); i++) {
> +		/* Just below 2^63 counts ahead */
> +		local_irq_disable();
> +		reset_timer_state(timer, cnts[i]);
> +		cval =3D timer_get_cntct(timer) + BIT_ULL(63) - margin;
> +		check_cval_unmet(timer, cval);
> +
> +		/* Just above */
> +		local_irq_disable();
> +		reset_timer_state(timer, cnts[i]);
> +		cval =3D timer_get_cntct(timer) + BIT_ULL(63) + margin;
> +		check_cval_unmet(timer, cval);
> +
> +		/* All ones */
> +		local_irq_disable();
> +		reset_timer_state(timer, cnts[i]);
> +		check_cval_unmet(timer, UINT64_MAX);
> +	}
> +}

[Severity: Low]
This question rests on an arm64 architecture detail that could not be
confirmed from the kernel source: on hardware with a system counter
narrower than 64 bits (at least 56 bits wide), can CNTx_CVAL_EL0 or the
timer comparator truncate, ignore, or wrap bits above the implemented
counter width?

test_timers_far_ahead() keeps cnts[] within 56 bits, but programs CVAL
with BIT_ULL(63) - margin, BIT_ULL(63) + margin, and UINT64_MAX, all of
which set bits above bit 55.  Commit fad4cf944839 ("KVM: arm64:
selftests: Determine effective counter width in arch_timer_edge_cases")
previously stopped assuming ~0 is always valid in this test.

If narrower hardware truncates upper CVAL bits on write or readback, the
GUEST_ASSERT_EQ(timer_get_cval(timer), cval) checks in check_cval_unmet()
will fail.  If the comparator wraps or ignores bits above an implemented
width of 63 bits or less, then for cnt =3D BIT_ULL(55) and delta =3D
BIT_ULL(63) - margin, BIT_ULL(63) drops out modulo 2^width so the
deadline lands in the past (cnt - margin), asserting CTL_ISTATUS and
failing assert_irqs_handled(0).

[ ... ]

> @@ -831,6 +888,7 @@ static void guest_run_iteration(enum arch_timer timer)
>  	test_timers_sanity_checks(timer);
> =20
>  	test_timers_past_counter_wrap(timer);
> +	test_timers_far_ahead(timer);
>  	test_timers_above_tval_max(timer);
>  	test_timers_in_the_past(timer);

[Severity: Low]
Does test_timers_far_ahead() omit the zero timer offset path?

Commit "KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14" adds
dedicated zero-offset overrides via has_broken_timer_cval() in paths such
as timer_restore_state() and timer_set_traps(), whereas non-zero offsets
already take the existing offset-emulation paths.

Here test_timers_far_ahead() runs after earlier tests in
guest_run_iteration() have already changed the counter offset, and every
subcase calls reset_timer_state(timer, cnts[i]), which sets a non-zero
offset via arch_timer_set_user().  A regression limited to the zero-offset
AC04_CPU_14 paths would therefore go undetected; running a far-ahead check
before the first set_counter() call (or with an explicit zero offset)
would cover them too.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230091347.3467=
01-1-haseebashraf091@gmail.com?part=3D4
