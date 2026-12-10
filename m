Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892516;
	b=tqNoda/xgdQD8y3BT8S7dVbDkBKD+SPTrTPDZXirO7g2yWcDAstQEDYlXalJx6gDeReI
	 D622VExvGNkPs+CA1nQk5E8HmLPCLQ0JAPldppF8D+TIxPPUs6L9BpvSwBx524Uhlk545
	 awgdTna1TBzvmfxD+Ksjw0dmJVQPb0MC4XRx+6C7MFSlewLr3mO0vFJeznfJoF4BMHOW/
	 5TTT7g5eDTrTtwIRCJoM03MA67tjd1j7nUfmJaklcitI5BguWmcK3dSzCkVdplXf9iQGt
	 kEIvjdKc5RZ8Xa8mYLSgkia4BOQid7L9d1Jsig0rtLZqz/X/NcdGyv7YJwxzlPVk1lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892516;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cCSoB+Kaf3Uir98uFtxHP55yrpkxeeDomuv0PdGtgyo=;
	b=OqmzHg1qcDnj/mcI4oNzGejBZ6LLJRRnOoxCDWOxpdYKayd9t6Fi8fu/JjxNScbWHWYe
	 68ne9DE031xNFM5b/VFnOKDfHFt5m5JNpHXLURteYxCE7SHcK13kJXax/0aPWx3jRQFWD
	 J7YrYgoVzT1+ngtA+jvrUuWUc6kWCy42Qi1H1msgx/9VFC1S/NIgQiqFzm+0I+M5txv3Q
	 pmYT3RIkHMA/iEen2CIuxqnINyOEAimOXsvwmOPqQi1E+TVJiJ9izKCezSGw1WcT7Gmjs
	 SecklwuFjYLS6L7P22bAxwhis1Ogx0D9H4Mvtle/pYT+3OePK7wVAiSfRDsz73lFkZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQydSTXd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88728606A31D;
	Thu, 10 Dec 2026 08:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQydSTXd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06E51F0092B;
	Thu, 10 Dec 2026 08:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892516;
	bh=cCSoB+Kaf3Uir98uFtxHP55yrpkxeeDomuv0PdGtgyo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TQydSTXdRif+em/oUItdWRyc8rSVI7QM590VlK2XJGtaVaRAiiDpIlwi+ZP5fy8is
	 tqgc2fXsukp4UYmQN3DakAXP0E2XNKsHczUJiUFU+KFLRRK3gcIeqhumBCCdLApw9p
	 xGTFXw52Zd3YcQC2xz39jN5M3IHDEK/LEF8WOFoB9NhMAa2m22AqswNMDnhUaE8D2V
	 SWfYkJb5PYSxYa9YCzK2lobMQOlF2a+DRcSJNJoBmx+2iVd5BQRl5PsflhcVh5RrF4
	 x6SSf2ZfLViOfWk69BoMx8qhVu1rLXtl6A7Bagz7IQaZ2W39PHSAOUV8dHhvHFLzkw
	 cFKTDOWS0Tz5g==
Message-ID: <sashiko-outbox-260572@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/18] KVM: arm64: selftests: Add pkvm_smccc
 hypercall test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fuad Tabba" <fuad.tabba@linux.dev>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261210083513.2257593-11-fuad.tabba@linux.dev>
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-11-fuad.tabba@linux.dev>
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
Date: Thu, 10 Dec 2026 08:48:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: selftests: missing SMCCC clobbers in guest_smc()
  inline asm
--

commit c7edf5fb9112aa820c74ea3db5b157184db4a6fd
Author: Fuad Tabba <fuad.tabba@linux.dev>

KVM: arm64: selftests: Add pkvm_smccc hypercall test

This patch adds the pkvm_smccc arm64 KVM selftest to verify the SMCCC
surface EL2 exposes to protected guests and that an SMC from a protected
guest injects an UNDEF.

> diff --git a/tools/testing/selftests/kvm/arm64/pkvm_smccc.c b/tools/testi=
ng/selftests/kvm/arm64/pkvm_smccc.c
> new file mode 100644
> index 0000000000000..a07e8db56b6f2
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/arm64/pkvm_smccc.c

[ ... ]

> +/* EL2 injects an UNDEF for a protected guest's SMC. */
> +static void guest_smc(void)
> +{
> +	pkvm_guest_init();
> +
> +	{
> +		register u64 x0 asm("x0") =3D ARM_SMCCC_VENDOR_HYP_KVM_FEATURES_FUNC_I=
D;
> +
> +		asm volatile("smc_insn: smc #0" : "+r"(x0) : : "memory");
> +	}
> +	GUEST_ASSERT_EQ(undef_pc, (u64)&smc_insn);
> +	GUEST_DONE();
> +}

[Severity: Medium]
Should this inline asm clobber x1-x3 (or x1-x7, like __smccc_call())?

If a regression causes EL2 to handle the SMC as an SMCCC call instead of
injecting an UNDEF, smccc_set_retval() zeroes x1-x3 for
ARM_SMCCC_VENDOR_HYP_KVM_FEATURES_FUNC_ID while undef_pc stays 0.

Because &smc_insn is a link-time constant, the compiler can keep
(u64)&smc_insn in one of those registers across smc #0.  That makes
GUEST_ASSERT_EQ(undef_pc, (u64)&smc_insn) compare 0 =3D=3D 0 and silently
pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210083513.2257=
593-1-fuad.tabba@linux.dev?part=3D10
