Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915183;
	b=fw7a4Q58weG3aj/elZhOO3oe3hi4ca7YRgDspFy4R5O4YOPU7iqBGquZfxV3a9MB139R
	 YiAA3VrMuco+ZQCE5AVIRuoHq3bc35LB5Z6ysoDZRUrO8h7fU5Medk8S6xYyVt5oMja47
	 xr3ZocXA2ZAN3mQOR+864ZcXq42kK1AHg8bdNNppFBXJyQOgu1jodZEDC7a8mzBZ45yS/
	 jweFdoOzRgrieCBZJXhn1sj6t0P6jvG/MIcOttEI6/j+H3T9r/SekOAE6WXAKiI8wScP4
	 V2Zowk82IHVnqtIyJNiQyfDyC6xjn30T9LEbBsiDOV+eE3aFSE2N+HsbpIFrohk6IkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1ylIDUXZFYg22/2pX+UKdIy5QELIYVCYR0a2y0o0AvU=;
	b=1IMcqg8ifIdIQM1I8J1ju57/4XWTDhzhz2nC2b0Ykb268pOYi0r9iMt1YBusoeb4T2Pa
	 ABS1eyhzzTI1joN0mRz+fYGG4PTGEZwWC99pX33/cShQ65OyeDP/O10sstq4Pj8Vjb+ke
	 tbe7RgzGaILoK9s+LfeRZ5pPiY7EZP5rpOKHRes5zXX/QseKR/YbJIfrjgRhcHFVbr9sr
	 NbBfXpqyf3E/Ixbkfhw6vNjgecZcFuJBj8hM4dENS/xhPENXEMv1aSKxG2rnTo5OpVt6E
	 hT3S3s64xs8OJMXcaRBXSDDEtA4WS28Nx/0EygoAB/vEpxpQ5VTRwxRWwZEEJ9uKPmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2CmK3iP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC47606A329;
	Thu, 10 Dec 2026 15:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2CmK3iP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 900D01F00A04;
	Thu, 10 Dec 2026 15:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915182;
	bh=1ylIDUXZFYg22/2pX+UKdIy5QELIYVCYR0a2y0o0AvU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b2CmK3iPwfwXZ4tUHu/dgVapup5Dq6sd2/pnEVIbdYEGyS024nrJ7BRXH1V70j/Ud
	 7p7eL2rTDTkfptxCGzpKgXYRwDXP790rSGV/4DPUHiBm2qaqkkFKev+rl2u17SmuiP
	 dpZjPdz8Yi1IzBFkVpU0whSt8wYJVxwrialalwjv6Cjx1O6lU7zpksYvnP6RuDcRzN
	 xkfE2t9+v2lCGX/ni5/7rXpsg1z4QV06AsyKnzp+k/yxraJrgsrGH3akhCdIgw2xkt
	 bDEWOikcov1eGHoVShcvtycvf/9REItMJy0Xa8umxEq7+WX+nJ7KGeHTYkuACs4ITw
	 DGN4I4H3eAY2w==
Message-ID: <sashiko-outbox-261386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] kselftest/arm64: Add HWCAP test for
 FEAT_LS64_ACCDATA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnd Bergmann" <arnd@kernel.org>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261210145406.2786343-5-arnd@kernel.org>
References: <20261210145406.2786343-1-arnd@kernel.org>
 <20261210145406.2786343-5-arnd@kernel.org>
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
Date: Thu, 10 Dec 2026 15:06:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] kselftest/arm64: sigill_LS64_ACCDATA fails when
  ARM64_LS64_ACCDATA=3Dn
--

commit 0546373b47991e2ea5afa87a7137031170424493
Author: Arnd Bergmann <arnd@arndb.de>

kselftest/arm64: Add HWCAP test for FEAT_LS64_ACCDATA

This commit adds a HWCAP selftest entry and st64bv0 probe function for
FEAT_LS64_ACCDATA in tools/testing/selftests/arm64/abi/hwcap.c.

Link: https://lore.kernel.org/all/20241202135504.14252-4-yangyicong@huawei.=
com/

> diff --git a/tools/testing/selftests/arm64/abi/hwcap.c b/tools/testing/se=
lftests/arm64/abi/hwcap.c
> index 19fca95f7c228..22fcb68d514a6 100644
> --- a/tools/testing/selftests/arm64/abi/hwcap.c
> +++ b/tools/testing/selftests/arm64/abi/hwcap.c

[ ... ]

> @@ -1300,6 +1346,14 @@ static const struct hwcap_data {
>  		.sigill_fn =3D ls64_sigill,
>  		.sigill_reliable =3D true,
>  	},
> +	{
> +		.name =3D "LS64_ACCDATA",
> +		.at_hwcap =3D AT_HWCAP3,
> +		.hwcap_bit =3D HWCAP3_LS64_ACCDATA,
> +		.cpuinfo =3D "ls64accdata",
> +		.sigill_fn =3D ls64_accdata_sigill,
> +		.sigill_reliable =3D true,
> +	},
>  };

[Severity: Medium]
Will sigill_LS64_ACCDATA fail when CONFIG_ARM64_LS64_ACCDATA is disabled?

arm64_elf_hwcaps[] in arch/arm64/kernel/cpufeature.c exposes
HWCAP3_LS64_ACCDATA unconditionally when the CPU has FEAT_LS64_ACCDATA.  On
the st64bv0 trap, do_el0_other() checks system_supports_ls64_accdata() and
injects SIGILL instead of SIGBUS when CONFIG_ARM64_LS64_ACCDATA=3Dn.

Because CONFIG_ARM64_LS64_ACCDATA depends on CONFIG_IOMMU_SVA, it is off in
both arm64 defconfig and tools/testing/selftests/arm64/config, so this test
will fail by default on any FEAT_LS64_ACCDATA-capable CPU or emulator.

Either gate HWCAP3_LS64_ACCDATA on CONFIG_ARM64_LS64_ACCDATA (and enable it
in tools/testing/selftests/arm64/config), or check
cpus_have_final_cap(ARM64_HAS_LS64_ACCDATA) in do_el0_other() when deciding
between SIGBUS and SIGILL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210145406.2786=
343-2-arnd@kernel.org?part=3D4
