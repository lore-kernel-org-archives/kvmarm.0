Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998868;
	b=gEUcrra2BfAjyS1sAgYpJIWC6pCuE5jjokQu9oRuXIEqTt1dREtrd/mGdwdV5ridsRdj
	 PgL72xOQghcSPrN1qP1ML6DzuyqrNwJ+VE8564KvkUhw3TzUE8L4bF2Rk+7GbXsFo7d8N
	 4OP97RVKurZNU35DIABAtm3O12IFaDvoXWYxPgRM9vIMpJEuikpseKSM+oPEpJPVG54sc
	 ObIHaCPFyCaoyruYNh3RxHtm0xCISuKjJIM+EJVafCRJy0ZnOVn+LI4JvrsHwmO7qGYne
	 EtYb57UmtMoBNh1RR22rKguCci58++d89s7GoKGi1/p2KWPqYwoO+OquSkzNCmrGejQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bD8SxU2XI5NaYi0fWLKCM3Pr/UEuhA8KuXv7mDiGG/k=;
	b=dpmcQL/bbC8eejwJwHhDovwuXv/rXbxdO+Vt14YvSYyJuIDiu7i9dwFSOHoaIBSkdirV
	 1ndF9UVyx07M4M8S0iR2qLKFlWfSUN2/OSxsrSKmdrUwYleJLkxg4pSZG54FrtRZpMVDq
	 ljwWWm9T9W8fuQhyd4y97IQFVyg9MAOcyosuIbxkhjjQUTiO/MD81Gifw3BVK4qIhpMRI
	 pA1cEESbttDsrUelsIElitlzpLVl+Gez3lADLysXKAgIMttE00f1Dj4kEXDH7R9xGrxiH
	 j/RrsaybY4fbFdOhIb9gxPaE297/F0gMeAEenrGs3DABpZqfwOPYvCAuRuBiWN/55hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TK3JCHPd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE97B606A31A;
	Wed, 23 Dec 2026 04:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TK3JCHPd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573E41F000D9;
	Wed, 23 Dec 2026 04:07:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998868;
	bh=bD8SxU2XI5NaYi0fWLKCM3Pr/UEuhA8KuXv7mDiGG/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TK3JCHPdwc17t/kFNNb/kKFT3X3o6c8cJaYGBmZx5avwkXsZoKFgQt07c69Ze9aa5
	 5vL0sDhpAyzzyEukNZWQntz7WKZeYpcyR5GG9f4U7vr1w5Z6UC10JLfarhyIgS53Yr
	 62p9fvxzLH+h7h/+GzBEgYJHUAJ4koJdiliklPTQhECFAPi7RkAgwbugqNJvYyJ+JU
	 U2pMWkFYGRQph16OT49uymDvDwN/CzVYkzUyM7FvAzBQWB3oLjIQbTG3vIlgsByE9g
	 +QUX3l4AbDGmJZoftxWPQ3KbGVTpGoF94Ii0fyEoHQunGQgyiOgJAGnm1L7AWJO4ps
	 FAgyAkGqhIJ1g==
Message-ID: <sashiko-outbox-285442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 30/86] KVM: arm64: pvm: Emulate thread and context
 ID registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-31-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-31-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:07:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: pvm: CONTEXTIDR_EL1 emulation leaves RES0 bits
  [63:32] unmasked
--

commit fdbf656c7747a6477700912d4f91003d29332d2a
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Emulate thread and context ID registers

This commit adds PVM emulation for TPIDRRO_EL0 using the live hardware
register (keeping it read-only at guest EL0) and wires CONTEXTIDR_EL1 and
TPIDR_EL1 to the in-memory vCPU context via access_rw.

> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index 95449ebdebabb..7d87f00f59fa7 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c

[ ... ]

> @@ -3797,8 +3816,10 @@ static const struct sys_reg_desc sys_reg_descs[] =
=3D {
>  	{ SYS_DESC(SYS_ICC_IGRPEN0_EL1), undef_access },
>  	{ SYS_DESC(SYS_ICC_IGRPEN1_EL1), undef_access },
>
> -	{ SYS_DESC(SYS_CONTEXTIDR_EL1), access_vm_reg, reset_val, CONTEXTIDR_EL=
1, 0 },
> -	{ SYS_DESC(SYS_TPIDR_EL1), NULL, reset_unknown, TPIDR_EL1 },
> +	{ SYS_DESC(SYS_CONTEXTIDR_EL1), access_vm_reg, reset_val, CONTEXTIDR_EL=
1, 0,
> +	  .pvm_access =3D access_rw },

[Severity: Low]
Should access to CONTEXTIDR_EL1 mask off the upper 32 bits in PVM mode?
This rests on an ARM architecture detail that could not be confirmed from
the kernel source: whether CONTEXTIDR_EL1 bits [63:32] (defined as Res0 in
arch/arm64/tools/sysreg) are required to read back as zero on writes.

If they are, wiring SYS_CONTEXTIDR_EL1 to access_rw leaves those bits
unmasked.  With SYSREGS_ON_CPU clear in PVM mode, vcpu_write_sys_reg()
stores the full 64-bit value in the vCPU context, so a guest writing
non-zero upper bits will read them back instead of zero.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D30
