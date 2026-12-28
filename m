Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442085;
	b=Arzbqy/zLwDOanuUJCyQiCuBzRKXVVjTtiRsBm+tG6hVpS+P99EUp6iyD97q0XnzBxGH
	 s326ofzaNT5N3/rHGu4y+u52oCSiISuRWXNaBy8SQl5ATtohHYwmg2kWYe4zrl0oSAgnx
	 eW+8Vln/ceGtmdfFM29U4nvGzT1na6ggDi0j3BWYGrOFVhmmEX7hijKsQe3xvIeM0PQNu
	 lVNlKIJp1ZarvF5bmMOtgAIjknwfi8FB9ztR39JRpaWwSbGa9Sz2rXzYcuMzrImGHOFFI
	 ZZFJYMnSN/f6Lv8aAMGofwMarQw6lvVreuNgSvtR0ZIC+OBFSU24MQalFHyNL7oAGZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442085;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tbZ1UoVDeiEYcPRt6/nT/ykefkiIuJ9gTU3hlnvS4AA=;
	b=J3hkss9ObNxnimWk390m7zfkWaC1g5vPOXMjGmrqqrYjxfdSC+fcXo1xLVIdOG9hyCt1
	 owAFN2YoQooITT9jk58M8Pl++GsBprcce4dx/bJJuGAQdWKhbaBioFRvvRAvN+jGavv5p
	 NtGrMov/i5srK6PLU8lqdAORVgbNX0TSh7JxUuSz6jcnUeCTh4cdtKKkc5Tz/0/VSrHkK
	 KCneqYHGy6V3MFnjJmgfjwK6K/qV/CVc4HaIN3ECNx6vrd1fZ3nLcp/Je3E75G/Ksb9eG
	 lV0brinmbfeCcY95DxCz4w8vclkYodcIYbWc6H4UsyFLlH3RSNvJ4bThAQuNH4xXe1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YT+Uc4MD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E296606A31F;
	Mon, 28 Dec 2026 07:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YT+Uc4MD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE0A81F000D9;
	Mon, 28 Dec 2026 07:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442084;
	bh=tbZ1UoVDeiEYcPRt6/nT/ykefkiIuJ9gTU3hlnvS4AA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YT+Uc4MDZQ5WmPaNnggNsGZZl0j8c/VtMnXJNtjXojGHRtiib2TzM3llGRpV6F1qQ
	 di4IhkOdh08M8Aq6kzX0u+8lL9gBonkjgl4+edBEymZcbf53Qzzs6LC5Y+u7FyJPyW
	 ZZCPpVDZZXIMFLHY+f02bD9ZRaNM8/ogjy2ig4pxOxq7xLKAc+QjFKDd/+bWrpiAud
	 SCsd7/ZrYEo7d9c5NBgnWvSPeGGScKWkpcyUmfu2+jsYB69D9LYvD89akoZoHhT/0I
	 UB5VTyUlLJRJiHPxBzQA8jtLlEHvFz0UbpfW/GkZCgjAXGi0kYzMiUeubdOrIOGKT8
	 tRK53aGtYWdkQ==
Message-ID: <sashiko-outbox-290100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] KVM: selftests: arm64: Test timer deadlines 2^63
 counts ahead
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haseeb Ashraf" <haseebashraf091@gmail.com>, kvmarm@lists.linux.dev
Cc: kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <cbf854461bd85937e08233dee065b9264fad9732.1798440271.git.haseeb.ashraf@siemens.com>
References: <cover.1798440271.git.haseeb.ashraf@siemens.com>
 <cbf854461bd85937e08233dee065b9264fad9732.1798440271.git.haseeb.ashraf@siemens.com>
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
Date: Mon, 28 Dec 2026 07:14:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/kvm: misplaced comment above test_timers_far_ahead()
- [Low] selftests/kvm: unconfirmed 64-bit CVAL assumption in
  test_timers_far_ahead()
--

commit 9ba13de6924aecd7415fb53737a851137be4a82b
Author: Haseeb Ashraf <haseeb.ashraf@siemens.com>

KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead

This commit adds test_timers_far_ahead() to the arm64 arch_timer_edge_cases
KVM selftest to verify that enabled, unmasked timers programmed around 2^63
counts ahead or to UINT64_MAX retain CVAL, keep ISTATUS clear, and do not
fire across vCPU migration.

> diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/=
tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
> index d46799ff91dc1..d55b94f366e77 100644
> --- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
> +++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
> @@ -606,6 +606,53 @@ static void test_set_cnt_after_tval_max(enum arch_ti=
mer timer, irq_wait_method_t
>  }
> =20
>  /* Test timers set for: cval =3D now + TVAL_MAX + wait_ms / 2 */
> +/*
> + * CVAL is compared with the counter as an unsigned 64-bit value, so a
> + * deadline is not met before the counter reaches it, however far away it
> + * is. Some HW (AmpereOne AC04_CPU_14) inverts the condition when CVAL is
> + * 2^63 or more counts ahead. That is visible as soon as the timer is
> + * enabled, so nothing needs to wait here.
> + */
> +static void test_timers_far_ahead(enum arch_timer timer)

[Severity: Low]
This comment describes test_timers_above_tval_max() below rather than
test_timers_far_ahead().  Should test_timers_far_ahead() be placed above
that comment so it stays attached to test_timers_above_tval_max()?

[ ... ]

> +		/* Counts ahead of the counter as read before writing CVAL */
> +		u64 deltas[] =3D { BIT_ULL(63) - margin, BIT_ULL(63) + margin, 0 };
> +
> +		for (j =3D 0; j < ARRAY_SIZE(deltas); j++) {
> +			u64 cval;
> +
> +			local_irq_disable();
> +			reset_timer_state(timer, cnts[i]);
> +			/* 0 stands for an all-ones CVAL */
> +			cval =3D UINT64_MAX;
> +			if (deltas[j])
> +				cval =3D timer_get_cntct(timer) + deltas[j];
> +			set_cval_irq(timer, cval, CTL_ENABLE);
> +			isb();
> +			GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
> +			GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
> +
> +			/*
> +			 * Exit and reload the timer on another physical CPU. A
> +			 * HW timer that wrongly fired is injected on the way
> +			 * back, and taken as soon as IRQs are unmasked.
> +			 */
> +			local_irq_enable();
> +			userspace_migrate_vcpu();
> +			isb();
> +			assert_irqs_handled(0);

[Severity: Low]
This rests on an arm64 architecture detail not confirmed from the kernel
source: on hardware with a system counter narrower than 64 bits (at least
56 bits), can CVAL or the timer comparator truncate, ignore, or wrap bits
above the implemented counter width?

Commit fad4cf944839 ("KVM: arm64: selftests: Determine effective counter
width in arch_timer_edge_cases") introduced CVAL_MAX and DEF_CNT via
set_counter_defaults() rather than assuming a full 64-bit range, whereas
test_timers_far_ahead() hardcodes BIT_ULL(63) +/- margin and UINT64_MAX.

If upper CVAL bits are masked, GUEST_ASSERT_EQ(timer_get_cval(timer), cval)
fails.  If the comparator wraps above 63 or fewer bits, DEF_CNT +
BIT_ULL(63) - margin evaluates as DEF_CNT - margin in the past, asserting
CTL_ISTATUS and firing an unexpected IRQ across userspace_migrate_vcpu().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798440271.gi=
t.haseeb.ashraf@siemens.com?part=3D5
