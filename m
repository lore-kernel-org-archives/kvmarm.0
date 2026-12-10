Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912532;
	b=ovhnRYpoAz7SNd41j6KLvyGLpDJ4yyc7gVVAZl6bDZ8udO0+gqmheKIfcoRjKYmSfXW9
	 f03be3Jk/1pTaUh4Otw76ZtjFBfUzotLlKsI/5B4RRC6vekexWDmWWqVtYUspXJKdMp/Z
	 DylU8jqvv0lJmIkQOhUlzrtDdDb3ocq+Ce7cNVRLU6UTIpTjj0VmLYIpPi14ujquNkKdY
	 fnk5schpRCaIIL0GuKEDhk3AfgMPmGid2DRZjtwm9Kn3qywPzoM3fYX7jGj9Pai/I+KgR
	 zOWFmyqlAT4Da5qDJoZjP0d8vQeSUdzDueXIL9/MsHHqC+HWhJtsxPrwxcbGpAf4c1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912532;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i5oIgMeJG8jf7ZgP2XCGzauDqvhECIKX1GTxN5EkqGU=;
	b=px0Pq97k+3WqMeUuL9DxoiFQ60mQtzas9h3FMIt6Dvin/AAai2GAX/ayg07jl87crzu1
	 hE36KZVw5sH8GpOVJ0h5jdYb00PG1nrDuQNFiHAPZyGyMQR6bnQF/8fdt5N4DIk9Yor80
	 yzNoM51oQr3KpGcnGSS5lc+cDnKfhZsx/u9LPSFtXP1goAv06jgAjiPfjWnf+mZJdk7yf
	 3OKBRY1CGGTNBBm4gwX/75RXymDH5RdjZ2g80vX80xQEmGccicHzv+g/LUTVGsxNNZ2np
	 4Q4AYkvx3Z6V7Th73tkZGciSHZUjw94HElzvsjbwZvavX3TFkxvrRFDFkYu0jkWsAiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXZZKf79;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BAC606A31D
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 14:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXZZKf79
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B1E21F00A06;
	Thu, 10 Dec 2026 14:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912532;
	bh=i5oIgMeJG8jf7ZgP2XCGzauDqvhECIKX1GTxN5EkqGU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GXZZKf79ZjO5Kf8EFtRwM3u1gfl87yXQhkL1bk/YC9SZk/WHQ5tj5RFYWq+B9gfEM
	 ciYBi9azeB87dLgoaz1j6Nh1hxgQDt+W2iHy2hH8dfpEbl/T6z+9j6KKVAIFfx7BPY
	 siqjxaBu+bqydR3DeAOaGEXWpAvGQMO7re+R5WKqt9CNDGMjl5y1fxVvwmqa2WZUms
	 acjktEE9K6Q3UJ7uKV5ql/KjEarJhmyOe/e2JAG/E39KggxRkdDGnYCnbUzIZkIuZi
	 Ist5USuHq4k2SgOaYvN5bkNLPikMIUYzDdbHG1p5f+o/xpHlt5u3fWHN2hDlOzJ7rD
	 cS9UjtgmCR94A==
Message-ID: <sashiko-outbox-261261@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] KVM: arm64: timer: Add KUnit tests for timer
 helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haseeb Ashraf" <haseebashraf091@gmail.com>, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <f73a15a9a0f0b2361cc971b51ead0ef2c4091081.1796901286.git.haseeb.ashraf@siemens.com>
References: <cover.1796901286.git.haseeb.ashraf@siemens.com>
 <f73a15a9a0f0b2361cc971b51ead0ef2c4091081.1796901286.git.haseeb.ashraf@siemens.com>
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
Date: Thu, 10 Dec 2026 14:22:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: KVM_ARM_TIMER_KUNIT_TEST breaks vmlinux link when
  CONFIG_KUNIT=3Dm
--

commit ef9cd00262bdc0f590abd9e3aa0acfd0eb7f5c9a
Author: Haseeb Ashraf <haseeb.ashraf@siemens.com>

KVM: arm64: timer: Add KUnit tests for timer helpers

This commit adds KUnit tests in arch/arm64/kvm/arch_timer.c for the timer
cycle-to-nanosecond conversion and AC04_CPU_14 hardware CVAL helpers,
controlled by a new KVM_ARM_TIMER_KUNIT_TEST Kconfig option.

> diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
> index cecea0820e523..a59b3d6c6a7ab 100644
> --- a/arch/arm64/kvm/Kconfig
> +++ b/arch/arm64/kvm/Kconfig
> @@ -57,6 +57,18 @@ config PTDUMP_STAGE2_DEBUGFS
> =20
>  	  If in doubt, say N.
> =20
> +config KVM_ARM_TIMER_KUNIT_TEST
> +	bool "KUnit tests for KVM arm64 timers" if !KUNIT_ALL_TESTS
> +	depends on KUNIT
> +	default KUNIT_ALL_TESTS

[Severity: Medium]
Does this break linking vmlinux when CONFIG_KUNIT=3Dm?

Because KVM is bool on arm64, arch_timer.o is always linked into vmlinux,
while KUNIT and KUNIT_ALL_TESTS are tristate.  Under arm64 allmodconfig
(CONFIG_KUNIT=3Dm), KVM_ARM_TIMER_KUNIT_TEST becomes y and KUNIT_EXPECT_EQ()
fails to link against __kunit_do_failed_assertion in kunit.ko.

Using depends on KUNIT=3Dy avoids the link failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796901286.gi=
t.haseeb.ashraf@siemens.com?part=3D3
