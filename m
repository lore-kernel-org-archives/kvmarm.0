Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014806;
	b=3okgvcPwWJr9f4WeWUbGjygIcAzCH4Gh053ORHOO1iJ+VKRjWoJOjb7wmi8Ee7n5/OXX
	 l9wr/q5zp4h0f8hSbykJrO5Dpy8uagPtpGdC44GuQSyvE+1vy7NQbjSrNQTsRoOGBDQtC
	 rLch0dv5as2RIFVpxy1vYqvLt0F3gn7AZYyVcQCX/YwPgjKD5zqZgjxF16t2IQ3giWa9J
	 HbwltNGbhdlTI/QEuaC72ZFBaimYJx/UGN1Ot+TC7uGRC4FPPpFu3cIxmMuw84oTfMHiz
	 dQAJp37De2ImnHb1jS10A+JfCjdKwVtrvAQA2QIPS5HFUqf46/PuamgByGkZnkIEJDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014806;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XDcfe2L2lOhzYz9QlthVYXkc2ucNfyUKOHfcnGVfYMY=;
	b=EokghV4O+O5uFuikO35yjKHf5HBI5hpZe9e3WI+zYbKpb4AdmdMJucPIyTmlDwbCkjqc
	 E9eiaJes4H70e6PvH4G8VOT8UdnWiXMoxNW5+hpzea6vYr6y9bKYdiUzZTCzp4D5uvPr2
	 NaQJMniZpv/o+2tuywDwc4pZPH5xyml14gURj7eJsIwXI3PvTPIuqL1xaB5reRGNxC6+g
	 xNMXpmY1OpG411a3cn5Wa+L2fYIKdCFbHObgaLC46M3MDA9aUMRdnwEWyND0nkugWJkxa
	 cy6+wgLIIIq6UJwCVthtnQVl1SB2NcfIb+2AnW4jEOd+krjIuNwnFjnDai8K7WJQvOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ln+7f6Gk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AB0606A31A;
	Fri, 11 Dec 2026 18:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ln+7f6Gk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC5031F01562;
	Fri, 11 Dec 2026 18:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014806;
	bh=XDcfe2L2lOhzYz9QlthVYXkc2ucNfyUKOHfcnGVfYMY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ln+7f6GkEc/P97O+KTGHY1B8GKLT+9GfHEJ90n5CLSL4ujxgGpVtz6j0yG+96JSjb
	 DlKedTIGEDKsvs2f2/p0D+5N5qZhYUvV52JFxO+6x/iTNq2FlTibHdOBsyne5UlMvq
	 uy5n+oGJq7ZNEhdzd9kdt83wrhHpCI1gMIYaXysywtULjpo3FkJWKyLssspe2oYmjv
	 3s8/HHVAsEeR4HF5mhCkaS6RQW51SrykqOFd3tvAG2ndf3tYTpIh2FRyWj6+DuHgEv
	 jv3ybvJmbOCNCt5ud1m0F8x+okfXP2Xdum1lpptacms34A4+zL6s2J/tXPEMhTI1+A
	 71tXNaNiVzQ3A==
Message-ID: <sashiko-outbox-264316@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 07/31] perf: arm_pmuv3: Move counter allocation mask
 to per-CPU struct pmu_hw_events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-8-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-8-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 18:46:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf: arm_pmuv3: OOB cntr_mask read in
  armv8pmu_get_event_idx() on 32-bit ARM
--

commit 4ba2c8b880262c080b0c2fbc867ce4cccc685acc
Author: Colton Lewis <coltonlewis@google.com>

perf: arm_pmuv3: Move counter allocation mask to per-CPU struct pmu_hw_even=
ts

This commit adds a per-CPU cntr_mask bitmap to struct pmu_hw_events,
initializes it from arm_pmu->cntr_mask during probe and CPU hotplug, and
updates the PMUv3 counter allocation and IRQ paths to use the per-CPU mask.

> diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
> index 4a6c1f3bcea1f..973d4abcb3a6e 100644
> --- a/drivers/perf/arm_pmuv3.c
> +++ b/drivers/perf/arm_pmuv3.c

[ ... ]

> @@ -1042,7 +1040,7 @@ static int armv8pmu_get_event_idx(struct pmu_hw_eve=
nts *cpuc,
>  	 */
>  	if ((evtype =3D=3D ARMV8_PMUV3_PERFCTR_INST_RETIRED) &&
>  	    !armv8pmu_event_get_threshold(&event->attr) &&
> -	    test_bit(ARMV8_PMU_INSTR_IDX, cpu_pmu->cntr_mask) &&
> +	    test_bit(ARMV8_PMU_INSTR_IDX, cpuc->cntr_mask) &&
>  	    !armv8pmu_event_want_user_access(event)) {
>  		if (!test_and_set_bit(ARMV8_PMU_INSTR_IDX, cpuc->used_mask))
>  			return ARMV8_PMU_INSTR_IDX;

[Severity: Medium]
Can test_bit(ARMV8_PMU_INSTR_IDX, cpuc->cntr_mask) read out of bounds on
32-bit ARM?

Under CONFIG_ARM with CONFIG_ARM_PMUV3 enabled, ARMPMU_MAX_HWEVENTS is 32,
so cpuc->cntr_mask and cpuc->used_mask are each a single 32-bit word while
ARMV8_PMU_INSTR_IDX is 32.  Testing bit 32 reads cpuc->percpu_pmu right
after cntr_mask.

In validate_group(), fake_pmu is on the stack with fake_pmu.percpu_pmu left
uninitialized.  Validating a PERF_COUNT_HW_INSTRUCTIONS event reads that
uninitialized word, and if bit 0 is set, test_and_set_bit() on
cpuc->used_mask writes into fake_pmu.cntr_mask[0].

Guarding this block with IS_ENABLED(CONFIG_ARM64) or checking
ARMV8_PMU_INSTR_IDX < ARMPMU_MAX_HWEVENTS would avoid the out-of-bounds
access on 32-bit ARM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D7
