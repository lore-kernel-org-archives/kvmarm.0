Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912685;
	b=aaZNvOOybIITVYqZsRSxMYFCcEJvrPQGd1V/8/WOgVzPnvhA2N038FSM9VRcZxg84TvN
	 S4KVAy+V3A/cg27ZQuDN0YB5o5bERleDClaa2RUotMhRN5viKAhQowM7szjwrTMxbakvY
	 blIJjYY4Wm5eMo8P/vxzOZ52MfdhjyeHdDVe/iH3QNLaEeL38mxISy8LDVxXwCbJGBqkj
	 6f18WUXdclxmzWHlSmUmXYWg34pjcWIsq84BZg9JaD0jX0HsPPZB42iiyfmKPywORGmBI
	 A/jEuuGQ2/NRf4Q7jIEuZ+Q3mSNBxm2+buSN+DXkPKIVHlVe1eITT9iRwaL6HuXS7gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SJEVfSGDqNCAFtInOOMS36HWecdnGL/9aThBZ9PPWiQ=;
	b=EEZ4wFxTTCZeUQV3yAwHJEbJaYYqu4XFXDi9bP0YgF7RwE37jIVh4TqHDuoSrCyi7OXW
	 Sc8bJkmBmTH+nE2VIDW/fulTG7OT5jem6bw/NMa20f3IGCFjbIqZdTQ9U8hKupuo/omY0
	 owym4jH24KZFuU/cwiYSN8+jFLTvET9RUoqgsLSlwxPcr0zt3kFWiJKJxv2oymHCjgasb
	 42u3GYvht28cELsWe7vwj3q4I793JwA41UcFP2AKEtGQ38VjCxZW+VqwaWbJjnc02KvsK
	 2tfbG6l1Ss7/inYlTw79OGNlJcBlYrmzp0AzFu3zNw0U1Ne8lNFyHgerBHOlBzwy6Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAyHA4Zi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD48606A327;
	Thu, 10 Dec 2026 14:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAyHA4Zi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22E801F00A07;
	Thu, 10 Dec 2026 14:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912685;
	bh=SJEVfSGDqNCAFtInOOMS36HWecdnGL/9aThBZ9PPWiQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AAyHA4ZiXTcwNB939NuDEYM3JlLE56tKWyZl4ZVOyfFl94FxUU5lnLJkpwLW1gnaQ
	 D1EFw73/RIJL7w73hZqWYlyycks8Pm7MUIjz0OSpNAoxq1aw6OQ3/q+2oP1rkqaOf0
	 2wz3Rx/Pe9/lBG7u+/T4LMl5sWfuEHigLR+q4qbF4SBYEyxVikvFN+wLy4ex6SdVDC
	 Xy0KQGhAc5tVx1/l/sGnVy6Dn6KMfh5yX4Zlq4dwlpZq53T9MVpZ/MA0fNP1EbuLg6
	 LvzvcU6DntejGsVQB7OQct8H6LlZvA78456gekAhJpjPVyk5j/fUucJgj1eMfoJ0xS
	 wpFBRd2jGO6DA==
Message-ID: <sashiko-outbox-261273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] KVM: selftests: arm64: Test far away timer
 deadlines
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haseeb Ashraf" <haseebashraf091@gmail.com>, kvmarm@lists.linux.dev
Cc: kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <23ef006479664dcf8634b52b89c45530eb6ed8bd.1796901286.git.haseeb.ashraf@siemens.com>
References: <cover.1796901286.git.haseeb.ashraf@siemens.com>
 <23ef006479664dcf8634b52b89c45530eb6ed8bd.1796901286.git.haseeb.ashraf@siemens.com>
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
Date: Thu, 10 Dec 2026 14:24:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: selftests: arm64: hardcoded 64-bit CVAL/counter in
  test_far_deadlines()
--

commit c6692a59a9e82ec843f5be9ac9ee6d418b8339a5
Author: Haseeb Ashraf <haseeb.ashraf@siemens.com>

KVM: selftests: arm64: Test far away timer deadlines

This patch adds tests in arch_timer_edge_cases.c for far-away timer
deadlines near and beyond 2^63 counts from the counter, including a WFI
test with a far deadline on one timer and a near one on the other.

> diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/=
tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
> index d46799ff91dc1..6d216e73059c2 100644
> --- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
> +++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
> @@ -587,6 +587,102 @@ static void test_timers_sanity_checks(enum arch_tim=
er timer)
>  	timers_sanity_checks(timer, true);
>  }
> =20
> +static void check_far_deadline(enum arch_timer timer, uint64_t cval)
> +{
> +	uint32_t ctl =3D timer_get_ctl(timer);
> +
> +	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
> +	GUEST_ASSERT_EQ(ctl & (CTL_ENABLE | CTL_IMASK | CTL_ISTATUS), CTL_ENABL=
E);
> +}
> +
> +/*
> + * A deadline 2^63 counts or more away must not be met, and must not
> + * signal anything, whatever the counter. Some HW (AmpereOne AC04_CPU_14)
> + * gets this wrong. Deadlines are relative to the counter, and on both
> + * sides of the limit.
> + */
> +static void test_far_deadlines(enum arch_timer timer)
> +{
> +	uint64_t slack =3D msec_to_cycles(100);
> +	uint64_t fine =3D msec_to_cycles(1);
> +	uint64_t cnts[] =3D { 0, BIT_ULL(62) };
> +	/*
> +	 * Counts from the counter, read before CVAL is written: the counter mo=
ves
> +	 * on in between, so the exact limits cannot be hit and the deadlines s=
tay
> +	 * clear of them. UINT64_MAX stands for an absolute deadline.
> +	 */
> +	uint64_t deltas[] =3D {
> +		UINT64_MAX,
> +		BIT_ULL(63) + slack,
> +		BIT_ULL(63) + fine,
> +		BIT_ULL(63) - fine,
> +		BIT_ULL(63) - slack,
> +		BIT_ULL(62) + fine,
> +	};

[Severity: Low]
This question rests on an ARM64 architecture detail not confirmed from
the kernel source: on hardware with a system counter narrower than 64 bits
(at least 56 bits), may the counter, offset, CVAL, or timer comparator
truncate, ignore, or wrap bits above the implemented width?

Commit fad4cf944839 ("KVM: arm64: selftests: Determine effective counter
width in arch_timer_edge_cases") moved the rest of this test to CVAL_MAX
and DEF_CNT from set_counter_defaults() rather than assuming 64-bit
counters.

If narrower hardware can truncate or wrap upper bits, the hardcoded
BIT_ULL(62) counter, BIT_ULL(63) +/- slack/fine deltas, and UINT64_MAX
CVAL here (and in test_far_deadline_wfi()) can fail check_far_deadline()
or fire early during sleep_poll() and fail assert_irqs_handled(0).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796901286.gi=
t.haseeb.ashraf@siemens.com?part=3D4
