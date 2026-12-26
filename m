Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798310116;
	b=A/bzt29nnucZHNsY/k/4bPZIVLTc71aBkMjVB+W8A3977XwKkKUnum2zaalvbWE1nrkG
	 ramiMwOtqcc7QUPU/rv9kAv/0EA28nPVLILNfH9+vqebSzxwoFMhqjLndcPANqgZK51ua
	 5WRkpU5YucjJ6fb9T9A4G6pnaKZhjZamMY/uHPXioMiutVLhwdcAzR7Vr1BqSh0qUtilF
	 vWt3rhLGcdRjlTs+8+TScLn02bB4Zzqv/WxThvRKf9SuVL7zAqtAkv9Db0cAqTT8wf/JI
	 II8VVqRaI+6/hTQ0h/HSnjY+fJzXIYy7cz3drWC7GBg5gH9pwgA9a5FY3ilDGtD11bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310116;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kBGF6G5Q+o4ZjYxCs5nw28s6tDNLF+rrruUUv73UtxY=;
	b=x/BVHDVSlITGuKMvYpuJCmYlX4nu+rBSI4NN0H4X0gUbzjVA+5DjdFbg15uFElVRvBu+
	 guDI7btEsSRG/x/WPbYFjiuP/bTOC/Q6kKARq2TCFIOs1q2sPQDR6OqQTU52KST2m5CUz
	 kfZGYrpVYaCV5kpbHc84ufc/0s+vyQ17I6MJm11ZCDtWrbztnNrNS/WFhOhNDXzJhavYL
	 29CefOQI9e7d9RKLOo5DpJ0hvJQzIzkOgIVDM4hu0ad0GetDKaR5ODmjW7B5oKlfaezc+
	 0Z0ZqfRFPGVnMht/uPK7533KSRhtnehcB+TLxsHuKny/vPhKpuVxWKOw0pQOPZERojA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyT5najX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C23606A31A
	for <kvmarm@lists.linux.dev>; Sat, 26 Dec 2026 18:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyT5najX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E58C31F000DA;
	Sat, 26 Dec 2026 18:35:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310116;
	bh=kBGF6G5Q+o4ZjYxCs5nw28s6tDNLF+rrruUUv73UtxY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CyT5najXP9DKi0ipvQHQQ1X9g1p6qzGAOfuPYqEQ5YYMTx5HWZl90CjaAE3NCH3mZ
	 Ek06V++dhycJdz9fBslXU1YPzPiuDBYZud6CyI/2RrsDs3uPRFlaemCyuwjpfcAPMt
	 QJqb4lEE1y1PMSILi444WOMpvsqE6OcoaBGdQIBVSx2mSy0sS6/FAZ3Q8Ggnpe5vZf
	 1VwKoLVj2sEWQHyLlN6nWohBvgNqEwJpORfxM4Cd1VhIwNiFAwto7Swbz1vJcv9V/1
	 NE4wR7CzauL6jjRSvNu+wj2nOJQ5iEpX6vx0493cah/yz8y/fTuqwDatc6kKLesgmh
	 j/U8WaGlzRMmg==
Message-ID: <sashiko-outbox-289172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT] arm64: Add Apple M5 Max and M6 CPU IDs for KVM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aryan Sinha" <sinha.aryan03@gmail.com>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261226182253.20231-1-sinha.aryan03@gmail.com>
References: <20261226182253.20231-1-sinha.aryan03@gmail.com>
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
Date: Sat, 26 Dec 2026 18:35:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: incomplete M6 core list breaks cpucap detection and CPU
  hotplug
- [Low] arm64: unconfirmed IMPDEF PMUv3 and GICv3 behavior on Apple M5
  Max/M6
--

commit a3594b868c30c1a648faf64a45496a628be40052
Author: Aryan Sinha <sinha.aryan03@gmail.com>

arm64: Add Apple M5 Max and M6 CPU IDs for KVM

This commit adds CPU part numbers and MIDR definitions for Apple M5 Max
and M6 cores and adds them to the Apple CPU lists used for KVM PMUv3
traps, broken GICv3 SEIS, and ICV_DIR_EL1 trap detection.

Link: https://github.com/apple-oss-distributions/xnu/blob/xnu-12377.121.6/o=
sfmk/arm/cpuid.h

> diff --git a/arch/arm64/include/asm/cputype.h b/arch/arm64/include/asm/cp=
utype.h
> index ce5ea439e28a1..2536f8817dfc3 100644
> --- a/arch/arm64/include/asm/cputype.h
> +++ b/arch/arm64/include/asm/cputype.h
> @@ -174,6 +174,10 @@
>  #define APPLE_CPU_PART_M5_HIDRA_PCORE	0x063
>  #define APPLE_CPU_PART_M5_PRO_SOTRA_MCORE	0x064
>  #define APPLE_CPU_PART_M5_PRO_SOTRA_PCORE	0x065
> +#define APPLE_CPU_PART_M5_MAX_SOTRA_MCORE	0x068
> +#define APPLE_CPU_PART_M5_MAX_SOTRA_PCORE	0x069
> +#define APPLE_CPU_PART_M6_KOMODO_ECORE	0x072
> +#define APPLE_CPU_PART_M6_KOMODO_PCORE	0x073

[Severity: Low]
This rests on Apple M5 Max and M6 hardware details that could not be
confirmed from the kernel source.  Do M5 Max or M6 change SYS_HACR_EL2
BIT(56) or SYS_AFSR1_EL2 on guest EC 0x3F traps, omit SYS_ICH_VTR_EL2
without GICv3 CPUIF, or fix ICH_VTR_EL2.SEIS?

If PMUv3 trap behavior changed, cpu_enable_impdef_pmuv3_traps() sets
BIT(56) in SYS_HACR_EL2 on all CPUs and kvm_hyp_handle_impdef() rewrites
EC 0x3F exits from SYS_AFSR1_EL2.

If SYS_ICH_VTR_EL2 is unimplemented, has_broken_gic_v3_seis() and
can_trap_icv_dir_el1() read it unconditionally at EL2, taking an undefined
instruction exception at boot.  If SEIS is fixed, has_broken_gic_v3_seis()
still forces unnecessary ICH_HCR_EL2 traps.

[ ... ]

> diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errat=
a.c
> index c1837dc4083c0..924d7b46cbe92 100644
> --- a/arch/arm64/kernel/cpu_errata.c
> +++ b/arch/arm64/kernel/cpu_errata.c
> @@ -335,6 +335,10 @@ static const struct midr_range apple_cpus[] =3D {
>  	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
>  	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
>  	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
> +	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_MCORE),
> +	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_PCORE),
> +	MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_ECORE),
> +	MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_PCORE),
>  	{},
>  };

[Severity: High]
Can adding only two of Apple M6's three core types to apple_cpus[] and
can_trap_icv_dir_el1()'s has_vgic_v3[] kill CPUs on hotplug and break
cpucap detection?

ARM64_WORKAROUND_GICv3_BROKEN_SEIS uses ARM64_CPUCAP_SYSTEM_FEATURE and
matches apple_cpus[] on the local CPU.  If CPU 0 is a listed M6 core,
onlining an unlisted third-type core during hotplug or suspend/resume
fails verify_local_cpu_caps() and parks it via cpu_die_early().

Conversely, if CPU 0 is the unlisted core type, the broken-SEIS workaround
stays disabled, and ARM64_WORKAROUND_PMUV3_IMPDEF_TRAPS will park any
late-onlined listed M6 core via cpu_die_early().

In can_trap_icv_dir_el1(), ARM64_HAS_ICH_HCR_EL2_TDIR uses
ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE, so an unlisted third-type core
booting early clears the capability in update_cpu_capabilities() and
defeats TDIR detection.

Should Apple M6 be left out of apple_cpus[] and has_vgic_v3[] until all
three core part numbers are known and added together?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226182253.2023=
1-1-sinha.aryan03@gmail.com?part=3D1
