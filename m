Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986339;
	b=W/nYAblfLt45K+qyRwPn8LmoxOZbkOWXe6SujndtLEuuVwaKnF9xbZTkxJgc/6WjPMxN
	 ijB4gy9+kNaHX6KuiytWbj342SIqqoRMQfWvBOhcpgGQha/xsV9WUWaX12I9JOtMFJeYf
	 pSc3dCbyKW472uogQu56vNvp2CbBiG5rryBfhmZCzOQ7xV/UH0B3THXpUTc//ZbfxkEEf
	 f1PSw5NDVk3y9aZcjthhxrqqb8+LNuFeMIF03ebA8C5aJIn3y7Gg4nOD1DgVJCQ+CQoDS
	 8DeaG1DRnrXvVMD0XYEK4zBu7Sm84bnYdDO4rg3P47vJs3GURH3kxHVvIbArCOl6Rbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986339;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vAM8Gs3BDeA7Twp28ilsdRkTFsklIDaPt8dCHxsqkj0=;
	b=lEzCn5ecSezICqeNTIfulw3wFPeydsPOXHq2k2fADHS5A95ZJZ/PijQ1kah4EoxEKCep
	 YV7XxWRfMKx9/9MqMRaaSNWHHCVA8W1fS0xOfDwyUCs7/2wFTLBui+gRVSvujHQq69y26
	 7VdJW/fm9Tc5amHMMn8iDtE6zkPu+iU0QV2afgbmSh3LSr7jlJZoF6YBPv8OcZEpGHX4h
	 a35kbPlj3+JXY7zX1bmii0Zldk9CpUBB8VGj+ErhWw5UzUNSTulLPtV6f4EoRh4kK9Ra1
	 Rdu8MBPCKE1c7EZAeUQ/PHyrNkALDKWjuzeQj5GpBRO/vwfqNLRbmn9wKInsx9WrZLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZF8layH5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048FE606A31A
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZF8layH5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65D091F0092B;
	Fri, 11 Dec 2026 10:52:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986338;
	bh=vAM8Gs3BDeA7Twp28ilsdRkTFsklIDaPt8dCHxsqkj0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZF8layH59v0xJDAkm+F5sUbkeFPAiTjOr4lea5Gs0A7ZnZI2SG4URmVb7WE5LfkJo
	 gze+d9EHew0lEAg3t07jffJwiX87a1b7tpCE6/OxI0y3JZiu9FQ/CcWRRSvixiN1lD
	 WW3R6Oo9Gs39Pm/PzDUXLUZdlKAgM3JtFZqylTjguoCFvPtyTm4P7Uk2+nkGX/wDaM
	 tdY2ETeXRNSonu8YaW/jUU/u+wnyGFzOmPPFkenYL2Da8eH9pQfpVTOA1Z26fnBetc
	 G5Pkzy9UnJJNUg0GszvcH0qQYzGRRluY59qqVoX/mxsc3sjzfoo8he2Jm6UDoyFttD
	 chq+m2IGLtvBQ==
Message-ID: <sashiko-outbox-263170@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] KVM: arm64: PMU: Include the saved counter value in
 the overflow period
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuyi Hu" <guyues111@gmail.com>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261211-pmu-overflow-period-v1-2-2e2438774a54@gmail.com>
References: <20261211-pmu-overflow-period-v1-0-2e2438774a54@gmail.com>
 <20261211-pmu-overflow-period-v1-2-2e2438774a54@gmail.com>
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
Date: Fri, 11 Dec 2026 10:52:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: zero period on 64-bit overflow in
  kvm_pmu_perf_overflow()
--

commit baabbf5aafc55ae99eaa305f1bf0bd0d9ae68561
Author: Yuyi Hu <guyues111@gmail.com>

KVM: arm64: PMU: Include the saved counter value in the overflow period

This commit adds the saved guest counter register value to the perf event
count when computing the next sample period in kvm_pmu_perf_overflow().

> diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
> index 1368fe42da107..4a7addb89e6fa 100644
> --- a/arch/arm64/kvm/pmu-emul.c
> +++ b/arch/arm64/kvm/pmu-emul.c
> @@ -542,15 +542,20 @@ static void kvm_pmu_perf_overflow(struct perf_event=
 *perf_event,
>  	struct arm_pmu *cpu_pmu =3D to_arm_pmu(perf_event->pmu);
>  	struct kvm_vcpu *vcpu =3D kvm_pmc_to_vcpu(pmc);
>  	int idx =3D pmc->idx;
> -	u64 period;
> +	u64 counter, period;
> =20
>  	cpu_pmu->pmu.stop(perf_event, PERF_EF_UPDATE);
> =20
>  	/*
> -	 * Reset the sample period to the architectural limit,
> -	 * i.e. the point where the counter overflows.
> +	 * Reset the sample period to the architectural limit, i.e. the
> +	 * point where the counter overflows again. The counter value is
> +	 * the saved register value plus the perf event count, as in
> +	 * kvm_pmu_get_pmc_value(). That helper cannot be used here: it
> +	 * may sleep, and this may run in NMI context.
>  	 */
> -	period =3D compute_period(pmc, local64_read(&perf_event->count));
> +	counter =3D __vcpu_sys_reg(vcpu, counter_index_to_reg(idx)) +
> +		  local64_read(&perf_event->count);
> +	period =3D compute_period(pmc, counter);
> =20
>  	local64_set(&perf_event->hw.period_left, 0);
>  	perf_event->attr.sample_period =3D period;

[Severity: Medium]
Can compute_period() now return 0 on a 64-bit overflow, leaving
hw.sample_period and attr.sample_period set to 0?

When a 64-bit counter with 64-bit overflow (such as PMCCNTR_EL0 with
PMCR_EL0.LC set) starts at a non-zero value R and overflows with no
skid, counter wraps to 0.  Unlike the 32-bit path, compute_period()
returns 0 for 64-bit overflow when counter is 0.

Writing 0 directly to hw.sample_period bypasses __hw_perf_event_init(),
which sets hw.sample_period to arm_pmu_event_max_period() >> 1 when
attr.sample_period is 0.  armpmu_event_set_period() then programs both
hwc->prev_count and the hardware counter to 0.

On hosts with counters narrower than 64 bits, such as Apple M1 (47-bit)
or M2 (63-bit), armpmu_event_update() masks (new_raw_count - 0) with
max_period on wrap and drops 2^47 or 2^63 events from perf_event->count.

Setting attr.sample_period to 0 also makes is_sampling_event() false, so
__perf_event_overflow() returns early and suppresses future overflow
callbacks for the event.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-pmu-overfl=
ow-period-v1-0-2e2438774a54@gmail.com?part=3D2
