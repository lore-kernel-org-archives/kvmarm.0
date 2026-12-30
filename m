Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622844;
	b=cw4fJ3H71hQzCI/N2zmk23LXFPNSj4P6geeizW/fdJrPcsPgGSvEarJaAulkAAabzSWB
	 ne2ATl2I/Qbbr3AQNHhUxJnsVT6d5ovix0xh/bZNAqkyXDh+zcAkLXW+RzQohprT8byYc
	 kxEfNt2X6IS3f1OzlUGaTzi3zWPhrBjlS6tNn/pqlM68K0YL5UK+y/4AlEwRNWhg8vUis
	 pZQ6uD9Ko78urdFRb4tkn3pyhGZvvF83fFCSSd5uJvkcKQiPCbr0a/9UUUSLIXQP3UnTR
	 j/45IXLHAUMGMirhH0RXM//y0aSjKNdfGrIwQ2wiV7H/1D6KZA02GmGBjqHiHS0ivTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622844;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EXYx4dtCuy5Nexm6V5mTr1DNVhSBCR027+Oe4iWayGI=;
	b=wGqubX4Gjn4EJ6G9yTtA6RJyS26VnEa+/Bktdt90+hhlvqrtbGhDrw+82NlPyP7KCh5l
	 UunN3pyB9lOpkGqkE4/hudKd2rKP2qk62AG7bQr+HrB4qnCS7m8QvipsSIXfRkJ9n2Q6l
	 R9zGpPnqU0FvEaIL0va5mSYBrXwWERgcf69L3rMhfXpfitBzdvtuuODuwVGkCpfGN853F
	 mH2TV5OfVvWPZR3n8eB3cp+NCK57lomx8q7CtG6Aw+IaZcnAxbNX9NJ68m29js0YBBdqw
	 yDg0+4XGnCbMKlN7gsOEhuEFmTFjWJR/LdShWlm5eX4IyYgHd6p+74Xf9iL3Naeq25g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XoUzOZRj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B644A606A685;
	Wed, 30 Dec 2026 09:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XoUzOZRj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD681F000D9;
	Wed, 30 Dec 2026 09:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622844;
	bh=EXYx4dtCuy5Nexm6V5mTr1DNVhSBCR027+Oe4iWayGI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XoUzOZRj+lhd7Wmt9b2/1/U+0r7IoDMWVxjZyWTKa1BKOpcNDHcWoQiaQ7pfx818F
	 gc4KUUgrPRNSb6kLJ2RXvuNu7KH0zFUdDPz7VBZcuQnZPkmKXt+61s4GxnDE1iXI0D
	 tJq3Ufw6oV9M9CrTSGjdpZYhPPGnUXOGX0dN+OhpRamoXHYUta7N8bE/tjDt9vzGRu
	 a0k6bnhHVIZzvUOj00szbYPI+kxpSlCNyug4qdRbRiK0dRn88q14ETiMhzQ+9S9aGS
	 AHMxCjdbqIWqmhnWhdguYIt6ivt7As3K7pYADCA50xtWWM9WbmEg/uBtvcBNxIiivE
	 vvZ9MnAtu+8gA==
Message-ID: <sashiko-outbox-292595@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] KVM: arm64: pkvm: Let the host emulate the
 vtimer registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haseeb Ashraf" <haseebashraf091@gmail.com>, kvmarm@lists.linux.dev
Cc: kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261230091347.346701-4-haseebashraf091@gmail.com>
References: <20261230091347.346701-1-haseebashraf091@gmail.com>
 <20261230091347.346701-4-haseebashraf091@gmail.com>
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
Date: Wed, 30 Dec 2026 09:27:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: pkvm: unconfirmed EL0 trap priority for HOST_HANDLED
  vtimer regs
--

commit 29986c524de2076f3a41f4a5734975f71bfd5610
Author: Haseeb Ashraf <haseeb.ashraf@siemens.com>

KVM: arm64: pkvm: Let the host emulate the vtimer registers

This commit enables the AmpereOne AC04_CPU_14 timer workaround in
protected KVM mode by forwarding trapped virtual timer register accesses
to the host and skipping EL2's flush/sync of CNTV_CVAL_EL0 and
CNTV_CTL_EL0 when the erratum is active.

> diff --git a/arch/arm64/kvm/hyp/nvhe/sys_regs.c b/arch/arm64/kvm/hyp/nvhe=
/sys_regs.c
> index e5502d5651b05..40fbb511b158d 100644
> --- a/arch/arm64/kvm/hyp/nvhe/sys_regs.c
> +++ b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
> @@ -524,6 +524,9 @@ static const struct sys_reg_desc pvm_sys_reg_descs[] =
=3D {
>  	HOST_HANDLED(SYS_CNTP_TVAL_EL0),
>  	HOST_HANDLED(SYS_CNTP_CTL_EL0),
>  	HOST_HANDLED(SYS_CNTP_CVAL_EL0),
> +	HOST_HANDLED(SYS_CNTV_TVAL_EL0),
> +	HOST_HANDLED(SYS_CNTV_CTL_EL0),
> +	HOST_HANDLED(SYS_CNTV_CVAL_EL0),
> =20
>  	/* Performance Monitoring Registers are restricted. */
>  };

[Severity: Low]
When CNTHCTL_EL2.EL1TVT is set and guest CNTKCTL_EL1.EL0VTEN is clear,
can an EL0 access to CNTV_TVAL_EL0, CNTV_CTL_EL0, or CNTV_CVAL_EL0 trap
to EL2 ahead of guest EL1?  This rests on an architectural trap-priority
detail that could not be confirmed from the kernel source.

If so, enabling has_broken_timer_cval() in protected mode makes
__timer_enable_traps() set CNTHCTL_EL1TVT, and HOST_HANDLED forwards the
trap from kvm_handle_pvm_sysreg() to the host without checking guest EL0
privilege or CNTKCTL_EL1.EL0VTEN.

Host access_arch_timer() then emulates the access directly without
checking EL0 privilege or the protected guest's private CNTKCTL_EL1, so
unprivileged guest EL0 code would be able to read or reprogram the guest
kernel's virtual timer instead of trapping to guest EL1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230091347.3467=
01-1-haseebashraf091@gmail.com?part=3D3
