Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592957;
	b=KeHbKqHjuWDUhQBlTSuXg0/v4ccSZas9Qf/feGfft3+d+NNVRF8A9uxJmPfDGLvp0D2h
	 SIAOYKyMwkyqfq9t0bKl/lA54WUMsZtvlYJ3c1G/ln2OHzDkEd7Mm4mkfHWXBS9LDQ7eP
	 muxl6/OStsb0OY8zmjXBCZeoUr6Pb1UegNZcqi5yfS2SGymqtulkOoDxBmks/A5OAuFu1
	 F1t4F2hkxUJ2/Li6ifMt31jCwQbQIIiy5qNPnN0n59brTklajcRDZwcw54r95Eb1I4mAs
	 yBdetHLly9//UFoGJ8YJ0kWpQ63PmxpgFDVpsaZc7NwqKpTP36CDqspWQl5v2cxUAKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592957;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/4e/N1Cp7jOIAf0F43ZA+MfcvwtvBmllwdwblRv13fA=;
	b=lYOMX2OkupN64Qc7Nti9bVzwOC+F9bZfVWjGLwxRb/L743B2+T/9VjbIjLGBNWkCTFXF
	 tsXmhf44dXQxdAzpOfbxt9fCJWfyH153Pav5jDCcvzhYvyhCnaCy6tVvKmoEVf0Ajln/T
	 3ziMRHuHDuu+uRTwHtI3snCPXRaAxjgSSFWpDDsiLjLLJto+mxm5YgLlCdkCvTddwzED+
	 I9IW+tD3oNiW+BPK49F+0njLOwnlU9tAbnkUIem3x9wiU7A7byth6aD2vJVpnNM00MUDc
	 qUuhQkzVyXaLoJ5NZQbXFb1ihZb1bz+dBcupN9qJOhkY24Z7yLWrpUWPob5U2B2CPzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gn+j06FX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385EC606A31F;
	Sun,  6 Dec 2026 21:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gn+j06FX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B15BB1F0092B;
	Sun,  6 Dec 2026 21:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592956;
	bh=/4e/N1Cp7jOIAf0F43ZA+MfcvwtvBmllwdwblRv13fA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gn+j06FXYUn5lwSgC8rkDOa3qrtWKt84L50CEXH/Ss1xssckYPiY43b2F/karKUqi
	 EzesTh7RqVuVVhVdE9kZfam4O7iAnmnp0QCFg4ASqALCDfFJ0JPIAbENPztfwoW5Jj
	 zL912WVxMejCWpZZ1tc0W+3iVP2xK8TichH6ZqWnd6LCkoO/eydNCFI88S16RoLpGI
	 O2Tk3vq+bUeXE8IKUjgH3aToLEg4na1eOWC6W1J0llixdV3rOxVHhgx9jTRa6sKNZB
	 fZ1CDEXcsRMtHA1kdwa3CDxRV/qem/+AN21n64b6d3XKiJ5owZqzc63J2GF8azpE8G
	 XZJ7exTtYDEpg==
Message-ID: <sashiko-outbox-252869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] KVM: arm64: selftests: Test non-default binary
 points in vgic_irq
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xuheng Li" <xuheng@cs.columbia.edu>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261206-vgic-v3-active-priority-v2-2-5319af0896d2@cs.columbia.edu>
References: <20261206-vgic-v3-active-priority-v2-0-5319af0896d2@cs.columbia.edu>
 <20261206-vgic-v3-active-priority-v2-2-5319af0896d2@cs.columbia.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 21:35:56 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: selftests: test_bpr() silently skips
  7-preemption-bit GICv3
--

commit d15d19042d241b0f0eaa6a0d1245f75a4a25a7cc
Author: Xuheng Li <xuheng@cs.columbia.edu>

KVM: arm64: selftests: Test non-default binary points in vgic_irq

This commit adds test_bpr() to the arm64 vgic_irq KVM selftest to exercise
interrupt acknowledgment, EOI, and preemption with ICC_BPR1_EL1 set to 7 and
4, checking ICC_AP1R0_EL1, ICC_RPR_EL1, and active state after each step.

> diff --git a/tools/testing/selftests/kvm/arm64/vgic_irq.c b/tools/testing=
/selftests/kvm/arm64/vgic_irq.c
> index 3cb85932ee85c..2bcb7b5c21640 100644
> --- a/tools/testing/selftests/kvm/arm64/vgic_irq.c
> +++ b/tools/testing/selftests/kvm/arm64/vgic_irq.c
> @@ -488,6 +488,93 @@ static void test_restore_active(struct test_args *ar=
gs, struct kvm_inject_desc *

[ ... ]

> +static void test_bpr(struct test_args *args)
> +{
> +	const u32 low =3D 1, mid =3D 2, high =3D 3;	/* SGIs */
> +	const u64 idle =3D 0xff;			/* RPR with nothing active */
> +	u64 bpr1 =3D read_sysreg_s(SYS_ICC_BPR1_EL1);
> +	u64 n;
> +
> +	/* Writing 0 sets BPR1 to its minimum. */
> +	gic_write_bpr1(0);
> +	n =3D read_sysreg_s(SYS_ICC_BPR1_EL1);
> +	if (n < 2) {
> +		/* 0x78 >> n would be outside ICC_AP1R0_EL1. */
> +		gic_write_bpr1(bpr1);
> +		return;
> +	}
> +
> +	gic_set_priority(low, 0x78);
> +	gic_set_priority(mid, 0x70);
> +	gic_set_priority(high, 0x40);

[Severity: Medium]
Does this early return silently skip the entire test on valid GICv3
hardware with 7 preemption bits?

GICv3 supports 5, 6, or 7 preemption bits, giving a minimal ICC_BPR1_EL1
of 3, 2, or 1 respectively.  When n is 1, test_bpr() returns without
running any assertions or reporting a skip reason, causing a silent false
pass; it also masks broken BPR1 clamping if writing 0 leaves n at 0.

Choosing priorities below 0x40 such as 0x38, 0x30, and 0x20 keeps p >> n
inside ICC_AP1R0_EL1 for all architectural values of n (1, 2, and 3) while
preserving the BPR1 =3D 7 and BPR1 =3D 4 preemption relationships.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-vgic-v3-ac=
tive-priority-v2-0-5319af0896d2@cs.columbia.edu?part=3D2
