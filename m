Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544197;
	b=Vzkhn6m4X01MM4YZpApoVoX5MNwnEjOFHUB54hfD89lRok4nTOEXRmwCbUQdRdaXQrdU
	 0EFxtlVf48MWambFYgB7HmcXhwWJE85EvtZjT3EcU4LteOKaZXzUT10zAYCfjX5esKEDP
	 5CuERqCrtiKN+M+AH1ElVo+JMGhKb28+kZl5hhdxhRX4dkzINuoDCTIqnBMFCJpp9htqW
	 8Nl+Nzw1kyquYwoXpKSQ9qfCJC3zcRbX0oaG2hXwaOzAzT3goDc4tWQNiqap206q17PWj
	 SCux1unxM/jFubOhRAhBDJL1Neznuq9hMj96KAfwwbCJDftl4qZghthTjk0VWz4b8KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544197;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3GPFWGQrPsR94aK41ApbAXmgqKz3SiXspEgKdE7zrj8=;
	b=1/mM2sFMBh49GlX/bqVQxzpDUqUIbQULcKA7qvRPqTdM93zIjtoF/qOYein24T7mgDVu
	 nz5G3vVKemDhPnob0Mmkj6YKYdAtE8pvvq+xu/aEeUNrKEiVdQWFj4bc1YkqDFwo5pAVs
	 LzOGOhV+ZOG2GKBEpfzqsRJ85CBy3TTGOWszY+HVzIAUbWOSOLrNNuiWlPHBBBlWzakhl
	 cO4ZDMyXcC4f+vhyVQ8pgAGio3QnGKWr/vEPyCi1pNQzmw/Eeb32XOFkITiSBUmmxv5kH
	 5MWu/7SRaRHcmzStolbzJTOx8oHZukZ7bX108i09oQxDQc9UiVOm5B9ZQnGFIKVQIFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mut+uGvM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B859606A31F;
	Tue, 29 Dec 2026 11:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mut+uGvM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 558531F000D9;
	Tue, 29 Dec 2026 11:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544196;
	bh=3GPFWGQrPsR94aK41ApbAXmgqKz3SiXspEgKdE7zrj8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mut+uGvMqVvStS241gbe9r7KoI9DShl7GSX3TIW06HcA27Q/lkjHKVqup59HzVur5
	 ymD9J7eTQuGuhAIMFJb+e+esTEWZvvgyyqnGMh5OxhqxgiXOB7PPTbcmClNCQ7nTcS
	 pYfCbQT1lKPfunM8thPeJBDr91LyrkD/Ty9T3PuABT381nJosX1G72w+A1c09lJcp2
	 WxcfJ7QkEynbylWl4sPIUteNOSLxCmNe3ytddNpcDNQtTqyh1wi4L+HW2y9YXMqjub
	 45vEsT6hOhd0kXlVP4UA0XQ6TPLeLfTWBrRM3bZbKhJ1z2ICbb6R8DbF4ADfBRUFfH
	 2YGtraIx5UYkw==
Message-ID: <sashiko-outbox-291424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] KVM: arm64: selftests: Test PMU counter restarts in
 vpmu_counter_access
Reply-To: sashiko-reviews@lists.linux.dev
To: "Evangelos Petrongonas" <epetron@amazon.de>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261229111841.1900768-7-epetron@amazon.de>
References: <20261229111841.1900768-1-epetron@amazon.de>
 <20261229111841.1900768-7-epetron@amazon.de>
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
Date: Tue, 29 Dec 2026 11:36:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] KVM: arm64: selftests: running-counter same-type write misses
  event reuse
- [Low] KVM: arm64: selftests: pmccntr_el0 > val check without delay
  loop
--

commit 989610f01aef2d4b80f157c28c64db0508d44dbb
Author: Evangelos Petrongonas <epetron@amazon.de>

KVM: arm64: selftests: Test PMU counter restarts in vpmu_counter_access

This commit adds test_cycle_counter_restart() to the arm64 KVM
vpmu_counter_access selftest to exercise cycle counter restarts, writes
to a running counter, same-type filter writes, and exception-level
filtering.

> diff --git a/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c b/to=
ols/testing/selftests/kvm/arm64/vpmu_counter_access.c
> index e898cf4f5c36c..3b46dc45600f0 100644
> --- a/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
> +++ b/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
> @@ -685,6 +685,59 @@ static void test_cycle_counter_overflow(enum overflo=
w_wait wait)

[ ... ]

> +		overflow_start(CYCLE_COUNTER, CYCLE_COUNTER);
> +		wait_for_overflow(wait, CYCLE_COUNTER);
> +		/* The counter has wrapped by the time of its interrupt. */
> +		GUEST_ASSERT(read_sysreg(pmccntr_el0) < start);
> +	}
> +
> +	/* Writing the same type leaves a running counter alone. */
> +	val =3D read_sysreg(pmccntr_el0);
> +	write_sysreg(type, pmccfiltr_el0);
> +	isb();
> +	GUEST_ASSERT(read_sysreg(pmccntr_el0) > val);
> +	GUEST_ASSERT(read_sysreg(pmccntr_el0) < start);

[Severity: Low]
Does this same-type write to pmccfiltr_el0 miss the perf-event reuse
path added by commit "KVM: arm64: PMU: Reuse the perf event on counter
and event type writes"?

Right after the overflow loop, pmccntr_el0 is a small value (< 2^63).
With PMCR_EL0.LC set, compute_period() yields a period with bit 63 set,
which _perf_event_period() rejects with -EINVAL, so
kvm_pmu_resume_perf_event() always falls back to recreating the event.

Writing a value with bit 63 set (and headroom before overflow) to
pmccntr_el0 before writing type to pmccfiltr_el0 would exercise the
running-counter reuse path.

[ ... ]

> +	/* The counter stops when its filter excludes the guest's exception lev=
el. */
> +	write_sysreg(ARMV8_PMU_EXCLUDE_EL1, pmccfiltr_el0);
> +	isb();
> +	val =3D read_sysreg(pmccntr_el0);
> +	for (i =3D 0; i < 10000; i++)
> +		cpu_relax();
> +	GUEST_ASSERT_EQ(read_sysreg(pmccntr_el0), val);
> +	write_sysreg(type, pmccfiltr_el0);
> +	isb();
> +	GUEST_ASSERT(read_sysreg(pmccntr_el0) > val);

[Severity: Low]
Can a compliant PMUv3 implementation or virtualized PMU count zero
guest cycles across just isb() and the trapping mrs of pmccntr_el0 when
KVM traps PMU accesses via MDCR_EL2_TPM and excludes host/EL2 cycles on
the backing perf event?

This rests on an ARM64 PMUv3 architectural detail that could not be
confirmed from the kernel source.  If so, both this assertion and the
earlier GUEST_ASSERT(read_sysreg(pmccntr_el0) > val) can fail
spuriously without a cpu_relax() spin loop first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229111841.1900=
768-1-epetron@amazon.de?part=3D6
