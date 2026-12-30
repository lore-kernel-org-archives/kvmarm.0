Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621826;
	b=dcszhRLaYOn1LZmXkef0lmSMdX06PgHtTXNxHpLOMwkb+47cOWnq/GXoKyKdbHtUXAkh
	 jZ3zR6M73PaaG2z6T3jaRUkUoyWZCMnvG5G5u/4/jV9b4oYqndkO7xDQDPz7jophm8L9q
	 rjHfUcuVxalIlUqJNj6EBf5Wjjg3JLNaH+vr7sLuSsr0OMKjk0SmhxbGqd9VkkVXux6or
	 guSxwbCuphbL7kpc9PpEYrtfwAonVPaJg4kbmIDsfX74rVZYz6TrAsf0Ci1zecXpR/pVW
	 JZVlbSFsEFj/+t5GSQeuhjzlfaF7EhI0pyT8UQMtwuG/tRx/uOinnlAPAq6gbZ0g51g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lpz6vORrqHDk9a9zw56/+x8hSSu5+4Z8sS162VlFWK4=;
	b=FoSJkaFwfJWFuS3F6mxi3e8+fT2BTk5EYtVYwMw+e3EPDMxLuqpkFx9DX57cbu7pAHn4
	 fOs21q2Vbiy0r1UHlI/6A06RwSuhvRzzx8t6b+HoNfPWojBY2FElNMIZVwzM6ZSJ2SLRL
	 sk5tGaNS8J4fyCuFe4j+RGUzz1ReyQA2o7XJjC0uZhUykGi9WTCc9HTpyzPrHgM+y+ws3
	 D3znnE1lW4UizIXY1CiiUTQfOn/aRrl27EMQ+x0Nx/qKZc6GpPLcDlF3OizXUBGhNeN5o
	 kkqSCvyqVlgvoAKA3XSEf6NkjxQWKyiZftwHH+stYjKl+4ZVGAXI/AjFx3K/KEHNzig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/pbiVFv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7140606A31F
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 09:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/pbiVFv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ACCF1F000D9;
	Wed, 30 Dec 2026 09:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621826;
	bh=lpz6vORrqHDk9a9zw56/+x8hSSu5+4Z8sS162VlFWK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i/pbiVFvjqbA6z19EWhAnpKolsemfWDIm7fKHolePUlHr9qshiDJcPVptaI/zMV2P
	 40py2huvN8bmB3g45xeQ7UTWaN5uwjdCA0cHFR7FZDArupyDYa/6C1h4FA2H3ogniu
	 jul+byxnSOmlMESCr8oCOwvd248U1da+x2xkY702m5A407ZSHDNrAe6btuohqsKUQ4
	 8f2Y5iDuIiJnFjlRNqmQs6YNnMWX7eztWmKteQ3x+9BefK6Cbww7cm51FJceF6BIpB
	 wCBCAfQVWU7EU3Sc39kM2c8mngx1vP4z89O0ShXuCzwNkvfMLi/LpRzzWmJiXMAvIK
	 J1pdDJl9gHOzw==
Message-ID: <sashiko-outbox-292553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 3/3] KVM: arm64: Enable the EL2 I-cache early on CPU
 entry
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?7LCo64+Z7ZiE?= <dhyun.cha@samsung.com>, =?utf-8?b?a3ZtYXJt?=
 =?utf-8?b?QGxpc3RzLmxpbnV4LmRldg==?= <kvmarm@lists.linux.dev>
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261230090009epcms1p5a14f25fcebfeee773979b116a2d14e9b@epcms1p5>
References: <20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>
 <CGME20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p5>
 <20261230090009epcms1p5a14f25fcebfeee773979b116a2d14e9b@epcms1p5>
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
Date: Wed, 30 Dec 2026 09:10:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: arm64: missing ic iallu in ___kvm_hyp_init() after early
  I-cache enable
--

commit 411af619765d27895856b1b4eafef51cfa656bd7
Author: Donghyun Cha <dhyun.cha@samsung.com>

KVM: arm64: Enable the EL2 I-cache early on CPU entry

This commit enables SCTLR_EL2.I in __kvm_hyp_init_cpu() right after checking
that the CPU entered at EL2, before the EL2 MMU is enabled.

> diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-init.S b/arch/arm64/kvm/hyp/nvhe=
/hyp-init.S
> index d7c3245b57cee..0ab97ec9b0dc8 100644
> --- a/arch/arm64/kvm/hyp/nvhe/hyp-init.S
> +++ b/arch/arm64/kvm/hyp/nvhe/hyp-init.S
> @@ -214,6 +214,15 @@ SYM_INNER_LABEL(__kvm_hyp_init_cpu, SYM_L_LOCAL)
> =20
>  	msr	SPsel, #1			// We want to use SP_EL2
> =20
> +	/*
> +	 * The I-cache does not need the MMU, so turn it on for the rest of the
> +	 * MMU-off part of this path.
> +	 */
> +	mrs	x0, sctlr_el2
> +	orr	x0, x0, #SCTLR_ELx_I
> +	msr	sctlr_el2, x0
> +	isb

[Severity: High]
Does enabling SCTLR_EL2.I while the MMU is off leave stale PoC instructions=
 in
the local I-cache across the MMU enable in ___kvm_hyp_init()?

___kvm_hyp_init() enables the EL2 MMU with a bare "msr sctlr_el2, x0" and
"isb", without invalidating the local I-cache.  Because .hyp.text sits
immediately after .hyp.idmap.text with no page boundary, speculative fetches
while the MMU is off can cache stale PoC instructions from .hyp.text.

Runtime jump-label patching, such as enabling kvm_protected_mode_initialize=
d,
cleans only to the PoU via caches_clean_inval_pou().  On a CPU_ON or
CPU_SUSPEND wakeup, executing stale unpatched instructions can corrupt EL2
control flow or bypass kvm_protected_mode_initialized checks under pKVM.

Using set_sctlr_el2 in ___kvm_hyp_init() (as __pkvm_init_switch_pgd already
does) would issue "ic iallu; dsb nsh; isb" and discard any PoC-fetched lines
before branching into .hyp.text.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230085532epcms=
1p2dca588f65dfbb082cfc662187a816715@epcms1p2?part=3D3
