Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014621;
	b=P583xpO219d2ffzbfmE9Fsj6p64ChVUy8JKeUewIxHvhEqteEQdUS2u5kZFyA1UiDurq
	 6SGM2J9h10iGojhVs5mz4+wkq8KS3SA86FdtZh69z4J8Kk7JJ5A3NQ6c9vJscXBG6epLS
	 M/ka32iHpdfvuqhcVm/Mik1xKqgm+QBRe8QruMk1Q0bG1O65NWHM6Y/i6V/jS2314i7qw
	 Cs9HOvtmFrMp8Lbl4nDw5udhh+O5xf/aFObndh5A6iwqjWLSQho6gD2lmsegiLgWeAZws
	 8ziVC/QiADMGR4FFQsfU5mkMzZHgvUGf0hVqqFG5gZKi4zsQxP9da2KB2skdOD3UF2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014621;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VHN6x7GyBdeUMMxEGwRfpFotDNMKAtAf/M9W1e/MVt4=;
	b=Z8JcBiIuotqlrP5o0GCa0TF0c6fLiBLooDUXAT9atqoC89TnTLG9gW3Y7Hv2d2apLCzg
	 yZATmRNMck7PIJM8U7xtpdq2gmjyPdz6tI9elYvIQmqxIMoqR15251EnXNKzokdST3YVl
	 Z/7bP5NfcIYuNM3Xz+SxgBAQntymU0F/vf4noRMtKnwnnA6sYAq1cd/JJzs+CpbbyoTYb
	 gm/FyWyp5dMoR2s6ulaPFOi4AQSnasIFxWFeUA4vTjHrRI89BffKnzNYEKdt+sDlK0u2r
	 Po810NR9mqPGuu+OqaJOhV+ahQ+xUUlSpBRF/1iSYKkCu46djXYBM80gTRRb8mVkyoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btE0t5Za;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B08606A32E;
	Fri, 11 Dec 2026 18:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btE0t5Za
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4F2F1F01563;
	Fri, 11 Dec 2026 18:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014621;
	bh=VHN6x7GyBdeUMMxEGwRfpFotDNMKAtAf/M9W1e/MVt4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=btE0t5ZasbdpXVoECU67Yl1jrM1iT5cJ0+VrPzibM+OIpZCvYBdbBd5UdrtbLJafb
	 FHBsimSiSobxOPqKnv8r7FIrnnA+AGU9w2PxezkDth7Qh2GBL4is1G93ajm5CijMeW
	 +e1NJik/N9EhWIBjZI3abd1POiYA4AmM7wooCscGD+6jLDn9VLAjjhXmz2RHhYl0ht
	 7FlCJY3I6oyOy/qsAUHte+pNCPt05ERvXocN7QTcrYf5sQghot2ei57BvoJZNZyz6S
	 ofkUd9FR3UOIivfDkwjC0YW/uBsv2Et2UVhyDi6I5OK94y2dHkwzakw3WEvZO5wvpl
	 FqTJ2JeiwQigQ==
Message-ID: <sashiko-outbox-264308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 03/31] KVM: arm64: Reorganize PMU functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-4-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-4-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 18:43:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: duplicated event register mapping in
  kvm_pmc_read_evtreg()
--

commit 2dd9792784a32802d13dabf2d365839d2e94090f
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: Reorganize PMU functions

This commit moves shared PMU helper functions from arch/arm64/kvm/pmu-emul.c
to arch/arm64/kvm/pmu.c and exposes the needed declarations in
include/kvm/arm_pmu.h.

> diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
> index 6b48a3d16d0d5..bcb7389733d73 100644
> --- a/arch/arm64/kvm/pmu.c
> +++ b/arch/arm64/kvm/pmu.c

[ ... ]

> +u64 kvm_pmc_read_evtreg(const struct kvm_pmc *pmc)
> +{
> +	u32 reg =3D (pmc->idx =3D=3D ARMV8_PMU_CYCLE_IDX) ?
> +		  PMCCFILTR_EL0 : PMEVTYPER0_EL0 + pmc->idx;
> +
> +	return __vcpu_sys_reg(kvm_pmc_to_vcpu(pmc), reg);
> +}

[Severity: Low]
Could counter_index_to_evtreg() be shared via include/kvm/arm_pmu.h
instead of open-coding the same mapping here?  arch/arm64/kvm/pmu-emul.c
still keeps counter_index_to_evtreg() as a static helper for
kvm_pmu_counter_increment() and kvm_pmu_set_counter_event_type(), so
moving kvm_pmc_read_evtreg() leaves the counter-to-event-register
mapping duplicated across both files.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D3
