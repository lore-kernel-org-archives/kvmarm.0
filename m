Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999248;
	b=EDLVPcW5F3M5aO7rKr7EHJ+UolGtUedd5uGlGLNxSHWLW8/9btiiBkLcp2RPTciCE72y
	 2rfpddYbTc2lqcAqrEbXE5zH5i5eyRgXOGIlaM7OdXG/vunapfGM4xh3FqophzMIVXP9D
	 90MUI8bgDkkqBSRAMRKrWLuNTwbR2b8ub62/LKqHjROw5FyHrgzSHhDt6esjKIs7Pb0ri
	 w41sXqyAeEPGdjPLvBu+F6mYmfDPZxMX9WzBHVWOd8i/E2Z79LbbjVFs6UN4889pi39aW
	 DCSHH+59c5YZNdcXLrpEeUVqTGBtBul0ZrklqIh7mV1atSmZlNYuVyZzUF50CZo0ZsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3eJkqtaIA9pugkwX3ZD/g9Jdyd/VbG1quI3RkGkTZXg=;
	b=sKnZqjhihtXR95sJ+p7h8KOcK1gXZcANYR8xYm1CFqnrkEmFzV0pb/BVTpfnjYpSSUre
	 rB69EQjV2+MsZFKeXaxsMoudx4ItfXKFQEoHkavqja8JuENrj3MmhAQC8G7nhSeRd1W2Y
	 g1+MdjKUCr/m2BtnYSLTNfdIeYs7qT7cG4jVInTAOBZZiTKLpzULGh0tkUUKxJFR73en5
	 OdwDmQ8XEaWK+cktBVZxB2QSvUEcWMSnUdAEz+9n1wiAfxtu+hBEVcEJBDHFHwH7BWv94
	 JJbl6AvtJzACmjE9eqWh8QpXEM4WlORPf5WFt5WjSju8f1fI90QDrr8Dks8e0/iEyzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHl3vGow;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB12606A31A;
	Wed, 23 Dec 2026 04:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHl3vGow
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82B851F000D9;
	Wed, 23 Dec 2026 04:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999247;
	bh=3eJkqtaIA9pugkwX3ZD/g9Jdyd/VbG1quI3RkGkTZXg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UHl3vGowi4L2Fm32bJTlGXvUO+LJv7nTnM5NRU9bLZF0Lf5XkCDbBfn3o+GYygQbc
	 DLYUF0YnICntwz1awNef95mnUu0tm2FT6ddO+Kxh7uqzqFIEWeZUU4G307TmiLCUDX
	 Pys5EsuksS6WY2iv0twr7kAbM0qKC05kQBlBRrPkAL5y8Rwn6lbR7P0AoXD1gouO49
	 QQ57YVIiiv5EyZMqmSnNcWZZUWstN/gvxWT+b9vaWZCdh3v6RJaz/R3RhJJW30C14B
	 aNnKRZMuH8JPoSXDYwhNCRaDGlWDe3LK9dBVyuEvf5K3dAY92kuy1na8LPAQQ5RBs5
	 eH5aQ7O5u9DBg==
Message-ID: <sashiko-outbox-285456@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 28/86] KVM: arm64: pvm: Emulate CPACR_EL1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-29-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-29-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:14:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: set_cpacr() leaves RES0 and unexposed bits writable
  in PVM mode
--

commit b863f4a6349c9d6c24878e87c0423f7f69d8c6e3
Author: Xiaodong Xie <xiexiaodong16@huawei.com>

KVM: arm64: pvm: Emulate CPACR_EL1

This commit adds PVM-mode emulation and userspace write handling for
CPACR_EL1, clearing the ZEN and SMEN fields on writes.

> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index d69d7491f5790..f9a4d224e464f 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c
> @@ -664,6 +664,29 @@ static int set_sctlr(struct kvm_vcpu *vcpu, const st=
ruct sys_reg_desc *r,
>  	return 0;
>  }
> =20
> +static int set_cpacr(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
> +		     u64 val)
> +{
> +	/* ZEN and SMEN are RES0 because PVM exposes neither SVE nor SME. */
> +	if (is_pvm_mode())
> +		val &=3D ~(CPACR_EL1_ZEN_EL0EN | CPACR_EL1_ZEN_EL1EN |
> +			 CPACR_EL1_SMEN_EL0EN | CPACR_EL1_SMEN_EL1EN);
> +
> +	__vcpu_assign_sys_reg(vcpu, r->reg, val);
> +	return 0;
> +}

[Severity: Low]
Should set_cpacr() mask out the remaining RES0 and unexposed bits in
CPACR_EL1 as well?

In PVM mode, CPACR_EL1 is emulated in memory and reads return the stored
value via access_rw().  Clearing only ZEN and SMEN lets guest writes to
RES0 bits, TCPAC, TAM, E0POE, or TTA latch in the vCPU context and read
back as 1 instead of 0.

Since __pvm_load_cpacr() only honors CPACR_EL1_FPEN via
pvm_vcpu_fp_enabled() and forces CPACR_EL1_TTA on hardware, allowlisting
CPACR_EL1_FPEN (when system_supports_fpsimd() is true) would be simpler
and keep all unsupported fields RES0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D28
