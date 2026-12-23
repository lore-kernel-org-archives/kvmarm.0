Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000277;
	b=VsnpnR6yjOBzg8gAkLZ84wDsocJQxE61CEoI38oGmr04qnuQ+Urr74U72JvIKgeRurP8
	 U0jj8YKvD/BHC5lomLrqmPbGXXX9QpmXHYAxDEECxnp6Zxe4DnIZgPBqa2YT7oFsBhFwx
	 oRod+ChAmuYb88dw9R6H1zGARGJimAjonZCtkiCkMitHqpgq1WAihcoFnsLSyUnaVBdtR
	 cKJW/cAd5KARylgrBUxPAWAnw+V/lDnZD5Pk8RNiVXHIgXvKc0V1gYZndxIOS4ExUEUJV
	 bFndydyCTeCZSHciCwxL4+kmSeXOyAORrcPWQsAHp5wgPBkmm+z3L4aEc0pdwGw1RCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000277;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p3TZYIL55sBHqa1IECSGPnJED1VuDewOqeTs5pmn3Co=;
	b=ebNM90WaeUUjNX0Zuf91b8NCQv+o+8XXZ5uC0tOTmlUBhD7xMOwymRvibCL2GZAd5Aho
	 8ws+PhHl0kuFguJ2OAHFJM+pAziOEhQz1WheX04IosQynfzvKzhHJqS8zivXtB7j6BuaI
	 2bxnZqjQHhSP0kAkBuQMwMmj88q18KU/VhNy6YSMopl1tnbw4Aw7d7P+8gAXf8zoH8f5v
	 BaR158qgu8yisSVTuTRE4Z1q6uSteyg+dNWawV+HpmGOrqExU+DFqfr9KhZ9zS5y2F1b1
	 aKZyBtYB5ymVHD0yrWFq6XsfLwraIrowRM3nE6xqELYuUhPpVsAzj1PTVv+YU8feQjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXaqL9S+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C91606A338;
	Wed, 23 Dec 2026 04:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXaqL9S+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 932D11F000D9;
	Wed, 23 Dec 2026 04:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000276;
	bh=p3TZYIL55sBHqa1IECSGPnJED1VuDewOqeTs5pmn3Co=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TXaqL9S++oR+5WucbRv4GlFEAbrCZQUASDMh89i8+AYBJYlXLz2PgxZZfZUz6nTbh
	 ELzJHplmz51HYqUYOHaZSbQfnoSZHIchmjhp/aL/m7h77eUqLz2+vJDZHcvFlVu/lK
	 Fo4S/QegJosQNPv5e0OpLeF8ALDlAgW5od8h1YNPDA5LQlsBEllFOXzAU+ovKwFnIE
	 zm7cknXChfzkqpbxZEXPJQX4OYF9FUBCKHhqEeplh8Z9z9SFJjQQ6naVo0ubGXr0KF
	 Y/Vrm2//7teJo2H5YuB9U0gyFB+MUriB5Du4U7FS483uOWXC7LN3W66tvdXhoZTuO3
	 oUnEG+m0M1zBw==
Message-ID: <sashiko-outbox-285494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 40/86] KVM: arm64: pvm: Emulate guest timer and
 counter accesses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-41-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-41-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:31:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: arm64: pvm: aliasing CNTP onto CNTV breaks timer and
  CNTKCTL isolation
- [Low] KVM: arm64: pvm: access_pvm_counter_freq() bypasses
  arch_timer_get_rate()
--

commit 9b56c18fa4c97784ebc2ab421717124dcb78b3ac
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Emulate guest timer and counter accesses

This patch traps PVM guest timer and counter accesses by switching
CNTKCTL_EL1 with only the event stream controls enabled, enforces guest
CNTKCTL_EL1 EL0 access controls on trapped accesses, and emulates the
physical and virtual timer registers and CNTFRQ_EL0 in software.

> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index 90e99ccbd97a5..b17224bff072e 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c

[ ... ]

> @@ -3566,6 +3625,25 @@ static bool access_tpidrro(struct kvm_vcpu *vcpu,
>  	return true;
>  }
> =20
> +
> +static bool access_pvm_counter_freq(struct kvm_vcpu *vcpu,
> +				    struct sys_reg_params *p,
> +				    const struct sys_reg_desc *r)
> +{
> +	if (p->is_write)
> +		return undef_access(vcpu, p, r);
> +
> +	if (pvm_vcpu_in_user_ctxt(vcpu) &&
> +	    !(__vcpu_sys_reg(vcpu, CNTKCTL_EL1) &
> +	      (ARCH_TIMER_USR_PCT_ACCESS_EN | ARCH_TIMER_USR_VCT_ACCESS_EN))) {
> +		kvm_inject_sync(vcpu, kvm_vcpu_get_esr(vcpu));
> +		return false;
> +	}
> +
> +	p->regval =3D read_sysreg(cntfrq_el0);
> +	return true;
> +}

[Severity: Low]
Should access_pvm_counter_freq() return arch_timer_get_rate() instead of
reading cntfrq_el0 directly?

On Device Tree hosts where firmware leaves CNTFRQ_EL0 unprogrammed or
inaccurate and overrides it with a clock-frequency property,
arch/arm64/kvm/pvm/rv_timer.c computes deadlines from
arch_timer_kvm_info.timecounter (derived from arch_timer_rate), while a
PVM guest reading CNTFRQ_EL0 would see 0 or a mismatched frequency.  The
host EL0 trap handler cntfrq_read_handler() in arch/arm64/kernel/traps.c
also returns arch_timer_get_rate().

[ ... ]

> @@ -4212,19 +4291,25 @@ static const struct sys_reg_desc sys_reg_descs[] =
=3D {
>  	AMU_AMEVTYPER1_EL0(14),
>  	AMU_AMEVTYPER1_EL0(15),
> =20
> +	{ SYS_DESC(SYS_CNTFRQ_EL0), undef_access,
> +	  .pvm_access =3D access_pvm_counter_freq },
>  	{ SYS_DESC(SYS_CNTPCT_EL0), .access =3D access_arch_timer,
> -	  .get_user =3D arch_timer_get_user, .set_user =3D arch_timer_set_user =
},
> +	  .get_user =3D arch_timer_get_user, .set_user =3D arch_timer_set_user,
> +	  .pvm_access =3D access_arch_timer },
>  	{ SYS_DESC(SYS_CNTVCT_EL0), .access =3D access_arch_timer,
> -	  .get_user =3D arch_timer_get_user, .set_user =3D arch_timer_set_user =
},
> +	  .get_user =3D arch_timer_get_user, .set_user =3D arch_timer_set_user,
> +	  .pvm_access =3D access_arch_timer },
>  	{ SYS_DESC(SYS_CNTPCTSS_EL0), access_arch_timer },
>  	{ SYS_DESC(SYS_CNTVCTSS_EL0), access_arch_timer },
> -	{ SYS_DESC(SYS_CNTP_TVAL_EL0), access_arch_timer },
> -	TIMER_REG(CNTP_CTL_EL0, NULL),
> -	TIMER_REG(CNTP_CVAL_EL0, NULL),
> -
> -	{ SYS_DESC(SYS_CNTV_TVAL_EL0), access_arch_timer },
> -	TIMER_REG(CNTV_CTL_EL0, NULL),
> -	TIMER_REG(CNTV_CVAL_EL0, NULL),
> +	{ SYS_DESC(SYS_CNTP_TVAL_EL0), access_arch_timer,
> +	  .pvm_access =3D access_arch_timer },
> +	PVM_TIMER_REG(CNTP_CTL_EL0),
> +	PVM_TIMER_REG(CNTP_CVAL_EL0),
> +
> +	{ SYS_DESC(SYS_CNTV_TVAL_EL0), access_arch_timer,
> +	  .pvm_access =3D access_arch_timer },
> +	PVM_TIMER_REG(CNTV_CTL_EL0),
> +	PVM_TIMER_REG(CNTV_CVAL_EL0),

[Severity: Medium]
Does aliasing CNTP_TVAL_EL0, CNTP_CTL_EL0, and CNTP_CVAL_EL0 onto the
virtual timer break timer and CNTKCTL_EL1 isolation?

In arch/arm64/kvm/pvm/rv_timer.c, kvm_rv_timer_write_sysreg() ignores the
distinction between TIMER_PTIMER and TIMER_VTIMER and always operates on
vcpu_rv_vtimer(vcpu).  Guest kernel or firmware code that writes 0 to
CNTP_CTL_EL0 to disable the physical timer therefore silently clears
CNTV_CTL_EL0 and cancels an active virtual timer.

Programming CNTP_* also fires the virtual timer PPI rather than the
physical timer PPI, stalling a guest waiting on the physical timer
interrupt.  In addition, access_arch_timer() checks EL0PTEN and EL0VTEN
independently, so guest EL0 can bypass EL0VTEN=3D0 and modify the virtual
timer whenever EL0PTEN=3D1 (and vice versa).

Backing TIMER_PTIMER with its own rv_timer_context would keep the two
timers and their CNTKCTL_EL1 controls separate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D40
